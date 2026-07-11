import { db } from "@/lib/db";
import { formatMoney } from "@/lib/format";

export async function getProviderStats(userId?: string): Promise<Array<[string, string]>> {
  const args = userId ? [userId] : [];
  const providerFilter = userId ? "AND pp.user_id = ?" : "";
  const todayFilter = "date(b.created_at) = date('now')";

  const [bookings, revenue, active, rating] = await Promise.all([
    db().execute({
      sql: `
        SELECT COUNT(*) AS total
        FROM bookings b
        JOIN activities a ON a.id = b.activity_id
        JOIN provider_profiles pp ON pp.id = a.provider_id
        WHERE ${todayFilter} ${providerFilter}
      `,
      args
    }),
    db().execute({
      sql: `
        SELECT COALESCE(SUM(b.total), 0) AS total
        FROM bookings b
        JOIN activities a ON a.id = b.activity_id
        JOIN provider_profiles pp ON pp.id = a.provider_id
        WHERE b.status IN ('PENDING_PAYMENT', 'CONFIRMED') ${providerFilter}
      `,
      args
    }),
    db().execute({
      sql: `
        SELECT COUNT(*) AS total
        FROM activities a
        JOIN provider_profiles pp ON pp.id = a.provider_id
        WHERE a.status = 'PUBLISHED' ${providerFilter}
      `,
      args
    }),
    db().execute({
      sql: `
        SELECT COALESCE(AVG(a.average_rating), 0) AS total
        FROM activities a
        JOIN provider_profiles pp ON pp.id = a.provider_id
        WHERE a.status = 'PUBLISHED' ${providerFilter}
      `,
      args
    })
  ]);

  return [
    ["Reservaciones hoy", String(bookings.rows[0]?.total ?? 0)],
    ["Ingresos registrados", formatMoney(Number(revenue.rows[0]?.total ?? 0))],
    ["Actividades activas", String(active.rows[0]?.total ?? 0)],
    ["Calificación promedio", Number(rating.rows[0]?.total ?? 0).toFixed(1)]
  ];
}

export async function getTouristItems(userId: string): Promise<Array<[string, string]>> {
  const [nextBooking, pendingPayment, favorites, notifications] = await Promise.all([
    db().execute({
      sql: `
        SELECT a.name
        FROM bookings b
        JOIN activities a ON a.id = b.activity_id
        JOIN activity_schedules s ON s.id = b.schedule_id
        WHERE b.tourist_id = ? AND b.status IN ('PENDING_PAYMENT', 'CONFIRMED')
        ORDER BY s.start_datetime
        LIMIT 1
      `,
      args: [userId]
    }),
    db().execute({
      sql: "SELECT COUNT(*) AS total FROM payments p JOIN bookings b ON b.id = p.booking_id WHERE b.tourist_id = ? AND p.status = 'PENDING'",
      args: [userId]
    }),
    db().execute({
      sql: "SELECT COUNT(*) AS total FROM favorites WHERE user_id = ?",
      args: [userId]
    }),
    db().execute({
      sql: "SELECT COUNT(*) AS total FROM notifications WHERE user_id = ? AND read_at IS NULL",
      args: [userId]
    })
  ]);

  const bookingName = nextBooking.rows[0]?.name;
  const pending = Number(pendingPayment.rows[0]?.total ?? 0);
  const favoriteCount = Number(favorites.rows[0]?.total ?? 0);
  const notificationCount = Number(notifications.rows[0]?.total ?? 0);

  return [
    ["Próxima reservación", typeof bookingName === "string" ? bookingName : "Sin reservaciones"],
    ["Pago pendiente", pending ? `${pending} pago pendiente` : "Sin pagos pendientes"],
    ["Favoritos", `${favoriteCount} experiencias guardadas`],
    ["Notificaciones", `${notificationCount} avisos nuevos`]
  ];
}
