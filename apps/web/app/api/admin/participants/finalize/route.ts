import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import { notifyProviderNewReservation } from "@/lib/provider-orders";
import { computeRejectedRefund } from "@/lib/participants";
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
    sql: `
      SELECT id, status, number_of_people, unit_price, total
      FROM excursion_orders
      WHERE order_code = ?
      LIMIT 1
    `,
    args: [orderCode]
  });
  const row = order.rows[0];
  if (!row) return NextResponse.json({ error: "Orden no encontrada" }, { status: 404 });
  if (row.status !== "PENDING_PARTICIPANT_REVIEW") {
    return NextResponse.json({ error: "Esta orden ya no está en revisión de participantes" }, { status: 400 });
  }

  const participants = await db().execute({
    sql: "SELECT review_status FROM order_participants WHERE order_id = ?",
    args: [String(row.id)]
  });
  if (participants.rows.length === 0) {
    return NextResponse.json({ error: "La orden no tiene participantes registrados" }, { status: 400 });
  }

  const pending = participants.rows.filter((person) => person.review_status === "PENDING").length;
  if (pending > 0) {
    return NextResponse.json({ error: "Aún hay participantes sin revisar" }, { status: 400 });
  }

  const approvedCount = participants.rows.filter((person) => person.review_status === "APPROVED").length;
  const rejectedCount = participants.rows.filter((person) => person.review_status === "REJECTED").length;
  const unitPrice = Number(row.unit_price);
  const refundAmountMxn = rejectedCount > 0 ? computeRejectedRefund(unitPrice, rejectedCount) : 0;

  let nextStatus: string;
  let nextPeople = approvedCount;

  if (approvedCount === 0) {
    nextStatus = "REFUND_REQUESTED";
    nextPeople = 0;
  } else if (rejectedCount === 0) {
    nextStatus = "PAID";
    nextPeople = Number(row.number_of_people);
  } else {
    nextStatus = "PARTIALLY_CONFIRMED";
  }

  await db().execute({
    sql: `
      UPDATE excursion_orders
      SET
        status = ?,
        number_of_people = ?,
        approved_participants = ?,
        refund_amount_mxn = ?,
        admin_notes = COALESCE(admin_notes, '') || CASE WHEN ? > 0 THEN ' Reembolso parcial por participantes rechazados.' ELSE '' END,
        updated_at = CURRENT_TIMESTAMP
      WHERE id = ?
    `,
    args: [nextStatus, nextPeople, approvedCount, refundAmountMxn > 0 ? refundAmountMxn : null, refundAmountMxn, String(row.id)]
  });

  if (nextStatus === "PAID" || nextStatus === "PARTIALLY_CONFIRMED") {
    await notifyProviderNewReservation(String(row.id));
  }

  return NextResponse.json({
    ok: true,
    orderCode,
    status: nextStatus,
    approvedCount,
    rejectedCount,
    refundAmountMxn
  });
}
