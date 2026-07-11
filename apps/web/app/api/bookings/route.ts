import { NextRequest, NextResponse } from "next/server";
import { z } from "zod";
import { db } from "@/lib/db";

const bookingSchema = z.object({
  touristId: z.string().min(1),
  activityId: z.string().min(1),
  scheduleId: z.string().min(1),
  numberOfPeople: z.number().int().min(1).max(12),
  paymentMethod: z.enum(["CARD", "CRYPTO"])
});

export async function POST(request: NextRequest) {
  const payload = bookingSchema.safeParse(await request.json());
  if (!payload.success) {
    return NextResponse.json({ error: "Datos de reservación inválidos", issues: payload.error.flatten() }, { status: 422 });
  }

  const client = db();
  const activity = await client.execute({
    sql: `
      SELECT a.price_per_person, s.maximum_capacity, s.reserved_places, s.blocked_places
      FROM activities a
      JOIN activity_schedules s ON s.activity_id = a.id
      WHERE a.id = ? AND s.id = ? AND a.status = 'PUBLISHED' AND s.status = 'AVAILABLE'
      LIMIT 1
    `,
    args: [payload.data.activityId, payload.data.scheduleId]
  });
  const row = activity.rows[0] as
    | { price_per_person?: number; maximum_capacity?: number; reserved_places?: number; blocked_places?: number }
    | undefined;

  if (!row?.price_per_person) {
    return NextResponse.json({ error: "Actividad no encontrada" }, { status: 404 });
  }
  if ((row.reserved_places ?? 0) + (row.blocked_places ?? 0) + payload.data.numberOfPeople > (row.maximum_capacity ?? 0)) {
    return NextResponse.json({ error: "Cupo insuficiente" }, { status: 409 });
  }

  const subtotal = row.price_per_person * payload.data.numberOfPeople;
  const platformFee = Math.round(subtotal * 0.12);
  const total = subtotal + platformFee;
  const bookingId = crypto.randomUUID();
  const paymentId = crypto.randomUUID();
  const bookingCode = `XAN-${Date.now().toString(36).toUpperCase()}`;
  const expiresAt = new Date(Date.now() + 10 * 60 * 1000).toISOString();

  try {
    await client.batch(
      [
        {
          sql: `
            INSERT INTO bookings (
              id, booking_code, tourist_id, activity_id, schedule_id, number_of_people, unit_price,
              subtotal, platform_fee, total, status, expires_at
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'PENDING_PAYMENT', ?)
          `,
          args: [
            bookingId,
            bookingCode,
            payload.data.touristId,
            payload.data.activityId,
            payload.data.scheduleId,
            payload.data.numberOfPeople,
            row.price_per_person,
            subtotal,
            platformFee,
            total,
            expiresAt
          ]
        },
        {
          sql: `
            INSERT INTO payments (id, booking_id, payment_method, provider, amount, status)
            VALUES (?, ?, ?, ?, ?, 'PENDING')
          `,
          args: [paymentId, bookingId, payload.data.paymentMethod, payload.data.paymentMethod === "CARD" ? "sandbox-card" : "testnet-wallet", total]
        },
        {
          sql: "UPDATE activity_schedules SET reserved_places = reserved_places + ?, updated_at = CURRENT_TIMESTAMP WHERE id = ?",
          args: [payload.data.numberOfPeople, payload.data.scheduleId]
        }
      ],
      "write"
    );
  } catch {
    return NextResponse.json({ error: "No se pudo crear la reservación" }, { status: 409 });
  }

  return NextResponse.json(
    {
      booking: {
        id: bookingId,
        bookingCode,
        status: "PENDING_PAYMENT",
        expiresAt,
        subtotal,
        platformFee,
        total,
        currency: "MXN",
        paymentMethod: payload.data.paymentMethod
      }
    },
    { status: 201 }
  );
}
