import { db } from "@/lib/db";

export type Location = {
  key: string;
  label: string;
  latitude: number;
  longitude: number;
};

export async function getLocations(): Promise<Location[]> {
  const result = await db().execute(`
    SELECT key, label, latitude, longitude
    FROM locations
    WHERE active = 1
    ORDER BY display_order, label
  `);

  return result.rows.map((row) => ({
    key: String(row.key),
    label: String(row.label),
    latitude: Number(row.latitude),
    longitude: Number(row.longitude)
  }));
}

export async function getLocation(key?: string): Promise<Location> {
  const locations = await getLocations();
  const location = locations.find((item) => item.key === key) ?? locations[0];
  if (!location) throw new Error("No hay locaciones activas en Turso");
  return location;
}
