import Link from "next/link";
import { ExternalLink, RotateCcw } from "lucide-react";
import { AdminOrderActions } from "@/components/admin/AdminOrderActions";
import { OrderStatusBadge } from "@/components/admin/OrderStatusBadge";
import { RefundButton } from "@/components/RefundButton";
import { getAdminOrders, getChangeRequests } from "@/lib/admin";
import { getRefundRequests } from "@/lib/dashboard";
import { BLOCK_EXPLORER_URL, CHAIN_LABEL, CONTRACT_ADDRESS } from "@/lib/crypto";
import { formatMoney } from "@/lib/format";

export default async function AdminOperationsPage() {
  const [changeRequests, orders, refundRequests] = await Promise.all([
    getChangeRequests(),
    getAdminOrders(30),
    getRefundRequests()
  ]);
  const pendingRefunds = refundRequests.filter((request) => request.status === "REFUND_REQUESTED");

  return (
    <>
      <div>
        <p className="font-mono text-xs uppercase text-chinampa">Administración · Operaciones</p>
        <h1 className="mt-2 font-display text-4xl font-semibold">Reembolsos, cancelaciones y reagendado</h1>
        <p className="mt-2 text-sm text-obsidian/60">
          El turista envía solicitudes con motivo; aquí las apruebas o rechazas.
        </p>
      </div>

      <section className="mt-10 rounded-lg border border-obsidian/10 bg-white p-5">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <div>
            <h2 className="font-display text-2xl font-semibold">Reembolsos cripto</h2>
            <p className="mt-1 text-sm text-obsidian/60">
              {pendingRefunds.length} pendiente(s). Contrato en {CHAIN_LABEL}.
            </p>
          </div>
          <Link href="/admin/reembolsos" className="inline-flex items-center gap-2 rounded border border-chinampa px-4 py-2 text-sm font-semibold text-chinampa">
            <RotateCcw size={16} /> Ver panel completo
          </Link>
        </div>

        {pendingRefunds.length === 0 ? (
          <p className="mt-4 text-sm text-obsidian/55">No hay reembolsos pendientes.</p>
        ) : (
          <div className="mt-4 space-y-4">
            {pendingRefunds.slice(0, 3).map((request) => (
              <article key={request.id} className="rounded-lg border border-obsidian/10 bg-cantera/20 p-4">
                <div className="flex flex-wrap items-start justify-between gap-3">
                  <div>
                    <p className="font-semibold">{request.excursionName}</p>
                    <p className="text-sm text-obsidian/60">
                      {request.touristName} · {formatMoney(request.totalMxn)}
                    </p>
                  </div>
                  <OrderStatusBadge status={request.status} />
                </div>
                <div className="mt-3">
                  <RefundButton orderCode={request.orderCode} refunded={false} refundTxHash={request.refundTxHash} />
                </div>
              </article>
            ))}
          </div>
        )}

        <p className="mt-4 text-xs text-obsidian/50">
          Contrato:{" "}
          <a href={`${BLOCK_EXPLORER_URL}/address/${CONTRACT_ADDRESS}`} target="_blank" rel="noreferrer" className="inline-flex items-center gap-1 text-chinampa underline">
            {CONTRACT_ADDRESS.slice(0, 6)}…{CONTRACT_ADDRESS.slice(-4)} <ExternalLink size={12} />
          </a>
        </p>
      </section>

      <section className="mt-10">
        <h2 className="font-display text-2xl font-semibold">Solicitudes de turistas</h2>
        <p className="mt-1 text-sm text-obsidian/60">Cancelaciones y reagendados enviados desde Mi cuenta.</p>

        {changeRequests.length === 0 ? (
          <p className="mt-4 rounded-lg border border-dashed border-obsidian/20 p-6 text-center text-obsidian/55">
            No hay solicitudes pendientes de cancelación o reagendado.
          </p>
        ) : (
          <div className="mt-4 space-y-4">
            {changeRequests.map((order) => (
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
                    <dt className="text-obsidian/55">Pago</dt>
                    <dd className="font-semibold">{order.paymentMethod === "CRYPTO" ? "Wallet" : "Tarjeta"}</dd>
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

                <div className="mt-4 border-t border-obsidian/10 pt-4">
                  <AdminOrderActions
                    orderCode={order.orderCode}
                    status={order.status}
                    cancellationReason={order.cancellationReason}
                    rescheduleRequestedDate={order.rescheduleRequestedDate}
                    rescheduleRequestReason={order.rescheduleRequestReason}
                    slotDate={order.slotDate}
                  />
                </div>
              </article>
            ))}
          </div>
        )}
      </section>

      <section className="mt-12">
        <h2 className="font-display text-2xl font-semibold">Historial reciente</h2>
        <div className="mt-4 space-y-3">
          {orders.map((order) => (
            <article key={order.id} className="flex flex-wrap items-center justify-between gap-3 rounded-lg border border-obsidian/10 bg-white p-4">
              <div>
                <p className="font-semibold">{order.excursionName}</p>
                <p className="text-sm text-obsidian/60">
                  {order.touristName} · {order.orderCode}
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
