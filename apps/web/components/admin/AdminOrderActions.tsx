"use client";

import { useState } from "react";
import { CalendarClock, CheckCircle2, Loader2, XCircle } from "lucide-react";

type Props = {
  orderCode: string;
  status: string;
  cancellationReason?: string | null;
  rescheduleRequestedDate?: string | null;
  rescheduleRequestReason?: string | null;
  slotDate?: string | null;
};

export function AdminOrderActions({
  orderCode,
  status,
  cancellationReason,
  rescheduleRequestedDate,
  rescheduleRequestReason,
  slotDate
}: Props) {
  const [loading, setLoading] = useState<"approve-cancel" | "reject-cancel" | "approve-reschedule" | "reject-reschedule" | null>(null);
  const [error, setError] = useState<string | null>(null);

  async function callApi(path: string, label: typeof loading) {
    setError(null);
    try {
      setLoading(label);
      const response = await fetch(path, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ orderCode })
      });
      const data = (await response.json()) as { error?: string };
      if (!response.ok) throw new Error(data.error ?? "No se pudo completar la acción");
      window.location.reload();
    } catch (actionError) {
      setError(actionError instanceof Error ? actionError.message : "Error");
    } finally {
      setLoading(null);
    }
  }

  if (status === "CANCEL_REQUESTED") {
    return (
      <div className="space-y-3">
        <p className="rounded bg-tezontle/10 p-3 text-sm text-obsidian/80">
          <span className="font-semibold">Motivo del turista:</span> {cancellationReason ?? "—"}
        </p>
        {error && <p className="rounded bg-red-50 p-3 text-sm text-red-700">{error}</p>}
        <div className="flex flex-wrap gap-2">
          <button
            type="button"
            onClick={() => callApi("/api/admin/orders/approve-cancel", "approve-cancel")}
            disabled={loading !== null}
            className="inline-flex items-center gap-2 rounded bg-tezontle px-4 py-2 text-sm font-semibold text-white disabled:opacity-60"
          >
            {loading === "approve-cancel" ? <Loader2 size={16} className="animate-spin" /> : <CheckCircle2 size={16} />}
            Aprobar cancelación
          </button>
          <button
            type="button"
            onClick={() => callApi("/api/admin/orders/reject-cancel", "reject-cancel")}
            disabled={loading !== null}
            className="inline-flex items-center gap-2 rounded border border-obsidian/20 px-4 py-2 text-sm font-semibold disabled:opacity-60"
          >
            {loading === "reject-cancel" ? <Loader2 size={16} className="animate-spin" /> : <XCircle size={16} />}
            Rechazar
          </button>
        </div>
      </div>
    );
  }

  if (status === "RESCHEDULE_REQUESTED") {
    return (
      <div className="space-y-3">
        <dl className="grid gap-2 rounded bg-jacaranda/10 p-3 text-sm sm:grid-cols-2">
          <div>
            <dt className="text-obsidian/55">Fecha actual</dt>
            <dd className="font-semibold">{slotDate ?? "Sin asignar"}</dd>
          </div>
          <div>
            <dt className="text-obsidian/55">Nueva fecha solicitada</dt>
            <dd className="font-semibold text-chinampa">{rescheduleRequestedDate ?? "—"}</dd>
          </div>
        </dl>
        <p className="rounded bg-jacaranda/10 p-3 text-sm text-obsidian/80">
          <span className="font-semibold">Motivo del turista:</span> {rescheduleRequestReason ?? "—"}
        </p>
        {error && <p className="rounded bg-red-50 p-3 text-sm text-red-700">{error}</p>}
        <div className="flex flex-wrap gap-2">
          <button
            type="button"
            onClick={() => callApi("/api/admin/orders/approve-reschedule", "approve-reschedule")}
            disabled={loading !== null}
            className="inline-flex items-center gap-2 rounded bg-chinampa px-4 py-2 text-sm font-semibold text-white disabled:opacity-60"
          >
            {loading === "approve-reschedule" ? <Loader2 size={16} className="animate-spin" /> : <CalendarClock size={16} />}
            Aprobar y enviar al proveedor
          </button>
          <button
            type="button"
            onClick={() => callApi("/api/admin/orders/reject-reschedule", "reject-reschedule")}
            disabled={loading !== null}
            className="inline-flex items-center gap-2 rounded border border-obsidian/20 px-4 py-2 text-sm font-semibold disabled:opacity-60"
          >
            {loading === "reject-reschedule" ? <Loader2 size={16} className="animate-spin" /> : <XCircle size={16} />}
            Rechazar
          </button>
        </div>
      </div>
    );
  }

  return null;
}
