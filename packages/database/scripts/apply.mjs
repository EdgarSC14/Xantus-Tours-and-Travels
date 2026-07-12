import { readFileSync } from "node:fs";
import { resolve } from "node:path";
import { createRequire } from "node:module";

// @libsql/client vive en apps/web; lo resolvemos desde ahí para no duplicar la dependencia.
const require = createRequire(resolve(process.cwd(), "apps/web/package.json"));
const { createClient } = require("@libsql/client");

const url = process.env.TURSO_DATABASE_URL;
const authToken = process.env.TURSO_AUTH_TOKEN;
if (!url || !authToken) {
  console.error("Faltan TURSO_DATABASE_URL y TURSO_AUTH_TOKEN.");
  process.exit(1);
}

const file = process.argv[2];
if (!file) {
  console.error("Uso: node scripts/apply.mjs <ruta-al-archivo.sql>");
  process.exit(1);
}

const raw = readFileSync(resolve(process.cwd(), file), "utf8");
// Quita las líneas de comentario para que no se peguen a la siguiente sentencia al separar por ";".
const sql = raw
  .split("\n")
  .filter((line) => !line.trim().startsWith("--"))
  .join("\n");
const statements = sql
  .split(";")
  .map((s) => s.trim())
  .filter((s) => s.length > 0);

const client = createClient({ url, authToken });

let applied = 0;
for (const statement of statements) {
  try {
    await client.execute(statement);
    applied += 1;
  } catch (error) {
    const message = String(error?.message ?? error);
    // Ignora columnas/objetos que ya existen para que la migración sea idempotente.
    if (/duplicate column name|already exists/i.test(message)) {
      console.log(`↷ omitido (ya existe): ${statement.slice(0, 60)}…`);
      continue;
    }
    console.error(`✗ Falló:\n${statement}\n${message}`);
    process.exit(1);
  }
}

console.log(`✅ Migración aplicada (${applied} sentencias) desde ${file}`);
