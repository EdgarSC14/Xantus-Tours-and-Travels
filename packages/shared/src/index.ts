export type UserRole = "TOURIST" | "PROVIDER" | "ADMIN";
export type ActivityEnvironment = "INDOOR" | "OUTDOOR" | "MIXED";
export type WeatherRecommendation =
  | "HIGHLY_RECOMMENDED"
  | "RECOMMENDED"
  | "ACCEPTABLE"
  | "NOT_RECOMMENDED"
  | "WEATHER_WARNING";

export interface WeatherPreferences {
  environment: ActivityEnvironment;
  suitableForRain: boolean;
  suitableForHighTemperature: boolean;
  suitableForLowTemperature: boolean;
  maximumRainProbability?: number;
  maximumWindSpeed?: number;
  minimumTemperature?: number;
  maximumTemperature?: number;
  weatherTags: string[];
}

export interface WeatherSnapshot {
  temperature: number;
  feelsLike: number;
  conditionCode?: number;
  condition: string;
  rainProbability: number;
  windSpeed: number;
  uvIndex: number;
  hasAlert: boolean;
}

export interface Activity {
  id: string;
  slug: string;
  name: string;
  category: string;
  state: string;
  borough: string;
  shortDescription: string;
  pricePerPerson: number;
  durationMinutes: number;
  maximumCapacity: number;
  environment: ActivityEnvironment;
  rating: number;
  imageUrl: string;
  nextSchedule: string;
  weatherPreferences: WeatherPreferences;
}

export interface ScoredActivity extends Activity {
  weatherScore: number;
  recommendation: WeatherRecommendation;
  recommendationLabel: string;
}

export function scoreActivity(activity: Activity, weather: WeatherSnapshot): ScoredActivity {
  let score = 100;
  const rules = activity.weatherPreferences;

  if (weather.hasAlert) score -= activity.environment === "INDOOR" ? 20 : 60;
  if (!rules.suitableForRain && weather.rainProbability > 40) score -= 35;
  if (rules.maximumRainProbability && weather.rainProbability > rules.maximumRainProbability) score -= 20;
  if (rules.maximumWindSpeed && weather.windSpeed > rules.maximumWindSpeed) score -= 18;
  if (!rules.suitableForHighTemperature && weather.temperature >= 30) score -= 20;
  if (!rules.suitableForLowTemperature && weather.temperature <= 10) score -= 20;
  if (rules.minimumTemperature && weather.temperature < rules.minimumTemperature) score -= 12;
  if (rules.maximumTemperature && weather.temperature > rules.maximumTemperature) score -= 12;
  if (weather.rainProbability > 55 && activity.environment === "INDOOR") score += 10;
  if (weather.uvIndex >= 8 && activity.environment === "OUTDOOR") score -= 10;

  const weatherScore = Math.max(0, Math.min(100, Math.round(score)));
  const recommendation = getRecommendation(weatherScore, weather.hasAlert && activity.environment !== "INDOOR");

  return {
    ...activity,
    weatherScore,
    recommendation,
    recommendationLabel: recommendationLabels[recommendation]
  };
}

export function recommendedActivities(source: Activity[], weather: WeatherSnapshot): ScoredActivity[] {
  return source
    .map((activity) => scoreActivity(activity, weather))
    .sort((a, b) => b.weatherScore - a.weatherScore);
}

function getRecommendation(score: number, warning: boolean): WeatherRecommendation {
  if (warning) return "WEATHER_WARNING";
  if (score >= 85) return "HIGHLY_RECOMMENDED";
  if (score >= 70) return "RECOMMENDED";
  if (score >= 45) return "ACCEPTABLE";
  return "NOT_RECOMMENDED";
}

const recommendationLabels: Record<WeatherRecommendation, string> = {
  HIGHLY_RECOMMENDED: "Altamente recomendada",
  RECOMMENDED: "Recomendada",
  ACCEPTABLE: "Aceptable",
  NOT_RECOMMENDED: "No recomendada",
  WEATHER_WARNING: "Advertencia climática"
};
