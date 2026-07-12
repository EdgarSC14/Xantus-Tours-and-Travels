import { redirect } from "next/navigation";
import Link from "next/link";
import { ArrowLeft, ExternalLink, Wallet } from "lucide-react";
import { Header } from "@/components/Header";
import { RefundButton } from "@/components/RefundButton";
import { getRefundRequests } from "@/lib/dashboard";
import { BLOCK_EXPLORER_URL, CHAIN_LABEL, CONTRACT_ADDRESS, txExplorerUrl } from "@/lib/crypto";
import { formatMoney } from "@/lib/format";
import { getSessionUser } from "@/lib/session";

export default async function RefundsAdminPage() {
  const user = await getSessionUser();
  if (!user) redirect("/login");
  if (user.role !== "ADMIN" && user.role !== "PROVIDER") redirect("/cuenta");

  const requests = await getRefundRequests();
  const pending = requests.filter((request) => request.status === "REFUND_REQUESTED");
  const backHref = user.role === "ADMIN" ? "/admin/operaciones" : "/cuenta";

  return (
    <main>
      <Header />
      <section className="mx-auto max-w-5xl px-4 py-10 sm:px-6 lg:px-8">
        <Link href={backHref} className="inline-flex items-center gap-1 text-sm font-semibold text-chinampa">
          <ArrowLeft size={16} /> Volver al panel
        </Link>
        <p className="mt-4 font-mono text-xs uppercase text-chinampa">Operador · Reembolsos</p>
        <h1 className="mt-2 font-display text-4xl font-semibold">Solicitudes de reembolso</h1>
        <p className="mt-2 text-sm text-obsidian/60">
          El reembolso se ejecuta desde la wallet owner del contrato{" "}
          <a href={`${BLOCK_EXPLORER_URL}/address/${CONTRACT_ADDRESS}`} target="_blank" rel="noreferrer" className="inline-flex items-center gap-1 font-mono text-chinampa underline">
            {CONTRACT_ADDRESS.slice(0, 6)}…{CONTRACT_ADDRESS.slice(-4)} <ExternalLink size={13} />
          </a>{" "}
          en {CHAIN_LABEL}.
        </p>

        <div className="mt-6 flex items-center gap-2 rounded-lg bg-cantera/50 p-4 text-sm text-obsidian/70">
          <Wallet size={18} className="text-chinampa" />
          {pending.length > 0
            ? `${pending.length} solicitud(es) pendiente(s) por reembolsar.`
            : "No hay solicitudes pendientes."}
        </div>

        {requests.length === 0 ? (
          <p className="mt-6 rounded-lg border border-dashed border-obsidian/20 p-6 text-center text-obsidian/55">
            Aún no hay solicitudes de reembolso.
          </p>
        ) : (
          <div className="mt-6 space-y-4">
            {requests.map((request) => (
              <article key={request.id} className="rounded-lg border border-obsidian/10 bg-white p-5">
                <div className="flex flex-wrap items-start justify-between gap-3">
                  <div>
                    <h3 className="font-display text-xl font-semibold">{request.excursionName}</h3>
                    <p className="mt-1 font-mono text-xs text-obsidian/50">{request.orderCode}</p>
                    <p className="mt-1 text-sm text-obsidian/60">
                      {request.touristName} · {request.touristEmail}
                    </p>
                  </div>
                  <span
                    className={`rounded-full px-3 py-1 text-xs font-semibold ${
                      request.status === "REFUNDED" ? "bg-jacaranda/15 text-jacaranda" : "bg-maiz/25 text-obsidian"
                    }`}
                  >
                    {request.status === "REFUNDED" ? "Reembolsado" : "Solicitado"}
                  </span>
                </div>

                <dl className="mt-4 grid gap-3 text-sm sm:grid-cols-3">
                  <div>
                    <dt className="text-obsidian/55">Monto</dt>
                    <dd className="font-semibold">
                      {formatMoney(request.totalMxn)}
                      {request.cryptoAmount ? ` · ${request.cryptoAmount} ETH` : ""}
                    </dd>
                  </div>
                  <div>
                    <dt className="text-obsidian/55">Wallet del turista</dt>
                    <dd className="font-mono text-xs">
                      {request.walletAddress ? `${request.walletAddress.slice(0, 6)}…${request.walletAddress.slice(-4)}` : "—"}
                    </dd>
                  </div>
                  <div>
                    <dt className="text-obsidian/55">Pago on-chain</dt>
                    <dd>
                      {request.txHash ? (
                        <a href={txExplorerUrl(request.txHash)} target="_blank" rel="noreferrer" className="inline-flex items-center gap-1 font-semibold text-chinampa underline">
                          Ver tx <ExternalLink size={13} />
                        </a>
                      ) : (
                        "—"
                      )}
                    </dd>
                  </div>
                </dl>

                <div className="mt-4 border-t border-obsidian/10 pt-4">
                  <RefundButton orderCode={request.orderCode} refunded={request.status === "REFUNDED"} refundTxHash={request.refundTxHash} />
                </div>
              </article>
            ))}
          </div>
        )}
      </section>
    </main>
  );
}
