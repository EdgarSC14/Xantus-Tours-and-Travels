import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import { notifyProviderNewReservation } from "@/lib/provider-orders";
import { orderNeedsParticipantReview, paidStatusForOrder } from "@/lib/participants";
import { getSessionUser } from "@/lib/session";
import { getStripe, isStripeConfigured } from "@/lib/stripe";

export async function GET(request: NextRequest) {
  const user = await getSessionUser();
  if (!user) return NextResponse.redirect(new URL("/login", request.url), 303);
  if (!isStripeConfigured()) {
    return NextResponse.redirect(new URL("/actividades?compra=error", request.url), 303);
  }

  const sessionId = request.nextUrl.searchParams.get("session_id");
  if (!sessionId) {
    return NextResponse.redirect(new URL("/actividades?compra=error", request.url), 303);
  }

  const stripe = getStripe();
  const session = await stripe.checkout.sessions.retrieve(sessionId);
  const slug = String(session.metadata?.slug ?? "");
  const orderId = String(session.metadata?.orderId ?? session.client_reference_id ?? "");
  const redirectBase = slug ? `/actividades/${slug}` : "/actividades";

  if (session.payment_status !== "paid") {
    return NextResponse.redirect(new URL(`${redirectBase}?compra=error`, request.url), 303);
  }
  if (!orderId || session.metadata?.userId !== user.id) {
    return NextResponse.redirect(new URL(`${redirectBase}?compra=error`, request.url), 303);
  }

  const order = await db().execute({
    sql: "SELECT id, status, stripe_session_id FROM excursion_orders WHERE id = ? AND tourist_id = ? AND payment_method = 'CARD' LIMIT 1",
    args: [orderId, user.id]
  });
  const row = order.rows[0];
  if (!row) {
    return NextResponse.redirect(new URL(`${redirectBase}?compra=error`, request.url), 303);
  }

  if (row.status !== "PAID" && row.status !== "PENDING_PARTICIPANT_REVIEW") {
    const needsReview = await orderNeedsParticipantReview(String(orderId));
    const nextStatus = paidStatusForOrder(needsReview);
    await db().execute({
      sql: "UPDATE excursion_orders SET status = ?, stripe_session_id = ?, updated_at = CURRENT_TIMESTAMP WHERE id = ?",
      args: [nextStatus, sessionId, orderId]
    });
    if (nextStatus === "PAID") {
      await notifyProviderNewReservation(String(orderId));
    }
  }

  return NextResponse.redirect(new URL(`${redirectBase}?compra=paid`, request.url), 303);
}
