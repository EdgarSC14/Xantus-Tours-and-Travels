import { OrderStatusBadge } from "@/components/admin/OrderStatusBadge";
import { getAdminOrders, getUpcomingOrders, getUpcomingSlots } from "@/lib/admin";
import { formatMoney } from "@/lib/format";

export default async function AdminCitasPage() {
  const [slots, orders, allOrders] = await Promise.all([getUpcomingSlots(30), getUpcomingOrders(30), getAdminOrders(20)]);

  return (
    <>
      <div>
        <p className="font-mono text-xs uppercase text-chinampa">Administración · Citas</p>
        <h1 className="mt-2 font-display text-4xl font-semibold">Calendario y reservaciones</h1>
        <p className="mt-2 text-sm text-obsidian/60">Salidas publicadas en los próximos 30 días y reservaciones activas.</p>
      </div>

      <section className="mt-10">
        <h2 className="font-display text-2xl font-semibold">Salidas programadas</h2>
        {slots.length === 0 ? (
          <p className="mt-4 rounded-lg border border-dashed border-obsidian/20 p-6 text-center text-obsidian/55">
            Los proveedores aún no han publicado fechas próximas.
          </p>
        ) : (
          <div className="mt-4 overflow-x-auto rounded-lg border border-obsidian/10 bg-white">
            <table className="min-w-full text-left text-sm">
              <thead className="border-b border-obsidian/10 bg-cantera/30 font-semibold">
                <tr>
                  <th className="px-4 py-3">Fecha</th>
                  <th className="px-4 py-3">Excursión</th>
                  <th className="px-4 py-3">Proveedor</th>
                  <th className="px-4 py-3">Estado</th>
                  <th className="px-4 py-3">Cupos</th>
                </tr>
              </thead>
              <tbody>
                {slots.map((slot) => (
                  <tr key={slot.id} className="border-b border-obsidian/5 last:border-0">
                    <td className="px-4 py-3 font-mono font-semibold text-chinampa">{slot.slotDate}</td>
                    <td className="px-4 py-3">{slot.excursionName}</td>
                    <td className="px-4 py-3 text-obsidian/70">{slot.providerName}</td>
                    <td className="px-4 py-3 text-obsidian/70">{slot.stateName}</td>
                    <td className="px-4 py-3">{slot.availablePlaces}</td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        )}
      </section>

      <section className="mt-12">
        <h2 className="font-display text-2xl font-semibold">Reservaciones con cita próxima</h2>
        {orders.length === 0 ? (
          <p className="mt-4 rounded-lg border border-dashed border-obsidian/20 p-6 text-center text-obsidian/55">
            No hay reservaciones pagadas con fecha próxima.
          </p>
        ) : (
          <div className="mt-4 space-y-4">
            {orders.map((order) => (
              <article key={order.id} className="rounded-lg border border-obsidian/10 bg-white p-5">
                <div className="flex flex-wrap items-start justify-between gap-3">
                  <div>
                    <h3 className="font-display text-xl font-semibold">{order.excursionName}</h3>
                    <p className="mt-1 font-mono text-xs text-obsidian/50">{order.orderCode}</p>
                    <p className="mt-1 text-sm text-obsidian/60">
                      {order.touristName} · {order.touristEmail}
                    </p>
                  </div>
                  <OrderStatusBadge status={order.status} />
                </div>
                <dl className="mt-4 grid gap-3 text-sm sm:grid-cols-4">
                  <div>
                    <dt className="text-obsidian/55">Fecha cita</dt>
                    <dd className="font-semibold">{order.slotDate ?? "Por asignar"}</dd>
                  </div>
                  <div>
                    <dt className="text-obsidian/55">Personas</dt>
                    <dd className="font-semibold">{order.numberOfPeople}</dd>
                  </div>
                  <div>
                    <dt className="text-obsidian/55">Total</dt>
                    <dd className="font-semibold">{formatMoney(order.totalMxn)}</dd>
                  </div>
                  <div>
                    <dt className="text-obsidian/55">Proveedor</dt>
                    <dd className="font-semibold">{order.providerName}</dd>
                  </div>
                </dl>
              </article>
            ))}
          </div>
        )}
      </section>

      <section className="mt-12">
        <h2 className="font-display text-2xl font-semibold">Últimas reservaciones</h2>
        <div className="mt-4 space-y-3">
          {allOrders.map((order) => (
            <article key={order.id} className="flex flex-wrap items-center justify-between gap-3 rounded-lg border border-obsidian/10 bg-white p-4">
              <div>
                <p className="font-semibold">{order.excursionName}</p>
                <p className="text-sm text-obsidian/60">
                  {order.touristName} · {formatMoney(order.totalMxn)}
                </p>
              </div>
              <OrderStatusBadge status={order.status} />
            </article>
          ))}
        </div>
      </section>
    </>
  );
}
