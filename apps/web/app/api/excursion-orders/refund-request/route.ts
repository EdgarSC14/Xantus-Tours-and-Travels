import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import { getSessionUser } from "@/lib/session";

type Body = { orderCode?: string };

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
  if (!orderCode) return NextResponse.json({ error: "Falta el código de orden" }, { status: 400 });

  const order = await db().execute({
    sql: "SELECT id, status FROM excursion_orders WHERE order_code = ? AND tourist_id = ? AND payment_method = 'CRYPTO' LIMIT 1",
    args: [orderCode, user.id]
  });
  const row = order.rows[0];
  if (!row) return NextResponse.json({ error: "Orden no encontrada" }, { status: 404 });
  if (row.status === "REFUNDED") return NextResponse.json({ error: "La orden ya fue reembolsada" }, { status: 409 });
  if (row.status === "REFUND_REQUESTED") return NextResponse.json({ ok: true, orderCode, alreadyRequested: true });
  if (row.status !== "PAID") return NextResponse.json({ error: "Solo se puede solicitar reembolso de pagos confirmados" }, { status: 400 });

  await db().execute({
    sql: "UPDATE excursion_orders SET status = 'REFUND_REQUESTED', updated_at = CURRENT_TIMESTAMP WHERE id = ?",
    args: [String(row.id)]
  });

  return NextResponse.json({ ok: true, orderCode });
}
