import { NextRequest, NextResponse } from "next/server";
import {
  deepseekChat,
  deepseekConfigured,
  RECOMMEND_TOOL,
  SYSTEM_PROMPT,
  type ChatMessage
} from "@/lib/deepseek";
import { getRecommendedActivities, type TouristProfile } from "@/lib/activities";
import { formatMoney, formatDuration } from "@/lib/format";
import { getSessionUser } from "@/lib/session";
import { getWeather, todayCdmx } from "@/lib/weather";

export const dynamic = "force-dynamic";

type IncomingMessage = { role: "user" | "assistant"; content: string };
type Body = { messages?: IncomingMessage[] };

export type ActivityOption = {
  slug: string;
  name: string;
  state: string;
  category: string;
  pricePerPerson: number;
  durationMinutes: number;
  environment: string;
  recommendationLabel: string;
  imageUrl: string;
};

const MAX_TOOL_ROUNDS = 3;

function daysBetween(fromIso: string, toIso: string): number {
  const from = new Date(`${fromIso}T00:00:00Z`).getTime();
  const to = new Date(`${toIso}T00:00:00Z`).getTime();
  return Math.round((to - from) / 86_400_000);
}

async function recommendForDate(
  fecha: string,
  profile: TouristProfile | null
): Promise<{ toolResult: string; activities: ActivityOption[] }> {
  if (!/^\d{4}-\d{2}-\d{2}$/.test(fecha)) {
    return { toolResult: "Fecha inválida. Pide al usuario una fecha en formato día/mes/año.", activities: [] };
  }

  const today = todayCdmx();
  const diff = daysBetween(today, fecha);
  if (diff < 0) {
    return { toolResult: "Esa fecha ya pasó. Pide al usuario una fecha futura.", activities: [] };
  }
  if (diff > 15) {
    return {
      toolResult: "El pronóstico del clima solo está disponible para los próximos 16 días. Pide una fecha más cercana.",
      activities: []
    };
  }

  let weather;
  try {
    weather = await getWeather(fecha);
  } catch {
    return {
      toolResult: "No se pudo obtener el clima para esa fecha. Pide al usuario que elija otra fecha dentro de los próximos 16 días.",
      activities: []
    };
  }

  const scored = await getRecommendedActivities(weather, { date: fecha }, profile);
  const options: ActivityOption[] = scored
    .filter((activity) => activity.recommendation !== "NOT_RECOMMENDED")
    .slice(0, 6)
    .map((activity) => ({
      slug: activity.slug,
      name: activity.name,
      state: activity.state,
      category: activity.category,
      pricePerPerson: activity.pricePerPerson,
      durationMinutes: activity.durationMinutes,
      environment: activity.environment,
      recommendationLabel: activity.recommendationLabel,
      imageUrl: activity.imageUrl
    }));

  if (options.length === 0) {
    return {
      toolResult: `Para el ${fecha} el clima será "${weather.condition}", ${weather.temperature}°C, ${weather.rainProbability}% de lluvia. No hay actividades recomendables y seguras para el perfil del turista ese día. Sugiere probar otra fecha.`,
      activities: []
    };
  }

  const summary = options
    .map(
      (o, i) =>
        `${i + 1}. ${o.name} (${o.state}, ${o.category}) — ${formatMoney(o.pricePerPerson)}/persona, ${formatDuration(
          o.durationMinutes
        )}, ${o.recommendationLabel}.`
    )
    .join("\n");

  return {
    toolResult: `Clima para el ${fecha}: ${weather.condition}, ${weather.temperature}°C, ${weather.rainProbability}% de lluvia, viento ${weather.windSpeed} km/h.\nOpciones recomendadas y seguras para este turista:\n${summary}\n\nPresenta estas opciones brevemente y dile que puede pulsar "Reservar" en la que prefiera para ir al resumen y pagar. No inventes otras.`,
    activities: options
  };
}

export async function POST(request: NextRequest) {
  if (!deepseekConfigured()) {
    return NextResponse.json(
      { error: "El asistente IA no está configurado. Agrega DEEPSEEK_API_KEY en .env.local" },
      { status: 503 }
    );
  }

  let body: Body;
  try {
    body = (await request.json()) as Body;
  } catch {
    return NextResponse.json({ error: "JSON inválido" }, { status: 400 });
  }

  const history = Array.isArray(body.messages) ? body.messages : [];
  const clean = history
    .filter((m) => (m.role === "user" || m.role === "assistant") && typeof m.content === "string")
    .slice(-12)
    .map((m) => ({ role: m.role, content: m.content.slice(0, 2000) }));

  if (clean.length === 0 || clean[clean.length - 1]?.role !== "user") {
    return NextResponse.json({ error: "Falta el mensaje del usuario" }, { status: 400 });
  }

  const user = await getSessionUser();
  const profile: TouristProfile | null =
    user && user.role === "TOURIST"
      ? { age: user.age, medicalConditions: user.medicalConditions, physicalCondition: user.physicalCondition }
      : null;

  const profileText = profile
    ? `Perfil del turista conectado — edad: ${profile.age ?? "no especificada"}; condiciones médicas: ${
        profile.medicalConditions || "ninguna"
      }; condición física/discapacidad: ${profile.physicalCondition || "ninguna"}.`
    : "El usuario no ha iniciado sesión como turista, así que aún no hay perfil. Puedes recomendar por clima, pero invítalo a iniciar sesión para reservar.";

  const messages: ChatMessage[] = [
    { role: "system", content: SYSTEM_PROMPT },
    { role: "system", content: `Fecha de hoy (Ciudad de México): ${todayCdmx()}. ${profileText}` },
    ...clean.map((m) => ({ role: m.role as ChatMessage["role"], content: m.content }))
  ];

  let activities: ActivityOption[] = [];

  try {
    for (let round = 0; round < MAX_TOOL_ROUNDS; round++) {
      const reply = await deepseekChat(messages, [RECOMMEND_TOOL]);
      messages.push(reply);

      const toolCalls = reply.tool_calls ?? [];
      if (toolCalls.length === 0) {
        return NextResponse.json({ reply: reply.content ?? "", activities });
      }

      for (const call of toolCalls) {
        if (call.function.name === "recomendar_actividades") {
          let fecha = "";
          try {
            fecha = String((JSON.parse(call.function.arguments || "{}") as { fecha?: string }).fecha ?? "");
          } catch {
            fecha = "";
          }
          const result = await recommendForDate(fecha, profile);
          if (result.activities.length > 0) activities = result.activities;
          messages.push({ role: "tool", tool_call_id: call.id, content: result.toolResult });
        } else {
          messages.push({ role: "tool", tool_call_id: call.id, content: "Herramienta no disponible." });
        }
      }
    }

    // Si se agotaron las rondas de herramientas, pide una respuesta final sin tools.
    const finalReply = await deepseekChat(messages);
    return NextResponse.json({ reply: finalReply.content ?? "", activities });
  } catch (error) {
    return NextResponse.json(
      { error: error instanceof Error ? error.message : "Error del asistente IA" },
      { status: 502 }
    );
  }
}
