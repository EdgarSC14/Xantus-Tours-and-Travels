import { Sparkles } from "lucide-react";
import { AsistenteChat } from "@/components/AsistenteChat";
import { Header } from "@/components/Header";
import { getSessionRole } from "@/lib/session";

export const metadata = {
  title: "Asistente IA · Xantus Tours and Travels"
};

export default async function AsistentePage() {
  const role = await getSessionRole();

  return (
    <main>
      <Header />
      <section className="mx-auto max-w-6xl px-4 py-10 sm:px-6 lg:px-8">
        <div className="assistant-shell">
          <div>
            <div className="flex items-center gap-2 text-chinampa">
              <Sparkles size={20} />
              <p className="font-mono text-xs uppercase tracking-[0.22em]">Asistente IA</p>
            </div>
            <h1 className="mt-3 font-display text-5xl font-semibold leading-none tracking-tight sm:text-6xl">Tu guía de viajes Xantus</h1>
            <p className="mt-4 max-w-xl text-lg leading-8 text-obsidian/70">
              Pregunta por actividades según día, clima, reservas y pagos. El asistente responde solo con información de Xantus.
            </p>
          </div>
          <AsistenteChat isTourist={role === "TOURIST"} />
        </div>
      </section>
    </main>
  );
}
