import { NextRequest, NextResponse } from "next/server";
import { getProviderPendingReservations, getReservationScheduleContext } from "@/lib/provider-orders";
import { getSessionUser } from "@/lib/session";

export async function GET(request: NextRequest) {
  const user = await getSessionUser();
  if (!user) return NextResponse.json({ error: "No autenticado" }, { status: 401 });
  if (user.role !== "PROVIDER") return NextResponse.json({ error: "Solo proveedores" }, { status: 403 });

  const orderCode = request.nextUrl.searchParams.get("orderCode")?.trim();
  const slotDate = request.nextUrl.searchParams.get("slotDate")?.trim();
  if (!orderCode) return NextResponse.json({ error: "Falta orderCode" }, { status: 400 });

  const reservations = await getProviderPendingReservations(user.id);
  const reservation = reservations.find((item) => item.orderCode === orderCode);
  if (!reservation) return NextResponse.json({ error: "Reservación no encontrada" }, { status: 404 });

  const previewReservation = slotDate ? { ...reservation, slotDate: reservation.requestType === "schedule" ? slotDate : reservation.slotDate } : reservation;
  const schedule = await getReservationScheduleContext(
    previewReservation,
    reservation.requestType === "reschedule" ? slotDate ?? reservation.rescheduleRequestedDate : slotDate
  );

  return NextResponse.json({ schedule });
}
