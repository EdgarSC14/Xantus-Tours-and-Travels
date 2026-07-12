import Link from "next/link";
import { ArrowRight } from "lucide-react";
import { ActivityCard } from "@/components/ActivityCard";
import { Header } from "@/components/Header";
import { LiveWeatherCard } from "@/components/LiveWeatherCard";
import { ScrollReveal } from "@/components/ScrollReveal";
import { getRecommendedActivities } from "@/lib/activities";
import { pickSeasonalHighlights, seasonDescription, seasonForDate, seasonLabel } from "@/lib/seasons";
import { getSessionRole } from "@/lib/session";
import { getWeather, todayCdmx } from "@/lib/weather";

export default async function HomePage() {
  const weather = await getWeather();
  const seasonKey = seasonForDate(todayCdmx());
  const season = seasonLabel(seasonKey);
  const activities = pickSeasonalHighlights(
    (await getRecommendedActivities(weather)).filter((activity) =>
      ["HIGHLY_RECOMMENDED", "RECOMMENDED", "ACCEPTABLE"].includes(activity.recommendation)
    ),
    seasonKey,
    3
  );
  const role = await getSessionRole();
  const accountHref = role === "PROVIDER" ? "/proveedor" : "/cuenta";

  return (
    <main>
      <Header />
      <section className="weather-map min-h-[calc(100vh-64px)] text-white">
        <div className="mx-auto grid max-w-7xl gap-10 px-4 py-12 sm:px-6 lg:grid-cols-[1.05fr_0.95fr] lg:px-8 lg:py-16">
          <ScrollReveal className="flex flex-col justify-end pt-20">
            <p className="font-mono text-sm uppercase tracking-[0.22em] text-white/78">Ciudad de México según el clima</p>
            <h1 className="mt-5 max-w-4xl font-display text-5xl font-semibold leading-none sm:text-6xl lg:text-7xl">
              Xantus Tours and Travels
            </h1>
            <p className="mt-6 max-w-2xl text-lg leading-8 text-white/84">
              Explora actividades únicas, consulta el clima, reserva tu experiencia y paga con tarjeta sandbox o wallet testnet.
            </p>
            <div className="mt-8 flex flex-col gap-3 sm:flex-row">
              <Link href="/actividades" className="inline-flex items-center justify-center gap-2 rounded bg-maiz px-5 py-3 font-semibold text-obsidian">
                Ver actividades
                <ArrowRight aria-hidden="true" size={18} />
              </Link>
              {role ? (
                <Link href={accountHref} className="inline-flex items-center justify-center rounded border border-white/45 px-5 py-3 font-semibold text-white">
                  Ir a mi cuenta
                </Link>
              ) : (
                <Link href="/login" className="inline-flex items-center justify-center rounded border border-white/45 px-5 py-3 font-semibold text-white">
                  Iniciar sesión
                </Link>
              )}
            </div>
          </ScrollReveal>
          <ScrollReveal delay={120}>
            <LiveWeatherCard initialWeather={weather} />
          </ScrollReveal>
        </div>
      </section>

      <section className="mx-auto max-w-7xl px-4 py-14 sm:px-6 lg:px-8">
        <ScrollReveal className="flex flex-col justify-between gap-4 sm:flex-row sm:items-end">
          <div>
            <p className="font-mono text-xs uppercase text-chinampa">Temporada: {season}</p>
            <h2 className="mt-2 font-display text-4xl font-semibold">Experiencias de {season} en Ciudad de México</h2>
            <p className="mt-2 max-w-2xl text-sm text-obsidian/65">{seasonDescription(seasonKey)}</p>
          </div>
          <Link href="/actividades" className="inline-flex items-center gap-2 font-semibold text-chinampa">
            Catálogo completo
            <ArrowRight aria-hidden="true" size={18} />
          </Link>
        </ScrollReveal>
        <div className="mt-8 grid gap-6 md:grid-cols-3">
          {activities.map((activity, index) => (
            <ScrollReveal key={activity.id} delay={100 + index * 80}>
              <ActivityCard
                activity={activity}
                showRecommendationBadge={false}
                detailHref={`/actividades/${activity.slug}`}
              />
            </ScrollReveal>
          ))}
        </div>
      </section>
    </main>
  );
}
