import Link from "next/link";
import { notFound, redirect } from "next/navigation";
import { ArrowLeft } from "lucide-react";
import { DateSlotsPicker } from "@/components/DateSlotsPicker";
import { Header } from "@/components/Header";
import { db } from "@/lib/db";
import { getLocations } from "@/lib/locations";
import { getSessionUser } from "@/lib/session";

export default async function EditActivityPage({
  params,
  searchParams
}: {
  params: Promise<{ id: string }>;
  searchParams?: Promise<{ ok?: string; error?: string }>;
}) {
  const [{ id }, query, user, locations] = await Promise.all([params, searchParams, getSessionUser(), getLocations()]);
  if (!user || user.role !== "PROVIDER") redirect("/login");

  const excursionId = Number(id);
  if (!Number.isInteger(excursionId) || excursionId < 1) notFound();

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
            SELECT GROUP_CONCAT(slot_date || ':' || available_places, char(10))
            FROM excursion_date_slots
            WHERE excursion_id = e.id
          ),
          ''
        ) AS available_dates
      FROM excursions e
      JOIN states s ON s.id = e.state_id
      WHERE e.id = ? AND e.provider_user_id = ?
      LIMIT 1
    `,
    args: [excursionId, user.id]
  });

  const row = result.rows[0];
  if (!row) notFound();

  const returnTo = `/proveedor/actividades/${excursionId}`;

  return (
    <main>
      <Header />
      <section className="mx-auto max-w-3xl px-4 py-10 sm:px-6 lg:px-8">
        <Link href="/actividades" className="inline-flex items-center gap-2 text-sm font-semibold text-chinampa">
          <ArrowLeft aria-hidden="true" size={16} />
          Volver a tus actividades
        </Link>

        <div className="mt-4">
          <p className="font-mono text-xs uppercase text-chinampa">Editar actividad</p>
          <h1 className="mt-2 font-display text-4xl font-semibold">{String(row.name)}</h1>
        </div>

        {query?.ok === "updated" && (
          <p className="mt-6 rounded bg-chinampa px-4 py-3 text-sm font-semibold text-white">Actividad actualizada correctamente.</p>
        )}
        {query?.error && (
          <p className="mt-6 rounded bg-tezontle px-4 py-3 text-sm font-semibold text-white">No se pudo guardar el cambio. Revisa los datos.</p>
        )}

        <form action={`/api/provider/excursions/${excursionId}`} method="post" className="mt-8 grid gap-4 md:grid-cols-2">
          <input type="hidden" name="redirect_to" value={returnTo} />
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
            <select className="mt-1 w-full rounded border border-obsidian/15 px-3 py-2" name="difficulty" defaultValue={String(row.difficulty ?? "Facil")} required>
              <option>Facil</option>
              <option>Media</option>
              <option>Alta</option>
            </select>
          </label>
          <label className="text-sm font-semibold">
            Precio por persona (MXN)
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
          <div className="text-sm font-semibold md:col-span-2">
            Fechas y cupos
            <p className="mt-1 text-xs font-normal text-obsidian/55">Selecciona los días en el calendario y ajusta el cupo de cada salida.</p>
            <div className="mt-2">
              <DateSlotsPicker name="available_dates" defaultValue={String(row.available_dates ?? "")} />
            </div>
          </div>
          <label className="text-sm font-semibold md:col-span-2">
            Notas
            <textarea className="mt-1 min-h-20 w-full rounded border border-obsidian/15 px-3 py-2" name="notes" defaultValue={String(row.notes ?? "")} />
          </label>
          <div className="flex flex-wrap gap-3 md:col-span-2">
            <button name="action" value="update" className="rounded bg-chinampa px-5 py-3 font-semibold text-white">
              Guardar cambios
            </button>
            <button
              name="action"
              value="delete"
              className="rounded bg-tezontle px-5 py-3 font-semibold text-white"
              formNoValidate
            >
              Eliminar
            </button>
          </div>
        </form>
      </section>
    </main>
  );
}
