"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { CalendarDays, ClipboardCheck, LayoutDashboard, RotateCcw, Users, Wrench } from "lucide-react";

const links = [
  { href: "/admin", label: "Resumen", icon: LayoutDashboard, exact: true },
  { href: "/admin/citas", label: "Citas", icon: CalendarDays },
  { href: "/admin/proveedores", label: "Proveedores", icon: Users },
  { href: "/admin/revisiones", label: "Participantes", icon: ClipboardCheck },
  { href: "/admin/operaciones", label: "Operaciones", icon: Wrench },
  { href: "/admin/reembolsos", label: "Reembolsos", icon: RotateCcw }
] as const;

export function AdminNav() {
  const pathname = usePathname();

  return (
    <nav aria-label="Panel admin" className="mt-6 flex flex-wrap gap-2">
      {links.map(({ href, label, icon: Icon, ...rest }) => {
        const exact = "exact" in rest && rest.exact;
        const active = exact ? pathname === href : pathname.startsWith(href);
        return (
          <Link
            key={href}
            href={href}
            className={`inline-flex items-center gap-2 rounded px-4 py-2 text-sm font-semibold transition ${
              active ? "bg-obsidian text-white" : "border border-obsidian/15 bg-white text-obsidian hover:bg-cantera/40"
            }`}
          >
            <Icon size={16} />
            {label}
          </Link>
        );
      })}
    </nav>
  );
}
