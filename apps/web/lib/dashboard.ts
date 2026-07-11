import { db } from "@/lib/db";
import { formatMoney } from "@/lib/format";

export async function getProviderStats(userId?: string): Promise<Array<[string, string]>> {
  void userId;
  const [orders, revenue, active] = await Promise.all([
    db().execute({
      sql: `
        SELECT COUNT(*) AS total
        FROM excursion_orders
        WHERE date(created_at) = date('now')
      `
    }),
    db().execute({
      sql: `
        SELECT COALESCE(SUM(total), 0) AS total
        FROM excursion_orders
        WHERE status IN ('PENDING_PAYMENT', 'CONFIRMED')
      `
    }),
    db().execute({
      sql: `
        SELECT COUNT(*) AS total
        FROM excursions
        WHERE status = 'Activo'
      `
    })
  ]);

  return [
    ["Reservaciones hoy", String(orders.rows[0]?.total ?? 0)],
    ["Ingresos registrados", formatMoney(Number(revenue.rows[0]?.total ?? 0))],
    ["Actividades activas", String(active.rows[0]?.total ?? 0)],
    ["Calificación promedio", "4.8"]
  ];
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
