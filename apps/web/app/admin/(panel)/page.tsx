import Link from "next/link";
import { CalendarDays, Users, Wrench } from "lucide-react";
import { ScrollReveal } from "@/components/ScrollReveal";
import { OrderStatusBadge } from "@/components/admin/OrderStatusBadge";
import { getAdminOrders, getAdminStats, getUpcomingOrders, getUpcomingSlots } from "@/lib/admin";
import { formatMoney } from "@/lib/format";

export default async function AdminDashboardPage() {
  const [stats, upcomingSlots, upcomingOrders] = await Promise.all([
    getAdminStats(),
    getUpcomingSlots(7),
    getUpcomingOrders(7)
  ]);

  return (
    <>
      <div>
        <p className="font-mono text-xs uppercase text-chinampa">Panel administrador</p>
        <h1 className="mt-2 font-display text-4xl font-semibold">Operación de la plataforma</h1>
        <p className="mt-2 text-sm text-obsidian/60">Cuentas, citas próximas, proveedores y gestión de reservaciones.</p>
      </div>

      <div className="mt-8 grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
        {stats.slice(0, 4).map(([label, value], index) => (
          <ScrollReveal key={label} delay={70 + index * 70}>
            <article className="rounded-lg border border-obsidian/10 bg-white/95 p-5 shadow-soft backdrop-blur">
              <p className="text-sm text-obsidian/60">{label}</p>
              <p className="mt-2 font-display text-4xl font-semibold">{value}</p>
            </article>
          </ScrollReveal>
        ))}
      </div>

      <div className="mt-4 grid gap-4 sm:grid-cols-3">
        {stats.slice(4).map(([label, value], index) => (
          <ScrollReveal key={label} delay={280 + index * 70}>
            <article className="rounded-lg border border-obsidian/10 bg-white/95 p-5 shadow-soft backdrop-blur">
              <p className="text-sm text-obsidian/60">{label}</p>
              <p className="mt-2 font-display text-3xl font-semibold">{value}</p>
            </article>
          </ScrollReveal>
        ))}
      </div>

      <div className="mt-10 grid gap-6 lg:grid-cols-3">
        <ScrollReveal delay={100}>
          <QuickLink icon={<CalendarDays />} title="Citas próximas" text="Salidas programadas y reservaciones de los próximos días." href="/admin/citas" />
        </ScrollReveal>
        <ScrollReveal delay={170}>
          <QuickLink icon={<Users />} title="Proveedores" text="Listado de operadores, excursiones y estado de verificación." href="/admin/proveedores" />
        </ScrollReveal>
        <ScrollReveal delay={240}>
          <QuickLink icon={<Wrench />} title="Operaciones" text="Reembolsos, cancelaciones y reagendado de turistas." href="/admin/operaciones" />
        </ScrollReveal>
      </div>

      <div className="mt-10 grid gap-8 lg:grid-cols-2">
        <section>
          <div className="flex items-center justify-between gap-3">
            <h2 className="font-display text-2xl font-semibold">Salidas próximas (7 días)</h2>
            <Link href="/admin/citas" className="text-sm font-semibold text-chinampa">
              Ver todas
            </Link>
          </div>
          {upcomingSlots.length === 0 ? (
            <p className="mt-4 rounded-lg border border-dashed border-obsidian/20 p-6 text-center text-obsidian/55">
              No hay fechas publicadas en los próximos 7 días.
            </p>
          ) : (
            <div className="mt-4 space-y-3">
              {upcomingSlots.slice(0, 6).map((slot) => (
                <article key={slot.id} className="rounded-lg border border-obsidian/10 bg-white p-4">
                  <div className="flex flex-wrap items-start justify-between gap-2">
                    <div>
                      <p className="font-semibold">{slot.excursionName}</p>
                      <p className="text-sm text-obsidian/60">
                        {slot.providerName} · {slot.stateName}
                      </p>
                    </div>
                    <p className="font-mono text-sm font-semibold text-chinampa">{slot.slotDate}</p>
                  </div>
                  <p className="mt-2 text-sm text-obsidian/55">{slot.availablePlaces} lugares disponibles</p>
                </article>
              ))}
            </div>
          )}
        </section>

        <section>
          <div className="flex items-center justify-between gap-3">
            <h2 className="font-display text-2xl font-semibold">Reservaciones recientes</h2>
            <Link href="/admin/operaciones" className="text-sm font-semibold text-chinampa">
              Gestionar
            </Link>
          </div>
          {upcomingOrders.length === 0 ? (
            <p className="mt-4 rounded-lg border border-dashed border-obsidian/20 p-6 text-center text-obsidian/55">
              No hay reservaciones activas recientes.
            </p>
          ) : (
            <div className="mt-4 space-y-3">
              {upcomingOrders.slice(0, 6).map((order) => (
                <article key={order.id} className="rounded-lg border border-obsidian/10 bg-white p-4">
                  <div className="flex flex-wrap items-start justify-between gap-2">
                    <div>
                      <p className="font-semibold">{order.excursionName}</p>
                      <p className="text-sm text-obsidian/60">
                        {order.touristName} · {order.numberOfPeople} persona(s)
                      </p>
                    </div>
                    <OrderStatusBadge status={order.status} />
                  </div>
                  <p className="mt-2 text-sm text-obsidian/55">
                    {formatMoney(order.totalMxn)} · {order.slotDate ?? "Sin fecha asignada"}
                  </p>
                </article>
              ))}
            </div>
          )}
        </section>
      </div>
    </>
  );
}

function QuickLink({ icon, title, text, href }: { icon: React.ReactNode; title: string; text: string; href: string }) {
  return (
    <Link href={href} className="block rounded-lg border border-obsidian/10 bg-white p-6 transition hover:border-chinampa/40">
      <div className="grid size-12 place-items-center rounded bg-cantera text-chinampa">{icon}</div>
      <h2 className="mt-5 font-display text-2xl font-semibold">{title}</h2>
      <p className="mt-2 leading-7 text-obsidian/70">{text}</p>
    </Link>
  );
}
