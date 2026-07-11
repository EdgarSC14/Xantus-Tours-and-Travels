import { NextResponse } from "next/server";
import { getRecommendedActivities } from "@/lib/activities";
import { getLocation } from "@/lib/locations";
import { getWeather } from "@/lib/weather";

export async function GET(request: Request) {
  const searchParams = new URL(request.url).searchParams;
  const date = searchParams.get("date") ?? undefined;
  const requestedState = searchParams.get("state") ?? undefined;
  const state = requestedState ? (await getLocation(requestedState)).key : undefined;
  const people = Math.max(1, Math.min(20, Number(searchParams.get("people") ?? 1) || 1));
  const weather = await getWeather(date, false, state);
  const activities = (await getRecommendedActivities(weather, { state, people })).filter((activity) =>
    ["HIGHLY_RECOMMENDED", "RECOMMENDED"].includes(activity.recommendation)
  );

  return NextResponse.json({ activities });
}
