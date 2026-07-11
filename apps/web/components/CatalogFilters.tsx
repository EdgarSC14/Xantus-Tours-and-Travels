"use client";

import type { Location } from "@/lib/locations";

export function CatalogFilters({
  date,
  state,
  people,
  minDate,
  locations
}: {
  date: string;
  state: string;
  people: number;
  minDate: string;
  locations: Location[];
}) {
  return (
    <form
      className="mt-5 space-y-4"
      onChange={(event) => event.currentTarget.requestSubmit()}
    >
      <label className="block text-sm font-semibold">
        Fecha
        <input className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2" type="date" name="date" defaultValue={date} min={minDate} />
      </label>
      <label className="block text-sm font-semibold">
        Estado
        <select className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2" name="state" defaultValue={state}>
          {locations.map((location) => (
            <option key={location.key} value={location.key}>
              {location.label}
            </option>
          ))}
        </select>
      </label>
      <label className="block text-sm font-semibold">
        Personas
        <input className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2" type="number" name="people" defaultValue={people} min={1} max={20} />
      </label>
    </form>
  );
}
