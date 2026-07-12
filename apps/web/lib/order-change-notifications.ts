import { db } from "@/lib/db";
import {
  sendAdminCancelRequestEmail,
  sendAdminRescheduleRequestEmail,
  sendCancellationConfirmedEmail,
  sendCancellationRejectedEmail,
  sendProviderCancellationEmail,
  sendRescheduleApprovedByAdminEmail,
  sendRescheduleRejectedEmail
} from "@/lib/email";
import { appBaseUrl } from "@/lib/stripe";

async function insertNotification(userId: string, type: string, title: string, message: string, metadata: Record<string, unknown>) {
  await db().execute({
    sql: `
      INSERT INTO notifications (id, user_id, type, title, message, metadata)
      VALUES (?, ?, ?, ?, ?, ?)
    `,
    args: [crypto.randomUUID(), userId, type, title, message, JSON.stringify(metadata)]
  });
}

async function getAdminUsers() {
  const result = await db().execute({
    sql: "SELECT id, email, name || ' ' || last_name AS name FROM users WHERE role = 'ADMIN'"
  });
  return result.rows.map((row) => ({
    id: String(row.id),
    email: String(row.email),
    name: String(row.name)
  }));
}

async function fetchOrderContext(orderId: string) {
  const result = await db().execute({
    sql: `
      SELECT
        o.id, o.order_code, o.slot_date, o.number_of_people, o.total, o.payment_method,
        o.cancellation_reason, o.reschedule_requested_date, o.reschedule_request_reason,
        e.name AS excursion_name, e.provider_user_id,
        tu.id AS tourist_id, tu.name || ' ' || tu.last_name AS tourist_name, tu.email AS tourist_email,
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
  return result.rows[0] ?? null;
}

export async function notifyAdminsNewCancelRequest(orderId: string): Promise<void> {
  const row = await fetchOrderContext(orderId);
  if (!row) return;

  const orderCode = String(row.order_code);
  const excursionName = String(row.excursion_name);
  const touristName = String(row.tourist_name);
  const reason = String(row.cancellation_reason ?? "");

  const admins = await getAdminUsers();
  await Promise.all(
    admins.map(async (admin) => {
      await insertNotification(
        admin.id,
        "ADMIN_CANCEL_REQUEST",
        "Cancelación solicitada",
        `${touristName} pidió cancelar ${excursionName} (${orderCode}).`,
        { orderId, orderCode, panelUrl: `${appBaseUrl()}/admin/operaciones` }
      );
      try {
        await sendAdminCancelRequestEmail({
          adminEmail: admin.email,
          adminName: admin.name,
          touristName,
          excursionName,
          orderCode,
          slotDate: row.slot_date == null ? null : String(row.slot_date),
          reason
        });
      } catch (error) {
        console.error("[notifyAdminsNewCancelRequest:email]", error);
      }
    })
  );
}

export async function notifyAdminsNewRescheduleRequest(orderId: string): Promise<void> {
  const row = await fetchOrderContext(orderId);
  if (!row?.reschedule_requested_date) return;

  const orderCode = String(row.order_code);
  const excursionName = String(row.excursion_name);
  const touristName = String(row.tourist_name);
  const requestedDate = String(row.reschedule_requested_date);
  const reason = String(row.reschedule_request_reason ?? "");

  const admins = await getAdminUsers();
  await Promise.all(
    admins.map(async (admin) => {
      await insertNotification(
        admin.id,
        "ADMIN_RESCHEDULE_REQUEST",
        "Reagendado solicitado",
        `${touristName} pidió reagendar ${excursionName} (${orderCode}).`,
        { orderId, orderCode, panelUrl: `${appBaseUrl()}/admin/operaciones` }
      );
      try {
        await sendAdminRescheduleRequestEmail({
          adminEmail: admin.email,
          adminName: admin.name,
          touristName,
          excursionName,
          orderCode,
          currentDate: row.slot_date == null ? null : String(row.slot_date),
          requestedDate,
          reason
        });
      } catch (error) {
        console.error("[notifyAdminsNewRescheduleRequest:email]", error);
      }
    })
  );
}

export async function notifyTouristCancellationApproved(orderId: string): Promise<void> {
  const row = await fetchOrderContext(orderId);
  if (!row?.tourist_email) return;

  const orderCode = String(row.order_code);
  const excursionName = String(row.excursion_name);
  const touristName = String(row.tourist_name);
  const touristEmail = String(row.tourist_email);
  const touristId = String(row.tourist_id);

  await insertNotification(
    touristId,
    "CANCELLATION_CONFIRMED",
    "Cancelación confirmada",
    `Tu reservación ${orderCode} para ${excursionName} fue cancelada.`,
    { orderId, orderCode, accountUrl: `${appBaseUrl()}/cuenta` }
  );

  try {
    await sendCancellationConfirmedEmail({
      touristEmail,
      touristName,
      excursionName,
      orderCode,
      slotDate: row.slot_date == null ? null : String(row.slot_date),
      numberOfPeople: Number(row.number_of_people),
      totalMxn: Number(row.total),
      paymentMethod: String(row.payment_method),
      reason: row.cancellation_reason == null ? null : String(row.cancellation_reason)
    });
  } catch (error) {
    console.error("[notifyTouristCancellationApproved:email]", error);
  }
}

export async function notifyTouristCancellationRejected(orderId: string, restoredStatus: string): Promise<void> {
  const row = await fetchOrderContext(orderId);
  if (!row?.tourist_email) return;

  const orderCode = String(row.order_code);
  const excursionName = String(row.excursion_name);
  const touristName = String(row.tourist_name);
  const touristEmail = String(row.tourist_email);
  const touristId = String(row.tourist_id);

  await insertNotification(
    touristId,
    "CANCELLATION_REJECTED",
    "Cancelación no aprobada",
    `Tu solicitud de cancelación para ${excursionName} (${orderCode}) no fue aprobada. Tu reservación sigue activa.`,
    { orderId, orderCode, accountUrl: `${appBaseUrl()}/cuenta` }
  );

  try {
    await sendCancellationRejectedEmail({
      touristEmail,
      touristName,
      excursionName,
      orderCode,
      slotDate: row.slot_date == null ? null : String(row.slot_date),
      restoredStatus
    });
  } catch (error) {
    console.error("[notifyTouristCancellationRejected:email]", error);
  }
}

export async function notifyProviderCancellationApproved(orderId: string): Promise<void> {
  const row = await fetchOrderContext(orderId);
  if (!row?.provider_user_id) return;

  const orderCode = String(row.order_code);
  const excursionName = String(row.excursion_name);
  const providerUserId = String(row.provider_user_id);
  const providerEmail = String(row.contact_email ?? row.provider_email ?? "").trim();

  await insertNotification(
    providerUserId,
    "PROVIDER_CANCELLATION",
    "Reservación cancelada",
    `Se canceló la reservación ${orderCode} para ${excursionName}. El cupo quedó liberado.`,
    { orderId, orderCode, panelUrl: `${appBaseUrl()}/proveedor` }
  );

  if (!providerEmail) return;

  try {
    await sendProviderCancellationEmail({
      providerEmail,
      providerName: String(row.provider_name ?? "Proveedor"),
      touristName: String(row.tourist_name),
      excursionName,
      orderCode,
      slotDate: row.slot_date == null ? null : String(row.slot_date),
      numberOfPeople: Number(row.number_of_people)
    });
  } catch (error) {
    console.error("[notifyProviderCancellationApproved:email]", error);
  }
}

export async function notifyTouristRescheduleApprovedByAdmin(orderId: string): Promise<void> {
  const row = await fetchOrderContext(orderId);
  if (!row?.tourist_email || !row.reschedule_requested_date) return;

  const orderCode = String(row.order_code);
  const excursionName = String(row.excursion_name);
  const touristName = String(row.tourist_name);
  const touristEmail = String(row.tourist_email);
  const touristId = String(row.tourist_id);
  const requestedDate = String(row.reschedule_requested_date);

  await insertNotification(
    touristId,
    "RESCHEDULE_APPROVED",
    "Reagendado aprobado",
    `Xantus aprobó tu reagendado para ${excursionName}. El proveedor confirmará la nueva fecha.`,
    { orderId, orderCode, accountUrl: `${appBaseUrl()}/cuenta` }
  );

  try {
    await sendRescheduleApprovedByAdminEmail({
      touristEmail,
      touristName,
      excursionName,
      orderCode,
      currentDate: row.slot_date == null ? null : String(row.slot_date),
      requestedDate
    });
  } catch (error) {
    console.error("[notifyTouristRescheduleApprovedByAdmin:email]", error);
  }
}

export async function notifyTouristRescheduleRejected(
  orderId: string,
  restoredStatus: string,
  requestedDate?: string | null
): Promise<void> {
  const row = await fetchOrderContext(orderId);
  if (!row?.tourist_email) return;

  const orderCode = String(row.order_code);
  const excursionName = String(row.excursion_name);
  const touristName = String(row.tourist_name);
  const touristEmail = String(row.tourist_email);
  const touristId = String(row.tourist_id);

  await insertNotification(
    touristId,
    "RESCHEDULE_REJECTED",
    "Reagendado no aprobado",
    `Tu solicitud de reagendado para ${excursionName} (${orderCode}) no fue aprobada.`,
    { orderId, orderCode, accountUrl: `${appBaseUrl()}/cuenta` }
  );

  try {
    await sendRescheduleRejectedEmail({
      touristEmail,
      touristName,
      excursionName,
      orderCode,
      slotDate: row.slot_date == null ? null : String(row.slot_date),
      requestedDate: requestedDate ?? null,
      restoredStatus
    });
  } catch (error) {
    console.error("[notifyTouristRescheduleRejected:email]", error);
  }
}
