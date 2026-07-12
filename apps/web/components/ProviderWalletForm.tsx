"use client";

import { useState } from "react";
import { AlertTriangle, CheckCircle2, Loader2, Wallet } from "lucide-react";
import { connectWallet as walletConnect, walletErrorMessage } from "@/lib/wallet";

type Props = {
  initialWallet: string | null;
};

export function ProviderWalletForm({ initialWallet }: Props) {
  const [wallet, setWallet] = useState(initialWallet ?? "");
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [saved, setSaved] = useState(false);

  async function fillFromWallet() {
    setError(null);
    try {
      setWallet(await walletConnect());
    } catch (connectError) {
      setError(walletErrorMessage(connectError));
    }
  }

  async function save() {
    setError(null);
    setSaved(false);
    try {
      setSaving(true);
      const response = await fetch("/api/provider/wallet", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ walletAddress: wallet.trim() })
      });
      const data = (await response.json()) as { error?: string; walletAddress?: string };
      if (!response.ok) throw new Error(data.error ?? "No se pudo guardar la wallet");
      if (data.walletAddress) setWallet(data.walletAddress);
      setSaved(true);
    } catch (saveError) {
      setError(saveError instanceof Error ? saveError.message : "Error al guardar");
    } finally {
      setSaving(false);
    }
  }

  return (
    <article className="rounded-lg border border-obsidian/10 bg-white/95 p-6 shadow-soft backdrop-blur">
      <div className="flex items-center gap-2">
        <div className="grid size-11 place-items-center rounded bg-cantera text-chinampa">
          <Wallet size={20} />
        </div>
        <div>
          <h2 className="font-display text-2xl font-semibold">Wallet para propinas</h2>
          <p className="text-sm text-obsidian/60">Recibe el 100% de las propinas de tus viajeros, directo a esta dirección.</p>
        </div>
      </div>

      <div className="mt-5 flex flex-col gap-3 sm:flex-row">
        <input
          value={wallet}
          onChange={(event) => setWallet(event.target.value)}
          placeholder="0x…"
          className="w-full rounded border border-obsidian/15 px-3 py-2.5 font-mono text-sm"
        />
        <button
          type="button"
          onClick={fillFromWallet}
          className="shrink-0 rounded border border-obsidian/20 bg-white px-4 py-2.5 text-sm font-semibold text-obsidian hover:bg-cantera/40"
        >
          Usar mi wallet
        </button>
        <button
          type="button"
          onClick={save}
          disabled={saving}
          className="inline-flex shrink-0 items-center justify-center gap-2 rounded bg-chinampa px-5 py-2.5 text-sm font-semibold text-white transition hover:bg-obsidian disabled:opacity-60"
        >
          {saving ? <Loader2 size={16} className="animate-spin" /> : null}
          {saving ? "Guardando…" : "Guardar"}
        </button>
      </div>

      {error && (
        <p className="mt-3 flex items-start gap-2 text-sm text-red-600">
          <AlertTriangle size={15} className="mt-0.5 shrink-0" /> {error}
        </p>
      )}
      {saved && !error && (
        <p className="mt-3 flex items-center gap-2 text-sm font-semibold text-chinampa">
          <CheckCircle2 size={15} /> Wallet guardada.
        </p>
      )}
    </article>
  );
}
