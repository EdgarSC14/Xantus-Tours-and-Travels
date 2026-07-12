"use client";

import { useMemo, useState } from "react";
import { CalendarDays, ChevronLeft, ChevronRight, Trash2 } from "lucide-react";

type Slot = { date: string; places: number };

const DEFAULT_PLACES = 10;
const WEEKDAYS = ["Do", "Lu", "Ma", "Mi", "Ju", "Vi", "Sa"];
const MONTHS = [
  "Enero",
  "Febrero",
  "Marzo",
  "Abril",
  "Mayo",
  "Junio",
  "Julio",
  "Agosto",
  "Septiembre",
  "Octubre",
  "Noviembre",
  "Diciembre"
];
const MONTHS_SHORT = ["ene", "feb", "mar", "abr", "may", "jun", "jul", "ago", "sep", "oct", "nov", "dic"];

function pad(value: number): string {
  return String(value).padStart(2, "0");
}

function ymd(year: number, monthIndex: number, day: number): string {
  return `${year}-${pad(monthIndex + 1)}-${pad(day)}`;
}

function parseInitial(value?: string): Slot[] {
  if (!value) return [];
  return value
    .split("\n")
    .map((line) => line.trim())
    .filter(Boolean)
    .map((line) => {
      const [date, placesRaw] = line.split(":");
      const places = Number(placesRaw);
      if (!/^\d{4}-\d{2}-\d{2}$/.test(date ?? "") || !Number.isInteger(places) || places < 1) return null;
      return { date, places } as Slot;
    })
    .filter((slot): slot is Slot => slot !== null);
}

function formatDate(dateStr: string): string {
  const [year, month, day] = dateStr.split("-").map(Number);
  if (!year || !month || !day) return dateStr;
  return `${day} ${MONTHS_SHORT[month - 1] ?? ""} ${year}`;
}

export function DateSlotsPicker({ name, defaultValue }: { name: string; defaultValue?: string }) {
  const [slots, setSlots] = useState<Slot[]>(() => parseInitial(defaultValue));
  const today = new Date();
  const todayStr = ymd(today.getFullYear(), today.getMonth(), today.getDate());
  const [view, setView] = useState(() => ({ year: today.getFullYear(), month: today.getMonth() }));

  const selected = useMemo(() => new Set(slots.map((slot) => slot.date)), [slots]);
  const sorted = useMemo(() => [...slots].sort((a, b) => a.date.localeCompare(b.date)), [slots]);
  const serialized = useMemo(() => sorted.map((slot) => `${slot.date}:${slot.places}`).join("\n"), [sorted]);

  const firstWeekday = new Date(view.year, view.month, 1).getDay();
  const daysInMonth = new Date(view.year, view.month + 1, 0).getDate();
  const isCurrentOrPastMonth = view.year < today.getFullYear() || (view.year === today.getFullYear() && view.month <= today.getMonth());

  function goToMonth(offset: number) {
    setView((prev) => {
      const date = new Date(prev.year, prev.month + offset, 1);
      return { year: date.getFullYear(), month: date.getMonth() };
    });
  }

  function toggle(dateStr: string) {
    setSlots((prev) => {
      if (prev.some((slot) => slot.date === dateStr)) return prev.filter((slot) => slot.date !== dateStr);
      return [...prev, { date: dateStr, places: DEFAULT_PLACES }];
    });
  }

  function setPlaces(dateStr: string, places: number) {
    setSlots((prev) => prev.map((slot) => (slot.date === dateStr ? { ...slot, places } : slot)));
  }

  function remove(dateStr: string) {
    setSlots((prev) => prev.filter((slot) => slot.date !== dateStr));
  }

  return (
    <div>
      <input type="hidden" name={name} value={serialized} />
      <div className="grid gap-4 sm:grid-cols-2">
        <div className="rounded-lg border border-obsidian/15 bg-white p-4">
          <div className="flex items-center justify-between">
            <button
              type="button"
              onClick={() => goToMonth(-1)}
              disabled={isCurrentOrPastMonth}
              className="grid size-8 place-items-center rounded border border-obsidian/15 text-obsidian disabled:opacity-30"
              aria-label="Mes anterior"
            >
              <ChevronLeft size={16} />
            </button>
            <p className="font-display text-lg font-semibold">
              {MONTHS[view.month]} {view.year}
            </p>
            <button
              type="button"
              onClick={() => goToMonth(1)}
              className="grid size-8 place-items-center rounded border border-obsidian/15 text-obsidian"
              aria-label="Mes siguiente"
            >
              <ChevronRight size={16} />
            </button>
          </div>

          <div className="mt-4 grid grid-cols-7 gap-1 text-center text-xs font-semibold text-obsidian/50">
            {WEEKDAYS.map((weekday) => (
              <span key={weekday} className="py-1">
                {weekday}
              </span>
            ))}
          </div>

          <div className="mt-1 grid grid-cols-7 gap-1">
            {Array.from({ length: firstWeekday }).map((_, index) => (
              <span key={`blank-${index}`} />
            ))}
            {Array.from({ length: daysInMonth }).map((_, index) => {
              const day = index + 1;
              const dateStr = ymd(view.year, view.month, day);
              const isPast = dateStr < todayStr;
              const isSelected = selected.has(dateStr);
              return (
                <button
                  key={dateStr}
                  type="button"
                  disabled={isPast}
                  onClick={() => toggle(dateStr)}
                  className={`grid aspect-square place-items-center rounded text-sm transition ${
                    isPast
                      ? "cursor-not-allowed text-obsidian/25"
                      : isSelected
                        ? "bg-chinampa font-semibold text-white"
                        : "text-obsidian hover:bg-cantera/60"
                  }`}
                >
                  {day}
                </button>
              );
            })}
          </div>
        </div>

        <div className="rounded-lg border border-obsidian/15 bg-white p-4">
          <p className="flex items-center gap-2 text-sm font-semibold text-obsidian/70">
            <CalendarDays size={16} />
            Fechas seleccionadas ({sorted.length})
          </p>
          {sorted.length === 0 ? (
            <p className="mt-4 text-sm text-obsidian/55">Toca los días del calendario para agregar salidas y define su cupo.</p>
          ) : (
            <ul className="mt-4 max-h-64 space-y-2 overflow-y-auto pr-1">
              {sorted.map((slot) => (
                <li key={slot.date} className="flex items-center gap-2 rounded border border-obsidian/10 bg-cantera/20 px-3 py-2">
                  <span className="flex-1 text-sm font-medium">{formatDate(slot.date)}</span>
                  <label className="flex items-center gap-1 text-xs text-obsidian/55">
                    Cupos
                    <input
                      type="number"
                      min={1}
                      value={slot.places}
                      onChange={(event) => {
                        const next = Number(event.target.value);
                        setPlaces(slot.date, Number.isInteger(next) && next > 0 ? next : 1);
                      }}
                      className="w-16 rounded border border-obsidian/15 px-2 py-1 text-sm text-obsidian"
                    />
                  </label>
                  <button
                    type="button"
                    onClick={() => remove(slot.date)}
                    className="grid size-7 place-items-center rounded text-tezontle hover:bg-tezontle/10"
                    aria-label={`Quitar ${slot.date}`}
                  >
                    <Trash2 size={15} />
                  </button>
                </li>
              ))}
            </ul>
          )}
        </div>
      </div>
    </div>
  );
}
