import { NextRequest, NextResponse } from "next/server";
import { ethers } from "ethers";
import { db } from "@/lib/db";
import { getSessionUser } from "@/lib/session";

type Body = { walletAddress?: string };

export async function POST(request: NextRequest) {
  const user = await getSessionUser();
  if (!user || user.role !== "PROVIDER") {
    return NextResponse.json({ error: "Solo proveedores pueden configurar su wallet" }, { status: 403 });
  }

  let body: Body;
  try {
    body = (await request.json()) as Body;
  } catch {
    return NextResponse.json({ error: "JSON inválido" }, { status: 400 });
  }

  const walletAddress = String(body.walletAddress ?? "").trim();
  if (!ethers.isAddress(walletAddress)) {
    return NextResponse.json({ error: "Dirección de wallet inválida" }, { status: 400 });
  }

  await db().execute({
    sql: "UPDATE users SET wallet_address = ?, updated_at = CURRENT_TIMESTAMP WHERE id = ?",
    args: [ethers.getAddress(walletAddress), user.id]
  });

  return NextResponse.json({ ok: true, walletAddress: ethers.getAddress(walletAddress) });
}
