import type { WeatherSnapshot } from "@xantus/shared";
import { db } from "@/lib/db";
import { getLocation, type Location } from "@/lib/locations";

const timezone = "America/Mexico_City";

type OpenMeteoResponse = {
  current?: {
    temperature_2m?: number;
    apparent_temperature?: number;
    precipitation?: number;
    weather_code?: number;
    wind_speed_10m?: number;
  };
  hourly?: {
    time?: string[];
    precipitation_probability?: Array<number | null>;
  };
  daily?: {
    time?: string[];
    weather_code?: number[];
    temperature_2m_max?: number[];
    temperature_2m_min?: number[];
    apparent_temperature_max?: number[];
    precipitation_probability_max?: number[];
    wind_speed_10m_max?: number[];
    uv_index_max?: number[];
  };
};

export function todayCdmx() {
  return new Intl.DateTimeFormat("en-CA", {
    timeZone: timezone,
    year: "numeric",
    month: "2-digit",
    day: "2-digit"
  }).format(new Date());
}

function isLocation(value: Location | string): value is Location {
  return typeof value !== "string";
}

export async function getWeather(
  date = todayCdmx(),
  forceRefresh = false,
  locationInput: Location | string = "ciudad-de-mexico"
): Promise<WeatherSnapshot> {
  const location = isLocation(locationInput) ? locationInput : await getLocation(locationInput);
  const cached = forceRefresh ? null : await readCachedWeather(date, location.key);
  if (cached && (cached.conditionCode !== undefined || cached.condition !== "Parcialmente nublado")) return cached;

  const weather = await fetchOpenMeteoWeather(date, forceRefresh, location);
  await db().execute({
    sql: `
      INSERT INTO weather_cache (id, location_key, forecast_date, weather_data, expires_at)
      VALUES (?, ?, ?, ?, ?)
      ON CONFLICT(location_key, forecast_date) DO UPDATE SET
        weather_data = excluded.weather_data,
        expires_at = excluded.expires_at,
        updated_at = CURRENT_TIMESTAMP
    `,
    args: [`weather_${location.key}_${date}`, location.key, date, JSON.stringify(weather), expiresAt(date)]
  });

  return weather;
}

async function readCachedWeather(date: string, locationKey: string): Promise<WeatherSnapshot | null> {
  const result = await db().execute({
    sql: `
      SELECT weather_data
      FROM weather_cache
      WHERE location_key = ? AND forecast_date = ? AND expires_at > CURRENT_TIMESTAMP
      LIMIT 1
    `,
    args: [locationKey, date]
  });
  const data = result.rows[0]?.weather_data;
  return typeof data === "string" ? (JSON.parse(data) as WeatherSnapshot) : null;
}

async function fetchOpenMeteoWeather(date: string, forceRefresh: boolean, location: Location): Promise<WeatherSnapshot> {
  const url = new URL("https://api.open-meteo.com/v1/forecast");
  url.search = new URLSearchParams({
    latitude: String(location.latitude),
    longitude: String(location.longitude),
    timezone,
    forecast_days: "16",
    current: "temperature_2m,apparent_temperature,precipitation,weather_code,wind_speed_10m",
    hourly: "precipitation_probability",
    daily: "weather_code,temperature_2m_max,temperature_2m_min,apparent_temperature_max,precipitation_probability_max,wind_speed_10m_max,uv_index_max"
  }).toString();

  const response = await fetch(url, forceRefresh ? { cache: "no-store" } : { next: { revalidate: 900 } });
  if (!response.ok) throw new Error("Open-Meteo no respondió");

  const data = (await response.json()) as OpenMeteoResponse;
  const today = todayCdmx();
  if (date === today && data.current) return currentSnapshot(data, today);

  const index = data.daily?.time?.indexOf(date) ?? -1;
  if (index < 0) throw new Error("Fecha fuera del rango Open-Meteo");

  return {
    temperature: Math.round(((data.daily?.temperature_2m_max?.[index] ?? 0) + (data.daily?.temperature_2m_min?.[index] ?? 0)) / 2),
    feelsLike: Math.round(data.daily?.apparent_temperature_max?.[index] ?? data.daily?.temperature_2m_max?.[index] ?? 0),
    conditionCode: data.daily?.weather_code?.[index] ?? 0,
    condition: weatherLabel(data.daily?.weather_code?.[index] ?? 0),
    rainProbability: data.daily?.precipitation_probability_max?.[index] ?? 0,
    windSpeed: Math.round(data.daily?.wind_speed_10m_max?.[index] ?? 0),
    uvIndex: Math.round(data.daily?.uv_index_max?.[index] ?? 0),
    hasAlert: false
  };
}

function currentSnapshot(data: OpenMeteoResponse, today: string): WeatherSnapshot {
  const current = data.current;
  return {
    temperature: Math.round(current?.temperature_2m ?? 0),
    feelsLike: Math.round(current?.apparent_temperature ?? current?.temperature_2m ?? 0),
    conditionCode: current?.weather_code ?? 0,
    condition: weatherLabel(current?.weather_code ?? 0),
    rainProbability: currentRainProbability(data, today),
    windSpeed: Math.round(current?.wind_speed_10m ?? 0),
    uvIndex: Math.round(data.daily?.uv_index_max?.[0] ?? 0),
    hasAlert: false
  };
}

function currentRainProbability(data: OpenMeteoResponse, today: string) {
  const nowHour = new Intl.DateTimeFormat("sv-SE", {
    timeZone: timezone,
    year: "numeric",
    month: "2-digit",
    day: "2-digit",
    hour: "2-digit",
    hour12: false
  }).format(new Date());
  const index = data.hourly?.time?.findIndex((time) => time.startsWith(nowHour.slice(0, 13))) ?? -1;
  return data.hourly?.precipitation_probability?.[index] ?? data.daily?.precipitation_probability_max?.[data.daily?.time?.indexOf(today) ?? 0] ?? 0;
}

function expiresAt(date: string) {
  const minutes = date === todayCdmx() ? 15 : 180;
  return new Date(Date.now() + minutes * 60 * 1000).toISOString();
}

function weatherLabel(code: number) {
  if (code === 0) return "Despejado";
  if (code === 1) return "Mayormente despejado";
  if (code === 2) return "Parcialmente nublado";
  if (code === 3) return "Nublado";
  if ([45, 48].includes(code)) return "Neblina";
  if ([51, 53, 55, 56, 57].includes(code)) return "Llovizna";
  if ([61, 63, 65, 66, 67, 80, 81, 82].includes(code)) return "Lluvia";
  if ([71, 73, 75, 77, 85, 86].includes(code)) return "Nieve";
  if ([95, 96, 99].includes(code)) return "Tormenta";
  return "Clima variable";
}
