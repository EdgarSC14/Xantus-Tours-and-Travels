import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import { getSessionUser } from "@/lib/session";

type Body = {
  orderCode?: string;
  participantId?: string;
  decision?: "APPROVED" | "REJECTED";
  rejectionReason?: string;
};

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
  const participantId = String(body.participantId ?? "").trim();
  const decision = body.decision;
  const rejectionReason = String(body.rejectionReason ?? "").trim();

  if (!orderCode || !participantId || (decision !== "APPROVED" && decision !== "REJECTED")) {
    return NextResponse.json({ error: "Datos de revisión inválidos" }, { status: 400 });
  }
  if (decision === "REJECTED" && !rejectionReason) {
    return NextResponse.json({ error: "Indica el motivo del rechazo" }, { status: 400 });
  }

  const order = await db().execute({
    sql: "SELECT id, status FROM excursion_orders WHERE order_code = ? LIMIT 1",
    args: [orderCode]
  });
  const orderRow = order.rows[0];
  if (!orderRow) return NextResponse.json({ error: "Orden no encontrada" }, { status: 404 });
  if (orderRow.status !== "PENDING_PARTICIPANT_REVIEW") {
    return NextResponse.json({ error: "Esta orden ya no está en revisión de participantes" }, { status: 400 });
  }

  const participant = await db().execute({
    sql: "SELECT id, review_status FROM order_participants WHERE id = ? AND order_id = ? LIMIT 1",
    args: [participantId, String(orderRow.id)]
  });
  const participantRow = participant.rows[0];
  if (!participantRow) return NextResponse.json({ error: "Participante no encontrado" }, { status: 404 });
  if (participantRow.review_status !== "PENDING") {
    return NextResponse.json({ error: "Este participante ya fue revisado" }, { status: 400 });
  }

  await db().execute({
    sql: `
      UPDATE order_participants
      SET review_status = ?, rejection_reason = ?, reviewed_at = CURRENT_TIMESTAMP
      WHERE id = ?
    `,
    args: [decision, decision === "REJECTED" ? rejectionReason : null, participantId]
  });

  return NextResponse.json({ ok: true, orderCode, participantId, decision });
}
