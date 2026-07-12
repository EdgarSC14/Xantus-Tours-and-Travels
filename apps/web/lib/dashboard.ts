import { db } from "@/lib/db";
import { formatMoney } from "@/lib/format";
import { PLATFORM_TIP_WALLET } from "@/lib/crypto";

export async function getProviderStats(userId: string): Promise<Array<[string, string]>> {
  const [orders, revenue, active, pendingSchedule] = await Promise.all([
    db().execute({
      sql: `
        SELECT COUNT(*) AS total
        FROM excursion_orders o
        JOIN excursions e ON e.id = o.excursion_id
        WHERE e.provider_user_id = ? AND date(o.created_at) = date('now')
      `,
      args: [userId]
    }),
    db().execute({
      sql: `
        SELECT COALESCE(SUM(o.total), 0) AS total
        FROM excursion_orders o
        JOIN excursions e ON e.id = o.excursion_id
        WHERE e.provider_user_id = ?
          AND o.status IN ('PENDING_PAYMENT', 'CONFIRMED', 'PAID', 'PARTIALLY_CONFIRMED')
      `,
      args: [userId]
    }),
    db().execute({
      sql: `
        SELECT COUNT(*) AS total
        FROM excursions
        WHERE provider_user_id = ? AND status = 'Activo'
      `,
      args: [userId]
    }),
    db().execute({
      sql: `
        SELECT COUNT(*) AS total
        FROM excursion_orders o
        JOIN excursions e ON e.id = o.excursion_id
        WHERE e.provider_user_id = ? AND o.status IN ('PAID', 'PARTIALLY_CONFIRMED', 'RESCHEDULE_APPROVED')
      `,
      args: [userId]
    })
  ]);

  return [
    ["Reservaciones hoy", String(orders.rows[0]?.total ?? 0)],
    ["Ingresos registrados", formatMoney(Number(revenue.rows[0]?.total ?? 0))],
    ["Actividades activas", String(active.rows[0]?.total ?? 0)],
    ["Por confirmar", String(pendingSchedule.rows[0]?.total ?? 0)]
  ];
}

export type CryptoOrder = {
  id: string;
  orderCode: string;
  excursionName: string;
  numberOfPeople: number;
  totalMxn: number;
  cryptoAmount: string | null;
  walletAddress: string | null;
  txHash: string | null;
  refundTxHash: string | null;
  status: string;
  chainId: number | null;
  slotDate: string | null;
  createdAt: string;
  providerWallet: string | null;
  providerName: string;
  tippedMxn: number;
};

function providerNameFrom(row: Record<string, unknown>): string {
  if (row.provider_name) {
    return `${String(row.provider_name)} ${row.provider_last_name ? String(row.provider_last_name) : ""}`.trim();
  }
  return "Equipo Xantus";
}

function providerWalletFrom(row: Record<string, unknown>): string | null {
  const wallet = row.provider_wallet == null ? "" : String(row.provider_wallet).trim();
  return wallet || PLATFORM_TIP_WALLET || null;
}

export async function getCardOrders(userId: string): Promise<CryptoOrder[]> {
  const result = await db().execute({
    sql: `
      SELECT
        o.id, o.order_code, e.name AS excursion_name, o.number_of_people, o.total,
        o.status, o.created_at, o.stripe_session_id, o.slot_date,
        p.name AS provider_name, p.last_name AS provider_last_name, p.wallet_address AS provider_wallet,
        (SELECT COALESCE(SUM(t.amount_mxn), 0) FROM provider_tips t WHERE t.order_id = o.id) AS tipped_mxn
      FROM excursion_orders o
      JOIN excursions e ON e.id = o.excursion_id
      LEFT JOIN users p ON p.id = e.provider_user_id
      WHERE o.tourist_id = ? AND o.payment_method = 'CARD'
      ORDER BY o.created_at DESC
    `,
    args: [userId]
  });

  return result.rows.map((row) => ({
    id: String(row.id),
    orderCode: String(row.order_code),
    excursionName: String(row.excursion_name),
    numberOfPeople: Number(row.number_of_people),
    totalMxn: Number(row.total),
    cryptoAmount: null,
    walletAddress: null,
    txHash: row.stripe_session_id == null ? null : String(row.stripe_session_id),
    refundTxHash: null,
    status: String(row.status),
    chainId: null,
    slotDate: row.slot_date == null ? null : String(row.slot_date),
    createdAt: String(row.created_at),
    providerWallet: providerWalletFrom(row),
    providerName: providerNameFrom(row),
    tippedMxn: Number(row.tipped_mxn ?? 0)
  }));
}

export async function getCryptoOrders(userId: string): Promise<CryptoOrder[]> {
  const result = await db().execute({
    sql: `
      SELECT
        o.id, o.order_code, e.name AS excursion_name, o.number_of_people, o.total,
        o.crypto_amount, o.wallet_address, o.payment_tx_hash, o.refund_tx_hash,
        o.status, o.chain_id, o.created_at, o.slot_date,
        p.name AS provider_name, p.last_name AS provider_last_name, p.wallet_address AS provider_wallet,
        (SELECT COALESCE(SUM(t.amount_mxn), 0) FROM provider_tips t WHERE t.order_id = o.id) AS tipped_mxn
      FROM excursion_orders o
      JOIN excursions e ON e.id = o.excursion_id
      LEFT JOIN users p ON p.id = e.provider_user_id
      WHERE o.tourist_id = ? AND o.payment_method = 'CRYPTO'
      ORDER BY o.created_at DESC
    `,
    args: [userId]
  });

  return result.rows.map((row) => ({
    id: String(row.id),
    orderCode: String(row.order_code),
    excursionName: String(row.excursion_name),
    numberOfPeople: Number(row.number_of_people),
    totalMxn: Number(row.total),
    cryptoAmount: row.crypto_amount == null ? null : String(row.crypto_amount),
    walletAddress: row.wallet_address == null ? null : String(row.wallet_address),
    txHash: row.payment_tx_hash == null ? null : String(row.payment_tx_hash),
    refundTxHash: row.refund_tx_hash == null ? null : String(row.refund_tx_hash),
    status: String(row.status),
    chainId: row.chain_id == null ? null : Number(row.chain_id),
    slotDate: row.slot_date == null ? null : String(row.slot_date),
    createdAt: String(row.created_at),
    providerWallet: providerWalletFrom(row),
    providerName: providerNameFrom(row),
    tippedMxn: Number(row.tipped_mxn ?? 0)
  }));
}

export type RefundRequest = CryptoOrder & {
  touristName: string;
  touristEmail: string;
};

export async function getRefundRequests(): Promise<RefundRequest[]> {
  const result = await db().execute({
    sql: `
      SELECT
        o.id, o.order_code, e.name AS excursion_name, o.number_of_people, o.total,
        o.crypto_amount, o.wallet_address, o.payment_tx_hash, o.refund_tx_hash,
        o.status, o.chain_id, o.created_at,
        u.name || ' ' || u.last_name AS tourist_name, u.email AS tourist_email
      FROM excursion_orders o
      JOIN excursions e ON e.id = o.excursion_id
      JOIN users u ON u.id = o.tourist_id
      WHERE o.payment_method = 'CRYPTO' AND o.status IN ('REFUND_REQUESTED', 'REFUNDED')
      ORDER BY CASE o.status WHEN 'REFUND_REQUESTED' THEN 0 ELSE 1 END, o.created_at DESC
    `
  });

  return result.rows.map((row) => ({
    id: String(row.id),
    orderCode: String(row.order_code),
    excursionName: String(row.excursion_name),
    numberOfPeople: Number(row.number_of_people),
    totalMxn: Number(row.total),
    cryptoAmount: row.crypto_amount == null ? null : String(row.crypto_amount),
    walletAddress: row.wallet_address == null ? null : String(row.wallet_address),
    txHash: row.payment_tx_hash == null ? null : String(row.payment_tx_hash),
    refundTxHash: row.refund_tx_hash == null ? null : String(row.refund_tx_hash),
    status: String(row.status),
    chainId: row.chain_id == null ? null : Number(row.chain_id),
    slotDate: null,
    createdAt: String(row.created_at),
    providerWallet: null,
    providerName: "Equipo Xantus",
    tippedMxn: 0,
    touristName: String(row.tourist_name),
    touristEmail: String(row.tourist_email)
  }));
}

export async function getTouristItems(userId: string): Promise<Array<[string, string]>> {
  const [nextOrder, pendingPayment, notifications] = await Promise.all([
    db().execute({
      sql: `
        SELECT e.name
        FROM excursion_orders o
        JOIN excursions e ON e.id = o.excursion_id
        WHERE o.tourist_id = ? AND o.status IN ('PENDING_PAYMENT', 'CONFIRMED')
        ORDER BY o.created_at DESC
        LIMIT 1
      `,
      args: [userId]
    }),
    db().execute({
      sql: "SELECT COUNT(*) AS total FROM excursion_orders WHERE tourist_id = ? AND status = 'PENDING_PAYMENT'",
      args: [userId]
    }),
    db().execute({
      sql: "SELECT COUNT(*) AS total FROM notifications WHERE user_id = ? AND read_at IS NULL",
      args: [userId]
    })
  ]);

  const bookingName = nextOrder.rows[0]?.name;
  const pending = Number(pendingPayment.rows[0]?.total ?? 0);
  const notificationCount = Number(notifications.rows[0]?.total ?? 0);

  return [
    ["Próxima reservación", typeof bookingName === "string" ? bookingName : "Sin reservaciones"],
    ["Pago pendiente", pending ? `${pending} pago pendiente` : "Sin pagos pendientes"],
    ["Compras", pending ? `${pending} compra pendiente` : "Sin compras pendientes"],
    ["Notificaciones", `${notificationCount} avisos nuevos`]
  ];
}
