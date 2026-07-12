import { NextRequest, NextResponse } from "next/server";
import { ethers } from "ethers";
import { db } from "@/lib/db";
import { CAPACITY_GUARD_SQL, excursionHasSlots, isSlotDateNotPast, normalizeSlotDateInput } from "@/lib/inventory";
import { getSessionUser } from "@/lib/session";
import { CHAIN_ID, CONTRACT_ADDRESS, RPC_URL } from "@/lib/crypto";
import { notifyProviderNewReservation } from "@/lib/provider-orders";
import { paidStatusForOrder, saveOrderBooker, saveOrderParticipants, validateBooker, validateParticipants, type BookerInput, type ParticipantInput } from "@/lib/participants";

type Body = {
  excursionId?: number;
  numberOfPeople?: number;
  walletAddress?: string;
  txHash?: string;
  cryptoAmount?: string;
  orderCode?: string;
  slotDate?: string;
  participants?: ParticipantInput[];
  booker?: BookerInput;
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

  const excursionId = Number(body.excursionId);
  const numberOfPeople = Number(body.numberOfPeople);
  const txHash = String(body.txHash ?? "");
  const walletAddress = String(body.walletAddress ?? "");
  const cryptoAmount = String(body.cryptoAmount ?? "");
  const orderCode = String(body.orderCode ?? "").trim() || `XEX-${Date.now().toString(36).toUpperCase()}`;

  if (!Number.isInteger(excursionId) || !Number.isInteger(numberOfPeople) || numberOfPeople < 1) {
    return NextResponse.json({ error: "Datos de reserva inválidos" }, { status: 400 });
  }

  const participants = Array.isArray(body.participants) ? body.participants : [];
  const participantError = validateParticipants(numberOfPeople, participants);
  if (participantError) return NextResponse.json({ error: participantError }, { status: 400 });
  const booker = numberOfPeople > 1 && body.booker ? body.booker : null;
  const bookerError = numberOfPeople > 1 ? validateBooker(booker) : null;
  if (bookerError) return NextResponse.json({ error: bookerError }, { status: 400 });
  if (!/^0x[0-9a-fA-F]{64}$/.test(txHash)) {
    return NextResponse.json({ error: "Hash de transacción inválido" }, { status: 400 });
  }
  if (!ethers.isAddress(walletAddress)) {
    return NextResponse.json({ error: "Dirección de wallet inválida" }, { status: 400 });
  }
  if (!CONTRACT_ADDRESS) {
    return NextResponse.json({ error: "Contrato no configurado" }, { status: 500 });
  }

  const excursion = await db().execute({
    sql: "SELECT adult_price, min_people, max_people FROM excursions WHERE id = ? AND status = 'Activo' LIMIT 1",
    args: [excursionId]
  });
  const row = excursion.rows[0];
  if (!row || numberOfPeople < Number(row.min_people ?? 1) || numberOfPeople > Number(row.max_people ?? 12)) {
    return NextResponse.json({ error: "Excursión no disponible" }, { status: 400 });
  }

  const slotDate = normalizeSlotDateInput(body.slotDate);
  if (!slotDate || !isSlotDateNotPast(slotDate)) {
    return NextResponse.json({ error: "Selecciona la fecha de tu excursión" }, { status: 400 });
  }
  const hasSlots = await excursionHasSlots(excursionId);

  const provider = new ethers.JsonRpcProvider(RPC_URL, CHAIN_ID);
  const receipt = await getReceipt(provider, txHash);
  if (!receipt) {
    return NextResponse.json({ error: "No se encontró la transacción en la red" }, { status: 400 });
  }
  if (receipt.status !== 1) {
    return NextResponse.json({ error: "La transacción falló en la red" }, { status: 400 });
  }
  if (receipt.to?.toLowerCase() !== CONTRACT_ADDRESS.toLowerCase()) {
    return NextResponse.json({ error: "La transacción no corresponde al contrato de pagos" }, { status: 400 });
  }

  const existing = await db().execute({
    sql: "SELECT id FROM excursion_orders WHERE payment_tx_hash = ? LIMIT 1",
    args: [txHash]
  });
  if (existing.rows[0]) {
    return NextResponse.json({ error: "Esta transacción ya fue registrada" }, { status: 409 });
  }

  const subtotal = Number(row.adult_price) * numberOfPeople;
  const platformFee = Math.round(subtotal * 0.12);
  const total = subtotal + platformFee;
  const id = crypto.randomUUID();
  const orderStatus = paidStatusForOrder(numberOfPeople > 1);

  const inserted = hasSlots
    ? await db().execute({
        sql: `
          INSERT INTO excursion_orders (
            id, order_code, tourist_id, excursion_id, number_of_people, unit_price,
            subtotal, platform_fee, total, currency, payment_method, status,
            payment_tx_hash, wallet_address, crypto_amount, crypto_currency, chain_id, slot_date
          )
          SELECT ?, ?, ?, ?, ?, ?, ?, ?, ?, 'MXN', 'CRYPTO', ?, ?, ?, ?, 'ETH', ?, ?
          WHERE ${CAPACITY_GUARD_SQL}
        `,
        args: [
          id, orderCode, user.id, excursionId, numberOfPeople, Number(row.adult_price), subtotal, platformFee, total,
          orderStatus, txHash, walletAddress, cryptoAmount, CHAIN_ID, slotDate,
          excursionId, slotDate, excursionId, slotDate, numberOfPeople
        ]
      })
    : await db().execute({
        sql: `
          INSERT INTO excursion_orders (
            id, order_code, tourist_id, excursion_id, number_of_people, unit_price,
            subtotal, platform_fee, total, currency, payment_method, status,
            payment_tx_hash, wallet_address, crypto_amount, crypto_currency, chain_id, slot_date
          ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, 'MXN', 'CRYPTO', ?, ?, ?, ?, 'ETH', ?, ?)
        `,
        args: [id, orderCode, user.id, excursionId, numberOfPeople, Number(row.adult_price), subtotal, platformFee, total, orderStatus, txHash, walletAddress, cryptoAmount, CHAIN_ID, slotDate]
      });

  if (inserted.rowsAffected !== 1) {
    return NextResponse.json({ error: "Ya no hay cupo disponible para esa fecha. Contacta a soporte con tu comprobante." }, { status: 409 });
  }

  if (numberOfPeople > 1) {
    if (booker) await saveOrderBooker(id, booker);
    await saveOrderParticipants(id, participants);
  }

  if (orderStatus === "PAID") {
    await notifyProviderNewReservation(id);
  }

  return NextResponse.json({ ok: true, orderCode, txHash, total, status: orderStatus });
}
