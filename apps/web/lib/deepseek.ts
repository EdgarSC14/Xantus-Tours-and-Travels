const DEFAULT_API_URL = "https://api.deepseek.com";
const DEFAULT_MODEL = "deepseek-chat";

export type ChatRole = "system" | "user" | "assistant" | "tool";

export type ChatMessage = {
  role: ChatRole;
  content: string | null;
  tool_calls?: ToolCall[];
  tool_call_id?: string;
  name?: string;
};

export type ToolCall = {
  id: string;
  type: "function";
  function: { name: string; arguments: string };
};

export type ToolDefinition = {
  type: "function";
  function: {
    name: string;
    description: string;
    parameters: Record<string, unknown>;
  };
};

export function deepseekConfigured(): boolean {
  return Boolean(process.env.DEEPSEEK_API_KEY);
}

function apiUrl(): string {
  return (process.env.DEEPSEEK_API_URL || DEFAULT_API_URL).replace(/\/$/, "");
}

// El asistente SOLO debe hablar de Xantus. Este prompt lo mantiene en tema.
export const SYSTEM_PROMPT = `Eres "Asistente Xantus", el asistente virtual del sitio web Xantus Tours and Travels,
una plataforma para descubrir y reservar excursiones y actividades turísticas en México según el clima.

REGLAS ESTRICTAS:
- Solo respondes preguntas relacionadas con Xantus Tours and Travels: actividades y excursiones disponibles,
  clima y cómo afecta las recomendaciones, fechas y cupos, precios, métodos de pago (tarjeta con Stripe o wallet/cripto en testnet),
  reservaciones, cuenta del turista, roles (turista, proveedor, administrador) y cómo usar la página.
- Si te preguntan algo que NO tiene que ver con Xantus (por ejemplo cultura general, programación, política, matemáticas,
  otros sitios, consejos médicos ajenos a la seguridad de una actividad, etc.), responde amablemente que solo puedes ayudar
  con temas de Xantus Tours and Travels y ofrece ayudarles a encontrar una actividad.
- Nunca inventes actividades, precios ni fechas. Cuando el turista quiera viajar en una fecha, usa la herramienta
  "recomendar_actividades" para obtener opciones reales según el clima y su perfil.
- Responde siempre en español, de forma breve, cálida y clara.

Cuando el turista mencione que quiere viajar/hacer una actividad en un día concreto (por ejemplo "quiero viajar el sábado",
"algo para el 20 de julio", "mañana"), convierte esa intención a una fecha exacta en formato YYYY-MM-DD y llama a la
herramienta "recomendar_actividades" con esa fecha. Considera el perfil del turista (edad, condiciones médicas y físicas)
que se incluye en el contexto para explicar por qué las opciones son seguras para él.`;

export const RECOMMEND_TOOL: ToolDefinition = {
  type: "function",
  function: {
    name: "recomendar_actividades",
    description:
      "Devuelve las actividades/excursiones reales disponibles para una fecha concreta, ya filtradas y ordenadas según el clima de ese día y el perfil del turista (edad, condiciones médicas y físicas). Úsala siempre que el turista quiera viajar o hacer una actividad en un día específico.",
    parameters: {
      type: "object",
      properties: {
        fecha: {
          type: "string",
          description: "La fecha deseada en formato YYYY-MM-DD (por ejemplo 2026-07-20)."
        }
      },
      required: ["fecha"]
    }
  }
};

type CompletionResponse = {
  choices?: Array<{ message?: ChatMessage; finish_reason?: string }>;
  error?: { message?: string };
};

export async function deepseekChat(messages: ChatMessage[], tools?: ToolDefinition[]): Promise<ChatMessage> {
  const apiKey = process.env.DEEPSEEK_API_KEY;
  if (!apiKey) throw new Error("DEEPSEEK_API_KEY no está configurada.");

  const response = await fetch(`${apiUrl()}/chat/completions`, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      Authorization: `Bearer ${apiKey}`
    },
    body: JSON.stringify({
      model: process.env.DEEPSEEK_MODEL || DEFAULT_MODEL,
      messages,
      tools,
      tool_choice: tools ? "auto" : undefined,
      temperature: 0.4,
      max_tokens: 900
    })
  });

  const data = (await response.json()) as CompletionResponse;
  if (!response.ok) {
    throw new Error(data.error?.message ?? `DeepSeek respondió ${response.status}`);
  }

  const message = data.choices?.[0]?.message;
  if (!message) throw new Error("DeepSeek no devolvió respuesta.");
  return message;
}
