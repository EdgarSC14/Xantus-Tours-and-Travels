import { db } from "@/lib/db";
import { formatMoney } from "@/lib/format";
import { getOrderParticipants, type OrderParticipant } from "@/lib/participants";

export type AdminStats = Array<[string, string]>;

export type UpcomingSlot = {
  id: string;
  slotDate: string;
  availablePlaces: number;
  excursionId: number;
  excursionName: string;
  providerName: string;
  stateName: string;
};

export type AdminProvider = {
  id: string;
  name: string;
  email: string;
  phone: string | null;
  businessName: string | null;
  verificationStatus: string;
  excursionCount: number;
  activeExcursions: number;
  createdAt: string;
};

export type AdminOrder = {
  id: string;
  orderCode: string;
  status: string;
  paymentMethod: string;
  excursionName: string;
  providerName: string;
  touristName: string;
  touristEmail: string;
  numberOfPeople: number;
  totalMxn: number;
  slotDate: string | null;
  cancellationReason: string | null;
  rescheduleRequestedDate: string | null;
  rescheduleRequestReason: string | null;
  adminNotes: string | null;
  createdAt: string;
};

export type ParticipantReviewOrder = AdminOrder & {
  unitPrice: number;
  approvedParticipants: number | null;
  refundAmountMxn: number | null;
  bookerName: string | null;
  bookerIsAccountHolder: boolean | null;
  participants: OrderParticipant[];
};

export async function getAdminStats(): Promise<AdminStats> {
  const [tourists, providers, paidOrders, upcomingSlots, pendingRefunds, pendingPayments, pendingCancels, pendingReschedules, pendingParticipantReviews] = await Promise.all([
    db().execute({ sql: "SELECT COUNT(*) AS total FROM users WHERE role = 'TOURIST' AND status = 'ACTIVE'" }),
    db().execute({ sql: "SELECT COUNT(*) AS total FROM users WHERE role = 'PROVIDER' AND status = 'ACTIVE'" }),
    db().execute({ sql: "SELECT COUNT(*) AS total FROM excursion_orders WHERE status IN ('PAID', 'CONFIRMED', 'PARTIALLY_CONFIRMED')" }),
    db().execute({
      sql: `
        SELECT COUNT(*) AS total
        FROM excursion_date_slots
        WHERE slot_date >= date('now') AND slot_date <= date('now', '+14 days')
      `
    }),
    db().execute({ sql: "SELECT COUNT(*) AS total FROM excursion_orders WHERE status = 'REFUND_REQUESTED'" }),
    db().execute({ sql: "SELECT COUNT(*) AS total FROM excursion_orders WHERE status = 'PENDING_PAYMENT'" }),
    db().execute({ sql: "SELECT COUNT(*) AS total FROM excursion_orders WHERE status = 'CANCEL_REQUESTED'" }),
    db().execute({ sql: "SELECT COUNT(*) AS total FROM excursion_orders WHERE status = 'RESCHEDULE_REQUESTED'" }),
    db().execute({ sql: "SELECT COUNT(*) AS total FROM excursion_orders WHERE status = 'PENDING_PARTICIPANT_REVIEW'" })
  ]);

  const revenue = await db().execute({
    sql: "SELECT COALESCE(SUM(total), 0) AS total FROM excursion_orders WHERE status IN ('PAID', 'CONFIRMED', 'PARTIALLY_CONFIRMED')"
  });

  return [
    ["Turistas activos", String(tourists.rows[0]?.total ?? 0)],
    ["Proveedores", String(providers.rows[0]?.total ?? 0)],
    ["Reservaciones pagadas", String(paidOrders.rows[0]?.total ?? 0)],
    ["Salidas próx. 14 días", String(upcomingSlots.rows[0]?.total ?? 0)],
    ["Reembolsos pendientes", String(pendingRefunds.rows[0]?.total ?? 0)],
    ["Cancelaciones pendientes", String(pendingCancels.rows[0]?.total ?? 0)],
    ["Reagendados pendientes", String(pendingReschedules.rows[0]?.total ?? 0)],
    ["Participantes por revisar", String(pendingParticipantReviews.rows[0]?.total ?? 0)],
    ["Pagos pendientes", String(pendingPayments.rows[0]?.total ?? 0)],
    ["Ingresos confirmados", formatMoney(Number(revenue.rows[0]?.total ?? 0))]
  ];
}

export async function getUpcomingSlots(days = 14): Promise<UpcomingSlot[]> {
  const result = await db().execute({
    sql: `
      SELECT
        s.id, s.slot_date, s.available_places, s.excursion_id,
        e.name AS excursion_name,
        COALESCE(u.name || ' ' || u.last_name, 'Sin proveedor') AS provider_name,
        st.name AS state_name
      FROM excursion_date_slots s
      JOIN excursions e ON e.id = s.excursion_id
      LEFT JOIN users u ON u.id = e.provider_user_id
      LEFT JOIN states st ON st.id = e.state_id
      WHERE s.slot_date >= date('now') AND s.slot_date <= date('now', '+' || ? || ' days')
      ORDER BY s.slot_date ASC, e.name ASC
    `,
    args: [days]
  });

  return result.rows.map((row) => ({
    id: String(row.id),
    slotDate: String(row.slot_date),
    availablePlaces: Number(row.available_places),
    excursionId: Number(row.excursion_id),
    excursionName: String(row.excursion_name),
    providerName: String(row.provider_name),
    stateName: String(row.state_name)
  }));
}

export async function getAdminProviders(): Promise<AdminProvider[]> {
  const result = await db().execute({
    sql: `
      SELECT
        u.id, u.name, u.last_name, u.email, u.phone, u.created_at,
        p.business_name, p.verification_status,
        COUNT(e.id) AS excursion_count,
        SUM(CASE WHEN e.status = 'Activo' THEN 1 ELSE 0 END) AS active_excursions
      FROM users u
      LEFT JOIN provider_profiles p ON p.user_id = u.id
      LEFT JOIN excursions e ON e.provider_user_id = u.id
      WHERE u.role = 'PROVIDER' AND u.status = 'ACTIVE'
      GROUP BY u.id
      ORDER BY u.name ASC, u.last_name ASC
    `
  });

  return result.rows.map((row) => ({
    id: String(row.id),
    name: `${row.name} ${row.last_name}`.trim(),
    email: String(row.email),
    phone: row.phone == null ? null : String(row.phone),
    businessName: row.business_name == null ? null : String(row.business_name),
    verificationStatus: String(row.verification_status ?? "PENDING"),
    excursionCount: Number(row.excursion_count ?? 0),
    activeExcursions: Number(row.active_excursions ?? 0),
    createdAt: String(row.created_at)
  }));
}

export async function getAdminOrders(limit = 50): Promise<AdminOrder[]> {
  const result = await db().execute({
    sql: `
      SELECT
        o.id, o.order_code, o.status, o.payment_method, o.number_of_people, o.total,
        o.slot_date, o.cancellation_reason, o.reschedule_requested_date, o.reschedule_request_reason, o.admin_notes, o.created_at,
        e.name AS excursion_name,
        COALESCE(pu.name || ' ' || pu.last_name, 'Sin proveedor') AS provider_name,
        tu.name || ' ' || tu.last_name AS tourist_name,
        tu.email AS tourist_email
      FROM excursion_orders o
      JOIN excursions e ON e.id = o.excursion_id
      JOIN users tu ON tu.id = o.tourist_id
      LEFT JOIN users pu ON pu.id = e.provider_user_id
      ORDER BY o.created_at DESC
      LIMIT ?
    `,
    args: [limit]
  });

  return result.rows.map((row) => ({
    id: String(row.id),
    orderCode: String(row.order_code),
    status: String(row.status),
    paymentMethod: String(row.payment_method),
    excursionName: String(row.excursion_name),
    providerName: String(row.provider_name),
    touristName: String(row.tourist_name),
    touristEmail: String(row.tourist_email),
    numberOfPeople: Number(row.number_of_people),
    totalMxn: Number(row.total),
    slotDate: row.slot_date == null ? null : String(row.slot_date),
    cancellationReason: row.cancellation_reason == null ? null : String(row.cancellation_reason),
    rescheduleRequestedDate: row.reschedule_requested_date == null ? null : String(row.reschedule_requested_date),
    rescheduleRequestReason: row.reschedule_request_reason == null ? null : String(row.reschedule_request_reason),
    adminNotes: row.admin_notes == null ? null : String(row.admin_notes),
    createdAt: String(row.created_at)
  }));
}

export async function getChangeRequests(): Promise<AdminOrder[]> {
  const result = await db().execute({
    sql: `
      SELECT
        o.id, o.order_code, o.status, o.payment_method, o.number_of_people, o.total,
        o.slot_date, o.cancellation_reason, o.reschedule_requested_date, o.reschedule_request_reason, o.admin_notes, o.created_at,
        e.name AS excursion_name,
        COALESCE(pu.name || ' ' || pu.last_name, 'Sin proveedor') AS provider_name,
        tu.name || ' ' || tu.last_name AS tourist_name,
        tu.email AS tourist_email
      FROM excursion_orders o
      JOIN excursions e ON e.id = o.excursion_id
      JOIN users tu ON tu.id = o.tourist_id
      LEFT JOIN users pu ON pu.id = e.provider_user_id
      WHERE o.status IN ('CANCEL_REQUESTED', 'RESCHEDULE_REQUESTED')
      ORDER BY o.updated_at DESC
    `
  });

  return result.rows.map((row) => ({
    id: String(row.id),
    orderCode: String(row.order_code),
    status: String(row.status),
    paymentMethod: String(row.payment_method),
    excursionName: String(row.excursion_name),
    providerName: String(row.provider_name),
    touristName: String(row.tourist_name),
    touristEmail: String(row.tourist_email),
    numberOfPeople: Number(row.number_of_people),
    totalMxn: Number(row.total),
    slotDate: row.slot_date == null ? null : String(row.slot_date),
    cancellationReason: row.cancellation_reason == null ? null : String(row.cancellation_reason),
    rescheduleRequestedDate: row.reschedule_requested_date == null ? null : String(row.reschedule_requested_date),
    rescheduleRequestReason: row.reschedule_request_reason == null ? null : String(row.reschedule_request_reason),
    adminNotes: row.admin_notes == null ? null : String(row.admin_notes),
    createdAt: String(row.created_at)
  }));
}

export async function getUpcomingOrders(days = 14): Promise<AdminOrder[]> {
  const result = await db().execute({
    sql: `
      SELECT
        o.id, o.order_code, o.status, o.payment_method, o.number_of_people, o.total,
        o.slot_date, o.cancellation_reason, o.reschedule_requested_date, o.reschedule_request_reason, o.admin_notes, o.created_at,
        e.name AS excursion_name,
        COALESCE(pu.name || ' ' || pu.last_name, 'Sin proveedor') AS provider_name,
        tu.name || ' ' || tu.last_name AS tourist_name,
        tu.email AS tourist_email
      FROM excursion_orders o
      JOIN excursions e ON e.id = o.excursion_id
      JOIN users tu ON tu.id = o.tourist_id
      LEFT JOIN users pu ON pu.id = e.provider_user_id
      WHERE o.status IN ('PAID', 'CONFIRMED', 'PARTIALLY_CONFIRMED', 'REFUND_REQUESTED', 'PENDING_PARTICIPANT_REVIEW')
        AND (
          (o.slot_date IS NOT NULL AND o.slot_date >= date('now') AND o.slot_date <= date('now', '+' || ? || ' days'))
          OR (o.slot_date IS NULL AND date(o.created_at) >= date('now', '-7 days'))
        )
      ORDER BY COALESCE(o.slot_date, o.created_at) ASC
      LIMIT 40
    `,
    args: [days]
  });

  return result.rows.map((row) => ({
    id: String(row.id),
    orderCode: String(row.order_code),
    status: String(row.status),
    paymentMethod: String(row.payment_method),
    excursionName: String(row.excursion_name),
    providerName: String(row.provider_name),
    touristName: String(row.tourist_name),
    touristEmail: String(row.tourist_email),
    numberOfPeople: Number(row.number_of_people),
    totalMxn: Number(row.total),
    slotDate: row.slot_date == null ? null : String(row.slot_date),
    cancellationReason: row.cancellation_reason == null ? null : String(row.cancellation_reason),
    rescheduleRequestedDate: row.reschedule_requested_date == null ? null : String(row.reschedule_requested_date),
    rescheduleRequestReason: row.reschedule_request_reason == null ? null : String(row.reschedule_request_reason),
    adminNotes: row.admin_notes == null ? null : String(row.admin_notes),
    createdAt: String(row.created_at)
  }));
}

export async function getParticipantReviewOrders(): Promise<ParticipantReviewOrder[]> {
  const result = await db().execute({
    sql: `
      SELECT
        o.id, o.order_code, o.status, o.payment_method, o.number_of_people, o.unit_price, o.total,
        o.approved_participants, o.refund_amount_mxn, o.booker_name, o.booker_is_account_holder,
        o.slot_date, o.cancellation_reason, o.reschedule_requested_date, o.reschedule_request_reason, o.admin_notes, o.created_at,
        e.name AS excursion_name,
        COALESCE(pu.name || ' ' || pu.last_name, 'Sin proveedor') AS provider_name,
        tu.name || ' ' || tu.last_name AS tourist_name,
        tu.email AS tourist_email
      FROM excursion_orders o
      JOIN excursions e ON e.id = o.excursion_id
      JOIN users tu ON tu.id = o.tourist_id
      LEFT JOIN users pu ON pu.id = e.provider_user_id
      WHERE o.status = 'PENDING_PARTICIPANT_REVIEW'
      ORDER BY o.created_at ASC
    `
  });

  const orders = await Promise.all(
    result.rows.map(async (row) => ({
      id: String(row.id),
      orderCode: String(row.order_code),
      status: String(row.status),
      paymentMethod: String(row.payment_method),
      excursionName: String(row.excursion_name),
      providerName: String(row.provider_name),
      touristName: String(row.tourist_name),
      touristEmail: String(row.tourist_email),
      numberOfPeople: Number(row.number_of_people),
      unitPrice: Number(row.unit_price),
      totalMxn: Number(row.total),
      approvedParticipants: row.approved_participants == null ? null : Number(row.approved_participants),
      refundAmountMxn: row.refund_amount_mxn == null ? null : Number(row.refund_amount_mxn),
      slotDate: row.slot_date == null ? null : String(row.slot_date),
      cancellationReason: row.cancellation_reason == null ? null : String(row.cancellation_reason),
      rescheduleRequestedDate: row.reschedule_requested_date == null ? null : String(row.reschedule_requested_date),
      rescheduleRequestReason: row.reschedule_request_reason == null ? null : String(row.reschedule_request_reason),
      adminNotes: row.admin_notes == null ? null : String(row.admin_notes),
      createdAt: String(row.created_at),
      bookerName: row.booker_name == null ? null : String(row.booker_name),
      bookerIsAccountHolder: row.booker_is_account_holder == null ? null : Number(row.booker_is_account_holder) === 1,
      participants: await getOrderParticipants(String(row.id))
    }))
  );

  return orders;
}
