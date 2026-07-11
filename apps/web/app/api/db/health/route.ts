import { NextResponse } from "next/server";
import { db } from "@/lib/db";

export async function GET() {
  const result = await db().execute("SELECT count(*) AS tables FROM sqlite_master WHERE type = 'table'");
  return NextResponse.json({ ok: true, tables: Number(result.rows[0]?.tables ?? 0) });
}
