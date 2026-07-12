import { NextRequest, NextResponse } from "next/server";
import { db } from "@/lib/db";
import { hashPassword } from "@/lib/password";

export async function POST(request: NextRequest) {
  const form = await request.formData();
  const name = String(form.get("name") ?? "").trim();
  const lastName = String(form.get("last_name") ?? "").trim();
  const email = String(form.get("email") ?? "").trim().toLowerCase();
  const password = String(form.get("password") ?? "");
  const role = form.get("role");
  const ageValue = Number(form.get("age"));
  const age = Number.isInteger(ageValue) && ageValue >= 1 && ageValue <= 120 ? ageValue : null;
  const medicalConditions = String(form.get("medical_conditions") ?? "").trim();
  const physicalCondition = String(form.get("physical_condition") ?? "").trim();

  if (!name || !lastName || !email || password.length < 8 || (role !== "TOURIST" && role !== "PROVIDER")) {
    const response = NextResponse.redirect(new URL("/login", request.url), 303);
    response.cookies.delete("xantus_role");
    response.cookies.delete("xantus_user_id");
    return response;
  }

  const userId = crypto.randomUUID();
  const client = db();

  try {
    if (role === "PROVIDER") {
      await client.batch(
        [
          {
            sql: "INSERT INTO users (id, name, last_name, email, password_hash, role, status) VALUES (?, ?, ?, ?, ?, ?, 'ACTIVE')",
            args: [userId, name, lastName, email, hashPassword(password), role]
          },
          {
            sql: "INSERT INTO provider_profiles (id, user_id, business_name, contact_email) VALUES (?, ?, ?, ?)",
            args: [crypto.randomUUID(), userId, `${name} ${lastName}`, email]
          }
        ],
        "write"
      );
    } else {
      try {
        await client.execute({
          sql: `
            INSERT INTO users (
              id, name, last_name, email, password_hash, role, status, age, medical_conditions, physical_condition
            ) VALUES (?, ?, ?, ?, ?, ?, 'ACTIVE', ?, ?, ?)
          `,
          args: [userId, name, lastName, email, hashPassword(password), role, age, medicalConditions || null, physicalCondition || null]
        });
      } catch {
        await client.execute({
          sql: "INSERT INTO users (id, name, last_name, email, password_hash, role, status) VALUES (?, ?, ?, ?, ?, ?, 'ACTIVE')",
          args: [userId, name, lastName, email, hashPassword(password), role]
        });
      }
    }
  } catch {
    const response = NextResponse.redirect(new URL("/login", request.url), 303);
    response.cookies.delete("xantus_role");
    response.cookies.delete("xantus_user_id");
    return response;
  }

  const response = NextResponse.redirect(new URL("/cuenta", request.url), 303);
  response.cookies.set("xantus_user_id", userId, {
    httpOnly: true,
    sameSite: "lax",
    secure: process.env.NODE_ENV === "production",
    maxAge: 60 * 60 * 24 * 7,
    path: "/"
  });
  response.cookies.set("xantus_role", role, {
    httpOnly: true,
    sameSite: "lax",
    secure: process.env.NODE_ENV === "production",
    maxAge: 60 * 60 * 24 * 7,
    path: "/"
  });

  return response;
}
