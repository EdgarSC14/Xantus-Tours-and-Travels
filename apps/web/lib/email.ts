import { Resend } from "resend";
import {
  adminCancelRequestEmailContent,
  adminRescheduleRequestEmailContent,
  cancellationConfirmedEmailContent,
  cancellationRejectedEmailContent,
  providerCancellationEmailContent,
  providerNewReservationEmailContent,
  providerRescheduleRequestEmailContent,
  reservationConfirmationEmailContent,
  rescheduleApprovedByAdminEmailContent,
  rescheduleConfirmationEmailContent,
  rescheduleRejectedEmailContent
} from "@/lib/email-templates";

type EmailPayload = {
  to: string;
  subject: string;
  html: string;
  text?: string;
};

function getResendClient(): Resend | null {
  const apiKey = process.env.RESEND_API_KEY?.trim();
  if (!apiKey) return null;
  return new Resend(apiKey);
}

function emailFromAddress(): string {
  return process.env.EMAIL_FROM?.trim() || "Xantus Tours <onboarding@resend.dev>";
}

export async function sendEmail(payload: EmailPayload): Promise<{ ok: boolean; dev?: boolean; id?: string }> {
  const resend = getResendClient();

  if (!resend) {
    console.info("[email:dev]", {
      from: emailFromAddress(),
      to: payload.to,
      subject: payload.subject,
      text: payload.text ?? payload.html.slice(0, 120)
    });
    return { ok: true, dev: true };
  }

  const { data, error } = await resend.emails.send({
    from: emailFromAddress(),
    to: [payload.to],
    subject: payload.subject,
    html: payload.html,
    text: payload.text
  });

  if (error) {
    throw new Error(error.message || "No se pudo enviar el correo");
  }

  return { ok: true, id: data?.id };
}

export async function sendReservationConfirmationEmail(input: {
  touristEmail: string;
  touristName: string;
  excursionName: string;
  orderCode: string;
  slotDate: string;
  numberOfPeople: number;
  providerName: string;
  meetingPoint?: string | null;
}): Promise<void> {
  const { subject, html, text } = reservationConfirmationEmailContent(input);
  await sendEmail({ to: input.touristEmail, subject, html, text });
}

export async function sendRescheduleConfirmationEmail(input: {
  touristEmail: string;
  touristName: string;
  excursionName: string;
  orderCode: string;
  previousDate?: string | null;
  newDate: string;
  numberOfPeople: number;
  providerName: string;
  meetingPoint?: string | null;
}): Promise<void> {
  const { subject, html, text } = rescheduleConfirmationEmailContent(input);
  await sendEmail({ to: input.touristEmail, subject, html, text });
}

export async function sendCancellationConfirmedEmail(input: {
  touristEmail: string;
  touristName: string;
  excursionName: string;
  orderCode: string;
  slotDate?: string | null;
  numberOfPeople: number;
  totalMxn: number;
  paymentMethod: string;
  reason?: string | null;
}): Promise<void> {
  const { subject, html, text } = cancellationConfirmedEmailContent(input);
  await sendEmail({ to: input.touristEmail, subject, html, text });
}

export async function sendCancellationRejectedEmail(input: {
  touristEmail: string;
  touristName: string;
  excursionName: string;
  orderCode: string;
  slotDate?: string | null;
  restoredStatus: string;
}): Promise<void> {
  const { subject, html, text } = cancellationRejectedEmailContent(input);
  await sendEmail({ to: input.touristEmail, subject, html, text });
}

export async function sendRescheduleRejectedEmail(input: {
  touristEmail: string;
  touristName: string;
  excursionName: string;
  orderCode: string;
  slotDate?: string | null;
  requestedDate?: string | null;
  restoredStatus: string;
}): Promise<void> {
  const { subject, html, text } = rescheduleRejectedEmailContent(input);
  await sendEmail({ to: input.touristEmail, subject, html, text });
}

export async function sendRescheduleApprovedByAdminEmail(input: {
  touristEmail: string;
  touristName: string;
  excursionName: string;
  orderCode: string;
  currentDate?: string | null;
  requestedDate: string;
}): Promise<void> {
  const { subject, html, text } = rescheduleApprovedByAdminEmailContent(input);
  await sendEmail({ to: input.touristEmail, subject, html, text });
}

export async function sendAdminCancelRequestEmail(input: {
  adminEmail: string;
  adminName: string;
  touristName: string;
  excursionName: string;
  orderCode: string;
  slotDate?: string | null;
  reason: string;
}): Promise<void> {
  const { subject, html, text } = adminCancelRequestEmailContent(input);
  await sendEmail({ to: input.adminEmail, subject, html, text });
}

export async function sendAdminRescheduleRequestEmail(input: {
  adminEmail: string;
  adminName: string;
  touristName: string;
  excursionName: string;
  orderCode: string;
  currentDate?: string | null;
  requestedDate: string;
  reason: string;
}): Promise<void> {
  const { subject, html, text } = adminRescheduleRequestEmailContent(input);
  await sendEmail({ to: input.adminEmail, subject, html, text });
}

export async function sendProviderCancellationEmail(input: {
  providerEmail: string;
  providerName: string;
  touristName: string;
  excursionName: string;
  orderCode: string;
  slotDate?: string | null;
  numberOfPeople: number;
}): Promise<void> {
  const { subject, html, text } = providerCancellationEmailContent(input);
  await sendEmail({ to: input.providerEmail, subject, html, text });
}

export async function sendProviderNewReservationEmail(input: {
  providerEmail: string;
  providerName: string;
  excursionName: string;
  orderCode: string;
  touristName: string;
  numberOfPeople: number;
  requestedDate?: string | null;
}): Promise<void> {
  const { subject, html, text } = providerNewReservationEmailContent(input);
  await sendEmail({ to: input.providerEmail, subject, html, text });
}

export async function sendProviderRescheduleRequestEmail(input: {
  providerEmail: string;
  providerName: string;
  excursionName: string;
  orderCode: string;
  touristName: string;
  numberOfPeople: number;
  currentDate?: string | null;
  requestedDate: string;
  reason?: string | null;
}): Promise<void> {
  const { subject, html, text } = providerRescheduleRequestEmailContent(input);
  await sendEmail({ to: input.providerEmail, subject, html, text });
}
