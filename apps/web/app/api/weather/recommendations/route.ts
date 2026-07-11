import { NextResponse } from "next/server";
import { getRecommendedActivities } from "@/lib/activities";
import { getLocation } from "@/lib/locations";
import { getWeather } from "@/lib/weather";

export async function GET(request: Request) {
  const searchParams = new URL(request.url).searchParams;
  const date = searchParams.get("date") ?? undefined;
  const requestedState = searchParams.get("state") ?? undefined;
  const state = requestedState ? (await getLocation(requestedState)).key : undefined;
  const weather = await getWeather(date, searchParams.get("fresh") === "1", state);

  return NextResponse.json({
    weather,
    activities: await getRecommendedActivities(weather, { state })
  });
}
