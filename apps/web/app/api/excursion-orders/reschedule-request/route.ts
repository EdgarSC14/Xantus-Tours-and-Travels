import { NextRequest, NextResponse } from "next/server";
import { notifyAdminsNewRescheduleRequest } from "@/lib/order-change-notifications";
import { db } from "@/lib/db";
import { getSessionUser } from "@/lib/session";

type Body = {
  orderCode?: string;
  slotDate?: string;
  reason?: string;
};

const ACTIVE_STATUSES = ["PAID", "CONFIRMED"];

export async function POST(request: NextRequest) {
  const user = await getSessionUser();
  if (!user) return NextResponse.json({ error: "No autenticado" }, { status: 401 });

  let body: Body;
  try {
    body = (await request.json()) as Body;
  } catch {
    return NextResponse.json({ error: "JSON inválido" }, { status: 400 });
  }

  const orderCode = String(body.orderCode ?? "").trim();
  const slotDate = String(body.slotDate ?? "").trim();
  const reason = String(body.reason ?? "").trim();
  if (!orderCode || !/^\d{4}-\d{2}-\d{2}$/.test(slotDate) || !reason) {
    return NextResponse.json({ error: "Indica la nueva fecha y el motivo" }, { status: 400 });
  }

  const order = await db().execute({
    sql: "SELECT id, status FROM excursion_orders WHERE order_code = ? AND tourist_id = ? LIMIT 1",
    args: [orderCode, user.id]
  });
  const row = order.rows[0];
  if (!row) return NextResponse.json({ error: "Orden no encontrada" }, { status: 404 });
  if (row.status === "RESCHEDULE_REQUESTED" || row.status === "RESCHEDULE_APPROVED") {
    return NextResponse.json({ ok: true, orderCode, alreadyRequested: true });
  }
  if (row.status === "CANCELLED") return NextResponse.json({ error: "La reservación está cancelada" }, { status: 409 });
  if (!ACTIVE_STATUSES.includes(String(row.status))) {
    return NextResponse.json({ error: "No se puede solicitar reagendado en este estado" }, { status: 400 });
  }

  await db().execute({
    sql: `
      UPDATE excursion_orders
      SET
        status = 'RESCHEDULE_REQUESTED',
        reschedule_requested_date = ?,
        reschedule_request_reason = ?,
        updated_at = CURRENT_TIMESTAMP
      WHERE id = ?
    `,
    args: [slotDate, reason, String(row.id)]
  });

  await notifyAdminsNewRescheduleRequest(String(row.id));

  return NextResponse.json({ ok: true, orderCode, slotDate });
}
