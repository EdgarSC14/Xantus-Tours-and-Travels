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
    <div className="glass-panel assistant-panel">
      <div className="assistant-panel-header">
        <p className="font-mono text-xs uppercase tracking-[0.2em] text-obsidian/50">Mesa de viaje</p>
        <p className="mt-1 font-display text-2xl font-semibold leading-none">Recomendaciones con clima vivo</p>
      </div>
      <div className="assistant-scroll">
        {messages.map((message, index) => (
          <div key={index} className={`assistant-message-row ${message.role === "user" ? "user" : ""}`}>
            <div className="assistant-avatar">
              {message.role === "user" ? <User size={18} /> : <Bot size={18} />}
            </div>
            <div className="assistant-message-body space-y-3">
              <div className="assistant-bubble">
                {message.content}
              </div>

              {message.activities && message.activities.length > 0 && (
                <div className="assistant-result-grid">
                  {message.activities.map((activity) => (
                    <article key={activity.slug} className="quiet-card assistant-result-card">
                      <div className="assistant-result-image">
                        {/* eslint-disable-next-line @next/next/no-img-element */}
                        <img src={activity.imageUrl} alt={activity.name} />
                        <span className="assistant-result-badge">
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
                          className="assistant-booking-link mt-1"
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
          <div className="assistant-message-row">
            <div className="assistant-avatar">
              <Bot size={18} />
            </div>
            <div className="assistant-bubble inline-flex items-center gap-2 text-obsidian/70">
              <Loader2 size={16} className="animate-spin" /> Pensando…
            </div>
          </div>
        )}
        <div ref={endRef} />
      </div>

      {messages.length <= 1 && (
        <div className="assistant-suggestions">
          {SUGGESTIONS.map((suggestion) => (
            <button
              key={suggestion}
              type="button"
              onClick={() => send(suggestion)}
              className="assistant-chip"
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
        className="assistant-form"
      >
        <input
          value={input}
          onChange={(event) => setInput(event.target.value)}
          placeholder="Escribe tu mensaje…"
          className="field-surface flex-1 rounded px-4 py-3 text-sm outline-none"
          disabled={loading}
        />
        <button
          type="submit"
          disabled={loading || !input.trim()}
          className="assistant-send"
          aria-label="Enviar"
        >
          {loading ? <Loader2 size={18} className="animate-spin" /> : <Send size={18} />}
        </button>
      </form>
    </div>
  );
}
