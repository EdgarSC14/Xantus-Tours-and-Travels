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
      <section className="mx-auto max-w-4xl px-4 py-8 sm:px-6 lg:px-8">
        <div className="flex items-center gap-2 text-chinampa">
          <Sparkles size={20} />
          <p className="font-mono text-xs uppercase tracking-[0.18em]">Asistente IA</p>
        </div>
        <h1 className="mt-2 font-display text-4xl font-semibold">Tu guía de viajes Xantus</h1>
        <p className="mt-2 max-w-2xl leading-7 text-obsidian/70">
          Pregunta por actividades según el día y el clima, resuelve dudas de reservas y pagos, y encuentra la excursión
          ideal para tu perfil. Solo respondo sobre Xantus Tours and Travels.
        </p>
        <div className="mt-6">
          <AsistenteChat isTourist={role === "TOURIST"} />
        </div>
      </section>
    </main>
  );
}
