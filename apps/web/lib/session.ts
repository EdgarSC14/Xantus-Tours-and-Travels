import { cookies } from "next/headers";
import { db } from "@/lib/db";
import type { UserRole } from "@xantus/shared";

export async function getSessionRole(): Promise<UserRole | null> {
  return (await getSessionUser())?.role ?? null;
}

export async function getSessionUser(): Promise<{ id: string; role: UserRole } | null> {
  const userId = (await cookies()).get("xantus_user_id")?.value;
  if (!userId) return null;

  const result = await db().execute({
    sql: "SELECT id, role FROM users WHERE id = ? AND status = 'ACTIVE' LIMIT 1",
    args: [userId]
  });

  const user = result.rows[0];
  const role = user?.role;
  if (typeof user?.id === "string" && (role === "TOURIST" || role === "PROVIDER" || role === "ADMIN")) {
    return { id: user.id, role };
  }
  return null;
}

export function roleLabel(role: UserRole | null) {
  if (role === "PROVIDER") return "Proveedor";
  if (role === "ADMIN") return "Admin";
  if (role === "TOURIST") return "Turista";
  return "Entrar";
}
