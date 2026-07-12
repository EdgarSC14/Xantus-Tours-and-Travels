"use client";

import { useEffect, useState } from "react";
import { CheckCircle2, ChevronLeft, ChevronRight } from "lucide-react";
import type { BookerInput, ParticipantInput } from "@/lib/participants";

type Props = {
  count: number;
  accountName: string;
  accountAge?: number | null;
  onChange: (participants: ParticipantInput[]) => void;
  onBookerChange: (booker: BookerInput | null) => void;
  onReadyChange?: (ready: boolean) => void;
};

type Phase = "booker" | "participants" | "completed";

function emptyParticipant(): ParticipantInput {
  return { fullName: "", age: 18, medicalConditions: "", physicalCondition: "" };
}

function validateStep(person: ParticipantInput): string | null {
  const fullName = person.fullName.trim();
  const age = Number(person.age);
  if (!fullName) return "Indica el nombre completo.";
  if (!Number.isInteger(age) || age < 1 || age > 120) return "Indica una edad válida (1–120).";
  return null;
}

export function ParticipantForms({ count, accountName, accountAge, onChange, onBookerChange, onReadyChange }: Props) {
  const [phase, setPhase] = useState<Phase>("booker");
  const [booker, setBooker] = useState<BookerInput | null>(null);
  const [customBookerName, setCustomBookerName] = useState("");
  const [attendingSelf, setAttendingSelf] = useState<boolean | null>(null);
  const [participants, setParticipants] = useState<ParticipantInput[]>(() =>
    Array.from({ length: count }, () => emptyParticipant())
  );
  const [step, setStep] = useState(0);
  const [stepError, setStepError] = useState<string | null>(null);

  useEffect(() => {
    setParticipants(Array.from({ length: count }, () => emptyParticipant()));
    setPhase("booker");
    setBooker(null);
    setCustomBookerName("");
    setAttendingSelf(null);
    setStep(0);
    setStepError(null);
    onBookerChange(null);
  }, [count, onBookerChange]);

  useEffect(() => {
    onChange(participants);
  }, [participants, onChange]);

  useEffect(() => {
    onBookerChange(booker);
  }, [booker, onBookerChange]);

  useEffect(() => {
    onReadyChange?.(count <= 1 ? true : phase === "completed");
  }, [phase, count, onReadyChange]);

  if (count <= 1) return null;

  const current = participants[step]!;
  const isLast = step === count - 1;

  function update(patch: Partial<ParticipantInput>) {
    setStepError(null);
    setParticipants((currentList) => currentList.map((person, index) => (index === step ? { ...person, ...patch } : person)));
  }

  function prefillSelfParticipant() {
    setParticipants((currentList) =>
      currentList.map((person, index) =>
        index === 0
          ? {
              ...person,
              fullName: accountName,
              age: accountAge && accountAge > 0 ? accountAge : person.age
            }
          : person
      )
    );
  }

  function clearSelfParticipant() {
    setParticipants((currentList) => currentList.map((person, index) => (index === 0 ? emptyParticipant() : person)));
  }

  function confirmBooker(isAccountHolder: boolean) {
    setStepError(null);
    if (isAccountHolder) {
      const nextBooker = { bookerName: accountName, isAccountHolder: true };
      setBooker(nextBooker);
      setAttendingSelf(null);
      setPhase("participants");
      setStep(0);
      return;
    }
    const name = customBookerName.trim();
    if (!name) {
      setStepError("Indica el nombre de quien hace la reservación.");
      return;
    }
    setBooker({ bookerName: name, isAccountHolder: false });
    setAttendingSelf(null);
    clearSelfParticipant();
    setPhase("participants");
    setStep(0);
  }

  function setSelfAttendance(attending: boolean) {
    setAttendingSelf(attending);
    setStepError(null);
    if (attending) {
      prefillSelfParticipant();
    } else {
      clearSelfParticipant();
    }
  }

  function goNext() {
    if (step === 0 && booker?.isAccountHolder && attendingSelf === null) {
      setStepError("Confirma si tú asistirás a la actividad.");
      return;
    }
    const error = validateStep(current);
    if (error) {
      setStepError(error);
      return;
    }
    setStepError(null);
    if (isLast) {
      setPhase("completed");
      return;
    }
    setStep((value) => value + 1);
  }

  function goBack() {
    setStepError(null);
    if (step === 0) {
      setPhase("booker");
      setAttendingSelf(null);
      return;
    }
    setPhase("participants");
    setStep((value) => Math.max(0, value - 1));
  }

  function editParticipant(index: number) {
    setStepError(null);
    setPhase("participants");
    setStep(index);
  }

  if (phase === "completed" && booker) {
    return (
      <div className="mt-4 space-y-4 border-t border-obsidian/10 pt-4">
        <div className="flex items-start gap-3 rounded-lg border border-chinampa/30 bg-chinampa/5 p-4">
          <CheckCircle2 className="mt-0.5 shrink-0 text-chinampa" size={20} />
          <div>
            <p className="text-sm font-semibold">Datos de {count} participantes listos</p>
            <p className="mt-1 text-xs text-obsidian/55">
              Reservación a nombre de <span className="font-semibold">{booker.bookerName}</span>
              {booker.isAccountHolder ? " (titular de la cuenta)" : ""}.
            </p>
          </div>
        </div>
        <ul className="space-y-2">
          {participants.map((person, index) => (
            <li key={index} className="flex items-center justify-between gap-3 rounded border border-obsidian/10 bg-cantera/20 px-3 py-2 text-sm">
              <span>
                <span className="font-semibold">{person.fullName.trim() || `Persona ${index + 1}`}</span>
                <span className="text-obsidian/55"> · {person.age} años</span>
              </span>
              <button type="button" onClick={() => editParticipant(index)} className="text-xs font-semibold text-chinampa underline">
                Editar
              </button>
            </li>
          ))}
        </ul>
      </div>
    );
  }

  if (phase === "booker") {
    return (
      <div className="mt-4 space-y-4 border-t border-obsidian/10 pt-4">
        <div>
          <p className="text-sm font-semibold">Titular de la reservación</p>
          <p className="mt-1 text-xs text-obsidian/55">Antes de los participantes, confirma a nombre de quién se hace la reservación.</p>
        </div>

        <fieldset className="rounded-lg border border-obsidian/10 bg-cantera/20 p-4">
          <legend className="px-1 text-sm font-semibold">¿Quién realiza la reservación?</legend>
          <p className="mt-2 text-sm text-obsidian/70">
            Cuenta registrada: <span className="font-semibold text-obsidian">{accountName}</span>
          </p>

          <div className="mt-4">
            <button
              type="button"
              onClick={() => confirmBooker(true)}
              className="w-full rounded border border-chinampa bg-chinampa/10 px-4 py-3 text-left text-sm font-semibold transition hover:bg-chinampa/20"
            >
              Sí, la reservación es a mi nombre
              <span className="mt-1 block text-xs font-normal text-obsidian/55">{accountName}</span>
            </button>
          </div>

          <div className="relative my-4 text-center text-xs text-obsidian/45">
            <span className="bg-cantera/20 px-2">o si reservas para otra persona</span>
          </div>

          <label className="block text-sm font-semibold">
            Nombre de quien hace la reservación
            <input
              className="mt-1 w-full rounded border border-obsidian/15 px-3 py-2 font-normal"
              value={customBookerName}
              onChange={(event) => {
                setCustomBookerName(event.target.value);
                setStepError(null);
              }}
              placeholder="Ej. María López (madre o tutor)"
            />
          </label>

          <button
            type="button"
            onClick={() => confirmBooker(false)}
            className="mt-4 inline-flex items-center gap-1 rounded bg-obsidian px-4 py-2 text-sm font-semibold text-white"
          >
            Continuar con participantes <ChevronRight size={16} />
          </button>
        </fieldset>

        {stepError ? <p className="rounded bg-red-50 p-3 text-sm text-red-700">{stepError}</p> : null}
      </div>
    );
  }

  return (
    <div className="mt-4 space-y-4 border-t border-obsidian/10 pt-4">
      <div>
        <div className="flex items-center justify-between gap-3">
          <p className="text-sm font-semibold">
            Participante {step + 1} de {count}
          </p>
          <span className="font-mono text-xs text-obsidian/50">
            {step + 1}/{count}
          </span>
        </div>
        <div className="mt-2 h-1.5 overflow-hidden rounded-full bg-obsidian/10">
          <div className="h-full rounded-full bg-chinampa transition-all duration-300" style={{ width: `${((step + 1) / count) * 100}%` }} />
        </div>
        {booker ? (
          <p className="mt-2 text-xs text-obsidian/55">
            Reservación a nombre de <span className="font-semibold">{booker.bookerName}</span>
            {booker.isAccountHolder ? " (tu cuenta)" : ""}.
          </p>
        ) : null}
      </div>

      {step === 0 && booker?.isAccountHolder ? (
        <fieldset className="rounded-lg border border-chinampa/30 bg-chinampa/5 p-4">
          <legend className="px-1 text-sm font-semibold">¿Asistirás tú a la actividad?</legend>
          <p className="mt-1 text-xs text-obsidian/55">Confirmamos si la titular de la cuenta ({accountName}) también participa en el recorrido.</p>
          <div className="mt-3 flex flex-wrap gap-2">
            <button
              type="button"
              onClick={() => setSelfAttendance(true)}
              className={`rounded px-4 py-2 text-sm font-semibold ${attendingSelf === true ? "bg-chinampa text-white" : "border border-obsidian/15 bg-white"}`}
            >
              Sí, yo asisto
            </button>
            <button
              type="button"
              onClick={() => setSelfAttendance(false)}
              className={`rounded px-4 py-2 text-sm font-semibold ${attendingSelf === false ? "bg-obsidian text-white" : "border border-obsidian/15 bg-white"}`}
            >
              No, reservo para otras personas
            </button>
          </div>
        </fieldset>
      ) : null}

      <fieldset className="rounded-lg border border-obsidian/10 bg-cantera/20 p-4">
        <legend className="px-1 text-sm font-semibold">Persona {step + 1}</legend>
        <div className="mt-2 grid gap-3">
          <label className="block text-sm font-semibold">
            Nombre completo
            <input
              className="mt-1 w-full rounded border border-obsidian/15 px-3 py-2 font-normal"
              value={current.fullName}
              onChange={(event) => update({ fullName: event.target.value })}
              required
            />
          </label>
          <label className="block text-sm font-semibold">
            Edad
            <input
              className="mt-1 w-full rounded border border-obsidian/15 px-3 py-2 font-normal"
              type="number"
              min={1}
              max={120}
              value={current.age}
              onChange={(event) => update({ age: Number(event.target.value) })}
              required
            />
          </label>
          <label className="block text-sm font-semibold">
            Condiciones médicas
            <textarea
              className="mt-1 min-h-16 w-full rounded border border-obsidian/15 px-3 py-2 font-normal"
              value={current.medicalConditions ?? ""}
              onChange={(event) => update({ medicalConditions: event.target.value })}
              placeholder="Asma, diabetes, alergias… (opcional)"
            />
          </label>
          <label className="block text-sm font-semibold">
            Discapacidad o limitación física
            <textarea
              className="mt-1 min-h-16 w-full rounded border border-obsidian/15 px-3 py-2 font-normal"
              value={current.physicalCondition ?? ""}
              onChange={(event) => update({ physicalCondition: event.target.value })}
              placeholder="Movilidad reducida, silla de ruedas… (opcional)"
            />
          </label>
        </div>
      </fieldset>

      {stepError ? <p className="rounded bg-red-50 p-3 text-sm text-red-700">{stepError}</p> : null}

      <div className="flex flex-wrap gap-2">
        <button
          type="button"
          onClick={goBack}
          className="inline-flex items-center gap-1 rounded border border-obsidian/15 px-4 py-2 text-sm font-semibold"
        >
          <ChevronLeft size={16} /> Anterior
        </button>
        <button type="button" onClick={goNext} className="inline-flex items-center gap-1 rounded bg-obsidian px-4 py-2 text-sm font-semibold text-white">
          {isLast ? "Finalizar participantes" : "Siguiente"}
          {!isLast ? <ChevronRight size={16} /> : null}
        </button>
      </div>
    </div>
  );
}
