import { cache } from "react";
import { cookies } from "next/headers";
import { db } from "@/lib/db";
import type { UserRole } from "@xantus/shared";

export type SessionUser = {
  id: string;
  role: UserRole;
  age: number | null;
  medicalConditions: string | null;
  physicalCondition: string | null;
};

export async function getSessionRole(): Promise<UserRole | null> {
  return (await getSessionUser())?.role ?? null;
}

export const getSessionUser = cache(async (): Promise<SessionUser | null> => {
  const userId = (await cookies()).get("xantus_user_id")?.value;
  if (!userId) return null;

  const client = db();
  let result;
  try {
    result = await client.execute({
      sql: `
        SELECT id, role, age, medical_conditions, physical_condition
        FROM users
        WHERE id = ? AND status = 'ACTIVE'
        LIMIT 1
      `,
      args: [userId]
    });
  } catch {
    result = await client.execute({
      sql: "SELECT id, role FROM users WHERE id = ? AND status = 'ACTIVE' LIMIT 1",
      args: [userId]
    });
  }

  const user = result.rows[0];
  const role = user?.role;
  if (typeof user?.id === "string" && (role === "TOURIST" || role === "PROVIDER" || role === "ADMIN")) {
    return {
      id: user.id,
      role,
      age: typeof user.age === "number" ? user.age : user.age == null ? null : Number(user.age),
      medicalConditions: typeof user.medical_conditions === "string" ? user.medical_conditions : null,
      physicalCondition: typeof user.physical_condition === "string" ? user.physical_condition : null
    };
  }
  return null;
});

export function roleLabel(role: UserRole | null) {
  if (role === "PROVIDER") return "Proveedor";
  if (role === "ADMIN") return "Admin";
  if (role === "TOURIST") return "Turista";
  return "Entrar";
}
