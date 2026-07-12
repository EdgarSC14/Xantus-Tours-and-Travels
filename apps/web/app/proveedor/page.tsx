import { CalendarPlus, CircleDollarSign, ClipboardCheck, Plus } from "lucide-react";
import { redirect } from "next/navigation";
import { Header } from "@/components/Header";
import { ScrollReveal } from "@/components/ScrollReveal";
import { db } from "@/lib/db";
import { getProviderStats } from "@/lib/dashboard";
import { getLocations } from "@/lib/locations";
import { getSessionUser } from "@/lib/session";

export default async function ProviderPage({ searchParams }: { searchParams?: Promise<{ ok?: string; error?: string; edit?: string }> }) {
  const [stats, locations, params, user] = await Promise.all([getProviderStats(), getLocations(), searchParams, getSessionUser()]);
  if (!user || user.role !== "PROVIDER") redirect("/login");

  return (
    <main>
      <Header />
      <section className="mx-auto max-w-7xl px-4 py-10 sm:px-6 lg:px-8">
        <div className="flex flex-col justify-between gap-4 sm:flex-row sm:items-center">
          <div>
            <p className="font-mono text-xs uppercase text-chinampa">Panel proveedor</p>
            <h1 className="mt-2 font-display text-4xl font-semibold">Operación del día</h1>
          </div>
          <a href="#nueva-actividad" className="inline-flex items-center justify-center gap-2 rounded bg-obsidian px-5 py-3 font-semibold text-white">
            <Plus aria-hidden="true" size={18} />
            Crear actividad
          </a>
        </div>
        {params?.ok === "1" && <p className="mt-4 rounded bg-chinampa px-4 py-3 text-sm font-semibold text-white">Actividad creada correctamente.</p>}
        {params?.ok === "updated" && <p className="mt-4 rounded bg-chinampa px-4 py-3 text-sm font-semibold text-white">Actividad actualizada correctamente.</p>}
        {params?.ok === "deleted" && <p className="mt-4 rounded bg-chinampa px-4 py-3 text-sm font-semibold text-white">Actividad eliminada correctamente.</p>}
        {params?.error && <p className="mt-4 rounded bg-tezontle px-4 py-3 text-sm font-semibold text-white">No se pudo guardar cambio. Revisa datos.</p>}
        <div className="mt-8 grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
          {stats.map(([label, value], index) => (
            <ScrollReveal key={label} delay={70 + index * 70}>
              <article className="rounded-lg border border-obsidian/10 bg-white/95 p-5 shadow-soft backdrop-blur">
                <p className="text-sm text-obsidian/60">{label}</p>
                <p className="mt-2 font-display text-4xl font-semibold">{value}</p>
              </article>
            </ScrollReveal>
          ))}
        </div>
        <div className="mt-8 grid gap-6 lg:grid-cols-3">
          <ScrollReveal delay={100}>
            <Task icon={<CalendarPlus />} title="Calendario" text="Agrega fechas, bloquea horarios y ajusta capacidad por salida." />
          </ScrollReveal>
          <ScrollReveal delay={170}>
            <Task icon={<ClipboardCheck />} title="Reservaciones" text="Consulta asistentes, confirma asistencia y marca experiencias completadas." />
          </ScrollReveal>
          <ScrollReveal delay={240}>
            <Task icon={<CircleDollarSign />} title="Pagos" text="Revisa pagos sandbox y transacciones blockchain verificadas." />
          </ScrollReveal>
        </div>

        <ScrollReveal className="mt-10">
          <article id="nueva-actividad" className="rounded-lg border border-obsidian/10 bg-white/95 p-6 shadow-soft backdrop-blur">
            <h2 className="font-display text-3xl font-semibold">Nueva actividad</h2>
            <p className="mt-2 text-sm text-obsidian/65">Carga datos base, imagen y cupos por fecha.</p>
            <form action="/api/provider/excursions" method="post" className="mt-6 grid gap-4 md:grid-cols-2">
              <label className="text-sm font-semibold">
                Nombre
                <input className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2" name="name" required />
              </label>
              <label className="text-sm font-semibold">
                Estado
                <select className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2" name="state_key" required>
                  {locations.map((location) => (
                    <option key={location.key} value={location.key}>
                      {location.label}
                    </option>
                  ))}
                </select>
              </label>
              <label className="text-sm font-semibold">
                Tipo
                <input className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2" name="tour_type" defaultValue="Experiencia" required />
              </label>
              <label className="text-sm font-semibold">
                Dificultad
                <select className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2" name="difficulty" defaultValue="Facil">
                  <option>Facil</option>
                  <option>Media</option>
                  <option>Alta</option>
                </select>
              </label>
              <label className="text-sm font-semibold">
                Precio por persona (MXN)
                <input className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2" name="adult_price" type="number" min={1} required />
              </label>
              <label className="text-sm font-semibold">
                Duración (minutos)
                <input className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2" name="duration_minutes" type="number" min={30} defaultValue={180} required />
              </label>
              <label className="text-sm font-semibold">
                Mínimo personas
                <input className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2" name="min_people" type="number" min={1} defaultValue={1} required />
              </label>
              <label className="text-sm font-semibold">
                Máximo personas
                <input className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2" name="max_people" type="number" min={1} defaultValue={12} required />
              </label>
              <label className="text-sm font-semibold md:col-span-2">
                Punto de encuentro
                <input className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2" name="meeting_point" required />
              </label>
              <label className="text-sm font-semibold md:col-span-2">
                URL imagen ilustrativa
                <input className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2" name="image" type="url" placeholder="https://..." required />
              </label>
              <label className="text-sm font-semibold md:col-span-2">
                ¿De qué trata?
                <textarea className="mt-2 min-h-28 w-full rounded border border-obsidian/15 px-3 py-2" name="description" required />
              </label>
              <label className="text-sm font-semibold md:col-span-2">
                Fechas y cupos (una por línea)
                <textarea
                  className="mt-2 min-h-28 w-full rounded border border-obsidian/15 px-3 py-2 font-mono text-sm"
                  name="available_dates"
                  placeholder={"2026-08-10:12\n2026-08-11:20"}
                  required
                />
              </label>
              <label className="text-sm font-semibold md:col-span-2">
                Notas adicionales
                <textarea className="mt-2 min-h-20 w-full rounded border border-obsidian/15 px-3 py-2" name="notes" />
              </label>
              <button className="md:col-span-2 rounded bg-chinampa px-5 py-3 font-semibold text-white">Publicar actividad</button>
            </form>
          </article>
        </ScrollReveal>

        <ScrollReveal className="mt-10" delay={120}>
          <ProviderActivities locations={locations} providerUserId={user.id} editId={params?.edit} />
        </ScrollReveal>
      </section>
    </main>
  );
}

async function ProviderActivities({
  providerUserId,
  locations,
  editId
}: {
  providerUserId: string;
  locations: Array<{ key: string; label: string }>;
  editId?: string;
}) {
  const result = await db().execute({
    sql: `
      SELECT
        e.id,
        e.name,
        e.description,
        e.tour_type,
        e.difficulty,
        e.adult_price,
        COALESCE(e.duration_hours, 3) * 60 AS duration_minutes,
        COALESCE(e.min_people, 1) AS min_people,
        COALESCE(e.max_people, 12) AS max_people,
        e.meeting_point,
        e.image,
        COALESCE(e.notes, '') AS notes,
        s.key AS state_key,
        COALESCE(
          (
            SELECT GROUP_CONCAT(slot_date || ':' || available_places, '\n')
            FROM excursion_date_slots
            WHERE excursion_id = e.id
            ORDER BY slot_date
          ),
          ''
        ) AS available_dates
      FROM excursions e
      JOIN states s ON s.id = e.state_id
      WHERE e.provider_user_id = ?
      ORDER BY e.updated_at DESC
    `,
    args: [providerUserId]
  });

  return (
    <article className="rounded-lg border border-obsidian/10 bg-white/95 p-6 shadow-soft backdrop-blur">
      <h2 className="font-display text-3xl font-semibold">Tus actividades</h2>
      <p className="mt-2 text-sm text-obsidian/65">Edita servicio, disponibilidad y elimina cuando lo necesites.</p>
      <div className="mt-6 space-y-6">
        {result.rows.length === 0 ? (
          <p className="rounded bg-cantera/70 p-4 text-sm text-obsidian/75">Aún no tienes actividades asignadas.</p>
        ) : (
          result.rows.map((row) => (
            <form
              key={String(row.id)}
              id={`actividad-${row.id}`}
              action={`/api/provider/excursions/${row.id}`}
              method="post"
              className={`grid gap-3 rounded border p-4 md:grid-cols-2 ${
                editId === String(row.id) ? "border-chinampa bg-cantera/30" : "border-obsidian/10"
              }`}
            >
              <label className="text-sm font-semibold">
                Nombre
                <input className="mt-1 w-full rounded border border-obsidian/15 px-3 py-2" name="name" defaultValue={String(row.name)} required />
              </label>
              <label className="text-sm font-semibold">
                Estado
                <select className="mt-1 w-full rounded border border-obsidian/15 px-3 py-2" name="state_key" defaultValue={String(row.state_key)} required>
                  {locations.map((location) => (
                    <option key={location.key} value={location.key}>
                      {location.label}
                    </option>
                  ))}
                </select>
              </label>
              <label className="text-sm font-semibold">
                Tipo
                <input className="mt-1 w-full rounded border border-obsidian/15 px-3 py-2" name="tour_type" defaultValue={String(row.tour_type ?? "Experiencia")} required />
              </label>
              <label className="text-sm font-semibold">
                Dificultad
                <input className="mt-1 w-full rounded border border-obsidian/15 px-3 py-2" name="difficulty" defaultValue={String(row.difficulty ?? "Facil")} required />
              </label>
              <label className="text-sm font-semibold">
                Precio
                <input className="mt-1 w-full rounded border border-obsidian/15 px-3 py-2" name="adult_price" type="number" min={1} defaultValue={Number(row.adult_price)} required />
              </label>
              <label className="text-sm font-semibold">
                Duración (minutos)
                <input className="mt-1 w-full rounded border border-obsidian/15 px-3 py-2" name="duration_minutes" type="number" min={30} defaultValue={Number(row.duration_minutes)} required />
              </label>
              <label className="text-sm font-semibold">
                Mínimo personas
                <input className="mt-1 w-full rounded border border-obsidian/15 px-3 py-2" name="min_people" type="number" min={1} defaultValue={Number(row.min_people)} required />
              </label>
              <label className="text-sm font-semibold">
                Máximo personas
                <input className="mt-1 w-full rounded border border-obsidian/15 px-3 py-2" name="max_people" type="number" min={1} defaultValue={Number(row.max_people)} required />
              </label>
              <label className="text-sm font-semibold md:col-span-2">
                Punto de encuentro
                <input className="mt-1 w-full rounded border border-obsidian/15 px-3 py-2" name="meeting_point" defaultValue={String(row.meeting_point ?? "")} required />
              </label>
              <label className="text-sm font-semibold md:col-span-2">
                URL imagen
                <input className="mt-1 w-full rounded border border-obsidian/15 px-3 py-2" name="image" type="url" defaultValue={String(row.image ?? "")} required />
              </label>
              <label className="text-sm font-semibold md:col-span-2">
                Descripción
                <textarea className="mt-1 min-h-24 w-full rounded border border-obsidian/15 px-3 py-2" name="description" defaultValue={String(row.description ?? "")} required />
              </label>
              <label className="text-sm font-semibold md:col-span-2">
                Fechas y cupos
                <textarea className="mt-1 min-h-24 w-full rounded border border-obsidian/15 px-3 py-2 font-mono text-sm" name="available_dates" defaultValue={String(row.available_dates ?? "")} placeholder={"2026-08-10:12\n2026-08-11:20"} />
              </label>
              <label className="text-sm font-semibold md:col-span-2">
                Notas
                <textarea className="mt-1 min-h-20 w-full rounded border border-obsidian/15 px-3 py-2" name="notes" defaultValue={String(row.notes ?? "")} />
              </label>
              <div className="flex gap-3 md:col-span-2">
                <button name="action" value="update" className="rounded bg-chinampa px-4 py-2 font-semibold text-white">
                  Guardar cambios
                </button>
                <button
                  name="action"
                  value="delete"
                  className="rounded bg-tezontle px-4 py-2 font-semibold text-white"
                  formAction={`/api/provider/excursions/${row.id}`}
                >
                  Eliminar
                </button>
              </div>
            </form>
          ))
        )}
      </div>
    </article>
  );
}

function Task({ icon, title, text }: { icon: React.ReactNode; title: string; text: string }) {
  return (
    <article className="rounded-lg border border-obsidian/10 bg-white p-6">
      <div className="grid size-12 place-items-center rounded bg-cantera text-chinampa">{icon}</div>
      <h2 className="mt-5 font-display text-2xl font-semibold">{title}</h2>
      <p className="mt-2 leading-7 text-obsidian/70">{text}</p>
    </article>
  );
}
