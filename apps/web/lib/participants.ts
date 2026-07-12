import { db } from "@/lib/db";
import { computeOrderTotals } from "@/lib/order-pricing";

export type ParticipantInput = {
  fullName: string;
  age: number;
  medicalConditions?: string;
  physicalCondition?: string;
};

export type BookerInput = {
  bookerName: string;
  isAccountHolder: boolean;
};

export function validateBooker(booker: BookerInput | null): string | null {
  if (!booker) return "Indica quién realiza la reservación.";
  const name = booker.bookerName.trim();
  if (!name) return "Indica el nombre de quien hace la reservación.";
  return null;
}

export type OrderParticipant = ParticipantInput & {
  id: string;
  participantIndex: number;
  reviewStatus: string;
  rejectionReason: string | null;
  reviewedAt: string | null;
};

export function validateParticipants(numberOfPeople: number, participants: ParticipantInput[]): string | null {
  if (numberOfPeople <= 1) return null;
  if (!Array.isArray(participants) || participants.length !== numberOfPeople) {
    return `Indica los datos de las ${numberOfPeople} personas.`;
  }

  for (let index = 0; index < participants.length; index += 1) {
    const person = participants[index];
    const fullName = String(person?.fullName ?? "").trim();
    const age = Number(person?.age);
    if (!fullName) return `Falta el nombre de la persona ${index + 1}.`;
    if (!Number.isInteger(age) || age < 1 || age > 120) return `Edad inválida para ${fullName || `persona ${index + 1}`}.`;
  }

  return null;
}

export async function saveOrderBooker(orderId: string, booker: BookerInput): Promise<void> {
  await db().execute({
    sql: `
      UPDATE excursion_orders
      SET booker_name = ?, booker_is_account_holder = ?, updated_at = CURRENT_TIMESTAMP
      WHERE id = ?
    `,
    args: [booker.bookerName.trim(), booker.isAccountHolder ? 1 : 0, orderId]
  });
}

export async function saveOrderParticipants(orderId: string, participants: ParticipantInput[]): Promise<void> {
  for (let index = 0; index < participants.length; index += 1) {
    const person = participants[index]!;
    await db().execute({
      sql: `
        INSERT INTO order_participants (
          id, order_id, participant_index, full_name, age, medical_conditions, physical_condition, review_status
        ) VALUES (?, ?, ?, ?, ?, ?, ?, 'PENDING')
      `,
      args: [
        crypto.randomUUID(),
        orderId,
        index + 1,
        person.fullName.trim(),
        person.age,
        person.medicalConditions?.trim() || null,
        person.physicalCondition?.trim() || null
      ]
    });
  }
}

export async function getOrderParticipants(orderId: string): Promise<OrderParticipant[]> {
  const result = await db().execute({
    sql: `
      SELECT id, participant_index, full_name, age, medical_conditions, physical_condition, review_status, rejection_reason, reviewed_at
      FROM order_participants
      WHERE order_id = ?
      ORDER BY participant_index ASC
    `,
    args: [orderId]
  });

  return result.rows.map((row) => ({
    id: String(row.id),
    participantIndex: Number(row.participant_index),
    fullName: String(row.full_name),
    age: Number(row.age),
    medicalConditions: row.medical_conditions == null ? undefined : String(row.medical_conditions),
    physicalCondition: row.physical_condition == null ? undefined : String(row.physical_condition),
    reviewStatus: String(row.review_status),
    rejectionReason: row.rejection_reason == null ? null : String(row.rejection_reason),
    reviewedAt: row.reviewed_at == null ? null : String(row.reviewed_at)
  }));
}

export async function orderNeedsParticipantReview(orderId: string): Promise<boolean> {
  const result = await db().execute({
    sql: "SELECT COUNT(*) AS total FROM order_participants WHERE order_id = ?",
    args: [orderId]
  });
  return Number(result.rows[0]?.total ?? 0) > 0;
}

export function paidStatusForOrder(hasParticipants: boolean): string {
  return hasParticipants ? "PENDING_PARTICIPANT_REVIEW" : "PAID";
}

export function computeRejectedRefund(unitPrice: number, rejectedCount: number): number {
  if (rejectedCount <= 0) return 0;
  return computeOrderTotals(unitPrice, rejectedCount).total;
}
