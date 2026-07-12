import type { Activity, ScoredActivity } from "@xantus/shared";

export type Season = "primavera" | "verano" | "otono" | "invierno";

const seasonKeywords: Record<Season, { strong: string[]; moderate: string[]; weak: string[] }> = {
  invierno: {
    strong: ["mariposa", "monarca", "invierno", "termal", "cantina", "pulquer", "museo", "nocturn", "leyenda", "terror", "misterio", "gastron", "mole", "cafe", "caldo"],
    moderate: ["histor", "centro", "templo", "arte", "cultura", "indoor", "palacio", "catedral"],
    weak: ["playa", "malecon", "snorkel", "mar ", "costa"]
  },
  verano: {
    strong: ["playa", "malecon", "veracruz", "agua", "lago", "valle", "mar", "costa", "rio", "cascada", "alberca"],
    moderate: ["cantina", "museo", "gastron", "nocturn", "indoor", "templo", "centro"],
    weak: ["mariposa", "monarca", "invierno"]
  },
  primavera: {
    strong: ["naturaleza", "sendero", "bosque", "prisma", "flor", "mariposa", "arqueolog", "piramide", "teotihuacan", "xochimilco", "ecolog"],
    moderate: ["aventura", "outdoor", "vino", "queso", "gastron", "histor", "centro"],
    weak: ["nocturn", "terror", "leyenda"]
  },
  otono: {
    strong: ["muertos", "catrina", "cempasuchil", "ofrenda", "calaca", "vino", "vendimia", "cosecha", "gastron", "mole", "tradicion"],
    moderate: ["histor", "centro", "museo", "arte", "cultura", "leyenda", "nocturn"],
    weak: ["playa", "malecon", "mar "]
  }
};

const environmentBonus: Record<Season, Record<Activity["environment"], number>> = {
  invierno: { INDOOR: 18, MIXED: 10, OUTDOOR: 0 },
  verano: { INDOOR: 12, MIXED: 8, OUTDOOR: 6 },
  primavera: { OUTDOOR: 18, MIXED: 10, INDOOR: 0 },
  otono: { MIXED: 14, INDOOR: 10, OUTDOOR: 8 }
};

function normalizeText(value: string): string {
  return value
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase();
}

function activityHaystack(activity: Activity): string {
  return normalizeText(
    `${activity.name} ${activity.category} ${activity.shortDescription} ${activity.state} ${activity.weatherPreferences.weatherTags.join(" ")}`
  );
}

export function seasonForDate(date: string): Season {
  const month = Number(date.slice(5, 7));
  if ([3, 4, 5].includes(month)) return "primavera";
  if ([6, 7, 8].includes(month)) return "verano";
  if ([9, 10, 11].includes(month)) return "otono";
  return "invierno";
}

export function seasonLabel(season: string) {
  return season === "otono" ? "otoño" : season;
}

export function seasonDescription(season: Season): string {
  if (season === "invierno") return "Experiencias bajo techo, rutas culturales y naturaleza de temporada fría.";
  if (season === "verano") return "Escapes con agua, costa y planes frescos para días calurosos.";
  if (season === "primavera") return "Naturaleza, senderos y salidas al aire libre con clima templado.";
  return "Tradición, gastronomía y recorridos ideales para el otoño capitalino.";
}

export function seasonScore(activity: Activity, season: Season): number {
  const text = activityHaystack(activity);
  const keywords = seasonKeywords[season];
  let score = 20 + (environmentBonus[season][activity.environment] ?? 0);

  for (const word of keywords.strong) {
    if (text.includes(word)) score += 22;
  }
  for (const word of keywords.moderate) {
    if (text.includes(word)) score += 10;
  }
  for (const word of keywords.weak) {
    if (text.includes(word)) score -= 18;
  }

  return Math.max(0, Math.min(100, score));
}

export function sortActivitiesBySeason(activities: ScoredActivity[], season: Season): ScoredActivity[] {
  return [...activities].sort((a, b) => {
    const seasonDiff = seasonScore(b, season) - seasonScore(a, season);
    if (seasonDiff !== 0) return seasonDiff;
    return b.weatherScore - a.weatherScore;
  });
}

export function pickSeasonalHighlights(activities: ScoredActivity[], season: Season, limit = 3): ScoredActivity[] {
  const ranked = sortActivitiesBySeason(activities, season);
  const seasonal = ranked.filter((activity) => seasonScore(activity, season) >= 35);
  const pool = seasonal.length >= limit ? seasonal : ranked;
  return pool.slice(0, limit);
}
