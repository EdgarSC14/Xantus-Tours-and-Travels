import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import { CAPACITY_GUARD_SQL, excursionHasSlots, isSlotDateNotPast, normalizeSlotDateInput } from "@/lib/inventory";
import { getSessionUser } from "@/lib/session";

export async function POST(request: NextRequest) {
  const user = await getSessionUser();
  const form = await request.formData();
  const slug = String(form.get("slug") ?? "");
  if (!user) return NextResponse.redirect(new URL("/login", request.url), 303);

  const excursionId = Number(form.get("excursionId"));
  const numberOfPeople = Number(form.get("numberOfPeople"));
  const paymentMethod = form.get("paymentMethod");
  if (!Number.isInteger(excursionId) || !Number.isInteger(numberOfPeople) || numberOfPeople < 1 || (paymentMethod !== "CARD" && paymentMethod !== "CRYPTO")) {
    return NextResponse.redirect(new URL(`/actividades/${slug}`, request.url), 303);
  }

  const result = await db().execute({
    sql: "SELECT adult_price, min_people, max_people FROM excursions WHERE id = ? AND status = 'Activo' LIMIT 1",
    args: [excursionId]
  });
  const row = result.rows[0];
  if (!row || numberOfPeople < Number(row.min_people ?? 1) || numberOfPeople > Number(row.max_people ?? 12)) {
    return NextResponse.redirect(new URL(`/actividades/${slug}`, request.url), 303);
  }

  const slotDate = normalizeSlotDateInput(form.get("slotDate"));
  if (!slotDate || !isSlotDateNotPast(slotDate)) {
    return NextResponse.redirect(new URL(`/actividades/${slug}?compra=fecha`, request.url), 303);
  }
  const hasSlots = await excursionHasSlots(excursionId);

  const subtotal = Number(row.adult_price) * numberOfPeople;
  const platformFee = Math.round(subtotal * 0.12);
  const total = subtotal + platformFee;
  const orderId = crypto.randomUUID();
  const orderCode = `XEX-${Date.now().toString(36).toUpperCase()}`;

  const inserted = hasSlots
    ? await db().execute({
        sql: `
          INSERT INTO excursion_orders (
            id, order_code, tourist_id, excursion_id, number_of_people, unit_price,
            subtotal, platform_fee, total, payment_method, status, slot_date
          )
          SELECT ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'PENDING_PAYMENT', ?
          WHERE ${CAPACITY_GUARD_SQL}
        `,
        args: [orderId, orderCode, user.id, excursionId, numberOfPeople, Number(row.adult_price), subtotal, platformFee, total, paymentMethod, slotDate, excursionId, slotDate, excursionId, slotDate, numberOfPeople]
      })
    : await db().execute({
        sql: `
          INSERT INTO excursion_orders (
            id, order_code, tourist_id, excursion_id, number_of_people, unit_price,
            subtotal, platform_fee, total, payment_method, status, slot_date
          ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'PENDING_PAYMENT', ?)
        `,
        args: [orderId, orderCode, user.id, excursionId, numberOfPeople, Number(row.adult_price), subtotal, platformFee, total, paymentMethod, slotDate]
      });

  if (inserted.rowsAffected !== 1) {
    return NextResponse.redirect(new URL(`/actividades/${slug}?compra=lleno`, request.url), 303);
  }

  return NextResponse.redirect(new URL(`/actividades/${slug}?compra=ok`, request.url), 303);
}
