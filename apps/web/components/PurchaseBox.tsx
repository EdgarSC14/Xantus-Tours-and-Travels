"use client";

import { useEffect, useMemo, useState } from "react";
import { ethers } from "ethers";
import { CreditCard, Wallet, ExternalLink, Loader2, CheckCircle2, AlertTriangle } from "lucide-react";
import { formatMoney } from "@/lib/format";
import { computeOrderTotals, PLATFORM_FEE_RATE } from "@/lib/order-pricing";
import type { BookerInput, ParticipantInput } from "@/lib/participants";
import { validateBooker, validateParticipants } from "@/lib/participants";
import { ParticipantForms } from "@/components/ParticipantForms";
import { BOOKING_PAYMENTS_ABI, CHAIN_LABEL, CONTRACT_ADDRESS, mxnToEth, txExplorerUrl } from "@/lib/crypto";
import { connectWallet as walletConnect, ensureChain, gasOverrides, getEthereum, walletErrorMessage } from "@/lib/wallet";

type Method = "CARD" | "CRYPTO";

type Slot = { date: string; remaining: number };

type Props = {
  excursionId: number;
  slug: string;
  pricePerPerson: number;
  minPeople: number;
  maxPeople: number;
  isLoggedIn: boolean;
  accountName?: string;
  accountAge?: number | null;
  slots?: Slot[];
};

function formatEth(value: number): string {
  if (!value) return "0";
  if (value < 0.0001) return value.toFixed(8);
  return value.toFixed(6);
}

const MONTHS_SHORT = ["ene", "feb", "mar", "abr", "may", "jun", "jul", "ago", "sep", "oct", "nov", "dic"];

function formatSlotDate(dateStr: string): string {
  const [year, month, day] = dateStr.split("-").map(Number);
  if (!year || !month || !day) return dateStr;
  return `${day} ${MONTHS_SHORT[month - 1] ?? ""} ${year}`;
}

function localTodayIso(): string {
  const date = new Date();
  const year = date.getFullYear();
  const month = String(date.getMonth() + 1).padStart(2, "0");
  const day = String(date.getDate()).padStart(2, "0");
  return `${year}-${month}-${day}`;
}

export function PurchaseBox({ excursionId, slug, pricePerPerson, minPeople, maxPeople, isLoggedIn, accountName = "", accountAge = null, slots = [] }: Props) {
  const hasSlots = slots.length > 0;
  const availableSlots = useMemo(() => slots.filter((slot) => slot.remaining > 0), [slots]);
  const minDate = useMemo(() => localTodayIso(), []);

  const [method, setMethod] = useState<Method>("CARD");
  const [slotDate, setSlotDate] = useState<string>(() => availableSlots[0]?.date ?? "");
  const [people, setPeople] = useState(minPeople);

  const selectedRemaining = useMemo(() => {
    if (!hasSlots) return Number.POSITIVE_INFINITY;
    return slots.find((slot) => slot.date === slotDate)?.remaining ?? 0;
  }, [hasSlots, slots, slotDate]);

  const peopleCap = Math.max(minPeople, Math.min(maxPeople, hasSlots ? selectedRemaining : maxPeople));
  const soldOut = hasSlots && availableSlots.length === 0;
  const missingDate = !slotDate;
  const [ethPriceMxn, setEthPriceMxn] = useState<number | null>(null);
  const [priceSource, setPriceSource] = useState<string>("");

  const [account, setAccount] = useState<string | null>(null);
  const [connecting, setConnecting] = useState(false);
  const [paying, setPaying] = useState(false);
  const [checkingOut, setCheckingOut] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [participants, setParticipants] = useState<ParticipantInput[]>([]);
  const [booker, setBooker] = useState<BookerInput | null>(null);
  const [participantsReady, setParticipantsReady] = useState(false);
  const [success, setSuccess] = useState<{ txHash: string; orderCode: string } | null>(null);

  const needsParticipantForm = people > 1;
  const canPay = !soldOut && !missingDate && selectedRemaining >= people && (!needsParticipantForm || participantsReady);
  const subtotal = pricePerPerson * people;
  const { platformFee, total } = computeOrderTotals(pricePerPerson, people);
  const ethAmount = useMemo(() => (ethPriceMxn ? mxnToEth(total, ethPriceMxn) : 0), [total, ethPriceMxn]);

  useEffect(() => {
    if (method !== "CRYPTO" || ethPriceMxn) return;
    let active = true;
    fetch("/api/crypto/quote")
      .then((res) => res.json())
      .then((data: { ethPriceMxn?: number; source?: string }) => {
        if (!active) return;
        if (typeof data.ethPriceMxn === "number") {
          setEthPriceMxn(data.ethPriceMxn);
          setPriceSource(data.source ?? "");
        }
      })
      .catch(() => active && setError("No se pudo obtener el tipo de cambio"));
    return () => {
      active = false;
    };
  }, [method, ethPriceMxn]);

  useEffect(() => {
    setPeople((prev) => Math.max(minPeople, Math.min(prev, peopleCap)));
  }, [peopleCap, minPeople]);

  async function connectWallet() {
    setError(null);
    try {
      setConnecting(true);
      setAccount(await walletConnect());
    } catch (connectError) {
      setError(walletErrorMessage(connectError));
    } finally {
      setConnecting(false);
    }
  }

  async function payWithCard() {
    setError(null);
    if (missingDate) {
      setError("Selecciona la fecha de tu excursión.");
      return;
    }
    const bookerError = needsParticipantForm ? validateBooker(booker) : null;
    if (bookerError) {
      setError(bookerError);
      return;
    }
    const participantError = validateParticipants(people, participants);
    if (participantError) {
      setError(participantError);
      return;
    }
    try {
      setCheckingOut(true);
      const response = await fetch("/api/stripe/checkout", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          excursionId,
          numberOfPeople: people,
          slug,
          slotDate,
          participants: people > 1 ? participants : undefined,
          booker: people > 1 ? booker ?? undefined : undefined
        })
      });
      const data = (await response.json()) as { url?: string; error?: string };
      if (!response.ok || !data.url) {
        throw new Error(data.error ?? "No se pudo iniciar el pago con tarjeta");
      }
      window.location.href = data.url;
    } catch (checkoutError) {
      setError(checkoutError instanceof Error ? checkoutError.message : "Error al iniciar el pago");
      setCheckingOut(false);
    }
  }

  async function payWithWallet() {
    setError(null);
    if (missingDate) {
      setError("Selecciona la fecha de tu excursión.");
      return;
    }
    const bookerError = needsParticipantForm ? validateBooker(booker) : null;
    if (bookerError) {
      setError(bookerError);
      return;
    }
    const participantError = validateParticipants(people, participants);
    if (participantError) {
      setError(participantError);
      return;
    }
    const eth = getEthereum();
    if (!eth || !account) {
      setError("Conecta tu wallet primero.");
      return;
    }
    if (!CONTRACT_ADDRESS) {
      setError("El contrato de pagos no está configurado.");
      return;
    }
    if (!ethAmount || ethAmount <= 0) {
      setError("Aún no hay tipo de cambio disponible.");
      return;
    }

    try {
      setPaying(true);
      await ensureChain(eth);

      const provider = new ethers.BrowserProvider(eth);
      const signer = await provider.getSigner();
      const contract = new ethers.Contract(CONTRACT_ADDRESS, BOOKING_PAYMENTS_ABI, signer);

      const orderCode = `XEX-${Date.now().toString(36).toUpperCase()}-${Math.floor(Math.random() * 1e4)
        .toString(36)
        .toUpperCase()}`;
      const bookingId = ethers.id(orderCode);
      const value = ethers.parseEther(formatEth(ethAmount));

      const overrides = { value, ...(await gasOverrides(provider)) };

      const payBooking = contract.getFunction("payBooking");
      const tx = await payBooking(bookingId, overrides);
      const receipt = await tx.wait();
      const txHash: string = receipt?.hash ?? tx.hash;

      const response = await fetch("/api/excursion-orders/crypto", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          excursionId,
          numberOfPeople: people,
          walletAddress: account,
          txHash,
          cryptoAmount: formatEth(ethAmount),
          orderCode,
          slotDate,
          participants: people > 1 ? participants : undefined,
          booker: people > 1 ? booker ?? undefined : undefined
        })
      });
      const data = await response.json();
      if (!response.ok) {
        throw new Error(data.error ?? "No se pudo registrar la orden");
      }

      setSuccess({ txHash, orderCode });
    } catch (payError) {
      setError(walletErrorMessage(payError));
    } finally {
      setPaying(false);
    }
  }

  if (!isLoggedIn) {
    return (
      <aside className="glass-panel h-fit rounded-lg p-6 lg:sticky lg:top-24">
        <p className="font-mono text-xs uppercase tracking-[0.2em] text-obsidian/55">Comprar excursión</p>
        <p className="mt-2 font-display text-5xl font-semibold leading-none tracking-tight">{formatMoney(pricePerPerson)}</p>
        <p className="text-sm text-obsidian/55">por persona</p>
        <a href="/login" className="mt-6 block rounded-full bg-obsidian px-5 py-3 text-center font-semibold text-white transition hover:bg-chinampa">
          Inicia sesión para comprar
        </a>
      </aside>
    );
  }

  if (success) {
    return (
      <aside className="glass-panel h-fit rounded-lg border border-chinampa/30 p-6 lg:sticky lg:top-24">
        <div className="flex items-center gap-2 text-chinampa">
          <CheckCircle2 size={22} />
          <p className="font-display text-2xl font-semibold">¡Pago confirmado!</p>
        </div>
        <p className="mt-3 text-sm text-obsidian/70">Tu reserva quedó pagada on-chain.</p>
        <dl className="mt-4 space-y-2 text-sm">
          <div className="flex justify-between gap-3">
            <dt className="text-obsidian/55">Orden</dt>
            <dd className="font-mono">{success.orderCode}</dd>
          </div>
          <div className="flex justify-between gap-3">
            <dt className="text-obsidian/55">Monto</dt>
            <dd className="font-semibold">{formatEth(ethAmount)} ETH</dd>
          </div>
        </dl>
        <a
          href={txExplorerUrl(success.txHash)}
          target="_blank"
          rel="noreferrer"
          className="mt-5 inline-flex items-center gap-2 rounded-full border border-chinampa px-4 py-2 text-sm font-semibold text-chinampa transition hover:bg-chinampa hover:text-white"
        >
          Ver transacción
          <ExternalLink size={16} />
        </a>
      </aside>
    );
  }

  return (
    <aside className="glass-panel h-fit rounded-lg p-6 lg:sticky lg:top-24">
      <p className="font-mono text-xs uppercase tracking-[0.2em] text-obsidian/55">Comprar excursión</p>
      <p className="mt-2 font-display text-5xl font-semibold leading-none tracking-tight">{formatMoney(pricePerPerson)}</p>
      <p className="text-sm text-obsidian/55">por persona</p>

      <label className="mt-6 block text-sm font-semibold">
        Fecha de la excursión
        {hasSlots ? (
          soldOut ? (
            <p className="mt-2 rounded bg-tezontle/10 px-3 py-2 text-sm font-normal text-tezontle">Sin cupos disponibles por ahora.</p>
          ) : (
            <select
              className="field-surface mt-2 w-full rounded px-3 py-2.5"
              value={slotDate}
              onChange={(event) => setSlotDate(event.target.value)}
            >
              {!slotDate && <option value="">Selecciona una fecha</option>}
              {slots.map((slot) => (
                <option key={slot.date} value={slot.date} disabled={slot.remaining <= 0}>
                  {formatSlotDate(slot.date)} — {slot.remaining > 0 ? `${slot.remaining} cupos` : "agotado"}
                </option>
              ))}
            </select>
          )
        ) : (
          <>
            <input
              className="field-surface mt-2 w-full rounded px-3 py-2.5"
              type="date"
              min={minDate}
              value={slotDate}
              onChange={(event) => setSlotDate(event.target.value)}
              required
            />
            <span className="mt-1 block text-xs font-normal text-obsidian/55">
              Elige el día que prefieres. El proveedor revisará disponibilidad y confirmará tu cita.
            </span>
          </>
        )}
      </label>

      <label className="mt-4 block text-sm font-semibold">
        Personas
        <input
          className="field-surface mt-2 w-full rounded px-3 py-2.5 disabled:bg-obsidian/5"
          type="number"
          min={minPeople}
          max={peopleCap}
          value={people}
          disabled={soldOut}
          onChange={(event) => {
            const next = Number(event.target.value);
            if (Number.isFinite(next)) setPeople(Math.min(peopleCap, Math.max(minPeople, next)));
          }}
        />
        {hasSlots && !soldOut && slotDate && (
          <span className="mt-1 block text-xs font-normal text-obsidian/55">{selectedRemaining} cupos disponibles en esta fecha</span>
        )}
      </label>

      <ParticipantForms
        count={people}
        accountName={accountName}
        accountAge={accountAge}
        onChange={setParticipants}
        onBookerChange={setBooker}
        onReadyChange={setParticipantsReady}
      />

      <div className="mt-4">
        <p className="text-sm font-semibold">Método de pago</p>
        <div className="mt-2 grid grid-cols-2 gap-2">
          <button
            type="button"
            onClick={() => setMethod("CARD")}
            className={`flex items-center justify-center gap-2 rounded-full border px-3 py-2 text-sm font-semibold transition ${
              method === "CARD" ? "border-obsidian bg-obsidian text-white" : "border-obsidian/15 text-obsidian"
            }`}
          >
            <CreditCard size={16} /> Tarjeta
          </button>
          <button
            type="button"
            onClick={() => setMethod("CRYPTO")}
            className={`flex items-center justify-center gap-2 rounded-full border px-3 py-2 text-sm font-semibold transition ${
              method === "CRYPTO" ? "border-obsidian bg-obsidian text-white" : "border-obsidian/15 text-obsidian"
            }`}
          >
            <Wallet size={16} /> Wallet
          </button>
        </div>
      </div>

      <dl className="mt-5 space-y-2 border-t border-obsidian/10 pt-4 text-sm">
        <div className="flex justify-between">
          <dt className="text-obsidian/55">Subtotal</dt>
          <dd>{formatMoney(subtotal)}</dd>
        </div>
        <div className="flex justify-between">
          <dt className="text-obsidian/55">IVA ({Math.round(PLATFORM_FEE_RATE * 100)}%)</dt>
          <dd>{formatMoney(platformFee)}</dd>
        </div>
        <div className="flex justify-between font-semibold">
          <dt>Total</dt>
          <dd>{formatMoney(total)}</dd>
        </div>
        {method === "CRYPTO" && (
          <div className="mt-2 rounded bg-white/58 p-3">
            <div className="flex items-center justify-between font-semibold text-chinampa">
              <span>Total en cripto</span>
              <span>{ethPriceMxn ? `${formatEth(ethAmount)} ETH` : "…"}</span>
            </div>
            <p className="mt-1 text-xs text-obsidian/55">
              {CHAIN_LABEL}
              {ethPriceMxn ? ` · 1 ETH ≈ ${formatMoney(ethPriceMxn)}` : ""}
              {priceSource === "fallback" ? " (aprox.)" : ""}
            </p>
          </div>
        )}
      </dl>

      {error && (
        <p className="mt-4 flex items-start gap-2 rounded bg-red-50 p-3 text-sm text-red-700">
          <AlertTriangle size={16} className="mt-0.5 shrink-0" /> {error}
        </p>
      )}

      {needsParticipantForm && !participantsReady ? (
        <p className="mt-4 text-center text-xs text-obsidian/55">Completa los datos de todos los participantes para continuar con el pago.</p>
      ) : null}

      {method === "CARD" ? (
        <div className="mt-5">
          <button
            type="button"
            onClick={payWithCard}
            disabled={checkingOut || !canPay}
            className="flex w-full items-center justify-center gap-2 rounded-full bg-obsidian px-5 py-3 font-semibold text-white transition hover:bg-chinampa disabled:opacity-60"
          >
            {checkingOut ? <Loader2 size={18} className="animate-spin" /> : <CreditCard size={18} />}
            {checkingOut ? "Redirigiendo a Stripe…" : `Pagar ${formatMoney(total)} con tarjeta`}
          </button>
          <p className="mt-2 text-center text-xs text-obsidian/50">Pago seguro con Stripe (modo prueba)</p>
        </div>
      ) : (
        <div className="mt-5 space-y-3">
          {!account ? (
            <button
              type="button"
              onClick={connectWallet}
              disabled={connecting}
              className="flex w-full items-center justify-center gap-2 rounded-full bg-obsidian px-5 py-3 font-semibold text-white transition hover:bg-chinampa disabled:opacity-60"
            >
              {connecting ? <Loader2 size={18} className="animate-spin" /> : <Wallet size={18} />}
              {connecting ? "Conectando…" : "Conectar wallet"}
            </button>
          ) : (
            <>
              <p className="rounded bg-white/58 px-3 py-2 text-center text-xs text-obsidian/70">
                Wallet: <span className="font-mono">{account.slice(0, 6)}…{account.slice(-4)}</span>
              </p>
              <button
                type="button"
                onClick={payWithWallet}
                disabled={paying || !ethPriceMxn || !canPay}
                className="flex w-full items-center justify-center gap-2 rounded-full bg-chinampa px-5 py-3 font-semibold text-white transition hover:bg-obsidian disabled:opacity-60"
              >
                {paying ? <Loader2 size={18} className="animate-spin" /> : <Wallet size={18} />}
                {paying ? "Procesando pago…" : `Pagar ${formatEth(ethAmount)} ETH`}
              </button>
            </>
          )}
          <p className="text-center text-xs text-obsidian/50">
            Se conectará la wallet del turista y el pago se enviará al contrato en {CHAIN_LABEL}.
          </p>
        </div>
      )}
    </aside>
  );
}
