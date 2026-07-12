"use client";

import { useState } from "react";
import { AlertTriangle, CalendarClock, Loader2, XCircle } from "lucide-react";

type Props = {
  orderCode: string;
  status: string;
  slotDate?: string | null;
};

export function TouristOrderActions({ orderCode, status, slotDate }: Props) {
  const [busy, setBusy] = useState<"cancel" | "reschedule" | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [cancelReason, setCancelReason] = useState("");
  const [newDate, setNewDate] = useState("");
  const [rescheduleReason, setRescheduleReason] = useState("");

  const canRequest = status === "PAID" || status === "CONFIRMED";
  const cancelPending = status === "CANCEL_REQUESTED";
  const reschedulePendingAdmin = status === "RESCHEDULE_REQUESTED";
  const reschedulePendingProvider = status === "RESCHEDULE_APPROVED";

  async function requestCancel() {
    setError(null);
    if (!cancelReason.trim()) {
      setError("Indica el motivo de la cancelación.");
      return;
    }
    try {
      setBusy("cancel");
      const response = await fetch("/api/excursion-orders/cancel-request", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ orderCode, reason: cancelReason.trim() })
      });
      const data = (await response.json()) as { error?: string };
      if (!response.ok) throw new Error(data.error ?? "No se pudo enviar la solicitud");
      window.location.reload();
    } catch (requestError) {
      setError(requestError instanceof Error ? requestError.message : "Error al solicitar");
    } finally {
      setBusy(null);
    }
  }

  async function requestReschedule() {
    setError(null);
    if (!newDate) {
      setError("Selecciona la nueva fecha.");
      return;
    }
    if (!rescheduleReason.trim()) {
      setError("Indica el motivo del reagendado.");
      return;
    }
    try {
      setBusy("reschedule");
      const response = await fetch("/api/excursion-orders/reschedule-request", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ orderCode, slotDate: newDate, reason: rescheduleReason.trim() })
      });
      const data = (await response.json()) as { error?: string };
      if (!response.ok) throw new Error(data.error ?? "No se pudo enviar la solicitud");
      window.location.reload();
    } catch (requestError) {
      setError(requestError instanceof Error ? requestError.message : "Error al solicitar");
    } finally {
      setBusy(null);
    }
  }

  if (cancelPending) {
    return (
      <p className="inline-flex items-center gap-2 text-sm font-semibold text-tezontle">
        <XCircle size={16} /> Cancelación solicitada — el equipo de Xantus la revisará
      </p>
    );
  }

  if (reschedulePendingAdmin) {
    return (
      <p className="inline-flex items-center gap-2 text-sm font-semibold text-jacaranda">
        <CalendarClock size={16} /> Reagendado solicitado — el equipo de Xantus lo revisará
      </p>
    );
  }

  if (reschedulePendingProvider) {
    return (
      <p className="inline-flex items-center gap-2 text-sm font-semibold text-chinampa">
        <CalendarClock size={16} /> Reagendado aprobado — tu proveedor confirmará la nueva fecha
      </p>
    );
  }

  if (!canRequest) return null;

  return (
    <div className="space-y-4">
      <p className="text-sm text-obsidian/60">¿Necesitas cambiar tu reservación? Envía una solicitud; primero la revisa el equipo de Xantus y luego tu proveedor confirma la nueva fecha.</p>

      <div className="rounded-lg border border-obsidian/10 bg-cantera/20 p-4">
        <p className="text-sm font-semibold">Solicitar cancelación</p>
        <textarea
          value={cancelReason}
          onChange={(event) => setCancelReason(event.target.value)}
          className="mt-2 min-h-20 w-full rounded border border-obsidian/15 px-3 py-2 text-sm"
          placeholder="Motivo de la cancelación (obligatorio)"
        />
        <button
          type="button"
          onClick={requestCancel}
          disabled={busy !== null}
          className="mt-3 inline-flex items-center gap-2 rounded border border-tezontle px-3 py-2 text-sm font-semibold text-tezontle disabled:opacity-60"
        >
          {busy === "cancel" ? <Loader2 size={16} className="animate-spin" /> : <XCircle size={16} />}
          {busy === "cancel" ? "Enviando…" : "Solicitar cancelación"}
        </button>
      </div>

      <div className="rounded-lg border border-obsidian/10 bg-cantera/20 p-4">
        <p className="text-sm font-semibold">Solicitar reagendado</p>
        {slotDate && (
          <p className="mt-1 text-xs text-obsidian/55">Fecha actual: {slotDate}</p>
        )}
        <label className="mt-2 block text-sm">
          Nueva fecha
          <input
            type="date"
            value={newDate}
            onChange={(event) => setNewDate(event.target.value)}
            className="mt-1 w-full rounded border border-obsidian/15 px-3 py-2"
          />
        </label>
        <textarea
          value={rescheduleReason}
          onChange={(event) => setRescheduleReason(event.target.value)}
          className="mt-2 min-h-20 w-full rounded border border-obsidian/15 px-3 py-2 text-sm"
          placeholder="Motivo del reagendado (obligatorio)"
        />
        <button
          type="button"
          onClick={requestReschedule}
          disabled={busy !== null}
          className="mt-3 inline-flex items-center gap-2 rounded bg-chinampa px-3 py-2 text-sm font-semibold text-white disabled:opacity-60"
        >
          {busy === "reschedule" ? <Loader2 size={16} className="animate-spin" /> : <CalendarClock size={16} />}
          {busy === "reschedule" ? "Enviando…" : "Solicitar reagendado"}
        </button>
      </div>

      {error && (
        <p className="flex items-start gap-1 text-xs text-red-600">
          <AlertTriangle size={14} className="mt-0.5 shrink-0" /> {error}
        </p>
      )}
    </div>
  );
}
