"use client";

import { useEffect, useState } from "react";
import { ethers } from "ethers";
import { AlertTriangle, CheckCircle2, ExternalLink, HeartHandshake, Loader2, Wallet } from "lucide-react";
import { formatMoney } from "@/lib/format";
import {
  CHAIN_LABEL,
  PLATFORM_TIP_WALLET,
  TIPJAR_ADDRESS,
  TIP_JAR_ABI,
  TIP_PRESETS_MXN,
  mxnToEth,
  txExplorerUrl
} from "@/lib/crypto";
import { connectWallet as walletConnect, ensureChain, gasOverrides, getEthereum, walletErrorMessage } from "@/lib/wallet";

type Props = {
  orderCode: string;
  providerName: string;
  providerWallet: string | null;
  tippedMxn: number;
};

function formatEth(value: number): string {
  if (!value) return "0";
  if (value < 0.0001) return value.toFixed(8);
  return value.toFixed(6);
}

export function TipButton({ orderCode, providerName, providerWallet, tippedMxn }: Props) {
  const recipient = providerWallet || PLATFORM_TIP_WALLET;

  const [open, setOpen] = useState(false);
  const [amountMxn, setAmountMxn] = useState<number>(TIP_PRESETS_MXN[1]);
  const [ethPriceMxn, setEthPriceMxn] = useState<number | null>(null);
  const [account, setAccount] = useState<string | null>(null);
  const [connecting, setConnecting] = useState(false);
  const [sending, setSending] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [success, setSuccess] = useState<{ txHash: string; amountMxn: number } | null>(null);
  const [totalTipped, setTotalTipped] = useState(tippedMxn);

  const ethAmount = ethPriceMxn ? mxnToEth(amountMxn, ethPriceMxn) : 0;

  useEffect(() => {
    if (!open || ethPriceMxn) return;
    let active = true;
    fetch("/api/crypto/quote")
      .then((res) => res.json())
      .then((data: { ethPriceMxn?: number }) => {
        if (active && typeof data.ethPriceMxn === "number") setEthPriceMxn(data.ethPriceMxn);
      })
      .catch(() => active && setError("No se pudo obtener el tipo de cambio"));
    return () => {
      active = false;
    };
  }, [open, ethPriceMxn]);

  async function connect() {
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

  async function sendTip() {
    setError(null);
    if (!TIPJAR_ADDRESS) {
      setError("El contrato de propinas no está configurado.");
      return;
    }
    if (!recipient || !ethers.isAddress(recipient)) {
      setError("Este proveedor aún no tiene wallet para recibir propinas.");
      return;
    }
    const eth = getEthereum();
    if (!eth || !account) {
      setError("Conecta tu wallet primero.");
      return;
    }
    if (!Number.isFinite(amountMxn) || amountMxn <= 0) {
      setError("Indica un monto de propina válido.");
      return;
    }
    if (!ethAmount || ethAmount <= 0) {
      setError("Aún no hay tipo de cambio disponible.");
      return;
    }

    try {
      setSending(true);
      await ensureChain(eth);
      const provider = new ethers.BrowserProvider(eth);
      const signer = await provider.getSigner();
      const contract = new ethers.Contract(TIPJAR_ADDRESS, TIP_JAR_ABI, signer);

      const ref = ethers.id(`${orderCode}-tip-${Date.now()}`);
      const value = ethers.parseEther(formatEth(ethAmount));
      const overrides = { value, ...(await gasOverrides(provider)) };

      const tipProvider = contract.getFunction("tipProvider");
      const tx = await tipProvider(ref, recipient, overrides);
      const receipt = await tx.wait();
      const txHash: string = receipt?.hash ?? tx.hash;

      const response = await fetch("/api/tips", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          orderCode,
          txHash,
          walletAddress: account,
          amountMxn,
          cryptoAmount: formatEth(ethAmount)
        })
      });
      const data = (await response.json()) as { error?: string };
      if (!response.ok) throw new Error(data.error ?? "No se pudo registrar la propina");

      setSuccess({ txHash, amountMxn });
      setTotalTipped((prev) => prev + amountMxn);
    } catch (tipError) {
      setError(walletErrorMessage(tipError));
    } finally {
      setSending(false);
    }
  }

  if (success) {
    return (
      <div className="rounded-lg border border-chinampa/30 bg-chinampa/5 p-4">
        <div className="flex items-center gap-2 text-chinampa">
          <CheckCircle2 size={18} />
          <p className="font-semibold">¡Gracias! Enviaste {formatMoney(success.amountMxn)} de propina a {providerName}.</p>
        </div>
        <a
          href={txExplorerUrl(success.txHash)}
          target="_blank"
          rel="noreferrer"
          className="mt-3 inline-flex items-center gap-1 text-sm font-semibold text-chinampa underline"
        >
          Ver propina on-chain <ExternalLink size={14} />
        </a>
      </div>
    );
  }

  if (!open) {
    return (
      <button
        type="button"
        onClick={() => setOpen(true)}
        className="inline-flex items-center gap-2 rounded-full border border-chinampa px-4 py-2 text-sm font-semibold text-chinampa transition hover:bg-chinampa hover:text-white"
      >
        <HeartHandshake size={16} />
        {totalTipped > 0 ? `Dar otra propina (llevas ${formatMoney(totalTipped)})` : "Dar propina al guía"}
      </button>
    );
  }

  return (
    <div className="rounded-lg border border-obsidian/10 bg-cantera/20 p-4">
      <div className="flex items-center gap-2 text-obsidian">
        <HeartHandshake size={18} className="text-chinampa" />
        <p className="text-sm font-semibold">Propina para {providerName}</p>
      </div>
      <p className="mt-1 text-xs text-obsidian/55">100% va directo a la wallet del guía, en {CHAIN_LABEL}.</p>

      <div className="mt-3 flex flex-wrap gap-2">
        {TIP_PRESETS_MXN.map((preset) => (
          <button
            key={preset}
            type="button"
            onClick={() => setAmountMxn(preset)}
            className={`rounded-full border px-3 py-1.5 text-sm font-semibold transition ${
              amountMxn === preset ? "border-obsidian bg-obsidian text-white" : "border-obsidian/15 text-obsidian"
            }`}
          >
            {formatMoney(preset)}
          </button>
        ))}
        <label className="flex items-center gap-1 rounded-full border border-obsidian/15 px-3 py-1.5 text-sm">
          <span className="text-obsidian/55">Otro</span>
          <input
            type="number"
            min={1}
            value={amountMxn}
            onChange={(event) => setAmountMxn(Math.max(0, Number(event.target.value)))}
            className="w-16 bg-transparent text-right font-semibold outline-none"
          />
        </label>
      </div>

      <p className="mt-2 text-xs text-obsidian/55">
        ≈ {ethPriceMxn ? `${formatEth(ethAmount)} ETH` : "…"}
      </p>

      {error && (
        <p className="mt-3 flex items-start gap-2 rounded bg-red-50 p-2 text-xs text-red-700">
          <AlertTriangle size={14} className="mt-0.5 shrink-0" /> {error}
        </p>
      )}

      <div className="mt-3 flex flex-wrap gap-2">
        {!account ? (
          <button
            type="button"
            onClick={connect}
            disabled={connecting}
            className="inline-flex items-center gap-2 rounded-full bg-obsidian px-4 py-2 text-sm font-semibold text-white transition hover:bg-chinampa disabled:opacity-60"
          >
            {connecting ? <Loader2 size={16} className="animate-spin" /> : <Wallet size={16} />}
            {connecting ? "Conectando…" : "Conectar wallet"}
          </button>
        ) : (
          <button
            type="button"
            onClick={sendTip}
            disabled={sending || !ethPriceMxn}
            className="inline-flex items-center gap-2 rounded-full bg-chinampa px-4 py-2 text-sm font-semibold text-white transition hover:bg-obsidian disabled:opacity-60"
          >
            {sending ? <Loader2 size={16} className="animate-spin" /> : <HeartHandshake size={16} />}
            {sending ? "Enviando…" : `Enviar ${formatMoney(amountMxn)}`}
          </button>
        )}
        <button
          type="button"
          onClick={() => setOpen(false)}
          className="inline-flex items-center rounded-full px-3 py-2 text-sm font-semibold text-obsidian/60 hover:text-obsidian"
        >
          Cancelar
        </button>
      </div>
    </div>
  );
}
