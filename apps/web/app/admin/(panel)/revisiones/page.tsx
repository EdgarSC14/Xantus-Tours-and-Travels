import { AdminParticipantReview } from "@/components/admin/AdminParticipantReview";
import { OrderStatusBadge } from "@/components/admin/OrderStatusBadge";
import { getParticipantReviewOrders } from "@/lib/admin";
import { formatMoney } from "@/lib/format";

export default async function AdminParticipantReviewsPage() {
  const orders = await getParticipantReviewOrders();

  return (
    <>
      <div>
        <p className="font-mono text-xs uppercase text-chinampa">Administración · Participantes</p>
        <h1 className="mt-2 font-display text-4xl font-semibold">Revisión de participantes</h1>
        <p className="mt-2 max-w-3xl text-sm text-obsidian/60">
          Reservaciones de 2 o más personas. Revisa edad, salud y discapacidad; aprueba quienes pueden hacer el recorrido y
          rechaza quienes no califiquen. Al finalizar se liberan los cupos no utilizables y se calcula el reembolso parcial.
        </p>
      </div>

      {orders.length === 0 ? (
        <p className="mt-10 rounded-lg border border-dashed border-obsidian/20 p-8 text-center text-obsidian/55">
          No hay reservaciones pendientes de revisión de participantes.
        </p>
      ) : (
        <div className="mt-10 space-y-6">
          {orders.map((order) => (
            <article key={order.id} className="rounded-lg border border-obsidian/10 bg-white p-5">
              <div className="flex flex-wrap items-start justify-between gap-3">
                <div>
                  <h2 className="font-display text-2xl font-semibold">{order.excursionName}</h2>
                  <p className="mt-1 font-mono text-xs text-obsidian/50">{order.orderCode}</p>
                  <p className="mt-1 text-sm text-obsidian/60">
                    {order.touristName} · {order.touristEmail}
                  </p>
                </div>
                <OrderStatusBadge status={order.status} />
              </div>

              <dl className="mt-4 grid gap-3 text-sm sm:grid-cols-2 lg:grid-cols-5">
                <div>
                  <dt className="text-obsidian/55">Reservación a nombre de</dt>
                  <dd className="font-semibold">
                    {order.bookerName ?? order.touristName}
                    {order.bookerIsAccountHolder ? " (titular)" : order.bookerName ? " (otra persona)" : ""}
                  </dd>
                </div>
                <div>
                  <dt className="text-obsidian/55">Personas reservadas</dt>
                  <dd className="font-semibold">{order.numberOfPeople}</dd>
                </div>
                <div>
                  <dt className="text-obsidian/55">Fecha cita</dt>
                  <dd className="font-semibold">{order.slotDate ?? "Por asignar"}</dd>
                </div>
                <div>
                  <dt className="text-obsidian/55">Total pagado</dt>
                  <dd className="font-semibold">{formatMoney(order.totalMxn)}</dd>
                </div>
                <div>
                  <dt className="text-obsidian/55">Pago</dt>
                  <dd className="font-semibold">{order.paymentMethod === "CRYPTO" ? "Wallet" : "Tarjeta"}</dd>
                </div>
              </dl>

              <div className="mt-5 border-t border-obsidian/10 pt-5">
                <AdminParticipantReview orderCode={order.orderCode} unitPrice={order.unitPrice} participants={order.participants} />
              </div>
            </article>
          ))}
        </div>
      )}
    </>
  );
}
