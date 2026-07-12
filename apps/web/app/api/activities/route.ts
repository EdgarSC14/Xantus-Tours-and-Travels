import { NextResponse } from "next/server";
import { getRecommendedActivities } from "@/lib/activities";
import { getLocation } from "@/lib/locations";
import { getWeather } from "@/lib/weather";

export async function GET(request: Request) {
  const searchParams = new URL(request.url).searchParams;
  const date = searchParams.get("date") ?? undefined;
  const requestedState = searchParams.get("state") ?? undefined;
  const location = requestedState ? await getLocation(requestedState) : undefined;
  const state = location?.key;
  const people = Math.max(1, Math.min(20, Number(searchParams.get("people") ?? 1) || 1));
  const weather = await getWeather(date, false, location ?? state);
  const activities = (await getRecommendedActivities(weather, { state, people, date })).filter((activity) =>
    ["HIGHLY_RECOMMENDED", "RECOMMENDED"].includes(activity.recommendation)
  );

  return NextResponse.json({ activities });
}
