import { NextRequest, NextResponse } from "next/server";
import { notifyTouristCancellationRejected } from "@/lib/order-change-notifications";
import { db } from "@/lib/db";
import { getSessionUser } from "@/lib/session";

type Body = { orderCode?: string };

export async function POST(request: NextRequest) {
  const user = await getSessionUser();
  if (!user) return NextResponse.json({ error: "No autenticado" }, { status: 401 });
  if (user.role !== "ADMIN") return NextResponse.json({ error: "Solo administradores" }, { status: 403 });

  let body: Body;
  try {
    body = (await request.json()) as Body;
  } catch {
    return NextResponse.json({ error: "JSON inválido" }, { status: 400 });
  }

  const orderCode = String(body.orderCode ?? "").trim();
  if (!orderCode) return NextResponse.json({ error: "Falta el código de orden" }, { status: 400 });

  const order = await db().execute({
    sql: "SELECT id, status, slot_date FROM excursion_orders WHERE order_code = ? LIMIT 1",
    args: [orderCode]
  });
  const row = order.rows[0];
  if (!row) return NextResponse.json({ error: "Orden no encontrada" }, { status: 404 });
  if (row.status !== "CANCEL_REQUESTED") {
    return NextResponse.json({ error: "No hay solicitud de cancelación pendiente" }, { status: 400 });
  }

  const orderId = String(row.id);
  const restoreStatus = row.slot_date ? "CONFIRMED" : "PAID";

  await db().execute({
    sql: `
      UPDATE excursion_orders
      SET
        status = ?,
        cancellation_reason = NULL,
        updated_at = CURRENT_TIMESTAMP
      WHERE id = ?
    `,
    args: [restoreStatus, orderId]
  });

  await notifyTouristCancellationRejected(orderId, restoreStatus);

  return NextResponse.json({ ok: true, orderCode });
}
