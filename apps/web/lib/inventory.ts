import { db } from "@/lib/db";

// Estados de una orden que ocupan un cupo (todo excepto reembolsado).
export const OCCUPYING_STATUSES = ["PENDING_PAYMENT", "PAID", "PENDING_PARTICIPANT_REVIEW", "PARTIALLY_CONFIRMED", "CONFIRMED", "REFUND_REQUESTED"] as const;

const STATUS_LIST = OCCUPYING_STATUSES.map((status) => `'${status}'`).join(", ");

export type ExcursionSlot = {
  date: string;
  capacity: number;
  reserved: number;
  remaining: number;
};

// Fragmento SQL que solo permite insertar si la fecha tiene cupo suficiente.
// Debe usarse con args en este orden: excursionId, slotDate, excursionId, slotDate, numberOfPeople.
export const CAPACITY_GUARD_SQL = `
  (
    SELECT s.available_places FROM excursion_date_slots s
    WHERE s.excursion_id = ? AND s.slot_date = ?
  ) - COALESCE((
    SELECT SUM(o.number_of_people) FROM excursion_orders o
    WHERE o.excursion_id = ? AND o.slot_date = ? AND o.status IN (${STATUS_LIST})
  ), 0) >= ?
`;

export async function getExcursionSlots(excursionId: number, options: { futureOnly?: boolean } = {}): Promise<ExcursionSlot[]> {
  try {
    const result = await db().execute({
      sql: `
        SELECT
          s.slot_date AS date,
          s.available_places AS capacity,
          COALESCE((
            SELECT SUM(o.number_of_people) FROM excursion_orders o
            WHERE o.excursion_id = s.excursion_id AND o.slot_date = s.slot_date
              AND o.status IN (${STATUS_LIST})
          ), 0) AS reserved
        FROM excursion_date_slots s
        WHERE s.excursion_id = ?
          ${options.futureOnly ? "AND s.slot_date >= date('now')" : ""}
        ORDER BY s.slot_date
      `,
      args: [excursionId]
    });

    return result.rows.map((row) => {
      const capacity = Number(row.capacity);
      const reserved = Number(row.reserved);
      return { date: String(row.date), capacity, reserved, remaining: Math.max(0, capacity - reserved) };
    });
  } catch {
    // ponytail: DB sin migración 014 (sin excursion_date_slots) => sin inventario por fecha.
    return [];
  }
}

export async function excursionHasSlots(excursionId: number): Promise<boolean> {
  try {
    const result = await db().execute({
      sql: "SELECT 1 FROM excursion_date_slots WHERE excursion_id = ? LIMIT 1",
      args: [excursionId]
    });
    return result.rows.length > 0;
  } catch {
    return false;
  }
}

export function normalizeSlotDateInput(value: unknown): string | null {
  if (typeof value !== "string") return null;
  const trimmed = value.trim();
  if (!/^\d{4}-\d{2}-\d{2}$/.test(trimmed)) return null;
  return trimmed;
}

export function localTodayIso(): string {
  const date = new Date();
  const year = date.getFullYear();
  const month = String(date.getMonth() + 1).padStart(2, "0");
  const day = String(date.getDate()).padStart(2, "0");
  return `${year}-${month}-${day}`;
}

export function isSlotDateNotPast(slotDate: string): boolean {
  return slotDate >= localTodayIso();
}
