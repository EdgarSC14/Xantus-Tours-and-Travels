import { appBaseUrl } from "@/lib/stripe";

const MONTHS = ["enero", "febrero", "marzo", "abril", "mayo", "junio", "julio", "agosto", "septiembre", "octubre", "noviembre", "diciembre"];
const WEEKDAYS = ["domingo", "lunes", "martes", "miércoles", "jueves", "viernes", "sábado"];

export function escapeHtml(value: string): string {
  return value
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;");
}

export function formatEmailDate(dateStr: string): string {
  const [year, month, day] = dateStr.split("-").map(Number);
  if (!year || !month || !day) return dateStr;
  const date = new Date(year, month - 1, day, 12, 0, 0);
  const weekday = WEEKDAYS[date.getDay()] ?? "";
  return `${weekday}, ${day} de ${MONTHS[month - 1]} de ${year}`;
}

type LayoutOptions = {
  preheader: string;
  title: string;
  badge?: string;
  badgeColor?: string;
  body: string;
  ctaLabel?: string;
  ctaUrl?: string;
  footerNote?: string;
};

export function buildEmailLayout(options: LayoutOptions): string {
  const appUrl = appBaseUrl();
  const ctaBlock =
    options.ctaLabel && options.ctaUrl
      ? `
        <tr>
          <td style="padding:8px 32px 28px">
            <a href="${escapeHtml(options.ctaUrl)}" style="display:inline-block;background:#0B6B57;color:#ffffff;text-decoration:none;font-weight:700;font-size:15px;padding:14px 28px;border-radius:999px">
              ${escapeHtml(options.ctaLabel)}
            </a>
          </td>
        </tr>`
      : "";

  return `<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>${escapeHtml(options.title)}</title>
</head>
<body style="margin:0;padding:0;background:#F4F7F2;font-family:Inter,Arial,sans-serif;color:#111827">
  <div style="display:none;max-height:0;overflow:hidden;opacity:0">${escapeHtml(options.preheader)}</div>
  <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="background:#F4F7F2;padding:32px 16px">
    <tr>
      <td align="center">
        <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="max-width:600px;background:#FFFDF7;border-radius:20px;overflow:hidden;box-shadow:0 22px 70px rgba(17,24,39,0.10)">
          <tr>
            <td style="background:linear-gradient(135deg,#0B6B57 0%,#095646 100%);padding:28px 32px">
              <p style="margin:0;font-size:12px;letter-spacing:0.22em;text-transform:uppercase;color:rgba(255,255,255,0.78)">Xantus Tours and Travels</p>
              <h1 style="margin:10px 0 0;font-size:28px;line-height:1.15;color:#ffffff;font-family:Georgia,'Times New Roman',serif">${escapeHtml(options.title)}</h1>
              ${
                options.badge
                  ? `<p style="margin:14px 0 0;display:inline-block;background:${options.badgeColor ?? "#E9B44C"};color:#111827;font-size:12px;font-weight:700;padding:6px 12px;border-radius:999px">${escapeHtml(options.badge)}</p>`
                  : ""
              }
            </td>
          </tr>
          <tr>
            <td style="padding:28px 32px 8px;font-size:16px;line-height:1.7;color:#374151">
              ${options.body}
            </td>
          </tr>
          ${ctaBlock}
          <tr>
            <td style="padding:0 32px 28px;font-size:13px;line-height:1.6;color:#6B7280">
              ${options.footerNote ? `<p style="margin:0 0 12px">${options.footerNote}</p>` : ""}
              <p style="margin:0">Ciudad de México · Experiencias según clima y temporada</p>
              <p style="margin:8px 0 0"><a href="${escapeHtml(appUrl)}" style="color:#0B6B57;text-decoration:none;font-weight:600">${escapeHtml(appUrl.replace(/^https?:\/\//, ""))}</a></p>
            </td>
          </tr>
        </table>
      </td>
    </tr>
  </table>
</body>
</html>`;
}

function detailRow(label: string, value: string): string {
  return `
    <tr>
      <td style="padding:12px 0;border-bottom:1px solid #E5E7EB;font-size:13px;color:#6B7280;width:38%">${escapeHtml(label)}</td>
      <td style="padding:12px 0;border-bottom:1px solid #E5E7EB;font-size:15px;color:#111827;font-weight:600">${escapeHtml(value)}</td>
    </tr>`;
}

export function reservationConfirmationEmailContent(input: {
  touristName: string;
  excursionName: string;
  orderCode: string;
  slotDate: string;
  numberOfPeople: number;
  providerName: string;
  meetingPoint?: string | null;
}): { subject: string; html: string; text: string } {
  const formattedDate = formatEmailDate(input.slotDate);
  const peopleLabel = input.numberOfPeople === 1 ? "1 persona" : `${input.numberOfPeople} personas`;
  const subject = `✓ Cita confirmada · ${input.excursionName}`;

  const meetingBlock = input.meetingPoint
    ? `
      <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="margin:20px 0 0;background:#DCE7DF;border-radius:14px">
        <tr>
          <td style="padding:18px 20px">
            <p style="margin:0 0 6px;font-size:12px;font-weight:700;letter-spacing:0.08em;text-transform:uppercase;color:#0B6B57">Punto de encuentro</p>
            <p style="margin:0;font-size:16px;line-height:1.5;color:#111827;font-weight:600">${escapeHtml(input.meetingPoint)}</p>
          </td>
        </tr>
      </table>`
    : "";

  const body = `
    <p style="margin:0 0 16px">Hola <strong>${escapeHtml(input.touristName)}</strong>,</p>
    <p style="margin:0 0 20px">Tu proveedor confirmó la cita para <strong>${escapeHtml(input.excursionName)}</strong>. Guarda este correo; aquí tienes el resumen de tu reservación.</p>

    <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="background:#ffffff;border:1px solid #E5E7EB;border-radius:16px;padding:4px 20px">
      ${detailRow("Código de reservación", input.orderCode)}
      ${detailRow("Fecha confirmada", formattedDate)}
      ${detailRow("Participantes", peopleLabel)}
      ${detailRow("Proveedor", input.providerName)}
    </table>

    ${meetingBlock}

    <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="margin:24px 0 0">
      <tr>
        <td style="padding:16px 18px;background:#FFF8E8;border-left:4px solid #E9B44C;border-radius:0 12px 12px 0">
          <p style="margin:0 0 8px;font-size:14px;font-weight:700;color:#111827">Antes de tu experiencia</p>
          <ul style="margin:0;padding-left:18px;color:#374151;font-size:14px;line-height:1.7">
            <li>Llega 10 minutos antes al punto de encuentro.</li>
            <li>Presenta tu código <strong>${escapeHtml(input.orderCode)}</strong> al proveedor.</li>
            <li>Revisa el clima y viste ropa cómoda según la actividad.</li>
          </ul>
        </td>
      </tr>
    </table>
  `;

  const html = buildEmailLayout({
    preheader: `Tu cita para ${input.excursionName} quedó confirmada el ${formattedDate}.`,
    title: "¡Tu cita está confirmada!",
    badge: "Reservación confirmada",
    badgeColor: "#E9B44C",
    body,
    ctaLabel: "Ver mis reservaciones",
    ctaUrl: `${appBaseUrl()}/cuenta`,
    footerNote: "Si necesitas reagendar o cancelar, entra a tu cuenta de turista."
  });

  const text = [
    `Hola ${input.touristName},`,
    "",
    `Tu cita para "${input.excursionName}" fue confirmada.`,
    "",
    `Código: ${input.orderCode}`,
    `Fecha: ${formattedDate}`,
    `Personas: ${peopleLabel}`,
    `Proveedor: ${input.providerName}`,
    input.meetingPoint ? `Punto de encuentro: ${input.meetingPoint}` : "",
    "",
    "Ver reservaciones:",
    `${appBaseUrl()}/cuenta`,
    "",
    "Gracias por reservar con Xantus Tours and Travels."
  ]
    .filter(Boolean)
    .join("\n");

  return { subject, html, text };
}

export function rescheduleConfirmationEmailContent(input: {
  touristName: string;
  excursionName: string;
  orderCode: string;
  previousDate?: string | null;
  newDate: string;
  numberOfPeople: number;
  providerName: string;
  meetingPoint?: string | null;
}): { subject: string; html: string; text: string } {
  const previousLabel = input.previousDate ? formatEmailDate(input.previousDate) : "Sin fecha previa";
  const newLabel = formatEmailDate(input.newDate);
  const peopleLabel = input.numberOfPeople === 1 ? "1 persona" : `${input.numberOfPeople} personas`;
  const subject = `↻ Cita reagendada · ${input.excursionName}`;

  const meetingBlock = input.meetingPoint
    ? `
      <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="margin:20px 0 0;background:#DCE7DF;border-radius:14px">
        <tr>
          <td style="padding:18px 20px">
            <p style="margin:0 0 6px;font-size:12px;font-weight:700;letter-spacing:0.08em;text-transform:uppercase;color:#0B6B57">Punto de encuentro</p>
            <p style="margin:0;font-size:16px;line-height:1.5;color:#111827;font-weight:600">${escapeHtml(input.meetingPoint)}</p>
          </td>
        </tr>
      </table>`
    : "";

  const body = `
    <p style="margin:0 0 16px">Hola <strong>${escapeHtml(input.touristName)}</strong>,</p>
    <p style="margin:0 0 20px">Tu solicitud de reagendado fue aprobada y tu proveedor confirmó la nueva fecha para <strong>${escapeHtml(input.excursionName)}</strong>.</p>

    <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="margin:0 0 20px;background:#F3F0FF;border-radius:16px;border:1px solid #DDD6FE">
      <tr>
        <td style="padding:20px 22px;width:44%;vertical-align:top">
          <p style="margin:0 0 8px;font-size:11px;font-weight:700;letter-spacing:0.1em;text-transform:uppercase;color:#6D5BD0">Fecha anterior</p>
          <p style="margin:0;font-size:18px;line-height:1.35;color:#6B7280;font-weight:600;text-decoration:line-through">${escapeHtml(previousLabel)}</p>
        </td>
        <td style="padding:20px 8px;width:12%;text-align:center;vertical-align:middle">
          <p style="margin:0;font-size:24px;color:#6D5BD0">→</p>
        </td>
        <td style="padding:20px 22px;width:44%;vertical-align:top">
          <p style="margin:0 0 8px;font-size:11px;font-weight:700;letter-spacing:0.1em;text-transform:uppercase;color:#0B6B57">Nueva fecha</p>
          <p style="margin:0;font-size:22px;line-height:1.25;color:#111827;font-weight:700">${escapeHtml(newLabel)}</p>
        </td>
      </tr>
    </table>

    <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="background:#ffffff;border:1px solid #E5E7EB;border-radius:16px;padding:4px 20px">
      ${detailRow("Código de reservación", input.orderCode)}
      ${detailRow("Nueva fecha confirmada", newLabel)}
      ${detailRow("Participantes", peopleLabel)}
      ${detailRow("Proveedor", input.providerName)}
    </table>

    ${meetingBlock}

    <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="margin:24px 0 0">
      <tr>
        <td style="padding:16px 18px;background:#F3F0FF;border-left:4px solid #6D5BD0;border-radius:0 12px 12px 0">
          <p style="margin:0 0 8px;font-size:14px;font-weight:700;color:#111827">Recuerda para tu nueva cita</p>
          <ul style="margin:0;padding-left:18px;color:#374151;font-size:14px;line-height:1.7">
            <li>Llega 10 minutos antes al punto de encuentro.</li>
            <li>Presenta tu código <strong>${escapeHtml(input.orderCode)}</strong> al proveedor.</li>
            <li>Revisa el clima y viste ropa cómoda según la actividad.</li>
          </ul>
        </td>
      </tr>
    </table>
  `;

  const html = buildEmailLayout({
    preheader: `Tu cita para ${input.excursionName} fue reagendada al ${newLabel}.`,
    title: "Tu cita fue reagendada",
    badge: "Reagendado confirmado",
    badgeColor: "#6D5BD0",
    body,
    ctaLabel: "Ver mis reservaciones",
    ctaUrl: `${appBaseUrl()}/cuenta`,
    footerNote: "Si necesitas otro cambio, entra a tu cuenta de turista y envía una nueva solicitud."
  });

  const text = [
    `Hola ${input.touristName},`,
    "",
    `Tu cita para "${input.excursionName}" fue reagendada.`,
    "",
    `Fecha anterior: ${previousLabel}`,
    `Nueva fecha: ${newLabel}`,
    `Código: ${input.orderCode}`,
    `Personas: ${peopleLabel}`,
    `Proveedor: ${input.providerName}`,
    input.meetingPoint ? `Punto de encuentro: ${input.meetingPoint}` : "",
    "",
    "Ver reservaciones:",
    `${appBaseUrl()}/cuenta`,
    "",
    "Gracias por viajar con Xantus Tours and Travels."
  ]
    .filter(Boolean)
    .join("\n");

  return { subject, html, text };
}

export function providerRescheduleRequestEmailContent(input: {
  providerName: string;
  excursionName: string;
  orderCode: string;
  touristName: string;
  numberOfPeople: number;
  currentDate?: string | null;
  requestedDate: string;
  reason?: string | null;
}): { subject: string; html: string; text: string } {
  const peopleLabel = input.numberOfPeople === 1 ? "1 persona" : `${input.numberOfPeople} personas`;
  const currentLabel = input.currentDate ? formatEmailDate(input.currentDate) : "Sin fecha previa";
  const requestedLabel = formatEmailDate(input.requestedDate);
  const subject = `Reagendado aprobado · ${input.excursionName}`;

  const body = `
    <p style="margin:0 0 16px">Hola <strong>${escapeHtml(input.providerName)}</strong>,</p>
    <p style="margin:0 0 20px">El equipo de Xantus aprobó un reagendado. La nueva fecha ya viene precargada en tu panel; revisa cupo, confirma y se enviará el correo al turista.</p>

    <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="background:#ffffff;border:1px solid #E5E7EB;border-radius:16px;padding:4px 20px">
      ${detailRow("Código", input.orderCode)}
      ${detailRow("Excursión", input.excursionName)}
      ${detailRow("Turista", input.touristName)}
      ${detailRow("Personas", peopleLabel)}
      ${detailRow("Fecha actual", currentLabel)}
      ${detailRow("Nueva fecha solicitada", requestedLabel)}
    </table>

    ${
      input.reason
        ? `<p style="margin:20px 0 0;padding:16px 18px;background:#F3F0FF;border-left:4px solid #6D5BD0;border-radius:0 12px 12px 0"><strong>Motivo del turista:</strong> ${escapeHtml(input.reason)}</p>`
        : ""
    }
  `;

  const html = buildEmailLayout({
    preheader: `Reagendado aprobado: ${input.touristName} · ${input.excursionName} al ${requestedLabel}.`,
    title: "Reagendado aprobado",
    badge: "Confirmar en panel",
    badgeColor: "#6D5BD0",
    body,
    ctaLabel: "Confirmar en mi panel",
    ctaUrl: `${appBaseUrl()}/proveedor`,
    footerNote: "Verifica que no haya sobrecupo ese día antes de confirmar."
  });

  const text = [
    `Hola ${input.providerName},`,
    "",
    `Reagendado aprobado (${input.orderCode}).`,
    `Excursión: ${input.excursionName}`,
    `Turista: ${input.touristName}`,
    `Fecha actual: ${currentLabel}`,
    `Nueva fecha: ${requestedLabel}`,
    input.reason ? `Motivo: ${input.reason}` : "",
    "",
    `Panel: ${appBaseUrl()}/proveedor`
  ]
    .filter(Boolean)
    .join("\n");

  return { subject, html, text };
}

export function providerNewReservationEmailContent(input: {
  providerName: string;
  excursionName: string;
  orderCode: string;
  touristName: string;
  numberOfPeople: number;
  requestedDate?: string | null;
}): { subject: string; html: string; text: string } {
  const peopleLabel = input.numberOfPeople === 1 ? "1 persona" : `${input.numberOfPeople} personas`;
  const dateLabel = input.requestedDate ? formatEmailDate(input.requestedDate) : "Por agendar";
  const subject = `Nueva reservación pagada · ${input.excursionName}`;

  const body = `
    <p style="margin:0 0 16px">Hola <strong>${escapeHtml(input.providerName)}</strong>,</p>
    <p style="margin:0 0 20px">Un turista acaba de pagar una reservación. La fecha ya viene precargada; solo revisa el cupo y confirma para enviar el correo al cliente.</p>

    <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="background:#ffffff;border:1px solid #E5E7EB;border-radius:16px;padding:4px 20px">
      ${detailRow("Código", input.orderCode)}
      ${detailRow("Excursión", input.excursionName)}
      ${detailRow("Turista", input.touristName)}
      ${detailRow("Personas", peopleLabel)}
      ${detailRow("Fecha solicitada", dateLabel)}
    </table>
  `;

  const html = buildEmailLayout({
    preheader: `${input.touristName} reservó ${input.excursionName}. Revisa cupo y confirma la cita.`,
    title: "Nueva reservación pagada",
    badge: "Acción requerida",
    badgeColor: "#E9B44C",
    body,
    ctaLabel: "Agendar en mi panel",
    ctaUrl: `${appBaseUrl()}/proveedor`,
    footerNote: "Confirma solo si hay cupo disponible ese día para evitar sobrescritura de citas."
  });

  const text = [
    `Hola ${input.providerName},`,
    "",
    `Nueva reservación pagada (${input.orderCode}).`,
    `Excursión: ${input.excursionName}`,
    `Turista: ${input.touristName}`,
    `Personas: ${peopleLabel}`,
    `Fecha solicitada: ${dateLabel}`,
    "",
    `Panel proveedor: ${appBaseUrl()}/proveedor`
  ].join("\n");

  return { subject, html, text };
}

export function cancellationConfirmedEmailContent(input: {
  touristName: string;
  excursionName: string;
  orderCode: string;
  slotDate?: string | null;
  numberOfPeople: number;
  totalMxn: number;
  paymentMethod: string;
  reason?: string | null;
}): { subject: string; html: string; text: string } {
  const peopleLabel = input.numberOfPeople === 1 ? "1 persona" : `${input.numberOfPeople} personas`;
  const dateLabel = input.slotDate ? formatEmailDate(input.slotDate) : "Sin fecha asignada";
  const paymentLabel = input.paymentMethod === "CRYPTO" ? "Wallet (crypto)" : "Tarjeta";
  const totalLabel = new Intl.NumberFormat("es-MX", { style: "currency", currency: "MXN" }).format(input.totalMxn);
  const subject = `✕ Reservación cancelada · ${input.excursionName}`;

  const body = `
    <p style="margin:0 0 16px">Hola <strong>${escapeHtml(input.touristName)}</strong>,</p>
    <p style="margin:0 0 20px">El equipo de Xantus aprobó tu solicitud de cancelación para <strong>${escapeHtml(input.excursionName)}</strong>. Tu reservación ya no está activa.</p>

    <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="background:#ffffff;border:1px solid #E5E7EB;border-radius:16px;padding:4px 20px">
      ${detailRow("Código de reservación", input.orderCode)}
      ${detailRow("Excursión", input.excursionName)}
      ${detailRow("Fecha que tenías", dateLabel)}
      ${detailRow("Participantes", peopleLabel)}
      ${detailRow("Total pagado", totalLabel)}
      ${detailRow("Método de pago", paymentLabel)}
    </table>

    ${
      input.reason
        ? `<p style="margin:20px 0 0;padding:16px 18px;background:#FDEEEA;border-left:4px solid #C65D3B;border-radius:0 12px 12px 0"><strong>Motivo registrado:</strong> ${escapeHtml(input.reason)}</p>`
        : ""
    }

    <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="margin:24px 0 0">
      <tr>
        <td style="padding:16px 18px;background:#FFF8E8;border-left:4px solid #E9B44C;border-radius:0 12px 12px 0">
          <p style="margin:0 0 8px;font-size:14px;font-weight:700;color:#111827">Sobre tu reembolso</p>
          <p style="margin:0;color:#374151;font-size:14px;line-height:1.7">
            Si corresponde un reembolso, el equipo de Xantus lo gestionará según el método de pago y las políticas de la plataforma. Te contactaremos si necesitamos algo más.
          </p>
        </td>
      </tr>
    </table>
  `;

  const html = buildEmailLayout({
    preheader: `Tu reservación ${input.orderCode} para ${input.excursionName} fue cancelada.`,
    title: "Tu reservación fue cancelada",
    badge: "Cancelación confirmada",
    badgeColor: "#C65D3B",
    body,
    ctaLabel: "Explorar experiencias",
    ctaUrl: `${appBaseUrl()}/actividades`,
    footerNote: "Gracias por haber reservado con Xantus. Esperamos verte pronto en otra aventura."
  });

  const text = [
    `Hola ${input.touristName},`,
    "",
    `Tu reservación para "${input.excursionName}" fue cancelada.`,
    "",
    `Código: ${input.orderCode}`,
    `Fecha: ${dateLabel}`,
    `Personas: ${peopleLabel}`,
    `Total: ${totalLabel}`,
    input.reason ? `Motivo: ${input.reason}` : "",
    "",
    "Explorar experiencias:",
    `${appBaseUrl()}/actividades`
  ]
    .filter(Boolean)
    .join("\n");

  return { subject, html, text };
}

export function cancellationRejectedEmailContent(input: {
  touristName: string;
  excursionName: string;
  orderCode: string;
  slotDate?: string | null;
  restoredStatus: string;
}): { subject: string; html: string; text: string } {
  const dateLabel = input.slotDate ? formatEmailDate(input.slotDate) : "Por confirmar con el proveedor";
  const statusLabel = input.restoredStatus === "CONFIRMED" ? "confirmada y activa" : "pagada y pendiente de confirmar por el proveedor";
  const subject = `Solicitud de cancelación · ${input.excursionName}`;

  const body = `
    <p style="margin:0 0 16px">Hola <strong>${escapeHtml(input.touristName)}</strong>,</p>
    <p style="margin:0 0 20px">Revisamos tu solicitud de cancelación para <strong>${escapeHtml(input.excursionName)}</strong> y en esta ocasión <strong>no pudimos aprobarla</strong>. Tu reservación sigue ${statusLabel}.</p>

    <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="background:#ffffff;border:1px solid #E5E7EB;border-radius:16px;padding:4px 20px">
      ${detailRow("Código de reservación", input.orderCode)}
      ${detailRow("Excursión", input.excursionName)}
      ${detailRow("Estado de tu reservación", input.restoredStatus === "CONFIRMED" ? "Confirmada" : "Pagada · por confirmar")}
      ${detailRow("Fecha", dateLabel)}
    </table>

    <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="margin:24px 0 0">
      <tr>
        <td style="padding:16px 18px;background:#FFF8E8;border-left:4px solid #E9B44C;border-radius:0 12px 12px 0">
          <p style="margin:0 0 8px;font-size:14px;font-weight:700;color:#111827">¿Necesitas ayuda?</p>
          <p style="margin:0;color:#374151;font-size:14px;line-height:1.7">
            Si crees que hubo un error o tu situación cambió, entra a tu cuenta y envía una nueva solicitud, o contáctanos para revisar tu caso.
          </p>
        </td>
      </tr>
    </table>
  `;

  const html = buildEmailLayout({
    preheader: `Tu solicitud de cancelación para ${input.excursionName} no fue aprobada. Tu reservación sigue activa.`,
    title: "Cancelación no aprobada",
    badge: "Solicitud rechazada",
    badgeColor: "#E9B44C",
    body,
    ctaLabel: "Ver mi reservación",
    ctaUrl: `${appBaseUrl()}/cuenta`,
    footerNote: "Tu reservación permanece vigente según los términos acordados al reservar."
  });

  const text = [
    `Hola ${input.touristName},`,
    "",
    `Tu solicitud de cancelación para "${input.excursionName}" no fue aprobada.`,
    `Tu reservación sigue ${statusLabel}.`,
    "",
    `Código: ${input.orderCode}`,
    `Fecha: ${dateLabel}`,
    "",
    "Ver reservación:",
    `${appBaseUrl()}/cuenta`
  ].join("\n");

  return { subject, html, text };
}

export function rescheduleRejectedEmailContent(input: {
  touristName: string;
  excursionName: string;
  orderCode: string;
  slotDate?: string | null;
  requestedDate?: string | null;
  restoredStatus: string;
}): { subject: string; html: string; text: string } {
  const currentLabel = input.slotDate ? formatEmailDate(input.slotDate) : "Por confirmar con el proveedor";
  const requestedLabel = input.requestedDate ? formatEmailDate(input.requestedDate) : "—";
  const statusLabel = input.restoredStatus === "CONFIRMED" ? "confirmada y activa" : "pagada y pendiente de confirmar por el proveedor";
  const subject = `Solicitud de reagendado · ${input.excursionName}`;

  const body = `
    <p style="margin:0 0 16px">Hola <strong>${escapeHtml(input.touristName)}</strong>,</p>
    <p style="margin:0 0 20px">Revisamos tu solicitud de reagendado para <strong>${escapeHtml(input.excursionName)}</strong> y en esta ocasión <strong>no pudimos aprobarla</strong>. Tu reservación sigue ${statusLabel} con la fecha original.</p>

    <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="background:#ffffff;border:1px solid #E5E7EB;border-radius:16px;padding:4px 20px">
      ${detailRow("Código de reservación", input.orderCode)}
      ${detailRow("Excursión", input.excursionName)}
      ${detailRow("Fecha que se mantiene", currentLabel)}
      ${detailRow("Fecha solicitada", requestedLabel)}
      ${detailRow("Estado", input.restoredStatus === "CONFIRMED" ? "Confirmada" : "Pagada · por confirmar")}
    </table>

    <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="margin:24px 0 0">
      <tr>
        <td style="padding:16px 18px;background:#FFF8E8;border-left:4px solid #E9B44C;border-radius:0 12px 12px 0">
          <p style="margin:0 0 8px;font-size:14px;font-weight:700;color:#111827">¿Necesitas otro cambio?</p>
          <p style="margin:0;color:#374151;font-size:14px;line-height:1.7">
            Puedes enviar una nueva solicitud desde tu cuenta con otra fecha o motivo, o contactarnos si necesitas ayuda.
          </p>
        </td>
      </tr>
    </table>
  `;

  const html = buildEmailLayout({
    preheader: `Tu reagendado para ${input.excursionName} no fue aprobado. Tu fecha original se mantiene.`,
    title: "Reagendado no aprobado",
    badge: "Solicitud rechazada",
    badgeColor: "#E9B44C",
    body,
    ctaLabel: "Ver mi reservación",
    ctaUrl: `${appBaseUrl()}/cuenta`,
    footerNote: "Tu reservación permanece con la fecha original acordada."
  });

  const text = [
    `Hola ${input.touristName},`,
    "",
    `Tu solicitud de reagendado para "${input.excursionName}" no fue aprobada.`,
    `Fecha que se mantiene: ${currentLabel}`,
    `Fecha solicitada: ${requestedLabel}`,
    "",
    "Ver reservación:",
    `${appBaseUrl()}/cuenta`
  ].join("\n");

  return { subject, html, text };
}

export function rescheduleApprovedByAdminEmailContent(input: {
  touristName: string;
  excursionName: string;
  orderCode: string;
  currentDate?: string | null;
  requestedDate: string;
}): { subject: string; html: string; text: string } {
  const currentLabel = input.currentDate ? formatEmailDate(input.currentDate) : "Sin fecha previa";
  const requestedLabel = formatEmailDate(input.requestedDate);
  const subject = `Reagendado aprobado · ${input.excursionName}`;

  const body = `
    <p style="margin:0 0 16px">Hola <strong>${escapeHtml(input.touristName)}</strong>,</p>
    <p style="margin:0 0 20px">El equipo de Xantus <strong>aprobó tu solicitud de reagendado</strong> para <strong>${escapeHtml(input.excursionName)}</strong>. Tu proveedor revisará cupo y confirmará la nueva fecha; te avisaremos por correo cuando quede lista.</p>

    <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="margin:0 0 20px;background:#F3F0FF;border-radius:16px;border:1px solid #DDD6FE">
      <tr>
        <td style="padding:20px 22px;width:44%;vertical-align:top">
          <p style="margin:0 0 8px;font-size:11px;font-weight:700;letter-spacing:0.1em;text-transform:uppercase;color:#6D5BD0">Fecha anterior</p>
          <p style="margin:0;font-size:17px;line-height:1.35;color:#6B7280;font-weight:600">${escapeHtml(currentLabel)}</p>
        </td>
        <td style="padding:20px 8px;width:12%;text-align:center;vertical-align:middle">
          <p style="margin:0;font-size:24px;color:#6D5BD0">→</p>
        </td>
        <td style="padding:20px 22px;width:44%;vertical-align:top">
          <p style="margin:0 0 8px;font-size:11px;font-weight:700;letter-spacing:0.1em;text-transform:uppercase;color:#0B6B57">Nueva fecha aprobada</p>
          <p style="margin:0;font-size:20px;line-height:1.25;color:#111827;font-weight:700">${escapeHtml(requestedLabel)}</p>
        </td>
      </tr>
    </table>

    <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="background:#ffffff;border:1px solid #E5E7EB;border-radius:16px;padding:4px 20px">
      ${detailRow("Código de reservación", input.orderCode)}
      ${detailRow("Próximo paso", "Confirmación del proveedor")}
    </table>
  `;

  const html = buildEmailLayout({
    preheader: `Tu reagendado al ${requestedLabel} fue aprobado. El proveedor confirmará pronto.`,
    title: "Reagendado aprobado",
    badge: "Esperando proveedor",
    badgeColor: "#6D5BD0",
    body,
    ctaLabel: "Ver mi reservación",
    ctaUrl: `${appBaseUrl()}/cuenta`,
    footerNote: "Recibirás otro correo cuando el proveedor confirme la nueva cita."
  });

  const text = [
    `Hola ${input.touristName},`,
    "",
    `Tu reagendado para "${input.excursionName}" fue aprobado.`,
    `Nueva fecha: ${requestedLabel}`,
    "El proveedor confirmará pronto.",
    "",
    `${appBaseUrl()}/cuenta`
  ].join("\n");

  return { subject, html, text };
}

export function adminCancelRequestEmailContent(input: {
  adminName: string;
  touristName: string;
  excursionName: string;
  orderCode: string;
  slotDate?: string | null;
  reason: string;
}): { subject: string; html: string; text: string } {
  const dateLabel = input.slotDate ? formatEmailDate(input.slotDate) : "Sin fecha asignada";
  const subject = `Cancelación solicitada · ${input.orderCode}`;

  const body = `
    <p style="margin:0 0 16px">Hola <strong>${escapeHtml(input.adminName)}</strong>,</p>
    <p style="margin:0 0 20px">Un turista pidió cancelar una reservación. Revisa el motivo y aprueba o rechaza en operaciones.</p>

    <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="background:#ffffff;border:1px solid #E5E7EB;border-radius:16px;padding:4px 20px">
      ${detailRow("Código", input.orderCode)}
      ${detailRow("Excursión", input.excursionName)}
      ${detailRow("Turista", input.touristName)}
      ${detailRow("Fecha", dateLabel)}
    </table>

    <p style="margin:20px 0 0;padding:16px 18px;background:#FDEEEA;border-left:4px solid #C65D3B;border-radius:0 12px 12px 0"><strong>Motivo:</strong> ${escapeHtml(input.reason)}</p>
  `;

  const html = buildEmailLayout({
    preheader: `${input.touristName} pidió cancelar ${input.excursionName}.`,
    title: "Cancelación solicitada",
    badge: "Revisar en admin",
    badgeColor: "#C65D3B",
    body,
    ctaLabel: "Ir a operaciones",
    ctaUrl: `${appBaseUrl()}/admin/operaciones`,
    footerNote: "Aprueba solo si procede según la política de cancelación."
  });

  const text = [
    `Cancelación solicitada (${input.orderCode}).`,
    `Turista: ${input.touristName}`,
    `Excursión: ${input.excursionName}`,
    `Motivo: ${input.reason}`,
    `${appBaseUrl()}/admin/operaciones`
  ].join("\n");

  return { subject, html, text };
}

export function adminRescheduleRequestEmailContent(input: {
  adminName: string;
  touristName: string;
  excursionName: string;
  orderCode: string;
  currentDate?: string | null;
  requestedDate: string;
  reason: string;
}): { subject: string; html: string; text: string } {
  const currentLabel = input.currentDate ? formatEmailDate(input.currentDate) : "Sin fecha";
  const requestedLabel = formatEmailDate(input.requestedDate);
  const subject = `Reagendado solicitado · ${input.orderCode}`;

  const body = `
    <p style="margin:0 0 16px">Hola <strong>${escapeHtml(input.adminName)}</strong>,</p>
    <p style="margin:0 0 20px">Un turista pidió reagendar una reservación. Revisa y, si apruebas, se enviará al proveedor para confirmar.</p>

    <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="background:#ffffff;border:1px solid #E5E7EB;border-radius:16px;padding:4px 20px">
      ${detailRow("Código", input.orderCode)}
      ${detailRow("Excursión", input.excursionName)}
      ${detailRow("Turista", input.touristName)}
      ${detailRow("Fecha actual", currentLabel)}
      ${detailRow("Nueva fecha", requestedLabel)}
    </table>

    <p style="margin:20px 0 0;padding:16px 18px;background:#F3F0FF;border-left:4px solid #6D5BD0;border-radius:0 12px 12px 0"><strong>Motivo:</strong> ${escapeHtml(input.reason)}</p>
  `;

  const html = buildEmailLayout({
    preheader: `${input.touristName} pidió reagendar ${input.excursionName} al ${requestedLabel}.`,
    title: "Reagendado solicitado",
    badge: "Revisar en admin",
    badgeColor: "#6D5BD0",
    body,
    ctaLabel: "Ir a operaciones",
    ctaUrl: `${appBaseUrl()}/admin/operaciones`,
    footerNote: "Al aprobar, el proveedor recibirá la solicitud en su panel."
  });

  const text = [
    `Reagendado solicitado (${input.orderCode}).`,
    `Turista: ${input.touristName}`,
    `De ${currentLabel} a ${requestedLabel}`,
    `Motivo: ${input.reason}`,
    `${appBaseUrl()}/admin/operaciones`
  ].join("\n");

  return { subject, html, text };
}

export function providerCancellationEmailContent(input: {
  providerName: string;
  touristName: string;
  excursionName: string;
  orderCode: string;
  slotDate?: string | null;
  numberOfPeople: number;
}): { subject: string; html: string; text: string } {
  const dateLabel = input.slotDate ? formatEmailDate(input.slotDate) : "Sin fecha asignada";
  const peopleLabel = input.numberOfPeople === 1 ? "1 persona" : `${input.numberOfPeople} personas`;
  const subject = `Reservación cancelada · ${input.excursionName}`;

  const body = `
    <p style="margin:0 0 16px">Hola <strong>${escapeHtml(input.providerName)}</strong>,</p>
    <p style="margin:0 0 20px">Xantus aprobó la cancelación de una reservación en tu actividad. El cupo queda liberado para esa fecha.</p>

    <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="background:#ffffff;border:1px solid #E5E7EB;border-radius:16px;padding:4px 20px">
      ${detailRow("Código", input.orderCode)}
      ${detailRow("Excursión", input.excursionName)}
      ${detailRow("Turista", input.touristName)}
      ${detailRow("Personas", peopleLabel)}
      ${detailRow("Fecha liberada", dateLabel)}
    </table>
  `;

  const html = buildEmailLayout({
    preheader: `Cancelación aprobada: ${input.touristName} · ${input.excursionName}.`,
    title: "Reservación cancelada",
    badge: "Cupo liberado",
    badgeColor: "#C65D3B",
    body,
    ctaLabel: "Ver mi panel",
    ctaUrl: `${appBaseUrl()}/proveedor`,
    footerNote: "No necesitas hacer nada más; la reservación ya no está activa."
  });

  const text = [
    `Hola ${input.providerName},`,
    "",
    `Reservación cancelada (${input.orderCode}).`,
    `Excursión: ${input.excursionName}`,
    `Turista: ${input.touristName}`,
    `Fecha: ${dateLabel}`,
    `${appBaseUrl()}/proveedor`
  ].join("\n");

  return { subject, html, text };
}
