import { LockKeyhole, Mail, UserRound } from "lucide-react";
import { Header } from "@/components/Header";

export default function LoginPage() {
  return (
    <main>
      <Header />
      <section className="mx-auto grid min-h-[calc(100vh-65px)] max-w-6xl place-items-center px-4 py-12 sm:px-6 lg:px-8">
        <div className="w-full max-w-md rounded-lg border border-obsidian/10 bg-white p-6 shadow-soft">
          <p className="font-mono text-xs uppercase text-chinampa">Inicio de sesión</p>
          <h1 className="mt-2 font-display text-4xl font-semibold">Entrar a Xantus</h1>

          <form action="/api/auth/login" method="post">
            <label className="mt-6 block text-sm font-semibold">
              Correo
              <span className="mt-2 flex items-center gap-2 rounded border border-obsidian/15 px-3 py-2">
                <Mail aria-hidden="true" size={18} className="text-obsidian/55" />
                <input className="w-full outline-none" name="email" type="email" autoComplete="email" required />
              </span>
            </label>

            <label className="mt-4 block text-sm font-semibold">
              Contraseña
              <span className="mt-2 flex items-center gap-2 rounded border border-obsidian/15 px-3 py-2">
                <LockKeyhole aria-hidden="true" size={18} className="text-obsidian/55" />
                <input className="w-full outline-none" name="password" type="password" autoComplete="current-password" required />
              </span>
            </label>

            <button className="mt-6 w-full rounded bg-obsidian px-5 py-3 font-semibold text-white">Entrar</button>
          </form>

          <details className="mt-6 border-t border-obsidian/10 pt-5">
            <summary className="cursor-pointer text-sm font-semibold text-chinampa">Crear cuenta</summary>
            <form action="/api/auth/register" method="post" className="mt-4">
              <label className="block text-sm font-semibold">
                Nombre
                <span className="mt-2 flex items-center gap-2 rounded border border-obsidian/15 px-3 py-2">
                  <UserRound aria-hidden="true" size={18} className="text-obsidian/55" />
                  <input className="w-full outline-none" name="name" autoComplete="given-name" required />
                </span>
              </label>

              <label className="mt-4 block text-sm font-semibold">
                Apellido
                <input className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2 outline-none" name="last_name" autoComplete="family-name" required />
              </label>

              <label className="mt-4 block text-sm font-semibold">
                Correo
                <input className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2 outline-none" name="email" type="email" autoComplete="email" required />
              </label>

              <label className="mt-4 block text-sm font-semibold">
                Contraseña
                <input className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2 outline-none" name="password" type="password" autoComplete="new-password" minLength={8} required />
              </label>

              <label className="mt-4 block text-sm font-semibold">
                Tipo de cuenta
                <select className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2" name="role" defaultValue="TOURIST" required>
                  <option value="TOURIST">Turista</option>
                  <option value="PROVIDER">Proveedor</option>
                </select>
              </label>

              <button className="mt-6 w-full rounded bg-chinampa px-5 py-3 font-semibold text-white">Crear cuenta</button>
            </form>
          </details>
        </div>
      </section>
    </main>
  );
}
