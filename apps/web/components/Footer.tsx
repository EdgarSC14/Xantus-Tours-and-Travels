import Link from "next/link";
import { CloudSun, Facebook, Instagram, Mail, MapPin } from "lucide-react";

const FACEBOOK_URL = "https://www.facebook.com/share/1JKGDNccLs/";
const INSTAGRAM_URL = "https://www.instagram.com/xantustravels?igsh=MWlpZjNwajVpZ2Fuaw==";

const quickLinks = [
  ["Actividades", "/actividades"],
  ["Asistente IA", "/asistente"],
  ["Mi cuenta", "/cuenta"],
  ["Iniciar sesión", "/login"]
] as const;

export function Footer() {
  const year = new Date().getFullYear();

  return (
    <footer className="border-t border-obsidian/10 bg-white">
      <div className="mx-auto max-w-7xl px-4 py-12 sm:px-6 lg:px-8">
        <div className="grid gap-10 md:grid-cols-3">
          <div>
            <Link href="/" className="inline-flex items-center gap-3 font-display text-xl font-semibold">
              <span className="grid size-10 place-items-center rounded bg-gradient-to-br from-chinampa to-jacaranda text-white shadow-soft">
                <CloudSun aria-hidden="true" size={20} />
              </span>
              Xantus Tours
            </Link>
            <p className="mt-4 max-w-sm leading-7 text-obsidian/70">
              Plataforma de reservaciones turísticas en Ciudad de México con recomendaciones por clima, pagos con tarjeta
              y wallet, y gestión para turistas, proveedores y administradores.
            </p>
            <p className="mt-3 inline-flex items-center gap-2 text-sm text-obsidian/55">
              <MapPin size={15} className="text-chinampa" aria-hidden="true" />
              Ciudad de México, México
            </p>
          </div>

          <div>
            <h2 className="font-display text-lg font-semibold">Enlaces</h2>
            <ul className="mt-4 space-y-2 text-sm">
              {quickLinks.map(([label, href]) => (
                <li key={href}>
                  <Link href={href} className="text-obsidian/70 transition hover:text-chinampa">
                    {label}
                  </Link>
                </li>
              ))}
            </ul>
          </div>

          <div>
            <h2 className="font-display text-lg font-semibold">Síguenos</h2>
            <p className="mt-2 text-sm text-obsidian/70">Redes oficiales de Xantus Tours and Travels.</p>
            <div className="mt-4 flex flex-wrap gap-3">
              <a
                href={FACEBOOK_URL}
                target="_blank"
                rel="noopener noreferrer"
                aria-label="Facebook de Xantus Tours"
                className="inline-flex items-center gap-3 rounded-lg border border-obsidian/10 bg-cantera/40 px-4 py-3 text-sm font-semibold text-obsidian transition hover:border-chinampa/40 hover:text-chinampa"
              >
                <span className="grid size-9 place-items-center rounded bg-white text-[#1877F2] shadow-sm">
                  <Facebook size={20} aria-hidden="true" />
                </span>
                Facebook
              </a>
              <a
                href={INSTAGRAM_URL}
                target="_blank"
                rel="noopener noreferrer"
                aria-label="Instagram de Xantus Tours"
                className="inline-flex items-center gap-3 rounded-lg border border-obsidian/10 bg-cantera/40 px-4 py-3 text-sm font-semibold text-obsidian transition hover:border-chinampa/40 hover:text-chinampa"
              >
                <span className="grid size-9 place-items-center rounded bg-white text-[#E4405F] shadow-sm">
                  <Instagram size={20} aria-hidden="true" />
                </span>
                Instagram
              </a>
            </div>
            <p className="mt-4 inline-flex items-center gap-2 text-sm text-obsidian/55">
              <Mail size={15} className="text-chinampa" aria-hidden="true" />
              contacto@xantustours.mx
            </p>
          </div>
        </div>

        <div className="mt-10 flex flex-col items-center justify-between gap-3 border-t border-obsidian/10 pt-6 text-center text-sm text-obsidian/55 sm:flex-row sm:text-left">
          <p>© {year} Xantus Tours and Travels. Todos los derechos reservados.</p>
          <p className="font-mono text-xs uppercase tracking-wide">Software de reservaciones · v0.1 MVP</p>
        </div>
      </div>
    </footer>
  );
}
