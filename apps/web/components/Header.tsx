import Link from "next/link";
import Image from "next/image";
import { LogOut, UserRound } from "lucide-react";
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
  const visibleNavItems = role === "PROVIDER" ? navItems.filter(([, href]) => href !== "/asistente") : navItems;

  return (
    <header className="sticky top-0 z-20 border-b border-obsidian/10 bg-papel/78 backdrop-blur-xl">
      <div className="mx-auto flex max-w-7xl items-center justify-between px-4 py-3 sm:px-6 lg:px-8">
        <Link href="/" aria-label="Xantus Tours and Travels — Inicio" className="flex items-center">
          <Image
            src="/logo.png"
            alt="Xantus Tours and Travels"
            width={740}
            height={363}
            priority
            className="h-9 w-auto sm:h-11"
          />
        </Link>
        <nav aria-label="Principal" className="hidden items-center gap-1 rounded-full border border-obsidian/10 bg-white/48 p-1 md:flex">
          {visibleNavItems.map(([label, href]) => (
            <Link key={href} href={href} className="rounded-full px-4 py-2 text-sm font-semibold text-obsidian/72 transition hover:bg-papel hover:text-obsidian">
              {label}
            </Link>
          ))}
        </nav>
        <div className="flex items-center gap-2">
          <Link
            href={accountHref}
            className="inline-flex items-center gap-2 rounded-full bg-obsidian px-4 py-2 text-sm font-semibold text-white shadow-soft transition hover:-translate-y-0.5 hover:bg-chinampa"
          >
            <UserRound aria-hidden="true" size={17} />
            {roleLabel(role)}
          </Link>
          {role ? (
            <form action="/api/auth/logout" method="post">
              <button className="grid size-10 place-items-center rounded-full border border-obsidian/15 bg-papel text-obsidian transition hover:border-tezontle hover:text-tezontle" aria-label="Cerrar sesión">
                <LogOut aria-hidden="true" size={17} />
              </button>
            </form>
          ) : null}
        </div>
      </div>
    </header>
  );
}
