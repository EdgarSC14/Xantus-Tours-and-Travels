import { CalendarPlus, CircleDollarSign, ClipboardCheck, Plus } from "lucide-react";
import { Header } from "@/components/Header";
import { getProviderStats } from "@/lib/dashboard";

export default async function ProviderPage() {
  const stats = await getProviderStats();

  return (
    <main>
      <Header />
      <section className="mx-auto max-w-7xl px-4 py-10 sm:px-6 lg:px-8">
        <div className="flex flex-col justify-between gap-4 sm:flex-row sm:items-center">
          <div>
            <p className="font-mono text-xs uppercase text-chinampa">Panel proveedor</p>
            <h1 className="mt-2 font-display text-4xl font-semibold">Operación del día</h1>
          </div>
          <button className="inline-flex items-center justify-center gap-2 rounded bg-obsidian px-5 py-3 font-semibold text-white">
            <Plus aria-hidden="true" size={18} />
            Crear actividad
          </button>
        </div>
        <div className="mt-8 grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
          {stats.map(([label, value]) => (
            <article key={label} className="rounded-lg border border-obsidian/10 bg-white p-5">
              <p className="text-sm text-obsidian/60">{label}</p>
              <p className="mt-2 font-display text-4xl font-semibold">{value}</p>
            </article>
          ))}
        </div>
        <div className="mt-8 grid gap-6 lg:grid-cols-3">
          <Task icon={<CalendarPlus />} title="Calendario" text="Agrega fechas, bloquea horarios y ajusta capacidad por salida." />
          <Task icon={<ClipboardCheck />} title="Reservaciones" text="Consulta asistentes, confirma asistencia y marca experiencias completadas." />
          <Task icon={<CircleDollarSign />} title="Pagos" text="Revisa pagos sandbox y transacciones blockchain verificadas." />
        </div>
      </section>
    </main>
  );
}

function Task({ icon, title, text }: { icon: React.ReactNode; title: string; text: string }) {
  return (
    <article className="rounded-lg border border-obsidian/10 bg-white p-6">
      <div className="grid size-12 place-items-center rounded bg-cantera text-chinampa">{icon}</div>
      <h2 className="mt-5 font-display text-2xl font-semibold">{title}</h2>
      <p className="mt-2 leading-7 text-obsidian/70">{text}</p>
    </article>
  );
}
