"use client";

import Link from "next/link";
import { useEffect, useRef, useState } from "react";
import { Bot, Loader2, MapPin, Send, Sparkles, User } from "lucide-react";
import { formatDuration, formatMoney } from "@/lib/format";

type ActivityOption = {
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

type Message = {
  role: "user" | "assistant";
  content: string;
  activities?: ActivityOption[];
};

const SUGGESTIONS = [
  "Quiero viajar este sábado, ¿qué opciones hay?",
  "Algo para el próximo fin de semana según el clima",
  "¿Cómo pago una reservación?"
];

const WELCOME =
  "¡Hola! Soy el asistente de Xantus. Dime qué día quieres viajar y te sugiero actividades según el clima y tu perfil. También puedo resolver dudas sobre reservas, pagos y cómo usar la página.";

export function AsistenteChat({ isTourist }: { isTourist: boolean }) {
  const [messages, setMessages] = useState<Message[]>([{ role: "assistant", content: WELCOME }]);
  const [input, setInput] = useState("");
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const endRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    endRef.current?.scrollIntoView({ behavior: "smooth" });
  }, [messages, loading]);

  async function send(text: string) {
    const trimmed = text.trim();
    if (!trimmed || loading) return;
    setError(null);

    const nextMessages: Message[] = [...messages, { role: "user", content: trimmed }];
    setMessages(nextMessages);
    setInput("");
    setLoading(true);

    try {
      const response = await fetch("/api/asistente/chat", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          messages: nextMessages.map((m) => ({ role: m.role, content: m.content }))
        })
      });
      const data = (await response.json()) as { reply?: string; activities?: ActivityOption[]; error?: string };
      if (!response.ok) throw new Error(data.error ?? "No se pudo contactar al asistente.");

      setMessages([
        ...nextMessages,
        { role: "assistant", content: data.reply || "…", activities: data.activities }
      ]);
    } catch (chatError) {
      setError(chatError instanceof Error ? chatError.message : "Error del asistente.");
    } finally {
      setLoading(false);
    }
  }

  return (
    <div className="flex h-[calc(100vh-180px)] min-h-[520px] flex-col overflow-hidden rounded-lg border border-obsidian/10 bg-white/95 shadow-soft backdrop-blur">
      <div className="flex-1 space-y-5 overflow-y-auto p-5 sm:p-6">
        {messages.map((message, index) => (
          <div key={index} className={`flex gap-3 ${message.role === "user" ? "flex-row-reverse" : ""}`}>
            <div
              className={`grid size-9 shrink-0 place-items-center rounded-full ${
                message.role === "user" ? "bg-obsidian text-white" : "bg-chinampa/15 text-chinampa"
              }`}
            >
              {message.role === "user" ? <User size={18} /> : <Bot size={18} />}
            </div>
            <div className={`max-w-[85%] space-y-3 ${message.role === "user" ? "items-end text-right" : ""}`}>
              <div
                className={`inline-block whitespace-pre-wrap rounded-lg px-4 py-3 text-sm leading-6 ${
                  message.role === "user" ? "bg-obsidian text-white" : "bg-cantera/60 text-obsidian"
                }`}
              >
                {message.content}
              </div>

              {message.activities && message.activities.length > 0 && (
                <div className="grid gap-3 text-left sm:grid-cols-2">
                  {message.activities.map((activity) => (
                    <article key={activity.slug} className="overflow-hidden rounded-lg border border-obsidian/10 bg-white">
                      <div className="relative h-28 w-full">
                        {/* eslint-disable-next-line @next/next/no-img-element */}
                        <img src={activity.imageUrl} alt={activity.name} className="h-full w-full object-cover" />
                        <span className="absolute left-2 top-2 rounded bg-white/90 px-2 py-0.5 text-[11px] font-semibold text-chinampa">
                          {activity.recommendationLabel}
                        </span>
                      </div>
                      <div className="space-y-2 p-3">
                        <h3 className="font-display text-lg font-semibold leading-tight">{activity.name}</h3>
                        <p className="flex items-center gap-1 text-xs text-obsidian/60">
                          <MapPin size={13} /> {activity.state} · {activity.category}
                        </p>
                        <p className="text-xs text-obsidian/60">
                          {formatMoney(activity.pricePerPerson)} / persona · {formatDuration(activity.durationMinutes)}
                        </p>
                        <Link
                          href={`/actividades/${activity.slug}`}
                          className="mt-1 block rounded bg-obsidian px-3 py-2 text-center text-sm font-semibold text-white"
                        >
                          Reservar
                        </Link>
                      </div>
                    </article>
                  ))}
                </div>
              )}
            </div>
          </div>
        ))}

        {loading && (
          <div className="flex gap-3">
            <div className="grid size-9 shrink-0 place-items-center rounded-full bg-chinampa/15 text-chinampa">
              <Bot size={18} />
            </div>
            <div className="inline-flex items-center gap-2 rounded-lg bg-cantera/60 px-4 py-3 text-sm text-obsidian/70">
              <Loader2 size={16} className="animate-spin" /> Pensando…
            </div>
          </div>
        )}
        <div ref={endRef} />
      </div>

      {messages.length <= 1 && (
        <div className="flex flex-wrap gap-2 px-5 pb-2 sm:px-6">
          {SUGGESTIONS.map((suggestion) => (
            <button
              key={suggestion}
              type="button"
              onClick={() => send(suggestion)}
              className="inline-flex items-center gap-1 rounded-full border border-obsidian/15 bg-white px-3 py-1.5 text-xs font-medium text-obsidian/70 hover:border-chinampa hover:text-chinampa"
            >
              <Sparkles size={13} /> {suggestion}
            </button>
          ))}
        </div>
      )}

      {error && <p className="px-5 text-sm text-red-600 sm:px-6">{error}</p>}
      {!isTourist && (
        <p className="px-5 pb-1 text-xs text-obsidian/55 sm:px-6">
          Inicia sesión como turista para recibir recomendaciones ajustadas a tu edad y salud, y poder reservar.
        </p>
      )}

      <form
        onSubmit={(event) => {
          event.preventDefault();
          void send(input);
        }}
        className="flex items-center gap-2 border-t border-obsidian/10 p-3 sm:p-4"
      >
        <input
          value={input}
          onChange={(event) => setInput(event.target.value)}
          placeholder="Escribe tu mensaje…"
          className="flex-1 rounded border border-obsidian/15 px-4 py-3 text-sm outline-none focus:border-chinampa"
          disabled={loading}
        />
        <button
          type="submit"
          disabled={loading || !input.trim()}
          className="grid size-11 shrink-0 place-items-center rounded bg-obsidian text-white disabled:opacity-50"
          aria-label="Enviar"
        >
          {loading ? <Loader2 size={18} className="animate-spin" /> : <Send size={18} />}
        </button>
      </form>
    </div>
  );
}
