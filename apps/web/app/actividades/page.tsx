import { ActivityCard } from "@/components/ActivityCard";
import { CatalogFilters } from "@/components/CatalogFilters";
import { Header } from "@/components/Header";
import { ScrollReveal } from "@/components/ScrollReveal";
import { getActivities, getRecommendedActivities } from "@/lib/activities";
import { getLocation, getLocations } from "@/lib/locations";
import { seasonDescription, seasonForDate, seasonLabel, sortActivitiesBySeason } from "@/lib/seasons";
import { getSessionUser } from "@/lib/session";
import { getWeather, todayCdmx } from "@/lib/weather";

export default async function ActivitiesPage({ searchParams }: { searchParams?: Promise<{ date?: string; state?: string; people?: string }> }) {
  const params = await searchParams;
  const user = await getSessionUser();

  if (user?.role === "PROVIDER") {
    const activities = await getActivities({ providerUserId: user.id });
    return (
      <main>
        <Header />
        <section className="mx-auto max-w-7xl px-4 py-10 sm:px-6 lg:px-8">
          <ScrollReveal>
            <p className="font-mono text-xs uppercase text-chinampa">Panel proveedor</p>
            <h1 className="mt-2 font-display text-4xl font-semibold">Tus actividades publicadas</h1>
            <p className="mt-3 max-w-2xl text-obsidian/70">Sin filtros. Aquí solo ves lo que ofreces a turistas.</p>
          </ScrollReveal>
          <div className="mt-8 grid gap-6 md:grid-cols-2 xl:grid-cols-3">
            {activities.map((activity, index) => (
              <ScrollReveal key={activity.id} delay={80 + index * 50}>
                <ActivityCard activity={activity} showRecommendationBadge={false} detailHref={`/proveedor/actividades/${activity.id}`} detailLabel="Editar actividad" />
              </ScrollReveal>
            ))}
          </div>
          {activities.length === 0 && <p className="mt-8 rounded bg-white p-5 text-obsidian/70">No tienes actividades asignadas.</p>}
        </section>
      </main>
    );
  }

  const date = params?.date ?? todayCdmx();
  const [location, locations] = await Promise.all([getLocation(params?.state), getLocations()]);
  const people = Math.max(1, Math.min(20, Number(params?.people ?? 1) || 1));
  const weather = await getWeather(date, false, location);
  const seasonKey = seasonForDate(date);
  const season = seasonLabel(seasonKey);
  const activities = sortActivitiesBySeason(
    (
      await getRecommendedActivities(
        weather,
        { state: location.key, people, date },
        user?.role === "TOURIST"
          ? {
              age: user.age,
              medicalConditions: user.medicalConditions,
              physicalCondition: user.physicalCondition
            }
          : null
      )
    ).filter((activity) => ["HIGHLY_RECOMMENDED", "RECOMMENDED", "ACCEPTABLE"].includes(activity.recommendation)),
    seasonKey
  );

  return (
    <main>
      <Header />
      <section className="mx-auto max-w-7xl px-4 py-10 sm:px-6 lg:px-8">
        <div className="grid gap-6 lg:grid-cols-[280px_1fr]">
          <ScrollReveal>
            <aside className="h-fit rounded-lg border border-obsidian/10 bg-white/92 p-5 shadow-soft backdrop-blur">
            <p className="font-mono text-xs uppercase text-obsidian/55">Filtros</p>
            <CatalogFilters date={date} state={location.key} people={people} minDate={todayCdmx()} locations={locations} />
            <div className="mt-6 rounded bg-cantera/70 p-4 text-sm">
              <p className="text-xs font-semibold uppercase text-obsidian/55">{location.label}</p>
              <p className="font-semibold">{weather.condition}</p>
              <p className="mt-1 text-obsidian/65">
                {weather.temperature}°C, lluvia {weather.rainProbability}%.
              </p>
            </div>
            </aside>
          </ScrollReveal>
          <div>
            <ScrollReveal>
              <p className="font-mono text-xs uppercase text-chinampa">Temporada: {season}</p>
              <h1 className="mt-2 font-display text-4xl font-semibold">Actividades disponibles en {season}</h1>
              <p className="mt-3 max-w-2xl text-obsidian/70">
                {seasonDescription(seasonKey)} Ordenadas por temporada y compatibilidad climática para la fecha seleccionada.
              </p>
            </ScrollReveal>
            <div className="mt-8 grid gap-6 md:grid-cols-2 xl:grid-cols-3">
              {activities.map((activity, index) => (
                <ScrollReveal key={activity.id} delay={80 + index * 50}>
                  <ActivityCard activity={activity} showRecommendationBadge={false} detailHref={`/actividades/${activity.slug}`} />
                </ScrollReveal>
              ))}
            </div>
            {activities.length === 0 && <p className="mt-8 rounded bg-white p-5 text-obsidian/70">No hay actividades recomendadas para esos filtros.</p>}
          </div>
        </div>
      </section>
    </main>
  );
}
