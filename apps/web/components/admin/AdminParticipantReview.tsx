"use client";

import { useState } from "react";
import { CheckCircle2, Loader2, XCircle } from "lucide-react";
import type { OrderParticipant } from "@/lib/participants";
import { formatMoney } from "@/lib/format";

type Props = {
  orderCode: string;
  unitPrice: number;
  participants: OrderParticipant[];
};

const REVIEW_LABELS: Record<string, string> = {
  PENDING: "Pendiente",
  APPROVED: "Aprobado",
  REJECTED: "Rechazado"
};

export function AdminParticipantReview({ orderCode, unitPrice, participants }: Props) {
  const [loading, setLoading] = useState<string | null>(null);
  const [finalizing, setFinalizing] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [reasons, setReasons] = useState<Record<string, string>>({});

  const pendingCount = participants.filter((person) => person.reviewStatus === "PENDING").length;
  const allReviewed = pendingCount === 0;

  async function reviewParticipant(participantId: string, decision: "APPROVED" | "REJECTED") {
    setError(null);
    const rejectionReason = reasons[participantId]?.trim();
    if (decision === "REJECTED" && !rejectionReason) {
      setError("Indica el motivo del rechazo.");
      return;
    }

    try {
      setLoading(participantId);
      const response = await fetch("/api/admin/participants/review", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ orderCode, participantId, decision, rejectionReason })
      });
      const data = (await response.json()) as { error?: string };
      if (!response.ok) throw new Error(data.error ?? "No se pudo registrar la revisión");
      window.location.reload();
    } catch (reviewError) {
      setError(reviewError instanceof Error ? reviewError.message : "Error");
    } finally {
      setLoading(null);
    }
  }

  async function finalizeReview() {
    setError(null);
    try {
      setFinalizing(true);
      const response = await fetch("/api/admin/participants/finalize", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ orderCode })
      });
      const data = (await response.json()) as { error?: string; refundAmountMxn?: number; approvedCount?: number };
      if (!response.ok) throw new Error(data.error ?? "No se pudo finalizar la revisión");
      window.location.reload();
    } catch (finalizeError) {
      setError(finalizeError instanceof Error ? finalizeError.message : "Error");
    } finally {
      setFinalizing(false);
    }
  }

  const rejectedPreview = participants.filter((person) => person.reviewStatus === "REJECTED").length;
  const approvedPreview = participants.filter((person) => person.reviewStatus === "APPROVED").length;

  return (
    <div className="space-y-4">
      {participants.map((person) => (
        <article key={person.id} className="rounded-lg border border-obsidian/10 bg-cantera/20 p-4">
          <div className="flex flex-wrap items-start justify-between gap-3">
            <div>
              <p className="font-semibold">
                Persona {person.participantIndex}: {person.fullName}
              </p>
              <p className="text-sm text-obsidian/60">{person.age} años</p>
            </div>
            <span className="rounded-full bg-white px-3 py-1 text-xs font-semibold">{REVIEW_LABELS[person.reviewStatus] ?? person.reviewStatus}</span>
          </div>

          {(person.medicalConditions || person.physicalCondition) && (
            <dl className="mt-3 grid gap-2 text-sm sm:grid-cols-2">
              {person.medicalConditions ? (
                <div>
                  <dt className="text-obsidian/55">Condiciones médicas</dt>
                  <dd>{person.medicalConditions}</dd>
                </div>
              ) : null}
              {person.physicalCondition ? (
                <div>
                  <dt className="text-obsidian/55">Discapacidad / limitación</dt>
                  <dd>{person.physicalCondition}</dd>
                </div>
              ) : null}
            </dl>
          )}

          {person.reviewStatus === "REJECTED" && person.rejectionReason ? (
            <p className="mt-3 rounded bg-tezontle/10 p-3 text-sm">
              <span className="font-semibold">Motivo:</span> {person.rejectionReason}
            </p>
          ) : null}

          {person.reviewStatus === "PENDING" ? (
            <div className="mt-4 space-y-3 border-t border-obsidian/10 pt-4">
              <label className="block text-sm font-semibold">
                Motivo si rechazas (edad, salud, actividad no apta…)
                <textarea
                  className="mt-1 min-h-16 w-full rounded border border-obsidian/15 px-3 py-2 font-normal"
                  value={reasons[person.id] ?? ""}
                  onChange={(event) => setReasons((current) => ({ ...current, [person.id]: event.target.value }))}
                  placeholder="Ej. Menor de edad — actividad solo para adultos"
                />
              </label>
              <div className="flex flex-wrap gap-2">
                <button
                  type="button"
                  onClick={() => reviewParticipant(person.id, "APPROVED")}
                  disabled={loading !== null}
                  className="inline-flex items-center gap-2 rounded bg-chinampa px-4 py-2 text-sm font-semibold text-white disabled:opacity-60"
                >
                  {loading === person.id ? <Loader2 size={16} className="animate-spin" /> : <CheckCircle2 size={16} />}
                  Aprobar
                </button>
                <button
                  type="button"
                  onClick={() => reviewParticipant(person.id, "REJECTED")}
                  disabled={loading !== null}
                  className="inline-flex items-center gap-2 rounded bg-tezontle px-4 py-2 text-sm font-semibold text-white disabled:opacity-60"
                >
                  {loading === person.id ? <Loader2 size={16} className="animate-spin" /> : <XCircle size={16} />}
                  Rechazar
                </button>
              </div>
            </div>
          ) : null}
        </article>
      ))}

      {error ? <p className="rounded bg-red-50 p-3 text-sm text-red-700">{error}</p> : null}

      {allReviewed ? (
        <div className="rounded-lg border border-chinampa/30 bg-chinampa/5 p-4">
          <p className="text-sm text-obsidian/75">
            Resumen: {approvedPreview} aprobado(s), {rejectedPreview} rechazado(s).
            {rejectedPreview > 0 ? ` Reembolso estimado por cupos no utilizables: ${formatMoney(unitPrice * rejectedPreview + Math.round(unitPrice * rejectedPreview * 0.12))}.` : ""}
          </p>
          <button
            type="button"
            onClick={finalizeReview}
            disabled={finalizing}
            className="mt-3 inline-flex items-center gap-2 rounded bg-obsidian px-4 py-2 text-sm font-semibold text-white disabled:opacity-60"
          >
            {finalizing ? <Loader2 size={16} className="animate-spin" /> : <CheckCircle2 size={16} />}
            Finalizar revisión y liberar cupos
          </button>
        </div>
      ) : (
        <p className="text-sm text-obsidian/60">{pendingCount} participante(s) pendiente(s) de revisión.</p>
      )}
    </div>
  );
}
