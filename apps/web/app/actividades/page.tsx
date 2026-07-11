import { ActivityCard } from "@/components/ActivityCard";
import { CatalogFilters } from "@/components/CatalogFilters";
import { Header } from "@/components/Header";
import { getRecommendedActivities } from "@/lib/activities";
import { getLocation } from "@/lib/locations";
import { getWeather, todayCdmx } from "@/lib/weather";

export default async function ActivitiesPage({ searchParams }: { searchParams?: Promise<{ date?: string; state?: string; people?: string }> }) {
  const params = await searchParams;
  const date = params?.date ?? todayCdmx();
  const location = getLocation(params?.state);
  const people = Math.max(1, Math.min(20, Number(params?.people ?? 1) || 1));
  const weather = await getWeather(date, false, location.key);
  const activities = (await getRecommendedActivities(weather, { state: location.key, people })).filter((activity) =>
    ["HIGHLY_RECOMMENDED", "RECOMMENDED"].includes(activity.recommendation)
  );

  return (
    <main>
      <Header />
      <section className="mx-auto max-w-7xl px-4 py-10 sm:px-6 lg:px-8">
        <div className="grid gap-6 lg:grid-cols-[280px_1fr]">
          <aside className="h-fit rounded-lg border border-obsidian/10 bg-white p-5">
            <p className="font-mono text-xs uppercase text-obsidian/55">Filtros</p>
            <CatalogFilters date={date} state={location.key} people={people} minDate={todayCdmx()} />
            <div className="mt-6 rounded bg-cantera/70 p-4 text-sm">
              <p className="text-xs font-semibold uppercase text-obsidian/55">{location.label}</p>
              <p className="font-semibold">{weather.condition}</p>
              <p className="mt-1 text-obsidian/65">
                {weather.temperature}°C, lluvia {weather.rainProbability}%.
              </p>
            </div>
          </aside>
          <div>
            <h1 className="font-display text-4xl font-semibold">Actividades disponibles</h1>
            <p className="mt-3 max-w-2xl text-obsidian/70">
              Ordenadas por compatibilidad climática para la fecha seleccionada.
            </p>
            <div className="mt-8 grid gap-6 md:grid-cols-2 xl:grid-cols-3">
              {activities.map((activity) => (
                <ActivityCard key={activity.id} activity={activity} showRecommendationBadge={false} />
              ))}
            </div>
            {activities.length === 0 && <p className="mt-8 rounded bg-white p-5 text-obsidian/70">No hay actividades recomendadas para esos filtros.</p>}
          </div>
        </div>
      </section>
    </main>
  );
}
