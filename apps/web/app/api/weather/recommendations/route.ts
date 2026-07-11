import { NextResponse } from "next/server";
import { getRecommendedActivities } from "@/lib/activities";
import { getWeather } from "@/lib/weather";

export async function GET(request: Request) {
  const searchParams = new URL(request.url).searchParams;
  const date = searchParams.get("date") ?? undefined;
  const state = searchParams.get("state") ?? undefined;
  const weather = await getWeather(date, searchParams.get("fresh") === "1", state);

  return NextResponse.json({
    weather,
    activities: await getRecommendedActivities(weather)
  });
}
