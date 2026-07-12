import { LockKeyhole, Mail } from "lucide-react";
import { RegisterForm } from "@/components/RegisterForm";
import { Header } from "@/components/Header";
import { ScrollReveal } from "@/components/ScrollReveal";

export default function LoginPage() {
  return (
    <main>
      <Header />
      <section className="mx-auto grid min-h-[calc(100vh-65px)] max-w-6xl place-items-center px-4 py-12 sm:px-6 lg:px-8">
        <ScrollReveal className="w-full max-w-md">
          <div className="w-full rounded-lg border border-obsidian/10 bg-white/95 p-6 shadow-soft backdrop-blur">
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
            <RegisterForm />
          </details>
          </div>
        </ScrollReveal>
      </section>
    </main>
  );
}
