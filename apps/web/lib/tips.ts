import { db } from "@/lib/db";
import { PLATFORM_TIP_WALLET } from "@/lib/crypto";

export type TipRecipient = {
  orderId: string;
  excursionId: number;
  excursionName: string;
  providerUserId: string | null;
  providerWallet: string;
  providerName: string;
  isPlatformFallback: boolean;
};

/**
 * Resuelve, del lado del servidor, a quién debe llegar la propina de una orden:
 * la wallet del proveedor dueño de la excursión o, si no tiene, la wallet de la plataforma.
 */
export async function resolveTipRecipient(orderCode: string, touristId: string): Promise<TipRecipient | null> {
  const result = await db().execute({
    sql: `
      SELECT
        o.id AS order_id,
        e.id AS excursion_id,
        e.name AS excursion_name,
        p.id AS provider_user_id,
        p.wallet_address AS provider_wallet,
        p.name AS provider_name,
        p.last_name AS provider_last_name
      FROM excursion_orders o
      JOIN excursions e ON e.id = o.excursion_id
      LEFT JOIN users p ON p.id = e.provider_user_id
      WHERE o.order_code = ? AND o.tourist_id = ?
      LIMIT 1
    `,
    args: [orderCode, touristId]
  });

  const row = result.rows[0];
  if (!row) return null;

  const providerWallet = row.provider_wallet == null ? "" : String(row.provider_wallet).trim();
  const wallet = providerWallet || PLATFORM_TIP_WALLET;
  if (!wallet) return null;

  const providerName = row.provider_name
    ? `${String(row.provider_name)} ${row.provider_last_name ? String(row.provider_last_name) : ""}`.trim()
    : "Equipo Xantus";

  return {
    orderId: String(row.order_id),
    excursionId: Number(row.excursion_id),
    excursionName: String(row.excursion_name),
    providerUserId: row.provider_user_id == null ? null : String(row.provider_user_id),
    providerWallet: wallet,
    providerName,
    isPlatformFallback: !providerWallet
  };
}
