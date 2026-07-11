import { NextRequest, NextResponse } from "next/server";
import { ethers } from "ethers";
import { db } from "@/lib/db";
import { getSessionUser } from "@/lib/session";
import { CONTRACT_ADDRESS, RPC_URL, CHAIN_ID } from "@/lib/crypto";

type Body = { orderCode?: string; txHash?: string };

async function getReceipt(provider: ethers.JsonRpcProvider, txHash: string) {
  for (let attempt = 0; attempt < 5; attempt += 1) {
    const receipt = await provider.getTransactionReceipt(txHash);
    if (receipt) return receipt;
    await new Promise((resolve) => setTimeout(resolve, 1500));
  }
  return null;
}

export async function POST(request: NextRequest) {
  const user = await getSessionUser();
  if (!user) return NextResponse.json({ error: "No autenticado" }, { status: 401 });
  if (user.role !== "ADMIN" && user.role !== "PROVIDER") {
    return NextResponse.json({ error: "Solo el operador puede ejecutar reembolsos" }, { status: 403 });
  }

  let body: Body;
  try {
    body = (await request.json()) as Body;
  } catch {
    return NextResponse.json({ error: "JSON inválido" }, { status: 400 });
  }

  const orderCode = String(body.orderCode ?? "").trim();
  const txHash = String(body.txHash ?? "");
  if (!orderCode) return NextResponse.json({ error: "Falta el código de orden" }, { status: 400 });
  if (!/^0x[0-9a-fA-F]{64}$/.test(txHash)) {
    return NextResponse.json({ error: "Hash de transacción inválido" }, { status: 400 });
  }
  if (!CONTRACT_ADDRESS) return NextResponse.json({ error: "Contrato no configurado" }, { status: 500 });

  const order = await db().execute({
    sql: "SELECT id, status FROM excursion_orders WHERE order_code = ? AND payment_method = 'CRYPTO' LIMIT 1",
    args: [orderCode]
  });
  const row = order.rows[0];
  if (!row) return NextResponse.json({ error: "Orden no encontrada" }, { status: 404 });
  if (row.status === "REFUNDED") return NextResponse.json({ error: "La orden ya fue reembolsada" }, { status: 409 });

  const provider = new ethers.JsonRpcProvider(RPC_URL, CHAIN_ID);
  const receipt = await getReceipt(provider, txHash);
  if (!receipt) return NextResponse.json({ error: "No se encontró la transacción en la red" }, { status: 400 });
  if (receipt.status !== 1) return NextResponse.json({ error: "La transacción de reembolso falló" }, { status: 400 });
  if (receipt.to?.toLowerCase() !== CONTRACT_ADDRESS.toLowerCase()) {
    return NextResponse.json({ error: "La transacción no corresponde al contrato de pagos" }, { status: 400 });
  }

  await db().execute({
    sql: "UPDATE excursion_orders SET status = 'REFUNDED', refund_tx_hash = ?, updated_at = CURRENT_TIMESTAMP WHERE id = ?",
    args: [txHash, String(row.id)]
  });

  return NextResponse.json({ ok: true, orderCode, txHash });
}
