import { ActivityCard } from "@/components/ActivityCard";
import { Header } from "@/components/Header";
import { getRecommendedActivities } from "@/lib/activities";
import { getWeather, todayCdmx } from "@/lib/weather";

export default async function ActivitiesPage({ searchParams }: { searchParams?: Promise<{ date?: string }> }) {
  const params = await searchParams;
  const date = params?.date ?? todayCdmx();
  const weather = await getWeather(date);
  const activities = await getRecommendedActivities(weather);

  return (
    <main>
      <Header />
      <section className="mx-auto max-w-7xl px-4 py-10 sm:px-6 lg:px-8">
        <div className="grid gap-6 lg:grid-cols-[280px_1fr]">
          <aside className="h-fit rounded-lg border border-obsidian/10 bg-white p-5">
            <p className="font-mono text-xs uppercase text-obsidian/55">Filtros</p>
            <div className="mt-5 space-y-4">
              <form className="block text-sm font-semibold">
                Fecha
                <input className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2" type="date" name="date" defaultValue={date} min={todayCdmx()} />
                <button className="mt-3 w-full rounded bg-obsidian px-4 py-2 font-semibold text-white" type="submit">
                  Actualizar
                </button>
              </form>
              <label className="block text-sm font-semibold">
                Tipo de espacio
                <select className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2" defaultValue="all">
                  <option value="all">Todos</option>
                  <option value="INDOOR">Interior</option>
                  <option value="OUTDOOR">Exterior</option>
                  <option value="MIXED">Mixto</option>
                </select>
              </label>
            </div>
            <div className="mt-6 rounded bg-cantera/70 p-4 text-sm">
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
                <ActivityCard key={activity.id} activity={activity} />
              ))}
            </div>
          </div>
        </div>
      </section>
    </main>
  );
}
