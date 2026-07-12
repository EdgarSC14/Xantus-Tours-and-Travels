import Image from "next/image";
import Link from "next/link";
import { notFound } from "next/navigation";
import { Header } from "@/components/Header";
import { PurchaseBox } from "@/components/PurchaseBox";
import { ScrollReveal } from "@/components/ScrollReveal";
import { formatDuration, formatMoney } from "@/lib/format";
import { getExcursionBySlug } from "@/lib/activities";
import { db } from "@/lib/db";
import { getExcursionSlots } from "@/lib/inventory";
import { getSessionUser } from "@/lib/session";

export default async function ExcursionPage({ params, searchParams }: { params: Promise<{ slug: string }>; searchParams?: Promise<{ compra?: string }> }) {
  const [{ slug }, query, user] = await Promise.all([params, searchParams, getSessionUser()]);
  const excursion = await getExcursionBySlug(slug);
  if (!excursion) notFound();

  const slots = (await getExcursionSlots(excursion.id, { futureOnly: true })).map((slot) => ({ date: slot.date, remaining: slot.remaining }));

  let accountName = "";
  let accountAge: number | null = null;
  if (user) {
    accountAge = user.age;
    const profile = await db().execute({
      sql: "SELECT name, last_name FROM users WHERE id = ? LIMIT 1",
      args: [user.id]
    });
    const row = profile.rows[0];
    if (row) accountName = `${row.name} ${row.last_name}`.trim();
  }

  return (
    <main>
      <Header />
      <section className="mx-auto max-w-7xl px-4 py-14 sm:px-6 lg:px-8">
        <Link href="/actividades" className="inline-flex rounded-full border border-chinampa/20 px-4 py-2 text-sm font-semibold text-chinampa transition hover:border-chinampa hover:bg-chinampa hover:text-white">Volver al catálogo</Link>
        {query?.compra === "paid" && <p className="mt-5 rounded-lg bg-chinampa px-4 py-3 font-semibold text-white">¡Pago con tarjeta confirmado! Revisa tu reservación en Mi cuenta.</p>}
        {query?.compra === "cancel" && <p className="mt-5 rounded-lg bg-maiz/40 px-4 py-3 font-semibold text-obsidian">Pago cancelado. Puedes intentarlo de nuevo cuando quieras.</p>}
        {query?.compra === "error" && <p className="mt-5 rounded-lg bg-red-50 px-4 py-3 font-semibold text-red-700">No se pudo confirmar el pago. Si ya pagaste, contacta soporte con tu código de orden.</p>}
        {query?.compra === "fecha" && <p className="mt-5 rounded-lg bg-maiz/40 px-4 py-3 font-semibold text-obsidian">Selecciona una fecha disponible antes de reservar.</p>}
        {query?.compra === "lleno" && <p className="mt-5 rounded-lg bg-red-50 px-4 py-3 font-semibold text-red-700">Esa fecha ya no tiene cupo disponible. Elige otra fecha.</p>}
        <div className="mt-6 grid gap-8 lg:grid-cols-[1fr_360px]">
          <ScrollReveal>
            <article className="quiet-card overflow-hidden rounded-lg backdrop-blur">
            <div className="relative aspect-[16/9]">
              <Image src={excursion.imageUrl} alt={excursion.name} fill sizes="(min-width: 1024px) 70vw, 100vw" className="object-cover" />
              <div className="absolute inset-0 bg-gradient-to-t from-obsidian/50 via-transparent to-transparent" />
            </div>
            <div className="space-y-6 p-6">
              <div>
                <p className="font-mono text-xs uppercase tracking-[0.22em] text-chinampa">{excursion.category} · {excursion.state}</p>
                <h1 className="mt-3 font-display text-5xl font-semibold leading-none tracking-tight">{excursion.name}</h1>
                <p className="mt-4 leading-8 text-obsidian/75">{excursion.description}</p>
              </div>
              <dl className="grid gap-4 sm:grid-cols-2">
                <Info label="Salida" value={excursion.departureTime} />
                <Info label="Duración" value={formatDuration(excursion.durationMinutes)} />
                <Info label="Punto de encuentro" value={excursion.meetingPoint} />
                <Info label="Dificultad" value={excursion.difficulty} />
                <Info label="Cupo" value={`${excursion.minPeople}-${excursion.maxPeople} personas`} />
                <Info label="Precio menor" value={excursion.childPrice == null ? "No aplica" : formatMoney(excursion.childPrice)} />
              </dl>
              <section>
                <h2 className="font-display text-2xl font-semibold">Incluye</h2>
                <ul className="mt-3 list-disc space-y-2 pl-5 text-obsidian/75">
                  {excursion.includes.map((item) => <li key={item}>{item}</li>)}
                </ul>
              </section>
              {excursion.extraCosts.length > 0 && (
                <section>
                  <h2 className="font-display text-2xl font-semibold">Costos extra</h2>
                  <ul className="mt-3 space-y-2 text-obsidian/75">
                    {excursion.extraCosts.map((cost) => <li key={cost.concept}>{cost.concept}{cost.notes ? `: ${cost.notes}` : ""}</li>)}
                  </ul>
                </section>
              )}
            </div>
            </article>
          </ScrollReveal>

          <ScrollReveal delay={120}>
            <PurchaseBox
              excursionId={excursion.id}
              slug={excursion.slug}
              pricePerPerson={excursion.pricePerPerson}
              minPeople={excursion.minPeople}
              maxPeople={excursion.maxPeople}
              isLoggedIn={Boolean(user)}
              accountName={accountName}
              accountAge={accountAge}
              slots={slots}
            />
          </ScrollReveal>
        </div>
      </section>
    </main>
  );
}

function Info({ label, value }: { label: string; value: string }) {
  return (
    <div className="rounded bg-cantera/40 p-4">
      <dt className="text-sm text-obsidian/55">{label}</dt>
      <dd className="mt-1 font-semibold">{value}</dd>
    </div>
  );
}
