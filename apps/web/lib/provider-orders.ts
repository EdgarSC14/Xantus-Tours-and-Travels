import { db } from "@/lib/db";
import { sendProviderNewReservationEmail, sendProviderRescheduleRequestEmail, sendReservationConfirmationEmail, sendRescheduleConfirmationEmail } from "@/lib/email";
import { OCCUPYING_STATUSES, excursionHasSlots } from "@/lib/inventory";
import { appBaseUrl } from "@/lib/stripe";

export type ProviderReservation = {
  id: string;
  orderCode: string;
  excursionId: number;
  excursionName: string;
  meetingPoint: string | null;
  touristName: string;
  touristEmail: string;
  numberOfPeople: number;
  totalMxn: number;
  slotDate: string | null;
  status: string;
  paymentMethod: string;
  createdAt: string;
  requestType: "schedule" | "reschedule";
  rescheduleRequestedDate: string | null;
  rescheduleRequestReason: string | null;
};

export type SlotDayBooking = {
  orderCode: string;
  touristName: string;
  numberOfPeople: number;
  status: string;
  isCurrent: boolean;
};

export type ReservationScheduleContext = {
  suggestedDate: string | null;
  capacity: number | null;
  reservedOthers: number;
  remainingForOrder: number | null;
  fitsCurrentOrder: boolean;
  dayBookings: SlotDayBooking[];
};

const OCCUPYING_LIST = OCCUPYING_STATUSES.map((status) => `'${status}'`).join(", ");

const PENDING_PROVIDER_STATUSES = ["PAID", "PARTIALLY_CONFIRMED", "RESCHEDULE_APPROVED"] as const;

export async function getProviderPendingReservations(providerUserId: string): Promise<ProviderReservation[]> {
  const result = await db().execute({
    sql: `
      SELECT
        o.id, o.order_code, o.excursion_id, o.number_of_people, o.total, o.slot_date, o.status, o.payment_method, o.created_at,
        o.reschedule_requested_date, o.reschedule_request_reason,
        e.name AS excursion_name, e.meeting_point,
        tu.name || ' ' || tu.last_name AS tourist_name,
        tu.email AS tourist_email
      FROM excursion_orders o
      JOIN excursions e ON e.id = o.excursion_id
      JOIN users tu ON tu.id = o.tourist_id
      WHERE e.provider_user_id = ?
        AND o.status IN ('PAID', 'PARTIALLY_CONFIRMED', 'RESCHEDULE_APPROVED')
      ORDER BY CASE o.status WHEN 'RESCHEDULE_APPROVED' THEN 0 ELSE 1 END, o.updated_at ASC
    `,
    args: [providerUserId]
  });

  return result.rows.map((row) => {
    const status = String(row.status);
    return {
      id: String(row.id),
      orderCode: String(row.order_code),
      excursionId: Number(row.excursion_id),
      excursionName: String(row.excursion_name),
      meetingPoint: row.meeting_point == null ? null : String(row.meeting_point),
      touristName: String(row.tourist_name),
      touristEmail: String(row.tourist_email),
      numberOfPeople: Number(row.number_of_people),
      totalMxn: Number(row.total),
      slotDate: row.slot_date == null ? null : String(row.slot_date),
      status,
      paymentMethod: String(row.payment_method),
      createdAt: String(row.created_at),
      requestType: status === "RESCHEDULE_APPROVED" ? "reschedule" as const : "schedule" as const,
      rescheduleRequestedDate: row.reschedule_requested_date == null ? null : String(row.reschedule_requested_date),
      rescheduleRequestReason: row.reschedule_request_reason == null ? null : String(row.reschedule_request_reason)
    };
  });
}

export async function getExcursionScheduleDates(excursionId: number): Promise<string[]> {
  const result = await db().execute({
    sql: `
      SELECT slot_date
      FROM excursion_date_slots
      WHERE excursion_id = ? AND slot_date >= date('now')
      ORDER BY slot_date ASC
    `,
    args: [excursionId]
  });
  return result.rows.map((row) => String(row.slot_date));
}

export async function getReservationScheduleContext(
  reservation: ProviderReservation,
  previewDate?: string | null
): Promise<ReservationScheduleContext> {
  const suggestedDate =
    previewDate ??
    (reservation.requestType === "reschedule"
      ? reservation.rescheduleRequestedDate
      : reservation.slotDate ?? null);
  if (!suggestedDate) {
    const dates = await getExcursionScheduleDates(reservation.excursionId);
    return {
      suggestedDate: dates[0] ?? null,
      capacity: null,
      reservedOthers: 0,
      remainingForOrder: null,
      fitsCurrentOrder: Boolean(dates[0]),
      dayBookings: []
    };
  }

  const hasSlots = await excursionHasSlots(reservation.excursionId);
  const dayBookingsResult = await db().execute({
    sql: `
      SELECT o.order_code, o.number_of_people, o.status,
        tu.name || ' ' || tu.last_name AS tourist_name
      FROM excursion_orders o
      JOIN users tu ON tu.id = o.tourist_id
      WHERE o.excursion_id = ? AND o.slot_date = ? AND o.status IN (${OCCUPYING_LIST})
      ORDER BY o.created_at ASC
    `,
    args: [reservation.excursionId, suggestedDate]
  });

  const dayBookings: SlotDayBooking[] = dayBookingsResult.rows.map((row) => ({
    orderCode: String(row.order_code),
    touristName: String(row.tourist_name),
    numberOfPeople: Number(row.number_of_people),
    status: String(row.status),
    isCurrent: String(row.order_code) === reservation.orderCode
  }));

  if (!hasSlots) {
    const others = dayBookings.filter((booking) => !booking.isCurrent);
    return {
      suggestedDate,
      capacity: null,
      reservedOthers: others.reduce((sum, booking) => sum + booking.numberOfPeople, 0),
      remainingForOrder: null,
      fitsCurrentOrder: true,
      dayBookings
    };
  }

  const capacityResult = await db().execute({
    sql: `
      SELECT
        s.available_places AS capacity,
        COALESCE((
          SELECT SUM(o.number_of_people)
          FROM excursion_orders o
          WHERE o.excursion_id = ? AND o.slot_date = ? AND o.status IN (${OCCUPYING_LIST}) AND o.id != ?
        ), 0) AS reserved_others
      FROM excursion_date_slots s
      WHERE s.excursion_id = ? AND s.slot_date = ?
      LIMIT 1
    `,
    args: [reservation.excursionId, suggestedDate, reservation.id, reservation.excursionId, suggestedDate]
  });

  const capacity = capacityResult.rows[0] ? Number(capacityResult.rows[0].capacity) : null;
  const reservedOthers = Number(capacityResult.rows[0]?.reserved_others ?? 0);
  const remainingForOrder = capacity == null ? null : Math.max(0, capacity - reservedOthers);
  const fitsCurrentOrder = remainingForOrder == null ? true : remainingForOrder >= reservation.numberOfPeople;

  return {
    suggestedDate,
    capacity,
    reservedOthers,
    remainingForOrder,
    fitsCurrentOrder,
    dayBookings
  };
}

export async function getReservationScheduleContexts(
  reservations: ProviderReservation[]
): Promise<Record<string, ReservationScheduleContext>> {
  const entries = await Promise.all(
    reservations.map(async (reservation) => [reservation.orderCode, await getReservationScheduleContext(reservation)] as const)
  );
  return Object.fromEntries(entries);
}

async function insertNotification(userId: string, type: string, title: string, message: string, metadata: Record<string, unknown>) {
  await db().execute({
    sql: `
      INSERT INTO notifications (id, user_id, type, title, message, metadata)
      VALUES (?, ?, ?, ?, ?, ?)
    `,
    args: [crypto.randomUUID(), userId, type, title, message, JSON.stringify(metadata)]
  });
}

export async function notifyProviderNewReservation(orderId: string): Promise<void> {
  const result = await db().execute({
    sql: `
      SELECT
        o.id, o.order_code, o.number_of_people, o.slot_date, o.status,
        e.name AS excursion_name, e.provider_user_id,
        tu.name || ' ' || tu.last_name AS tourist_name,
        pu.name || ' ' || pu.last_name AS provider_name, pu.email AS provider_email,
        pp.contact_email
      FROM excursion_orders o
      JOIN excursions e ON e.id = o.excursion_id
      JOIN users tu ON tu.id = o.tourist_id
      LEFT JOIN users pu ON pu.id = e.provider_user_id
      LEFT JOIN provider_profiles pp ON pp.user_id = e.provider_user_id
      WHERE o.id = ?
      LIMIT 1
    `,
    args: [orderId]
  });

  const row = result.rows[0];
  if (!row?.provider_user_id) return;
  if (!PENDING_PROVIDER_STATUSES.includes(String(row.status) as (typeof PENDING_PROVIDER_STATUSES)[number])) return;

  const providerUserId = String(row.provider_user_id);
  const orderCode = String(row.order_code);
  const excursionName = String(row.excursion_name);

  await insertNotification(
    providerUserId,
    "PROVIDER_NEW_RESERVATION",
    "Nueva reservación pagada",
    `${String(row.tourist_name)} reservó ${excursionName} (${orderCode}). Agenda la cita en tu panel.`,
    { orderId, orderCode, panelUrl: `${appBaseUrl()}/proveedor` }
  );

  const providerEmail = String(row.contact_email ?? row.provider_email ?? "").trim();
  if (providerEmail) {
    try {
      await sendProviderNewReservationEmail({
        providerEmail,
        providerName: String(row.provider_name ?? "Proveedor"),
        excursionName,
        orderCode,
        touristName: String(row.tourist_name),
        numberOfPeople: Number(row.number_of_people),
        requestedDate: row.slot_date == null ? null : String(row.slot_date)
      });
    } catch (error) {
      console.error("[notifyProviderNewReservation:email]", error);
    }
  }
}

export async function scheduleProviderReservation(input: {
  providerUserId: string;
  orderCode: string;
  slotDate: string;
}): Promise<{ ok: true; orderCode: string; slotDate: string }> {
  const orderCode = input.orderCode.trim();
  const slotDate = input.slotDate.trim();
  if (!/^\d{4}-\d{2}-\d{2}$/.test(slotDate)) {
    throw new Error("Fecha inválida");
  }

  const order = await db().execute({
    sql: `
      SELECT
        o.id, o.order_code, o.number_of_people, o.status,
        e.id AS excursion_id, e.name AS excursion_name, e.meeting_point, e.provider_user_id,
        tu.name || ' ' || tu.last_name AS tourist_name, tu.email AS tourist_email, tu.id AS tourist_id,
        pu.name || ' ' || pu.last_name AS provider_name
      FROM excursion_orders o
      JOIN excursions e ON e.id = o.excursion_id
      JOIN users tu ON tu.id = o.tourist_id
      LEFT JOIN users pu ON pu.id = e.provider_user_id
      WHERE o.order_code = ?
      LIMIT 1
    `,
    args: [orderCode]
  });

  const row = order.rows[0];
  if (!row) throw new Error("Reservación no encontrada");
  if (String(row.provider_user_id) !== input.providerUserId) throw new Error("No tienes permiso para esta reservación");
  if (!PENDING_PROVIDER_STATUSES.includes(String(row.status) as (typeof PENDING_PROVIDER_STATUSES)[number])) {
    throw new Error("Esta reservación ya fue confirmada o no está pendiente");
  }

  const excursionId = Number(row.excursion_id);
  const numberOfPeople = Number(row.number_of_people);
  const orderId = String(row.id);

  const slotExists = await db().execute({
    sql: "SELECT 1 FROM excursion_date_slots WHERE excursion_id = ? AND slot_date = ? LIMIT 1",
    args: [excursionId, slotDate]
  });
  const hasSlots = await excursionHasSlots(excursionId);
  if (hasSlots && slotExists.rows.length === 0) {
    throw new Error("La fecha seleccionada no está disponible para esta excursión");
  }

  if (hasSlots) {
    const statusList = OCCUPYING_STATUSES.map((status) => `'${status}'`).join(", ");
    const capacity = await db().execute({
      sql: `
        SELECT
          s.available_places - COALESCE((
            SELECT SUM(o.number_of_people)
            FROM excursion_orders o
            WHERE o.excursion_id = ? AND o.slot_date = ? AND o.status IN (${statusList}) AND o.id != ?
          ), 0) AS remaining
        FROM excursion_date_slots s
        WHERE s.excursion_id = ? AND s.slot_date = ?
        LIMIT 1
      `,
      args: [excursionId, slotDate, orderId, excursionId, slotDate]
    });
    const remaining = Number(capacity.rows[0]?.remaining ?? 0);
    if (remaining < numberOfPeople) {
      throw new Error("Ya no hay cupo disponible para esa fecha");
    }
  }

  await db().execute({
    sql: `
      UPDATE excursion_orders
      SET
        slot_date = ?,
        status = 'CONFIRMED',
        reschedule_requested_date = NULL,
        reschedule_request_reason = NULL,
        updated_at = CURRENT_TIMESTAMP
      WHERE id = ? AND status IN ('PAID', 'PARTIALLY_CONFIRMED', 'RESCHEDULE_APPROVED')
    `,
    args: [slotDate, orderId]
  });

  const isReschedule = String(row.status) === "RESCHEDULE_APPROVED";
  const previousSlotDate = row.slot_date == null ? null : String(row.slot_date);
  const touristEmail = String(row.tourist_email);
  const touristName = String(row.tourist_name);
  const excursionName = String(row.excursion_name);

  await insertNotification(
    String(row.tourist_id),
    isReschedule ? "RESERVATION_RESCHEDULED" : "RESERVATION_CONFIRMED",
    isReschedule ? "Reagendado confirmado" : "Cita confirmada",
    isReschedule
      ? `Tu reservación ${orderCode} para ${excursionName} fue reagendada al ${slotDate}.`
      : `Tu reservación ${orderCode} para ${excursionName} quedó confirmada el ${slotDate}.`,
    { orderId, orderCode, slotDate }
  );

  try {
    if (isReschedule) {
      await sendRescheduleConfirmationEmail({
        touristEmail,
        touristName,
        excursionName,
        orderCode,
        previousDate: previousSlotDate,
        newDate: slotDate,
        numberOfPeople,
        providerName: String(row.provider_name ?? "Proveedor Xantus"),
        meetingPoint: row.meeting_point == null ? null : String(row.meeting_point)
      });
    } else {
      await sendReservationConfirmationEmail({
        touristEmail,
        touristName,
        excursionName,
        orderCode,
        slotDate,
        numberOfPeople,
        providerName: String(row.provider_name ?? "Proveedor Xantus"),
        meetingPoint: row.meeting_point == null ? null : String(row.meeting_point)
      });
    }
  } catch (error) {
    console.error("[scheduleProviderReservation:email]", error);
    throw new Error("La cita se guardó pero no se pudo enviar el correo de confirmación");
  }

  return { ok: true, orderCode, slotDate };
}

export async function notifyProviderApprovedReschedule(orderId: string): Promise<void> {
  const result = await db().execute({
    sql: `
      SELECT
        o.order_code, o.number_of_people, o.slot_date, o.reschedule_requested_date, o.reschedule_request_reason,
        e.name AS excursion_name, e.provider_user_id,
        tu.name || ' ' || tu.last_name AS tourist_name,
        pu.name || ' ' || pu.last_name AS provider_name, pu.email AS provider_email,
        pp.contact_email
      FROM excursion_orders o
      JOIN excursions e ON e.id = o.excursion_id
      JOIN users tu ON tu.id = o.tourist_id
      LEFT JOIN users pu ON pu.id = e.provider_user_id
      LEFT JOIN provider_profiles pp ON pp.user_id = e.provider_user_id
      WHERE o.id = ? AND o.status = 'RESCHEDULE_APPROVED'
      LIMIT 1
    `,
    args: [orderId]
  });

  const row = result.rows[0];
  if (!row?.provider_user_id) return;

  const providerUserId = String(row.provider_user_id);
  const orderCode = String(row.order_code);
  const excursionName = String(row.excursion_name);
  const newDate = String(row.reschedule_requested_date ?? "");
  const oldDate = row.slot_date == null ? "Sin fecha" : String(row.slot_date);

  await insertNotification(
    providerUserId,
    "PROVIDER_RESCHEDULE_APPROVED",
    "Reagendado aprobado",
    `Xantus aprobó el reagendado de ${String(row.tourist_name)} para ${excursionName} (${orderCode}). Confirma la nueva fecha en tu panel.`,
    { orderId, orderCode, panelUrl: `${appBaseUrl()}/proveedor` }
  );

  const providerEmail = String(row.contact_email ?? row.provider_email ?? "").trim();
  if (providerEmail) {
    try {
      await sendProviderRescheduleRequestEmail({
        providerEmail,
        providerName: String(row.provider_name ?? "Proveedor"),
        excursionName,
        orderCode,
        touristName: String(row.tourist_name),
        numberOfPeople: Number(row.number_of_people),
        currentDate: row.slot_date == null ? null : String(row.slot_date),
        requestedDate: newDate,
        reason: row.reschedule_request_reason == null ? null : String(row.reschedule_request_reason)
      });
    } catch (error) {
      console.error("[notifyProviderApprovedReschedule:email]", error);
    }
  }
}
