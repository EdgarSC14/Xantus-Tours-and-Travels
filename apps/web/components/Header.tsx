import Link from "next/link";
import { CloudSun, LogOut, UserRound } from "lucide-react";
import { getSessionRole, roleLabel } from "@/lib/session";

const navItems: Array<readonly [string, string]> = [
  ["Actividades", "/actividades"],
  ["Asistente IA", "/asistente"],
  ["Cuenta", "/cuenta"]
];

export async function Header() {
  const role = await getSessionRole();
  const accountHref =
    role === "ADMIN" ? "/admin" : role === "PROVIDER" ? "/proveedor" : role === "TOURIST" ? "/cuenta" : "/login";

  return (
    <header className="sticky top-0 z-20 border-b border-obsidian/10 bg-white/78 backdrop-blur-xl">
      <div className="mx-auto flex max-w-7xl items-center justify-between px-4 py-3 sm:px-6 lg:px-8">
        <Link href="/" className="flex items-center gap-3 font-display text-xl font-semibold">
          <span className="grid size-10 place-items-center rounded bg-gradient-to-br from-chinampa to-jacaranda text-white shadow-soft">
            <CloudSun aria-hidden="true" size={21} />
          </span>
          <span>Xantus</span>
        </Link>
        <nav aria-label="Principal" className="hidden items-center gap-1 md:flex">
          {navItems.map(([label, href]) => (
            <Link key={href} href={href} className="rounded px-4 py-2 text-sm font-medium text-obsidian/76 hover:bg-white">
              {label}
            </Link>
          ))}
        </nav>
        <div className="flex items-center gap-2">
          <Link
            href={accountHref}
            className="inline-flex items-center gap-2 rounded bg-obsidian px-4 py-2 text-sm font-semibold text-white"
          >
            <UserRound aria-hidden="true" size={17} />
            {roleLabel(role)}
          </Link>
          {role ? (
            <form action="/api/auth/logout" method="post">
              <button className="grid size-10 place-items-center rounded border border-obsidian/15 bg-white text-obsidian" aria-label="Cerrar sesión">
                <LogOut aria-hidden="true" size={17} />
              </button>
            </form>
          ) : null}
        </div>
      </div>
    </header>
  );
}
