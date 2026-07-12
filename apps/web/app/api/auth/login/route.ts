import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import { verifyPassword } from "@/lib/password";
import type { UserRole } from "@xantus/shared";

export async function POST(request: NextRequest) {
  const form = await request.formData();
  const email = String(form.get("email") ?? "").trim().toLowerCase();
  const password = String(form.get("password") ?? "");

  const result = await db().execute({
    sql: "SELECT id, role, password_hash FROM users WHERE email = ? AND status = 'ACTIVE' LIMIT 1",
    args: [email]
  });
  const user = result.rows[0] as { id?: string; role?: UserRole; password_hash?: string } | undefined;

  if (!user?.id || !user.role || !user.password_hash || !verifyPassword(password, user.password_hash)) {
    const response = NextResponse.redirect(new URL("/login", request.url), 303);
    response.cookies.delete("xantus_role");
    response.cookies.delete("xantus_user_id");
    return response;
  }

  const destination = user.role === "ADMIN" ? "/admin" : user.role === "PROVIDER" ? "/proveedor" : "/cuenta";
  const response = NextResponse.redirect(new URL(destination, request.url), 303);
  response.cookies.set("xantus_user_id", user.id, {
    httpOnly: true,
    sameSite: "lax",
    secure: process.env.NODE_ENV === "production",
    maxAge: 60 * 60 * 24 * 7,
    path: "/"
  });
  response.cookies.set("xantus_role", user.role, {
    httpOnly: true,
    sameSite: "lax",
    secure: process.env.NODE_ENV === "production",
    maxAge: 60 * 60 * 24 * 7,
    path: "/"
  });

  return response;
}
