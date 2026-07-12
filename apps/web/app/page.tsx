import ReactDOM from "react-dom";
import Link from "next/link";
import { ArrowRight } from "lucide-react";
import { ActivityCard } from "@/components/ActivityCard";
import { Header } from "@/components/Header";
import { HeroMotion } from "@/components/HeroMotion";
import { LiveWeatherCard } from "@/components/LiveWeatherCard";
import { PageIntro } from "@/components/PageIntro";
import { ScrollRouteOverlay } from "@/components/ScrollRouteOverlay";
import { ScrollReveal } from "@/components/ScrollReveal";
import { getRecommendedActivities } from "@/lib/activities";
import { pickSeasonalHighlights, seasonDescription, seasonForDate, seasonLabel } from "@/lib/seasons";
import { getSessionRole } from "@/lib/session";
import { getWeather, todayCdmx } from "@/lib/weather";

// Debe coincidir con la url del background en `.weather-map` (globals.css) para
// que el preload sea reutilizado por el navegador y acelere el LCP del hero.
const HERO_BG_URL =
  "https://images.unsplash.com/photo-1585464231875-d9ef1f5ad396?auto=format&fit=crop&w=1600&q=62";

export default async function HomePage() {
  ReactDOM.preconnect("https://images.unsplash.com");
  ReactDOM.preload(HERO_BG_URL, { as: "image", fetchPriority: "high" });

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
      <PageIntro />
      <Header />
      <section className="weather-map min-h-[88vh] text-white">
        <ScrollRouteOverlay />
        <HeroMotion className="mx-auto grid max-w-7xl gap-10 px-4 pb-20 pt-14 sm:px-6 lg:min-h-[88vh] lg:grid-cols-[1.04fr_0.96fr] lg:px-8 lg:py-16">
          <div className="flex flex-col justify-end pt-16">
            <p data-hero="line" className="font-mono text-sm uppercase tracking-[0.28em] text-white/74">Ciudad de México según el clima</p>
            <h1 className="hero-title-mask mt-5 max-w-5xl font-display text-6xl font-semibold leading-[0.88] tracking-tight sm:text-7xl lg:text-8xl">
              <span className="hero-word">Xantus Tours and Travels</span>
            </h1>
            <p data-hero="line" className="mt-7 max-w-2xl text-xl leading-9 text-white/84">
              Excursiones elegidas por clima, fecha y perfil. Reserva experiencias reales con pago por tarjeta o wallet testnet.
            </p>
            <div data-hero="cta" className="mt-9 flex flex-col gap-3 sm:flex-row">
              <Link href="/actividades" data-magnetic className="inline-flex items-center justify-center gap-2 rounded-full bg-maiz px-6 py-3.5 font-semibold text-obsidian shadow-soft transition hover:bg-papel">
                Ver actividades
                <ArrowRight aria-hidden="true" size={18} />
              </Link>
              {role ? (
                <Link href={accountHref} className="inline-flex items-center justify-center rounded-full border border-white/45 px-6 py-3.5 font-semibold text-white transition hover:border-white hover:bg-white/12">
                  Ir a mi cuenta
                </Link>
              ) : (
                <Link href="/login" className="inline-flex items-center justify-center rounded-full border border-white/45 px-6 py-3.5 font-semibold text-white transition hover:border-white hover:bg-white/12">
                  Iniciar sesión
                </Link>
              )}
            </div>
          </div>
          <div data-hero="card">
            <LiveWeatherCard initialWeather={weather} />
          </div>
        </HeroMotion>
      </section>

      <section className="mx-auto max-w-7xl px-4 py-20 sm:px-6 lg:px-8">
        <ScrollReveal className="flex flex-col justify-between gap-4 sm:flex-row sm:items-end">
          <div>
            <p className="font-mono text-xs uppercase tracking-[0.22em] text-chinampa">Temporada: {season}</p>
            <h2 className="mt-3 max-w-3xl font-display text-5xl font-semibold leading-[0.95] tracking-tight">Experiencias de {season} en Ciudad de México</h2>
            <p className="mt-2 max-w-2xl text-sm text-obsidian/65">{seasonDescription(seasonKey)}</p>
          </div>
          <Link href="/actividades" className="inline-flex items-center gap-2 rounded-full border border-chinampa/20 px-4 py-2 font-semibold text-chinampa transition hover:border-chinampa hover:bg-chinampa hover:text-white">
            Catálogo completo
            <ArrowRight aria-hidden="true" size={18} />
          </Link>
        </ScrollReveal>
        <div className="mt-8 grid auto-rows-fr gap-6 md:grid-cols-3">
          {activities.map((activity, index) => (
            <ScrollReveal key={activity.id} delay={100 + index * 80} className="h-full">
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
