import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import { getSessionUser } from "@/lib/session";

export async function POST(request: NextRequest, { params }: { params: Promise<{ id: string }> }) {
  const user = await getSessionUser();
  if (!user || user.role !== "PROVIDER") return NextResponse.redirect(new URL("/login", request.url), 303);

  const { id } = await params;
  const excursionId = Number(id);
  if (!Number.isInteger(excursionId) || excursionId < 1) {
    return NextResponse.redirect(new URL("/proveedor?error=id", request.url), 303);
  }

  const owner = await db().execute({
    sql: "SELECT provider_user_id FROM excursions WHERE id = ? LIMIT 1",
    args: [excursionId]
  });
  const ownerId = owner.rows[0]?.provider_user_id;
  if (typeof ownerId !== "string" || ownerId !== user.id) {
    return NextResponse.redirect(new URL("/proveedor?error=permiso", request.url), 303);
  }

  const form = await request.formData();
  const action = String(form.get("action") ?? "update");

  const redirectRaw = String(form.get("redirect_to") ?? "");
  const base = redirectRaw.startsWith("/") && !redirectRaw.startsWith("//") ? redirectRaw : "/proveedor";
  const withQuery = (query: string) => new URL(`${base}${base.includes("?") ? "&" : "?"}${query}`, request.url);

  if (action === "delete") {
    await db().execute({
      sql: "DELETE FROM excursions WHERE id = ? AND provider_user_id = ?",
      args: [excursionId, user.id]
    });
    return NextResponse.redirect(new URL("/proveedor?ok=deleted", request.url), 303);
  }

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

  if (!name || !description || !stateKey || !meetingPoint || !image || !Number.isFinite(adultPrice) || adultPrice <= 0) {
    return NextResponse.redirect(withQuery("error=datos"), 303);
  }

  const stateResult = await db().execute({
    sql: "SELECT id FROM states WHERE key = ? LIMIT 1",
    args: [stateKey]
  });
  const stateId = stateResult.rows[0]?.id;
  if (!stateId) return NextResponse.redirect(withQuery("error=estado"), 303);

  await db().execute({
    sql: `
      UPDATE excursions
      SET
        state_id = ?,
        name = ?,
        description = ?,
        tour_type = ?,
        difficulty = ?,
        adult_price = ?,
        meeting_point = ?,
        duration_hours = ?,
        min_people = ?,
        max_people = ?,
        image = ?,
        notes = ?,
        updated_at = CURRENT_TIMESTAMP
      WHERE id = ? AND provider_user_id = ?
    `,
    args: [stateId, name, description, tourType, difficulty, Math.round(adultPrice), meetingPoint, durationHours, minPeople, maxPeople, image, notes || null, excursionId, user.id]
  });

  await db().execute({
    sql: "DELETE FROM excursion_date_slots WHERE excursion_id = ?",
    args: [excursionId]
  });

  const slots = datesRaw
    .split("\n")
    .map((line) => line.trim())
    .filter(Boolean)
    .map((line) => {
      const [slotDate, placesRaw] = line.split(":");
      const places = Number(placesRaw);
      if (!slotDate || !/^\d{4}-\d{2}-\d{2}$/.test(slotDate) || !Number.isInteger(places) || places < 1) return null;
      return { slotDate, places };
    })
    .filter((slot): slot is { slotDate: string; places: number } => Boolean(slot));

  for (const slot of slots) {
    await db().execute({
      sql: "INSERT INTO excursion_date_slots (id, excursion_id, slot_date, available_places) VALUES (?, ?, ?, ?)",
      args: [crypto.randomUUID(), excursionId, slot.slotDate, slot.places]
    });
  }

  return NextResponse.redirect(withQuery("ok=updated"), 303);
}
