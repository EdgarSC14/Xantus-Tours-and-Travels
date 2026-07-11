import Image from "next/image";
import Link from "next/link";
import { notFound } from "next/navigation";
import { Header } from "@/components/Header";
import { formatDuration, formatMoney } from "@/lib/format";
import { getExcursionBySlug } from "@/lib/activities";
import { getSessionUser } from "@/lib/session";

export default async function ExcursionPage({ params, searchParams }: { params: Promise<{ slug: string }>; searchParams?: Promise<{ compra?: string }> }) {
  const [{ slug }, query, user] = await Promise.all([params, searchParams, getSessionUser()]);
  const excursion = await getExcursionBySlug(slug);
  if (!excursion) notFound();

  return (
    <main>
      <Header />
      <section className="mx-auto max-w-7xl px-4 py-10 sm:px-6 lg:px-8">
        <Link href="/actividades" className="text-sm font-semibold text-chinampa">Volver al catálogo</Link>
        {query?.compra === "ok" && <p className="mt-5 rounded bg-chinampa px-4 py-3 font-semibold text-white">Compra registrada. Pago pendiente.</p>}
        <div className="mt-6 grid gap-8 lg:grid-cols-[1fr_360px]">
          <article className="overflow-hidden rounded-lg border border-obsidian/10 bg-white">
            <div className="relative aspect-[16/9]">
              <Image src={excursion.imageUrl} alt={excursion.name} fill sizes="(min-width: 1024px) 70vw, 100vw" className="object-cover" />
            </div>
            <div className="space-y-6 p-6">
              <div>
                <p className="font-mono text-xs uppercase text-chinampa">{excursion.category} · {excursion.state}</p>
                <h1 className="mt-2 font-display text-4xl font-semibold">{excursion.name}</h1>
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

          <aside className="h-fit rounded-lg border border-obsidian/10 bg-white p-6">
            <p className="font-mono text-xs uppercase text-obsidian/55">Comprar excursión</p>
            <p className="mt-2 font-display text-4xl font-semibold">{formatMoney(excursion.pricePerPerson)}</p>
            <p className="text-sm text-obsidian/55">por persona</p>
            {user ? (
              <form action="/api/excursion-orders" method="post" className="mt-6 space-y-4">
                <input type="hidden" name="excursionId" value={excursion.id} />
                <input type="hidden" name="slug" value={excursion.slug} />
                <label className="block text-sm font-semibold">
                  Personas
                  <input className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2" type="number" name="numberOfPeople" min={excursion.minPeople} max={excursion.maxPeople} defaultValue={excursion.minPeople} />
                </label>
                <label className="block text-sm font-semibold">
                  Pago
                  <select className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2" name="paymentMethod" defaultValue="CARD">
                    <option value="CARD">Tarjeta sandbox</option>
                    <option value="CRYPTO">Wallet testnet</option>
                  </select>
                </label>
                <button className="w-full rounded bg-obsidian px-5 py-3 font-semibold text-white">Comprar</button>
              </form>
            ) : (
              <Link href="/login" className="mt-6 block rounded bg-obsidian px-5 py-3 text-center font-semibold text-white">Inicia sesión para comprar</Link>
            )}
          </aside>
        </div>
      </section>
    </main>
  );
}

function Info({ label, value }: { label: string; value: string }) {
  return (
    <div className="rounded bg-cantera/50 p-4">
      <dt className="text-sm text-obsidian/55">{label}</dt>
      <dd className="mt-1 font-semibold">{value}</dd>
    </div>
  );
}
