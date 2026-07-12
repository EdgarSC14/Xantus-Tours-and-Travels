import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import { getSessionUser } from "@/lib/session";

function slugify(value: string) {
  return value
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-+|-+$/g, "")
    .slice(0, 70);
}

export async function POST(request: NextRequest) {
  const user = await getSessionUser();
  if (!user || user.role !== "PROVIDER") return NextResponse.redirect(new URL("/login", request.url), 303);

  const form = await request.formData();
  const name = String(form.get("name") ?? "").trim();
  const description = String(form.get("description") ?? "").trim();
  const stateKey = String(form.get("state_key") ?? "").trim();
  const tourType = String(form.get("tour_type") ?? "Experiencia").trim();
  const difficulty = String(form.get("difficulty") ?? "Facil").trim();
  const meetingPoint = String(form.get("meeting_point") ?? "").trim();
  const image = String(form.get("image") ?? "").trim();
  const notes = String(form.get("notes") ?? "").trim();
  const datesRaw = String(form.get("available_dates") ?? "").trim();

  const adultPrice = Number(form.get("adult_price"));
  const durationHours = Math.max(1, Math.round(Number(form.get("duration_minutes")) / 60));
  const minPeople = Math.max(1, Number(form.get("min_people")));
  const maxPeople = Math.max(minPeople, Number(form.get("max_people")));

  if (!name || !description || !stateKey || !meetingPoint || !image || !Number.isFinite(adultPrice) || adultPrice <= 0 || !datesRaw) {
    return NextResponse.redirect(new URL("/proveedor?error=datos", request.url), 303);
  }

  try {
    const stateResult = await db().execute({
      sql: "SELECT id FROM states WHERE key = ? LIMIT 1",
      args: [stateKey]
    });
    const stateId = stateResult.rows[0]?.id;
    if (!stateId) return NextResponse.redirect(new URL("/proveedor?error=estado", request.url), 303);

    const slug = slugify(name) || `excursion-${Date.now()}`;
    const lines = datesRaw
      .split("\n")
      .map((line) => line.trim())
      .filter(Boolean);

    const slots = lines
      .map((line) => {
        const [slotDate, placesRaw] = line.split(":");
        const places = Number(placesRaw);
        if (!slotDate || !/^\d{4}-\d{2}-\d{2}$/.test(slotDate) || !Number.isInteger(places) || places < 1) return null;
        return { slotDate, places };
      })
      .filter((slot): slot is { slotDate: string; places: number } => Boolean(slot));

    if (slots.length === 0) return NextResponse.redirect(new URL("/proveedor?error=fechas", request.url), 303);

    const excursionInsert = await db().execute({
      sql: `
        INSERT INTO excursions (
          state_id, provider_user_id, name, description, tour_type, difficulty, adult_price,
          child_price, departure_time, meeting_point, duration_hours, min_people, max_people,
          image, slug, featured, status, notes
        ) VALUES (?, ?, ?, ?, ?, ?, ?, NULL, '09:00', ?, ?, ?, ?, ?, ?, 0, 'Activo', ?)
      `,
      args: [stateId, user.id, name, description, tourType, difficulty, Math.round(adultPrice), meetingPoint, durationHours, minPeople, maxPeople, image, slug, notes || null]
    });

    const excursionId = excursionInsert.lastInsertRowid;
    if (excursionId == null) return NextResponse.redirect(new URL("/proveedor?error=guardado", request.url), 303);

    for (const slot of slots) {
      await db().execute({
        sql: `
          INSERT INTO excursion_date_slots (id, excursion_id, slot_date, available_places)
          VALUES (?, ?, ?, ?)
        `,
        args: [crypto.randomUUID(), excursionId, slot.slotDate, slot.places]
      });
    }

    return NextResponse.redirect(new URL("/proveedor?ok=1", request.url), 303);
  } catch {
    return NextResponse.redirect(new URL("/proveedor?error=guardado", request.url), 303);
  }
}
