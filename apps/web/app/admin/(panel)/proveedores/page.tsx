import { Mail, MapPin, Phone } from "lucide-react";
import { ScrollReveal } from "@/components/ScrollReveal";
import { VerificationBadge } from "@/components/admin/OrderStatusBadge";
import { getAdminProviders } from "@/lib/admin";

export default async function AdminProvidersPage() {
  const providers = await getAdminProviders();

  return (
    <>
      <div>
        <p className="font-mono text-xs uppercase text-chinampa">Administración · Proveedores</p>
        <h1 className="mt-2 font-display text-4xl font-semibold">Operadores registrados</h1>
        <p className="mt-2 text-sm text-obsidian/60">{providers.length} proveedor(es) activos en la plataforma.</p>
      </div>

      {providers.length === 0 ? (
        <p className="mt-8 rounded-lg border border-dashed border-obsidian/20 p-6 text-center text-obsidian/55">
          No hay proveedores registrados.
        </p>
      ) : (
        <div className="mt-8 grid gap-4 lg:grid-cols-2">
          {providers.map((provider, index) => (
            <ScrollReveal key={provider.id} delay={70 + index * 50}>
              <article className="rounded-lg border border-obsidian/10 bg-white p-5 shadow-soft">
                <div className="flex flex-wrap items-start justify-between gap-3">
                  <div>
                    <h2 className="font-display text-2xl font-semibold">{provider.businessName ?? provider.name}</h2>
                    <p className="mt-1 text-sm text-obsidian/60">{provider.name}</p>
                  </div>
                  <VerificationBadge status={provider.verificationStatus} />
                </div>

                <dl className="mt-4 space-y-2 text-sm">
                  <div className="flex items-center gap-2 text-obsidian/70">
                    <Mail size={15} className="text-chinampa" />
                    {provider.email}
                  </div>
                  {provider.phone && (
                    <div className="flex items-center gap-2 text-obsidian/70">
                      <Phone size={15} className="text-chinampa" />
                      {provider.phone}
                    </div>
                  )}
                  <div className="flex items-center gap-2 text-obsidian/70">
                    <MapPin size={15} className="text-chinampa" />
                    {provider.activeExcursions} activas · {provider.excursionCount} total
                  </div>
                </dl>

                <p className="mt-4 text-xs text-obsidian/45">Registrado: {provider.createdAt.slice(0, 10)}</p>
              </article>
            </ScrollReveal>
          ))}
        </div>
      )}
    </>
  );
}
