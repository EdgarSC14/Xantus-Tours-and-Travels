import { recommendedActivities, type Activity, type ActivityEnvironment, type ScoredActivity, type WeatherSnapshot } from "@xantus/shared";
import { db } from "@/lib/db";

type ActivityRow = {
  id: string;
  slug: string;
  name: string;
  category: string;
  state: string;
  borough: string;
  short_description: string;
  price_per_person: number;
  duration_minutes: number;
  maximum_capacity: number;
  environment: ActivityEnvironment;
  average_rating: number;
  image_url: string | null;
  next_schedule: string | null;
  difficulty: string | null;
  available_places: number;
};

const GENERIC_IMAGE = "https://images.unsplash.com/photo-1518005020951-eccb494ad742?auto=format&fit=crop&w=1200&q=80";

const slugImageMap: Record<string, string> = {
  "recorrido-de-cantinas": "https://images.unsplash.com/photo-1514933651103-005eec06c04b?auto=format&fit=crop&w=1200&q=80",
  "pulquerias-cantinas-centro": "https://images.unsplash.com/photo-1514933651103-005eec06c04b?auto=format&fit=crop&w=1200&q=80",
  "centro-historico-tacos": "https://images.unsplash.com/photo-1565299585323-38d6b0865b47?auto=format&fit=crop&w=1200&q=80",
  "sabores-puebla-barroca-excursion": "https://images.unsplash.com/photo-1565299585323-38d6b0865b47?auto=format&fit=crop&w=1200&q=80",
  "cocina-mole-milpa-alta": "https://images.unsplash.com/photo-1556910103-1c02745aae4d?auto=format&fit=crop&w=1200&q=80",
  "prismas-basalticos-excursion": "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=1200&q=80",
  "tepoztlan-mercado-sendero-excursion": "https://images.unsplash.com/photo-1445307806294-bff7f67ff225?auto=format&fit=crop&w=1200&q=80",
  "malecon-cafe-veracruzano": "https://images.unsplash.com/photo-1473116763249-2faaef81ccda?auto=format&fit=crop&w=1200&q=80",
  "callejoneada-historica-guanajuato": "https://images.unsplash.com/photo-1518105779142-d975f22f1b0a?auto=format&fit=crop&w=1200&q=80",
  "taxco-plata-callejones-excursion": "https://images.unsplash.com/photo-1518005020951-eccb494ad742?auto=format&fit=crop&w=1200&q=80",
  "cosmovitral-toluca-centro": "https://images.unsplash.com/photo-1511818966892-d7d671e672a2?auto=format&fit=crop&w=1200&q=80",
  "queretaro-acueducto-casonas-excursion": "https://images.unsplash.com/photo-1518005020951-eccb494ad742?auto=format&fit=crop&w=1200&q=80",
  "murales-plazas-tlaxcala-excursion": "https://images.unsplash.com/photo-1511818966892-d7d671e672a2?auto=format&fit=crop&w=1200&q=80",
  "morelia-cantera-rosa-excursion": "https://images.unsplash.com/photo-1518005020951-eccb494ad742?auto=format&fit=crop&w=1200&q=80"
};

const stateImageMap: Record<string, string> = {
  "ciudad-de-mexico": "https://images.unsplash.com/photo-1519501025264-65ba15a82390?auto=format&fit=crop&w=1200&q=80",
  "estado-de-mexico": "https://images.unsplash.com/photo-1511818966892-d7d671e672a2?auto=format&fit=crop&w=1200&q=80",
  guerrero: "https://images.unsplash.com/photo-1518005020951-eccb494ad742?auto=format&fit=crop&w=1200&q=80",
  guanajuato: "https://images.unsplash.com/photo-1518105779142-d975f22f1b0a?auto=format&fit=crop&w=1200&q=80",
  hidalgo: "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=1200&q=80",
  michoacan: "https://images.unsplash.com/photo-1518005020951-eccb494ad742?auto=format&fit=crop&w=1200&q=80",
  morelos: "https://images.unsplash.com/photo-1445307806294-bff7f67ff225?auto=format&fit=crop&w=1200&q=80",
  puebla: "https://images.unsplash.com/photo-1565299585323-38d6b0865b47?auto=format&fit=crop&w=1200&q=80",
  queretaro: "https://images.unsplash.com/photo-1518005020951-eccb494ad742?auto=format&fit=crop&w=1200&q=80",
  tlaxcala: "https://images.unsplash.com/photo-1511818966892-d7d671e672a2?auto=format&fit=crop&w=1200&q=80",
  veracruz: "https://images.unsplash.com/photo-1473116763249-2faaef81ccda?auto=format&fit=crop&w=1200&q=80"
};

function normalizeText(value: string): string {
  return value
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase();
}

function inferExcursionImage(row: ActivityRow): string | null {
  const mappedBySlug = slugImageMap[row.slug];
  if (mappedBySlug) return mappedBySlug;

  const haystack = normalizeText(`${row.slug} ${row.name} ${row.category} ${row.short_description}`);

  if (haystack.includes("cantina") || haystack.includes("pulquer")) return "https://images.unsplash.com/photo-1514933651103-005eec06c04b?auto=format&fit=crop&w=1200&q=80";
  if (haystack.includes("taco") || haystack.includes("gastr") || haystack.includes("mole") || haystack.includes("cafe")) {
    return "https://images.unsplash.com/photo-1565299585323-38d6b0865b47?auto=format&fit=crop&w=1200&q=80";
  }
  if (haystack.includes("sender") || haystack.includes("prisma") || haystack.includes("bosque") || haystack.includes("natur")) {
    return "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=1200&q=80";
  }
  if (haystack.includes("malecon") || haystack.includes("veracruz") || haystack.includes("puerto") || haystack.includes("playa")) {
    return "https://images.unsplash.com/photo-1473116763249-2faaef81ccda?auto=format&fit=crop&w=1200&q=80";
  }
  if (haystack.includes("vino") || haystack.includes("queso")) return "https://images.unsplash.com/photo-1516594798947-e65505dbb29d?auto=format&fit=crop&w=1200&q=80";
  if (haystack.includes("leyenda") || haystack.includes("nocturn")) return "https://images.unsplash.com/photo-1519501025264-65ba15a82390?auto=format&fit=crop&w=1200&q=80";
  if (haystack.includes("arte") || haystack.includes("mural") || haystack.includes("museo")) {
    return "https://images.unsplash.com/photo-1511818966892-d7d671e672a2?auto=format&fit=crop&w=1200&q=80";
  }
  if (haystack.includes("hist") || haystack.includes("acueduct") || haystack.includes("callejon") || haystack.includes("centro")) {
    return "https://images.unsplash.com/photo-1518005020951-eccb494ad742?auto=format&fit=crop&w=1200&q=80";
  }
  return null;
}

function resolveImageUrl(row: ActivityRow): string {
  const mappedImage = inferExcursionImage(row);
  if (mappedImage) return mappedImage;

  const byState = stateImageMap[row.state];
  if (byState) return byState;

  const image = typeof row.image_url === "string" ? row.image_url.trim() : "";
  if (!image) return GENERIC_IMAGE;
  return image;
}

type ActivityFilters = {
  state?: string;
  people?: number;
  date?: string;
  providerUserId?: string;
};

export type TouristProfile = {
  age: number | null;
  medicalConditions: string | null;
  physicalCondition: string | null;
};

export type ExcursionDetail = {
  id: number;
  slug: string;
  name: string;
  description: string;
  state: string;
  category: string;
  difficulty: string;
  pricePerPerson: number;
  childPrice: number | null;
  departureTime: string;
  meetingPoint: string;
  durationMinutes: number;
  minPeople: number;
  maxPeople: number;
  imageUrl: string;
  includes: string[];
  extraCosts: Array<{ concept: string; adultPrice: number | null; childPrice: number | null; required: boolean; notes: string | null }>;
};

export async function getActivities(filters: ActivityFilters = {}): Promise<Activity[]> {
  const client = db();
  const where = ["e.status = 'Activo'"];
  const args: Array<string | number> = [];
  const slotJoinArgs: Array<string> = [];
  const slotJoinSql = filters.date
    ? `
      LEFT JOIN (
        SELECT excursion_id, slot_date, available_places
        FROM excursion_date_slots
        WHERE slot_date = ?
      ) slot ON slot.excursion_id = e.id
    `
    : `
      LEFT JOIN (
        SELECT excursion_id, MIN(slot_date) AS slot_date, MAX(available_places) AS available_places
        FROM excursion_date_slots
        GROUP BY excursion_id
      ) slot ON slot.excursion_id = e.id
    `;
  if (filters.state) {
    where.push("s.key = ?");
    args.push(filters.state);
  }
  if (filters.providerUserId) {
    where.push("e.provider_user_id = ?");
    args.push(filters.providerUserId);
  }
  if (filters.date) {
    slotJoinArgs.push(filters.date);
    where.push("(NOT EXISTS (SELECT 1 FROM excursion_date_slots s2 WHERE s2.excursion_id = e.id) OR slot.slot_date IS NOT NULL)");
  }
  if (filters.people) {
    where.push("COALESCE(slot.available_places, (COALESCE(e.max_people, 12) - COALESCE(o.reserved_places, 0))) >= ?");
    args.push(filters.people);
  }

  let result;
  try {
    result = await client.execute({
      sql: `
        SELECT
          CAST(e.id AS TEXT) AS id,
          e.slug,
          e.name,
          COALESCE(e.tour_type, 'Excursion') AS category,
          s.key AS state,
          s.name AS borough,
          e.description AS short_description,
          e.adult_price AS price_per_person,
          COALESCE(e.duration_hours, 3) * 60 AS duration_minutes,
          COALESCE(e.max_people, 12) AS maximum_capacity,
          CASE
            WHEN e.tour_type IN ('Naturaleza', 'Aventura') THEN 'OUTDOOR'
            WHEN e.tour_type IN ('Gastronomia', 'Arte') THEN 'MIXED'
            ELSE 'INDOOR'
          END AS environment,
          4.8 AS average_rating,
          e.image AS image_url,
          COALESCE(slot.slot_date, e.departure_time) AS next_schedule,
          e.difficulty,
          COALESCE(slot.available_places, (COALESCE(e.max_people, 12) - COALESCE(o.reserved_places, 0))) AS available_places
        FROM excursions e
        JOIN states s ON s.id = e.state_id
        ${slotJoinSql}
        LEFT JOIN (
          SELECT excursion_id, SUM(number_of_people) AS reserved_places
          FROM excursion_orders
          WHERE status IN ('PENDING_PAYMENT', 'CONFIRMED')
          GROUP BY excursion_id
        ) o ON o.excursion_id = e.id
        WHERE ${where.join(" AND ")}
        ORDER BY e.featured DESC, e.created_at
      `,
      args: [...slotJoinArgs, ...args]
    });
  } catch {
    // ponytail: fallback for DBs pending migration 014 (no excursion_date_slots).
    const whereFallback = ["e.status = 'Activo'"];
    const argsFallback: Array<string | number> = [];
    if (filters.state) {
      whereFallback.push("s.key = ?");
      argsFallback.push(filters.state);
    }
    if (filters.providerUserId) {
      whereFallback.push("e.provider_user_id = ?");
      argsFallback.push(filters.providerUserId);
    }
    if (filters.people) {
      whereFallback.push("(COALESCE(e.max_people, 12) - COALESCE(o.reserved_places, 0)) >= ?");
      argsFallback.push(filters.people);
    }

    try {
      result = await client.execute({
        sql: `
          SELECT
            CAST(e.id AS TEXT) AS id,
            e.slug,
            e.name,
            COALESCE(e.tour_type, 'Excursion') AS category,
            s.key AS state,
            s.name AS borough,
            e.description AS short_description,
            e.adult_price AS price_per_person,
            COALESCE(e.duration_hours, 3) * 60 AS duration_minutes,
            COALESCE(e.max_people, 12) AS maximum_capacity,
            CASE
              WHEN e.tour_type IN ('Naturaleza', 'Aventura') THEN 'OUTDOOR'
              WHEN e.tour_type IN ('Gastronomia', 'Arte') THEN 'MIXED'
              ELSE 'INDOOR'
            END AS environment,
            4.8 AS average_rating,
            e.image AS image_url,
            e.departure_time AS next_schedule,
            e.difficulty,
            (COALESCE(e.max_people, 12) - COALESCE(o.reserved_places, 0)) AS available_places
          FROM excursions e
          JOIN states s ON s.id = e.state_id
          LEFT JOIN (
            SELECT excursion_id, SUM(number_of_people) AS reserved_places
            FROM excursion_orders
            WHERE status IN ('PENDING_PAYMENT', 'CONFIRMED')
            GROUP BY excursion_id
          ) o ON o.excursion_id = e.id
          WHERE ${whereFallback.join(" AND ")}
          ORDER BY e.featured DESC, e.created_at
        `,
        args: argsFallback
      });
    } catch {
      // ponytail: old DB without provider_user_id still works for tourists; providers see empty until migration.
      if (filters.providerUserId) return [];
      result = await client.execute({
        sql: `
          SELECT
            CAST(e.id AS TEXT) AS id,
            e.slug,
            e.name,
            COALESCE(e.tour_type, 'Excursion') AS category,
            s.key AS state,
            s.name AS borough,
            e.description AS short_description,
            e.adult_price AS price_per_person,
            COALESCE(e.duration_hours, 3) * 60 AS duration_minutes,
            COALESCE(e.max_people, 12) AS maximum_capacity,
            CASE
              WHEN e.tour_type IN ('Naturaleza', 'Aventura') THEN 'OUTDOOR'
              WHEN e.tour_type IN ('Gastronomia', 'Arte') THEN 'MIXED'
              ELSE 'INDOOR'
            END AS environment,
            4.8 AS average_rating,
            e.image AS image_url,
            e.departure_time AS next_schedule,
            e.difficulty,
            (COALESCE(e.max_people, 12) - COALESCE(o.reserved_places, 0)) AS available_places
          FROM excursions e
          JOIN states s ON s.id = e.state_id
          LEFT JOIN (
            SELECT excursion_id, SUM(number_of_people) AS reserved_places
            FROM excursion_orders
            WHERE status IN ('PENDING_PAYMENT', 'CONFIRMED')
            GROUP BY excursion_id
          ) o ON o.excursion_id = e.id
          WHERE e.status = 'Activo' ${filters.state ? "AND s.key = ?" : ""} ${filters.people ? "AND (COALESCE(e.max_people, 12) - COALESCE(o.reserved_places, 0)) >= ?" : ""}
          ORDER BY e.featured DESC, e.created_at
        `,
        args: [
          ...(filters.state ? [filters.state] : []),
          ...(filters.people ? [filters.people] : [])
        ]
      });
    }
  }

  return result.rows.map((row) => toActivity(row as unknown as ActivityRow));
}

export async function getRecommendedActivities(
  weather: WeatherSnapshot,
  filters: ActivityFilters = {},
  touristProfile?: TouristProfile | null
): Promise<ScoredActivity[]> {
  const scored = recommendedActivities(await getActivities(filters), weather);
  if (!touristProfile) return scored;
  return scored.filter((activity) => isSafeForTouristProfile(activity, weather, touristProfile));
}

export async function getActivityPrice(activityId: string): Promise<number | null> {
  const result = await db().execute({
    sql: "SELECT adult_price AS price_per_person FROM excursions WHERE id = ? AND status = 'Activo'",
    args: [activityId]
  });

  return (result.rows[0]?.price_per_person as number | undefined) ?? null;
}

export async function getExcursionBySlug(slug: string): Promise<ExcursionDetail | null> {
  const [excursion, includes, extraCosts] = await Promise.all([
    db().execute({
      sql: `
        SELECT
          e.id, e.slug, e.name, e.description, s.name AS state, COALESCE(e.tour_type, 'Excursion') AS category,
          COALESCE(e.difficulty, 'Facil') AS difficulty, e.adult_price, e.child_price, e.departure_time,
          e.meeting_point, COALESCE(e.duration_hours, 3) * 60 AS duration_minutes,
          COALESCE(e.min_people, 1) AS min_people, COALESCE(e.max_people, 12) AS max_people, e.image
        FROM excursions e
        JOIN states s ON s.id = e.state_id
        WHERE e.slug = ? AND e.status = 'Activo'
        LIMIT 1
      `,
      args: [slug]
    }),
    db().execute({ sql: "SELECT item FROM includes_items WHERE excursion_id = (SELECT id FROM excursions WHERE slug = ?) ORDER BY item", args: [slug] }),
    db().execute({
      sql: `
        SELECT concept, adult_price, child_price, required, notes
        FROM extra_costs
        WHERE excursion_id = (SELECT id FROM excursions WHERE slug = ?)
        ORDER BY concept
      `,
      args: [slug]
    })
  ]);

  const row = excursion.rows[0];
  if (!row) return null;

  return {
    id: Number(row.id),
    slug: String(row.slug),
    name: String(row.name),
    description: String(row.description),
    state: String(row.state),
    category: String(row.category),
    difficulty: String(row.difficulty),
    pricePerPerson: Number(row.adult_price),
    childPrice: row.child_price == null ? null : Number(row.child_price),
    departureTime: String(row.departure_time),
    meetingPoint: String(row.meeting_point),
    durationMinutes: Number(row.duration_minutes),
    minPeople: Number(row.min_people),
    maxPeople: Number(row.max_people),
    imageUrl: typeof row.image === "string" ? row.image : "https://images.unsplash.com/photo-1518005020951-eccb494ad742?auto=format&fit=crop&w=1200&q=80",
    includes: includes.rows.map((item) => String(item.item)),
    extraCosts: extraCosts.rows.map((cost) => ({
      concept: String(cost.concept),
      adultPrice: cost.adult_price == null ? null : Number(cost.adult_price),
      childPrice: cost.child_price == null ? null : Number(cost.child_price),
      required: Boolean(cost.required),
      notes: typeof cost.notes === "string" ? cost.notes : null
    }))
  };
}

function toActivity(row: ActivityRow): Activity {
  return {
    id: row.id,
    slug: row.slug,
    name: row.name,
    category: row.category,
    state: row.state,
    borough: row.borough,
    shortDescription: row.short_description,
    pricePerPerson: row.price_per_person,
    durationMinutes: row.duration_minutes,
    maximumCapacity: row.maximum_capacity,
    environment: row.environment,
    rating: row.average_rating,
    imageUrl: resolveImageUrl(row),
    nextSchedule: row.next_schedule ?? "",
    weatherPreferences: {
      environment: row.environment,
      suitableForRain: row.environment !== "OUTDOOR",
      suitableForHighTemperature: row.environment !== "OUTDOOR",
      suitableForLowTemperature: true,
      maximumRainProbability: row.environment === "OUTDOOR" ? 35 : 80,
      maximumWindSpeed: row.environment === "OUTDOOR" ? 28 : 60,
      weatherTags: [row.category, row.difficulty ?? "Facil"]
    }
  };
}

function isSafeForTouristProfile(activity: Activity, weather: WeatherSnapshot, profile: TouristProfile): boolean {
  const medical = normalizeText(profile.medicalConditions ?? "");
  const physical = normalizeText(profile.physicalCondition ?? "");

  const reducedMobility =
    physical.includes("reduc") ||
    physical.includes("limitad") ||
    physical.includes("sedent") ||
    physical.includes("rodilla") ||
    physical.includes("espalda") ||
    physical.includes("lesion") ||
    physical.includes("discap");

  const cardioRisk = medical.includes("cardio") || medical.includes("hiperten") || medical.includes("asma");
  const longOutdoor = activity.environment === "OUTDOOR" && activity.durationMinutes > 180;
  const badOutdoorWeather = weather.temperature >= 31 || weather.rainProbability >= 65 || weather.windSpeed >= 30;

  if (profile.age != null && profile.age <= 10 && activity.durationMinutes > 240) return false;
  if (profile.age != null && profile.age >= 65 && longOutdoor) return false;
  if (reducedMobility && longOutdoor) return false;
  if (cardioRisk && activity.environment === "OUTDOOR" && badOutdoorWeather) return false;

  return true;
}
