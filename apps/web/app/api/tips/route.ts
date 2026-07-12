import { NextRequest, NextResponse } from "next/server";
import { ethers } from "ethers";
import { db } from "@/lib/db";
import { getSessionUser } from "@/lib/session";
import { CHAIN_ID, RPC_URL, TIPJAR_ADDRESS, TIP_JAR_ABI } from "@/lib/crypto";
import { resolveTipRecipient } from "@/lib/tips";

type Body = {
  orderCode?: string;
  txHash?: string;
  walletAddress?: string;
  amountMxn?: number;
  cryptoAmount?: string;
  message?: string;
};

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

  let body: Body;
  try {
    body = (await request.json()) as Body;
  } catch {
    return NextResponse.json({ error: "JSON inválido" }, { status: 400 });
  }

  const orderCode = String(body.orderCode ?? "").trim();
  const txHash = String(body.txHash ?? "");
  const walletAddress = String(body.walletAddress ?? "");
  const amountMxn = Math.round(Number(body.amountMxn));
  const cryptoAmount = String(body.cryptoAmount ?? "");
  const message = typeof body.message === "string" ? body.message.trim().slice(0, 280) : "";

  if (!orderCode) return NextResponse.json({ error: "Falta el código de orden" }, { status: 400 });
  if (!/^0x[0-9a-fA-F]{64}$/.test(txHash)) {
    return NextResponse.json({ error: "Hash de transacción inválido" }, { status: 400 });
  }
  if (!ethers.isAddress(walletAddress)) {
    return NextResponse.json({ error: "Dirección de wallet inválida" }, { status: 400 });
  }
  if (!Number.isInteger(amountMxn) || amountMxn <= 0) {
    return NextResponse.json({ error: "Monto de propina inválido" }, { status: 400 });
  }
  if (!TIPJAR_ADDRESS) {
    return NextResponse.json({ error: "Contrato de propinas no configurado" }, { status: 500 });
  }

  const recipient = await resolveTipRecipient(orderCode, user.id);
  if (!recipient) {
    return NextResponse.json({ error: "No se encontró la orden o no hay wallet de destino" }, { status: 404 });
  }

  const existing = await db().execute({
    sql: "SELECT id FROM provider_tips WHERE tx_hash = ? LIMIT 1",
    args: [txHash]
  });
  if (existing.rows[0]) {
    return NextResponse.json({ error: "Esta propina ya fue registrada" }, { status: 409 });
  }

  const provider = new ethers.JsonRpcProvider(RPC_URL, CHAIN_ID);
  const receipt = await getReceipt(provider, txHash);
  if (!receipt) return NextResponse.json({ error: "No se encontró la transacción en la red" }, { status: 400 });
  if (receipt.status !== 1) return NextResponse.json({ error: "La transacción falló en la red" }, { status: 400 });
  if (receipt.to?.toLowerCase() !== TIPJAR_ADDRESS.toLowerCase()) {
    return NextResponse.json({ error: "La transacción no corresponde al contrato de propinas" }, { status: 400 });
  }

  // La fuente de verdad del destinatario y el monto es el evento on-chain.
  const iface = new ethers.Interface(TIP_JAR_ABI);
  let paidProvider = "";
  let paidAmount = 0n;
  for (const log of receipt.logs) {
    try {
      const parsed = iface.parseLog({ topics: [...log.topics], data: log.data });
      if (parsed?.name === "TipSent") {
        paidProvider = String(parsed.args.provider);
        paidAmount = BigInt(parsed.args.amount);
        break;
      }
    } catch {
      // log ajeno al contrato, se ignora
    }
  }

  if (!paidProvider || paidAmount === 0n) {
    return NextResponse.json({ error: "La transacción no contiene una propina válida" }, { status: 400 });
  }
  if (paidProvider.toLowerCase() !== recipient.providerWallet.toLowerCase()) {
    return NextResponse.json({ error: "La propina no se envió a la wallet correcta" }, { status: 400 });
  }

  await db().execute({
    sql: `
      INSERT INTO provider_tips (
        id, order_id, excursion_id, tourist_id, provider_user_id, provider_wallet,
        from_wallet, amount_mxn, crypto_amount, crypto_currency, chain_id, tx_hash, message
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, 'ETH', ?, ?, ?)
    `,
    args: [
      crypto.randomUUID(),
      recipient.orderId,
      recipient.excursionId,
      user.id,
      recipient.providerUserId,
      recipient.providerWallet,
      walletAddress,
      amountMxn,
      cryptoAmount || ethers.formatEther(paidAmount),
      CHAIN_ID,
      txHash,
      message || null
    ]
  });

  return NextResponse.json({ ok: true, txHash, provider: recipient.providerWallet, providerName: recipient.providerName });
}
