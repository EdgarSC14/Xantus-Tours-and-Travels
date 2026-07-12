import { LockKeyhole, Mail } from "lucide-react";
import { RegisterForm } from "@/components/RegisterForm";
import { Header } from "@/components/Header";
import { ScrollReveal } from "@/components/ScrollReveal";

export default function LoginPage() {
  return (
    <main>
      <Header />
      <section className="relative mx-auto grid min-h-[calc(100vh-65px)] max-w-7xl place-items-center overflow-hidden px-4 py-14 sm:px-6 lg:px-8">
        <div className="absolute inset-x-4 top-10 -z-10 h-72 rounded-lg bg-[url('https://images.unsplash.com/photo-1512813195386-6cf811ad3542?auto=format&fit=crop&w=1600&q=80')] bg-cover bg-center opacity-20 saturate-125" />
        <ScrollReveal className="w-full max-w-lg">
          <div className="glass-panel w-full rounded-lg p-6 sm:p-8">
          <p className="font-mono text-xs uppercase tracking-[0.22em] text-chinampa">Inicio de sesión</p>
          <h1 className="mt-3 font-display text-5xl font-semibold leading-none tracking-tight">Entrar a Xantus</h1>
          <p className="mt-3 text-sm leading-6 text-obsidian/64">Accede a tus reservaciones, recomendaciones y pagos desde la misma cuenta.</p>

          <form action="/api/auth/login" method="post">
            <label className="mt-6 block text-sm font-semibold">
              Correo
              <span className="field-surface mt-2 flex items-center gap-2 rounded px-3 py-3">
                <Mail aria-hidden="true" size={18} className="text-obsidian/55" />
                <input className="w-full outline-none" name="email" type="email" autoComplete="email" required />
              </span>
            </label>

            <label className="mt-4 block text-sm font-semibold">
              Contraseña
              <span className="field-surface mt-2 flex items-center gap-2 rounded px-3 py-3">
                <LockKeyhole aria-hidden="true" size={18} className="text-obsidian/55" />
                <input className="w-full outline-none" name="password" type="password" autoComplete="current-password" required />
              </span>
            </label>

            <button className="mt-6 w-full rounded-full bg-obsidian px-5 py-3.5 font-semibold text-white transition hover:bg-chinampa">Entrar</button>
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
