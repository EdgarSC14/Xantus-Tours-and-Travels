"use client";

import { useState } from "react";
import { Loader2, RotateCcw, Clock, AlertTriangle } from "lucide-react";

type Props = {
  orderCode: string;
  requested: boolean;
};

export function RequestRefundButton({ orderCode, requested }: Props) {
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [done, setDone] = useState(requested);

  async function requestRefund() {
    setError(null);
    try {
      setBusy(true);
      const response = await fetch("/api/excursion-orders/refund-request", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ orderCode })
      });
      const data = await response.json();
      if (!response.ok) throw new Error(data.error ?? "No se pudo enviar la solicitud");
      setDone(true);
    } catch (requestError) {
      setError((requestError as Error).message);
    } finally {
      setBusy(false);
    }
  }

  if (done) {
    return (
      <span className="inline-flex items-center gap-1 text-sm font-semibold text-jacaranda">
        <Clock size={16} /> Reembolso solicitado
      </span>
    );
  }

  return (
    <div className="space-y-2">
      <button
        type="button"
        onClick={requestRefund}
        disabled={busy}
        className="inline-flex items-center gap-2 rounded border border-obsidian/20 px-3 py-2 text-sm font-semibold text-obsidian disabled:opacity-60"
      >
        {busy ? <Loader2 size={16} className="animate-spin" /> : <RotateCcw size={16} />}
        {busy ? "Enviando…" : "Solicitar reembolso"}
      </button>
      {error && (
        <p className="flex items-start gap-1 text-xs text-red-600">
          <AlertTriangle size={14} className="mt-0.5 shrink-0" /> {error}
        </p>
      )}
    </div>
  );
}
