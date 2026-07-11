"use client";

import { useState } from "react";
import { ethers } from "ethers";
import { Loader2, RotateCcw, ExternalLink, CheckCircle2, AlertTriangle } from "lucide-react";
import { BOOKING_PAYMENTS_ABI, CONTRACT_ADDRESS, PAYMENT_STATUS, txExplorerUrl } from "@/lib/crypto";
import { connectWallet, ensureChain, gasOverrides, getEthereum, walletErrorMessage } from "@/lib/wallet";

type Props = {
  orderCode: string;
  refunded: boolean;
  refundTxHash: string | null;
};

export function RefundButton({ orderCode, refunded, refundTxHash }: Props) {
  const [account, setAccount] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [done, setDone] = useState<{ txHash: string } | null>(null);

  const finalRefunded = refunded || Boolean(done);
  const finalTxHash = done?.txHash ?? refundTxHash;

  async function connect() {
    setError(null);
    try {
      setBusy(true);
      setAccount(await connectWallet());
    } catch (connectError) {
      setError(walletErrorMessage(connectError));
    } finally {
      setBusy(false);
    }
  }

  async function refund() {
    setError(null);
    const eth = getEthereum();
    if (!eth || !account) {
      setError("Conecta la wallet owner primero.");
      return;
    }
    if (!CONTRACT_ADDRESS) {
      setError("Contrato no configurado.");
      return;
    }
    try {
      setBusy(true);
      await ensureChain(eth);
      const provider = new ethers.BrowserProvider(eth);
      const signer = await provider.getSigner();
      const contract = new ethers.Contract(CONTRACT_ADDRESS, BOOKING_PAYMENTS_ABI, signer);
      const bookingId = ethers.id(orderCode);

      const [owner, payment] = await Promise.all([
        contract.getFunction("owner")() as Promise<string>,
        contract.getFunction("getBookingPayment")(bookingId) as Promise<{ status: bigint }>
      ]);

      if (owner.toLowerCase() !== account.toLowerCase()) {
        setError(`Solo la wallet owner del contrato puede reembolsar. Owner: ${owner.slice(0, 6)}…${owner.slice(-4)}. Conectaste ${account.slice(0, 6)}…${account.slice(-4)}.`);
        return;
      }
      const status = Number(payment.status);
      if (status === PAYMENT_STATUS.NONE) {
        setError("No se encontró este pago en el contrato (el bookingId no coincide). ¿La compra se hizo con esta versión del checkout?");
        return;
      }
      if (status === PAYMENT_STATUS.REFUNDED) {
        setError("Este pago ya fue reembolsado en la cadena.");
        return;
      }

      const refundBooking = contract.getFunction("refundBooking");
      const tx = await refundBooking(bookingId, await gasOverrides(provider));
      const receipt = await tx.wait();
      const txHash: string = receipt?.hash ?? tx.hash;

      const response = await fetch("/api/excursion-orders/refund", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ orderCode, txHash })
      });
      const data = await response.json();
      if (!response.ok) throw new Error(data.error ?? "No se pudo registrar el reembolso");

      setDone({ txHash });
    } catch (refundError) {
      setError(walletErrorMessage(refundError));
    } finally {
      setBusy(false);
    }
  }

  if (finalRefunded) {
    return (
      <div className="flex flex-wrap items-center gap-3 text-sm">
        <span className="inline-flex items-center gap-1 font-semibold text-chinampa">
          <CheckCircle2 size={16} /> Reembolsado
        </span>
        {finalTxHash && (
          <a href={txExplorerUrl(finalTxHash)} target="_blank" rel="noreferrer" className="inline-flex items-center gap-1 text-chinampa underline">
            Ver reembolso <ExternalLink size={14} />
          </a>
        )}
      </div>
    );
  }

  return (
    <div className="space-y-2">
      {!account ? (
        <button
          type="button"
          onClick={connect}
          disabled={busy}
          className="inline-flex items-center gap-2 rounded border border-obsidian/20 px-3 py-2 text-sm font-semibold text-obsidian disabled:opacity-60"
        >
          {busy ? <Loader2 size={16} className="animate-spin" /> : <RotateCcw size={16} />}
          Conectar wallet owner
        </button>
      ) : (
        <button
          type="button"
          onClick={refund}
          disabled={busy}
          className="inline-flex items-center gap-2 rounded bg-jacaranda px-3 py-2 text-sm font-semibold text-white disabled:opacity-60"
        >
          {busy ? <Loader2 size={16} className="animate-spin" /> : <RotateCcw size={16} />}
          {busy ? "Procesando…" : "Reembolsar pago"}
        </button>
      )}
      {error && (
        <p className="flex items-start gap-1 text-xs text-red-600">
          <AlertTriangle size={14} className="mt-0.5 shrink-0" /> {error}
        </p>
      )}
    </div>
  );
}
