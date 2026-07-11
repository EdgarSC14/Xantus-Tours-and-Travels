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
  suitable_for_rain: number;
  suitable_for_high_temperature: number;
  suitable_for_low_temperature: number;
  minimum_temperature: number | null;
  maximum_temperature: number | null;
  maximum_rain_probability: number | null;
  maximum_wind_speed: number | null;
  weather_tags: string;
};

type ActivityFilters = {
  state?: string;
  people?: number;
};

export async function getActivities(filters: ActivityFilters = {}): Promise<Activity[]> {
  const client = db();
  const where = ["a.status = 'PUBLISHED'"];
  const args: Array<string | number> = [];
  if (filters.state) {
    where.push("a.state = ?");
    args.push(filters.state);
  }
  if (filters.people) {
    where.push("a.maximum_capacity >= ?");
    args.push(filters.people);
  }

  const result = await client.execute({
    sql: `
      SELECT
        a.id,
        a.slug,
        a.name,
        c.name AS category,
        a.state,
        a.borough,
        a.short_description,
        a.price_per_person,
        a.duration_minutes,
        a.maximum_capacity,
        a.environment,
        a.average_rating,
        i.image_url,
        s.start_datetime AS next_schedule,
        w.suitable_for_rain,
        w.suitable_for_high_temperature,
        w.suitable_for_low_temperature,
        w.minimum_temperature,
        w.maximum_temperature,
        w.maximum_rain_probability,
        w.maximum_wind_speed,
        w.weather_tags
      FROM activities a
      JOIN categories c ON c.id = a.category_id
      JOIN activity_weather_rules w ON w.activity_id = a.id
      LEFT JOIN activity_images i ON i.activity_id = a.id AND i.is_cover = 1
      LEFT JOIN activity_schedules s ON s.id = (
        SELECT id
        FROM activity_schedules
        WHERE activity_id = a.id AND status = 'AVAILABLE'
        ORDER BY start_datetime
        LIMIT 1
      )
      WHERE ${where.join(" AND ")}
      ORDER BY a.created_at
    `,
    args
  });

  return result.rows.map((row) => toActivity(row as unknown as ActivityRow));
}

export async function getRecommendedActivities(weather: WeatherSnapshot, filters: ActivityFilters = {}): Promise<ScoredActivity[]> {
  return recommendedActivities(await getActivities(filters), weather);
}

export async function getActivityPrice(activityId: string): Promise<number | null> {
  const result = await db().execute({
    sql: "SELECT price_per_person FROM activities WHERE id = ? AND status = 'PUBLISHED'",
    args: [activityId]
  });

  return (result.rows[0]?.price_per_person as number | undefined) ?? null;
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
    imageUrl: row.image_url ?? "",
    nextSchedule: row.next_schedule ?? "",
    weatherPreferences: {
      environment: row.environment,
      suitableForRain: Boolean(row.suitable_for_rain),
      suitableForHighTemperature: Boolean(row.suitable_for_high_temperature),
      suitableForLowTemperature: Boolean(row.suitable_for_low_temperature),
      minimumTemperature: row.minimum_temperature ?? undefined,
      maximumTemperature: row.maximum_temperature ?? undefined,
      maximumRainProbability: row.maximum_rain_probability ?? undefined,
      maximumWindSpeed: row.maximum_wind_speed ?? undefined,
      weatherTags: JSON.parse(row.weather_tags) as string[]
    }
  };
}
