import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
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

  const subtotal = Number(row.adult_price) * numberOfPeople;
  const platformFee = Math.round(subtotal * 0.12);
  const total = subtotal + platformFee;

  await db().execute({
    sql: `
      INSERT INTO excursion_orders (
        id, order_code, tourist_id, excursion_id, number_of_people, unit_price,
        subtotal, platform_fee, total, payment_method, status
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'PENDING_PAYMENT')
    `,
    args: [crypto.randomUUID(), `XEX-${Date.now().toString(36).toUpperCase()}`, user.id, excursionId, numberOfPeople, Number(row.adult_price), subtotal, platformFee, total, paymentMethod]
  });

  return NextResponse.redirect(new URL(`/actividades/${slug}?compra=ok`, request.url), 303);
}
