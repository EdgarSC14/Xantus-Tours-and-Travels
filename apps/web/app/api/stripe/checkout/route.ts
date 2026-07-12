import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import { CAPACITY_GUARD_SQL, excursionHasSlots, isSlotDateNotPast, normalizeSlotDateInput } from "@/lib/inventory";
import { computeOrderTotals, createOrderCode } from "@/lib/order-pricing";
import { saveOrderBooker, saveOrderParticipants, validateBooker, validateParticipants } from "@/lib/participants";
import { getSessionUser } from "@/lib/session";
import { appBaseUrl, getStripe, isStripeConfigured } from "@/lib/stripe";

import type { BookerInput, ParticipantInput } from "@/lib/participants";

type Body = {
  excursionId?: number;
  numberOfPeople?: number;
  slug?: string;
  slotDate?: string;
  participants?: ParticipantInput[];
  booker?: BookerInput;
};

export async function POST(request: NextRequest) {
  const user = await getSessionUser();
  if (!user) return NextResponse.json({ error: "No autenticado" }, { status: 401 });
  if (!isStripeConfigured()) {
    return NextResponse.json({ error: "Stripe no está configurado. Agrega PAYMENT_SECRET_KEY en .env.local" }, { status: 503 });
  }

  let body: Body;
  try {
    body = (await request.json()) as Body;
  } catch {
    return NextResponse.json({ error: "JSON inválido" }, { status: 400 });
  }

  const excursionId = Number(body.excursionId);
  const numberOfPeople = Number(body.numberOfPeople);
  const slug = String(body.slug ?? "").trim();
  if (!Number.isInteger(excursionId) || !Number.isInteger(numberOfPeople) || numberOfPeople < 1 || !slug) {
    return NextResponse.json({ error: "Datos de reserva inválidos" }, { status: 400 });
  }

  const participants = Array.isArray(body.participants) ? body.participants : [];
  const participantError = validateParticipants(numberOfPeople, participants);
  if (participantError) return NextResponse.json({ error: participantError }, { status: 400 });
  const booker = numberOfPeople > 1 && body.booker ? body.booker : null;
  const bookerError = numberOfPeople > 1 ? validateBooker(booker) : null;
  if (bookerError) return NextResponse.json({ error: bookerError }, { status: 400 });

  const excursion = await db().execute({
    sql: "SELECT name, adult_price, min_people, max_people FROM excursions WHERE id = ? AND status = 'Activo' LIMIT 1",
    args: [excursionId]
  });
  const row = excursion.rows[0];
  if (!row || numberOfPeople < Number(row.min_people ?? 1) || numberOfPeople > Number(row.max_people ?? 12)) {
    return NextResponse.json({ error: "Excursión no disponible" }, { status: 400 });
  }

  const slotDate = normalizeSlotDateInput(body.slotDate);
  if (!slotDate || !isSlotDateNotPast(slotDate)) {
    return NextResponse.json({ error: "Selecciona la fecha de tu excursión" }, { status: 400 });
  }
  const hasSlots = await excursionHasSlots(excursionId);

  const unitPrice = Number(row.adult_price);
  const { subtotal, platformFee, total } = computeOrderTotals(unitPrice, numberOfPeople);
  const orderId = crypto.randomUUID();
  const orderCode = createOrderCode();

  const inserted = hasSlots
    ? await db().execute({
        sql: `
          INSERT INTO excursion_orders (
            id, order_code, tourist_id, excursion_id, number_of_people, unit_price,
            subtotal, platform_fee, total, currency, payment_method, status, slot_date
          )
          SELECT ?, ?, ?, ?, ?, ?, ?, ?, ?, 'MXN', 'CARD', 'PENDING_PAYMENT', ?
          WHERE ${CAPACITY_GUARD_SQL}
        `,
        args: [orderId, orderCode, user.id, excursionId, numberOfPeople, unitPrice, subtotal, platformFee, total, slotDate, excursionId, slotDate, excursionId, slotDate, numberOfPeople]
      })
    : await db().execute({
        sql: `
          INSERT INTO excursion_orders (
            id, order_code, tourist_id, excursion_id, number_of_people, unit_price,
            subtotal, platform_fee, total, currency, payment_method, status, slot_date
          ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, 'MXN', 'CARD', 'PENDING_PAYMENT', ?)
        `,
        args: [orderId, orderCode, user.id, excursionId, numberOfPeople, unitPrice, subtotal, platformFee, total, slotDate]
      });

  if (inserted.rowsAffected !== 1) {
    return NextResponse.json({ error: "Ya no hay cupo disponible para esa fecha" }, { status: 409 });
  }

  if (numberOfPeople > 1) {
    if (booker) await saveOrderBooker(orderId, booker);
    await saveOrderParticipants(orderId, participants);
  }

  const userRow = await db().execute({
    sql: "SELECT email FROM users WHERE id = ? LIMIT 1",
    args: [user.id]
  });
  const customerEmail = String(userRow.rows[0]?.email ?? "");

  const baseUrl = appBaseUrl();
  const stripe = getStripe();
  const session = await stripe.checkout.sessions.create({
    mode: "payment",
    ...(customerEmail ? { customer_email: customerEmail } : {}),
    client_reference_id: orderId,
    metadata: {
      orderId,
      orderCode,
      userId: user.id,
      excursionId: String(excursionId),
      slug
    },
    line_items: [
      {
        quantity: 1,
        price_data: {
          currency: "mxn",
          unit_amount: total * 100,
          product_data: {
            name: String(row.name),
            description: `${numberOfPeople} persona(s) · ${orderCode}`
          }
        }
      }
    ],
    success_url: `${baseUrl}/api/stripe/confirm?session_id={CHECKOUT_SESSION_ID}`,
    cancel_url: `${baseUrl}/actividades/${slug}?compra=cancel`
  });

  if (!session.url) {
    return NextResponse.json({ error: "Stripe no devolvió URL de pago" }, { status: 502 });
  }

  await db().execute({
    sql: "UPDATE excursion_orders SET stripe_session_id = ?, updated_at = CURRENT_TIMESTAMP WHERE id = ?",
    args: [session.id, orderId]
  });

  return NextResponse.json({ url: session.url, orderCode });
}
