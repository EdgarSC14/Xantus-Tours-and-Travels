import { NextResponse } from "next/server";
import { getRecommendedActivities } from "@/lib/activities";
import { getWeather } from "@/lib/weather";

export async function GET(request: Request) {
  const date = new URL(request.url).searchParams.get("date") ?? undefined;
  const weather = await getWeather(date);

  return NextResponse.json({
    weather,
    activities: await getRecommendedActivities(weather)
  });
}
