"use client";

import Link from "next/link";
import { useMemo, useState } from "react";
import { formatMoney } from "@/lib/format";

export function ExcursionPurchaseCard({
  excursionId,
  slug,
  minPeople,
  maxPeople,
  unitPrice,
  isLoggedIn
}: {
  excursionId: number;
  slug: string;
  minPeople: number;
  maxPeople: number;
  unitPrice: number;
  isLoggedIn: boolean;
}) {
  const [numberOfPeople, setNumberOfPeople] = useState(minPeople);
  const total = useMemo(() => unitPrice * numberOfPeople, [unitPrice, numberOfPeople]);

  return (
    <aside className="h-fit rounded-lg border border-obsidian/10 bg-white/95 p-6 shadow-soft backdrop-blur">
      <p className="font-mono text-xs uppercase text-obsidian/55">Comprar excursión</p>
      <p className="mt-2 font-display text-4xl font-semibold">{formatMoney(unitPrice)}</p>
      <p className="text-sm text-obsidian/55">por persona</p>

      <div className="mt-5 rounded-lg border border-chinampa/25 bg-cantera/60 p-4">
        <p className="text-xs uppercase tracking-wide text-obsidian/55">Total estimado</p>
        <p className="mt-1 font-display text-3xl font-semibold text-chinampa">{formatMoney(total)}</p>
        <p className="text-xs text-obsidian/60">
          {numberOfPeople} {numberOfPeople === 1 ? "persona" : "personas"}
        </p>
      </div>

      {isLoggedIn ? (
        <form action="/api/excursion-orders" method="post" className="mt-6 space-y-4">
          <input type="hidden" name="excursionId" value={excursionId} />
          <input type="hidden" name="slug" value={slug} />
          <label className="block text-sm font-semibold">
            Personas
            <input
              className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2"
              type="number"
              name="numberOfPeople"
              min={minPeople}
              max={maxPeople}
              value={numberOfPeople}
              onChange={(event) => {
                const value = Number(event.target.value);
                if (!Number.isInteger(value)) return;
                if (value < minPeople) return setNumberOfPeople(minPeople);
                if (value > maxPeople) return setNumberOfPeople(maxPeople);
                setNumberOfPeople(value);
              }}
            />
          </label>
          <label className="block text-sm font-semibold">
            Pago
            <select className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2" name="paymentMethod" defaultValue="CARD">
              <option value="CARD">Tarjeta sandbox</option>
              <option value="CRYPTO">Wallet testnet</option>
            </select>
          </label>
          <button className="w-full rounded bg-obsidian px-5 py-3 font-semibold text-white">Comprar</button>
        </form>
      ) : (
        <Link href="/login" className="mt-6 block rounded bg-obsidian px-5 py-3 text-center font-semibold text-white">
          Inicia sesión para comprar
        </Link>
      )}
    </aside>
  );
}
