import Link from "next/link";
import { redirect } from "next/navigation";
import { Bell, CalendarPlus, CircleDollarSign, ClipboardCheck, CreditCard, ExternalLink, Heart, Plus, RotateCcw, TicketCheck } from "lucide-react";
import { Header } from "@/components/Header";
import { RequestRefundButton } from "@/components/RequestRefundButton";
import { TipButton } from "@/components/TipButton";
import { TouristOrderActions } from "@/components/TouristOrderActions";
import { ScrollReveal } from "@/components/ScrollReveal";
import { OrderStatusBadge } from "@/components/admin/OrderStatusBadge";
import { getCardOrders, getCryptoOrders, getProviderStats, getTouristItems } from "@/lib/dashboard";
import { BLOCK_EXPLORER_URL, CHAIN_LABEL, CONTRACT_ADDRESS, txExplorerUrl } from "@/lib/crypto";
import { formatMoney } from "@/lib/format";
import { getSessionUser } from "@/lib/session";

const itemIcons = [<TicketCheck key="ticket" />, <CreditCard key="card" />, <Heart key="heart" />, <Bell key="bell" />];

export default async function AccountPage() {
  const user = await getSessionUser();
  if (!user) redirect("/login");
  if (user.role === "ADMIN") redirect("/admin");

  if (user.role === "PROVIDER") {
    const providerStats = await getProviderStats(user.id);
    return (
      <main>
        <Header />
        <section className="mx-auto max-w-7xl px-4 py-10 sm:px-6 lg:px-8">
          <div className="flex flex-col justify-between gap-4 sm:flex-row sm:items-center">
            <div>
              <p className="font-mono text-xs uppercase text-chinampa">Panel proveedor</p>
              <h1 className="mt-2 font-display text-4xl font-semibold">Operación del día</h1>
            </div>
            <div className="flex gap-2">
              <Link href="/admin/reembolsos" className="inline-flex items-center justify-center gap-2 rounded border border-obsidian/20 bg-white px-5 py-3 font-semibold text-obsidian">
                <RotateCcw aria-hidden="true" size={18} />
                Reembolsos
              </Link>
              <Link href="/proveedor#nueva-actividad" className="inline-flex items-center justify-center gap-2 rounded bg-obsidian px-5 py-3 font-semibold text-white">
                <Plus aria-hidden="true" size={18} />
                Crear actividad
              </Link>
            </div>
          </div>
          <div className="mt-8 grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
            {providerStats.map(([label, value], index) => (
              <ScrollReveal key={label} delay={70 + index * 70}>
                <article className="rounded-lg border border-obsidian/10 bg-white/95 p-5 shadow-soft backdrop-blur">
                  <p className="text-sm text-obsidian/60">{label}</p>
                  <p className="mt-2 font-display text-4xl font-semibold">{value}</p>
                </article>
              </ScrollReveal>
            ))}
          </div>
          <div className="mt-8 grid gap-6 lg:grid-cols-3">
            <PanelCard icon={<CalendarPlus />} title="Calendario" text="Agrega fechas, bloquea horarios y ajusta capacidad por salida." />
            <PanelCard icon={<ClipboardCheck />} title="Reservaciones" text="Consulta asistentes, confirma asistencia y marca experiencias completadas." />
            <PanelCard icon={<CircleDollarSign />} title="Pagos" text="Revisa pagos sandbox y transacciones blockchain verificadas." />
          </div>
        </section>
      </main>
    );
  }

  const [items, cryptoOrders, cardOrders] = await Promise.all([
    getTouristItems(user.id),
    getCryptoOrders(user.id),
    getCardOrders(user.id)
  ]);

  return (
    <main>
      <Header />
      <section className="mx-auto max-w-5xl px-4 py-10 sm:px-6 lg:px-8">
        <p className="font-mono text-xs uppercase text-chinampa">Panel turista</p>
        <h1 className="mt-2 font-display text-4xl font-semibold">Tus reservaciones</h1>
        <div className="mt-8 grid gap-4 sm:grid-cols-2">
          {items.map(([label, value], index) => (
            <ScrollReveal key={String(label)} delay={70 + index * 70}>
              <article className="flex gap-4 rounded-lg border border-obsidian/10 bg-white/95 p-5 shadow-soft backdrop-blur">
                <div className="grid size-12 shrink-0 place-items-center rounded bg-cantera text-chinampa">{itemIcons[index]}</div>
                <div>
                  <p className="text-sm text-obsidian/60">{label}</p>
                  <h2 className="mt-1 font-display text-2xl font-semibold">{value}</h2>
                </div>
              </article>
            </ScrollReveal>
          ))}
        </div>

        <div className="mt-12">
          <h2 className="font-display text-3xl font-semibold">Pagos con tarjeta</h2>
          <p className="mt-1 text-sm text-obsidian/60">Reservaciones pagadas con Stripe.</p>

          {cardOrders.length === 0 ? (
            <p className="mt-6 rounded-lg border border-dashed border-obsidian/20 p-6 text-center text-obsidian/55">
              Aún no tienes pagos con tarjeta.
            </p>
          ) : (
            <div className="mt-6 space-y-4">
              {cardOrders.map((order) => (
                <article key={order.id} className="rounded-lg border border-obsidian/10 bg-white p-5">
                  <div className="flex flex-wrap items-start justify-between gap-3">
                    <div>
                      <h3 className="font-display text-xl font-semibold">{order.excursionName}</h3>
                      <p className="mt-1 font-mono text-xs text-obsidian/50">{order.orderCode}</p>
                    </div>
                    <OrderStatusBadge status={order.status} />
                  </div>
                  <dl className="mt-4 grid gap-3 text-sm sm:grid-cols-2">
                    <div>
                      <dt className="text-obsidian/55">Personas</dt>
                      <dd className="font-semibold">{order.numberOfPeople}</dd>
                    </div>
                    <div>
                      <dt className="text-obsidian/55">Total</dt>
                      <dd className="font-semibold">{formatMoney(order.totalMxn)}</dd>
                    </div>
                  </dl>
                  {order.status === "PAID" ? (
                    <p className="mt-4 rounded bg-maiz/20 p-3 text-sm text-obsidian/80">
                      Pago recibido. El proveedor está agendando tu cita; recibirás un correo cuando quede confirmada.
                    </p>
                  ) : null}
                  {order.status === "PENDING_PARTICIPANT_REVIEW" ? (
                    <p className="mt-4 rounded bg-jacaranda/10 p-3 text-sm text-obsidian/80">
                      Tu reservación está en revisión. El administrador validará los datos de cada participante (edad, salud y
                      discapacidad) antes de confirmar los cupos finales.
                    </p>
                  ) : null}
                  {order.status === "PARTIALLY_CONFIRMED" ? (
                    <p className="mt-4 rounded bg-maiz/20 p-3 text-sm text-obsidian/80">
                      Reservación confirmada parcialmente. Algunos participantes no pudieron ser aceptados; el reembolso correspondiente
                      será procesado por el equipo.
                    </p>
                  ) : null}
                  {order.status === "PAID" || order.status === "CONFIRMED" || order.status === "PARTIALLY_CONFIRMED" || order.status === "CANCEL_REQUESTED" || order.status === "RESCHEDULE_REQUESTED" || order.status === "RESCHEDULE_APPROVED" ? (
                    <div className="mt-4 border-t border-obsidian/10 pt-4">
                      <TouristOrderActions orderCode={order.orderCode} status={order.status} slotDate={order.slotDate} />
                    </div>
                  ) : null}
                  {(order.status === "PAID" || order.status === "CONFIRMED" || order.status === "PARTIALLY_CONFIRMED") && (
                    <div className="mt-4 border-t border-obsidian/10 pt-4">
                      <TipButton
                        orderCode={order.orderCode}
                        providerName={order.providerName}
                        providerWallet={order.providerWallet}
                        tippedMxn={order.tippedMxn}
                      />
                    </div>
                  )}
                </article>
              ))}
            </div>
          )}
        </div>

        <div className="mt-12">
          <h2 className="font-display text-3xl font-semibold">Pagos con wallet</h2>
          <p className="mt-1 text-sm text-obsidian/60">
            Fondos enviados al contrato{" "}
            <a href={`${BLOCK_EXPLORER_URL}/address/${CONTRACT_ADDRESS}`} target="_blank" rel="noreferrer" className="inline-flex items-center gap-1 font-mono text-chinampa underline">
              {CONTRACT_ADDRESS.slice(0, 6)}…{CONTRACT_ADDRESS.slice(-4)} <ExternalLink size={13} />
            </a>{" "}
            en {CHAIN_LABEL}.
          </p>

          {cryptoOrders.length === 0 ? (
            <p className="mt-6 rounded-lg border border-dashed border-obsidian/20 p-6 text-center text-obsidian/55">
              Aún no tienes pagos con wallet.
            </p>
          ) : (
            <div className="mt-6 space-y-4">
              {cryptoOrders.map((order) => (
                <article key={order.id} className="rounded-lg border border-obsidian/10 bg-white p-5">
                  <div className="flex flex-wrap items-start justify-between gap-3">
                    <div>
                      <h3 className="font-display text-xl font-semibold">{order.excursionName}</h3>
                      <p className="mt-1 font-mono text-xs text-obsidian/50">{order.orderCode}</p>
                    </div>
                    <OrderStatusBadge status={order.status} />
                  </div>
                  <dl className="mt-4 grid gap-3 text-sm sm:grid-cols-3">
                    <div>
                      <dt className="text-obsidian/55">Personas</dt>
                      <dd className="font-semibold">{order.numberOfPeople}</dd>
                    </div>
                    <div>
                      <dt className="text-obsidian/55">Total</dt>
                      <dd className="font-semibold">
                        {formatMoney(order.totalMxn)}
                        {order.cryptoAmount ? ` · ${order.cryptoAmount} ETH` : ""}
                      </dd>
                    </div>
                    <div>
                      <dt className="text-obsidian/55">Pago on-chain</dt>
                      <dd>
                        {order.txHash ? (
                          <a href={txExplorerUrl(order.txHash)} target="_blank" rel="noreferrer" className="inline-flex items-center gap-1 font-semibold text-chinampa underline">
                            Ver tx <ExternalLink size={13} />
                          </a>
                        ) : (
                          "—"
                        )}
                      </dd>
                    </div>
                  </dl>
                  <div className="mt-4 border-t border-obsidian/10 pt-4 space-y-4">
                    {order.status === "PAID" ? (
                    <p className="mt-4 rounded bg-maiz/20 p-3 text-sm text-obsidian/80">
                      Pago recibido. El proveedor está agendando tu cita; recibirás un correo cuando quede confirmada.
                    </p>
                  ) : null}
                  {order.status === "PENDING_PARTICIPANT_REVIEW" ? (
                      <p className="rounded bg-jacaranda/10 p-3 text-sm text-obsidian/80">
                        En revisión de participantes. Te avisaremos cuando se confirme quién puede asistir al recorrido.
                      </p>
                    ) : null}
                    {order.status === "PARTIALLY_CONFIRMED" ? (
                      <p className="rounded bg-maiz/20 p-3 text-sm text-obsidian/80">
                        Confirmación parcial: algunos participantes fueron rechazados y se procesará el reembolso de esos cupos.
                      </p>
                    ) : null}
                    {order.status === "REFUNDED" ? (
                      <div className="flex flex-wrap items-center gap-3 text-sm">
                        <span className="font-semibold text-jacaranda">Reembolsado a tu wallet</span>
                        {order.refundTxHash && (
                          <a href={txExplorerUrl(order.refundTxHash)} target="_blank" rel="noreferrer" className="inline-flex items-center gap-1 text-chinampa underline">
                            Ver reembolso <ExternalLink size={14} />
                          </a>
                        )}
                      </div>
                    ) : (
                      <>
                        {(order.status === "PAID" || order.status === "CONFIRMED" || order.status === "PARTIALLY_CONFIRMED") && (
                          <RequestRefundButton orderCode={order.orderCode} requested={false} />
                        )}
                        {order.status === "REFUND_REQUESTED" && (
                          <p className="text-sm font-semibold text-tezontle">Reembolso solicitado — en revisión</p>
                        )}
                        {(order.status === "PAID" || order.status === "CONFIRMED" || order.status === "PARTIALLY_CONFIRMED" || order.status === "CANCEL_REQUESTED" || order.status === "RESCHEDULE_REQUESTED" || order.status === "RESCHEDULE_APPROVED") && (
                          <TouristOrderActions orderCode={order.orderCode} status={order.status} slotDate={order.slotDate} />
                        )}
                        {(order.status === "PAID" || order.status === "CONFIRMED" || order.status === "PARTIALLY_CONFIRMED") && (
                          <TipButton
                            orderCode={order.orderCode}
                            providerName={order.providerName}
                            providerWallet={order.providerWallet}
                            tippedMxn={order.tippedMxn}
                          />
                        )}
                      </>
                    )}
                  </div>
                </article>
              ))}
            </div>
          )}
        </div>
      </section>
    </main>
  );
}

function PanelCard({ icon, title, text }: { icon: React.ReactNode; title: string; text: string }) {
  return (
    <article className="rounded-lg border border-obsidian/10 bg-white p-6">
      <div className="grid size-12 place-items-center rounded bg-cantera text-chinampa">{icon}</div>
      <h2 className="mt-5 font-display text-2xl font-semibold">{title}</h2>
      <p className="mt-2 leading-7 text-obsidian/70">{text}</p>
    </article>
  );
}
