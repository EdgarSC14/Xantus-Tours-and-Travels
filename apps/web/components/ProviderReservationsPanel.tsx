"use client";

import { useEffect, useMemo, useState } from "react";
import { AlertTriangle, CalendarClock, CheckCircle2, Loader2, Users } from "lucide-react";
import type { ProviderReservation, ReservationScheduleContext } from "@/lib/provider-orders";
import { formatMoney } from "@/lib/format";

type Props = {
  reservations: ProviderReservation[];
  datesByExcursion: Record<number, string[]>;
  scheduleByOrder: Record<string, ReservationScheduleContext>;
};

const MONTHS = ["ene", "feb", "mar", "abr", "may", "jun", "jul", "ago", "sep", "oct", "nov", "dic"];

function formatScheduleDate(dateStr: string): string {
  const [year, month, day] = dateStr.split("-").map(Number);
  if (!year || !month || !day) return dateStr;
  return `${day} ${MONTHS[month - 1]} ${year}`;
}

export function ProviderReservationsPanel({ reservations, datesByExcursion, scheduleByOrder }: Props) {
  if (reservations.length === 0) {
    return (
      <p className="mt-6 rounded-lg border border-dashed border-obsidian/20 bg-cantera/20 p-6 text-center text-sm text-obsidian/60">
        No tienes reservaciones pendientes de agendar ni reagendados por confirmar.
      </p>
    );
  }

  return (
    <div className="mt-6 space-y-4">
      {reservations.map((reservation) => (
        <ReservationCard
          key={reservation.id}
          reservation={reservation}
          availableDates={datesByExcursion[reservation.excursionId] ?? []}
          schedule={scheduleByOrder[reservation.orderCode]}
        />
      ))}
    </div>
  );
}

function ReservationCard({
  reservation,
  availableDates,
  schedule
}: {
  reservation: ProviderReservation;
  availableDates: string[];
  schedule?: ReservationScheduleContext;
}) {
  const isReschedule = reservation.requestType === "reschedule";
  const initialDate =
    schedule?.suggestedDate ??
    (isReschedule ? reservation.rescheduleRequestedDate : null) ??
    reservation.slotDate ??
    availableDates[0] ??
    "";
  const [slotDate, setSlotDate] = useState(initialDate);
  const [liveSchedule, setLiveSchedule] = useState<ReservationScheduleContext | undefined>(schedule);
  const [showDatePicker, setShowDatePicker] = useState(!initialDate);
  const [loading, setLoading] = useState(false);
  const [previewLoading, setPreviewLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [done, setDone] = useState(false);

  useEffect(() => {
    setSlotDate(initialDate);
    setLiveSchedule(schedule);
  }, [initialDate, schedule]);

  useEffect(() => {
    if (!slotDate || !showDatePicker) return;
    let active = true;
    setPreviewLoading(true);
    fetch(`/api/provider/orders/schedule-preview?orderCode=${encodeURIComponent(reservation.orderCode)}&slotDate=${encodeURIComponent(slotDate)}`)
      .then((res) => res.json())
      .then((data: { schedule?: ReservationScheduleContext; error?: string }) => {
        if (!active) return;
        if (data.schedule) setLiveSchedule(data.schedule);
      })
      .finally(() => active && setPreviewLoading(false));
    return () => {
      active = false;
    };
  }, [slotDate, showDatePicker, reservation.orderCode]);

  const activeSchedule = liveSchedule ?? schedule;
  const otherBookings = useMemo(
    () => (activeSchedule?.dayBookings ?? []).filter((booking) => !booking.isCurrent),
    [activeSchedule?.dayBookings]
  );
  const otherPeople = otherBookings.reduce((sum, booking) => sum + booking.numberOfPeople, 0);
  const hasConflictWarning = otherBookings.length > 0;
  const fits = activeSchedule?.fitsCurrentOrder ?? true;
  const preloaded = isReschedule
    ? Boolean(reservation.rescheduleRequestedDate && reservation.rescheduleRequestedDate === slotDate)
    : Boolean(reservation.slotDate && reservation.slotDate === slotDate);

  async function confirmSchedule() {
    setError(null);
    if (!slotDate) {
      setError("No hay fecha para confirmar.");
      return;
    }
    if (!fits) {
      setError("No hay cupo suficiente para esta reservación en la fecha indicada.");
      return;
    }
    try {
      setLoading(true);
      const response = await fetch("/api/provider/orders/schedule", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ orderCode: reservation.orderCode, slotDate })
      });
      const data = (await response.json()) as { error?: string };
      if (!response.ok) throw new Error(data.error ?? "No se pudo confirmar la cita");
      setDone(true);
    } catch (scheduleError) {
      setError(scheduleError instanceof Error ? scheduleError.message : "Error al agendar");
    } finally {
      setLoading(false);
    }
  }

  if (done) {
    return (
      <article className="rounded-lg border border-chinampa/30 bg-chinampa/5 p-5">
        <p className="font-semibold text-chinampa">
          {isReschedule ? "Reagendado confirmado y correo enviado al turista" : "Cita confirmada y correo enviado al turista"}
        </p>
        <p className="mt-1 text-sm text-obsidian/65">
          {reservation.orderCode} · {reservation.excursionName} · {formatScheduleDate(slotDate)}
        </p>
      </article>
    );
  }

  return (
    <article className={`rounded-lg border bg-white/95 p-5 shadow-soft ${isReschedule ? "border-jacaranda/30" : "border-obsidian/10"}`}>
      <div className="flex flex-wrap items-start justify-between gap-3">
        <div>
          <h3 className="font-display text-xl font-semibold">{reservation.excursionName}</h3>
          <p className="mt-1 font-mono text-xs text-obsidian/50">{reservation.orderCode}</p>
          <p className="mt-1 text-sm text-obsidian/65">
            {reservation.touristName} · {reservation.touristEmail}
          </p>
        </div>
        <span
          className={`rounded-full px-3 py-1 text-xs font-semibold ${
            isReschedule ? "bg-jacaranda/15 text-jacaranda" : "bg-maiz/25 text-obsidian"
          }`}
        >
          {isReschedule ? "Reagendado aprobado" : "Nueva reservación"}
        </span>
      </div>

      <dl className="mt-4 grid gap-3 text-sm sm:grid-cols-3">
        <div>
          <dt className="text-obsidian/55">Personas</dt>
          <dd className="font-semibold">{reservation.numberOfPeople}</dd>
        </div>
        <div>
          <dt className="text-obsidian/55">Total</dt>
          <dd className="font-semibold">{formatMoney(reservation.totalMxn)}</dd>
        </div>
        <div>
          <dt className="text-obsidian/55">Pago</dt>
          <dd className="font-semibold">{reservation.paymentMethod === "CRYPTO" ? "Wallet" : "Tarjeta"}</dd>
        </div>
      </dl>

      {isReschedule && reservation.slotDate ? (
        <div className="mt-4 rounded-lg border border-obsidian/10 bg-cantera/25 p-4">
          <p className="text-xs font-semibold uppercase tracking-wide text-obsidian/55">Fecha actual confirmada</p>
          <p className="mt-2 font-display text-2xl font-semibold leading-none">{formatScheduleDate(reservation.slotDate)}</p>
        </div>
      ) : null}

      {isReschedule && reservation.rescheduleRequestReason ? (
        <div className="mt-4 rounded-lg border border-jacaranda/25 bg-jacaranda/5 p-4">
          <p className="text-xs font-semibold uppercase tracking-wide text-jacaranda">Motivo del turista</p>
          <p className="mt-2 text-sm leading-relaxed text-obsidian/80">{reservation.rescheduleRequestReason}</p>
        </div>
      ) : null}

      <div className={`mt-4 rounded-lg border p-4 ${isReschedule ? "border-jacaranda/25 bg-jacaranda/5" : "border-chinampa/25 bg-chinampa/5"}`}>
        <p className={`text-xs font-semibold uppercase tracking-wide ${isReschedule ? "text-jacaranda" : "text-chinampa"}`}>
          {isReschedule ? "Nueva fecha solicitada" : "Fecha precargada del turista"}
        </p>
        {slotDate ? (
          <p className="mt-2 font-display text-3xl font-semibold leading-none">{formatScheduleDate(slotDate)}</p>
        ) : (
          <p className="mt-2 text-sm text-obsidian/65">El turista no indicó fecha. Selecciona una abajo.</p>
        )}
        {preloaded ? (
          <p className="mt-2 text-sm text-obsidian/65">
            {isReschedule
              ? "Revisa cupo para la nueva fecha y confirma el reagendado."
              : "Solo revisa que haya cupo y confirma. No hace falta volver a escribir la fecha."}
          </p>
        ) : null}
      </div>

      {activeSchedule && activeSchedule.capacity != null ? (
        <div className={`mt-4 rounded-lg p-4 text-sm ${fits ? "bg-cantera/35" : "bg-tezontle/10"}`}>
          <div className="flex items-start gap-2">
            {previewLoading ? (
              <Loader2 size={18} className="mt-0.5 shrink-0 animate-spin text-obsidian/50" />
            ) : fits ? (
              <CheckCircle2 size={18} className="mt-0.5 shrink-0 text-chinampa" />
            ) : (
              <AlertTriangle size={18} className="mt-0.5 shrink-0 text-tezontle" />
            )}
            <div>
              <p className="font-semibold">
                {fits
                  ? `Hay cupo para ${reservation.numberOfPeople} persona(s) en esta fecha.`
                  : `Solo quedan ${activeSchedule.remainingForOrder ?? 0} lugares y esta reservación necesita ${reservation.numberOfPeople}.`}
              </p>
              <p className="mt-1 text-obsidian/65">
                Capacidad del día: {activeSchedule.capacity} · Ocupados por otras reservas: {activeSchedule.reservedOthers} · Disponibles:{" "}
                {activeSchedule.remainingForOrder ?? 0}
              </p>
            </div>
          </div>
        </div>
      ) : null}

      {hasConflictWarning ? (
        <div className="mt-4 rounded-lg border border-maiz/40 bg-maiz/15 p-4">
          <div className="flex items-start gap-2">
            <Users size={18} className="mt-0.5 shrink-0 text-obsidian" />
            <div>
              <p className="font-semibold">Ya hay {otherBookings.length} cita(s) más este día</p>
              <p className="mt-1 text-sm text-obsidian/70">
                Total de otras personas agendadas: {otherPeople}. Revisa que no se sobrepase la capacidad antes de confirmar.
              </p>
              <ul className="mt-3 space-y-2 text-sm">
                {otherBookings.map((booking) => (
                  <li key={booking.orderCode} className="rounded bg-white/70 px-3 py-2">
                    <span className="font-semibold">{booking.touristName}</span>
                    <span className="text-obsidian/60"> · {booking.numberOfPeople} persona(s) · {booking.orderCode}</span>
                  </li>
                ))}
              </ul>
            </div>
          </div>
        </div>
      ) : (
        <p className="mt-4 rounded bg-cantera/30 px-3 py-2 text-sm text-obsidian/65">No hay otras citas confirmadas o pendientes en esta fecha para esta excursión.</p>
      )}

      <div className="mt-4 border-t border-obsidian/10 pt-4">
        {showDatePicker ? (
          <label className="block text-sm font-semibold">
            Cambiar fecha solo si es necesario
            {availableDates.length > 0 ? (
              <select
                className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2 font-normal"
                value={slotDate}
                onChange={(event) => setSlotDate(event.target.value)}
              >
                {availableDates.map((date) => (
                  <option key={date} value={date}>
                    {formatScheduleDate(date)}
                  </option>
                ))}
              </select>
            ) : (
              <input
                className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2 font-normal"
                type="date"
                value={slotDate}
                onChange={(event) => setSlotDate(event.target.value)}
                required
              />
            )}
          </label>
        ) : (
          <button type="button" onClick={() => setShowDatePicker(true)} className="text-sm font-semibold text-chinampa underline">
            Cambiar fecha
          </button>
        )}

        {error ? <p className="mt-3 rounded bg-red-50 p-3 text-sm text-red-700">{error}</p> : null}

        <button
          type="button"
          onClick={confirmSchedule}
          disabled={loading || !slotDate || !fits}
          className="mt-4 inline-flex items-center gap-2 rounded bg-chinampa px-4 py-2 text-sm font-semibold text-white disabled:opacity-60"
        >
          {loading ? <Loader2 size={16} className="animate-spin" /> : <CalendarClock size={16} />}
          {isReschedule ? "Confirmar reagendado y enviar correo" : "Confirmar cita y enviar correo"}
        </button>
      </div>
    </article>
  );
}
