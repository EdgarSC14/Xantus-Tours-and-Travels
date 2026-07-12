import { NextRequest, NextResponse } from "next/server";
import { scheduleProviderReservation } from "@/lib/provider-orders";
import { getSessionUser } from "@/lib/session";

type Body = { orderCode?: string; slotDate?: string };

export async function POST(request: NextRequest) {
  const user = await getSessionUser();
  if (!user) return NextResponse.json({ error: "No autenticado" }, { status: 401 });
  if (user.role !== "PROVIDER") return NextResponse.json({ error: "Solo proveedores" }, { status: 403 });

  let body: Body;
  try {
    body = (await request.json()) as Body;
  } catch {
    return NextResponse.json({ error: "JSON inválido" }, { status: 400 });
  }

  const orderCode = String(body.orderCode ?? "").trim();
  const slotDate = String(body.slotDate ?? "").trim();
  if (!orderCode || !slotDate) {
    return NextResponse.json({ error: "Faltan datos para agendar la cita" }, { status: 400 });
  }

  try {
    const result = await scheduleProviderReservation({
      providerUserId: user.id,
      orderCode,
      slotDate
    });
    return NextResponse.json(result);
  } catch (error) {
    return NextResponse.json(
      { error: error instanceof Error ? error.message : "No se pudo agendar la cita" },
      { status: 400 }
    );
  }
}
