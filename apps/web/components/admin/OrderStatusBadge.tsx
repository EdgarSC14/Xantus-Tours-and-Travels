const STATUS_LABELS: Record<string, string> = {
  PENDING_PARTICIPANT_REVIEW: "Revisión de participantes",
  PARTIALLY_CONFIRMED: "Confirmado parcial",
  PAID: "Pagado · por confirmar",
  PENDING_PAYMENT: "Pago pendiente",
  REFUND_REQUESTED: "Reembolso solicitado",
  REFUNDED: "Reembolsado",
  CANCEL_REQUESTED: "Cancelación solicitada",
  RESCHEDULE_REQUESTED: "Reagendado solicitado",
  RESCHEDULE_APPROVED: "Reagendado aprobado",
  CANCELLED: "Cancelado",
  CONFIRMED: "Confirmado"
};

const STATUS_CLASSES: Record<string, string> = {
  PENDING_PARTICIPANT_REVIEW: "bg-jacaranda/15 text-jacaranda",
  PARTIALLY_CONFIRMED: "bg-maiz/25 text-obsidian",
  PAID: "bg-chinampa/15 text-chinampa",
  PENDING_PAYMENT: "bg-maiz/25 text-obsidian",
  REFUND_REQUESTED: "bg-tezontle/15 text-tezontle",
  REFUNDED: "bg-jacaranda/15 text-jacaranda",
  CANCEL_REQUESTED: "bg-tezontle/15 text-tezontle",
  RESCHEDULE_REQUESTED: "bg-jacaranda/15 text-jacaranda",
  RESCHEDULE_APPROVED: "bg-chinampa/15 text-chinampa",
  CANCELLED: "bg-obsidian/10 text-obsidian/70",
  CONFIRMED: "bg-chinampa/15 text-chinampa"
};

export function OrderStatusBadge({ status }: { status: string }) {
  return (
    <span className={`rounded-full px-3 py-1 text-xs font-semibold ${STATUS_CLASSES[status] ?? "bg-cantera text-obsidian"}`}>
      {STATUS_LABELS[status] ?? status}
    </span>
  );
}

export function VerificationBadge({ status }: { status: string }) {
  const verified = status === "VERIFIED";
  return (
    <span
      className={`rounded-full px-3 py-1 text-xs font-semibold ${
        verified ? "bg-chinampa/15 text-chinampa" : status === "REJECTED" ? "bg-tezontle/15 text-tezontle" : "bg-maiz/25 text-obsidian"
      }`}
    >
      {verified ? "Verificado" : status === "REJECTED" ? "Rechazado" : "Pendiente"}
    </span>
  );
}
