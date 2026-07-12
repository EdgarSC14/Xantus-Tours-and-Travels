"use client";

import { useState } from "react";
import { UserRound } from "lucide-react";

export function RegisterForm() {
  const [role, setRole] = useState<"TOURIST" | "PROVIDER">("TOURIST");

  return (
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
        <select
          className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2"
          name="role"
          value={role}
          onChange={(event) => setRole(event.target.value as "TOURIST" | "PROVIDER")}
          required
        >
          <option value="TOURIST">Turista</option>
          <option value="PROVIDER">Proveedor</option>
        </select>
      </label>

      {role === "TOURIST" && (
        <div className="mt-4 rounded border border-obsidian/10 bg-cantera/40 p-3">
          <p className="text-xs font-semibold uppercase text-obsidian/60">Perfil turista (recomendación personalizada)</p>
          <label className="mt-3 block text-sm font-semibold">
            Edad
            <input className="mt-2 w-full rounded border border-obsidian/15 px-3 py-2 outline-none" name="age" type="number" min={1} max={120} />
          </label>
          <label className="mt-3 block text-sm font-semibold">
            Enfermedad o condición médica
            <textarea
              className="mt-2 min-h-20 w-full rounded border border-obsidian/15 px-3 py-2 outline-none"
              name="medical_conditions"
              placeholder="Ejemplo: asma, hipertensión, diabetes"
            />
          </label>
          <label className="mt-3 block text-sm font-semibold">
            Condición física actual
            <textarea
              className="mt-2 min-h-20 w-full rounded border border-obsidian/15 px-3 py-2 outline-none"
              name="physical_condition"
              placeholder="Ejemplo: movilidad reducida, sedentario, activo"
            />
          </label>
          <p className="mt-2 text-xs text-obsidian/65">Solo aplica para cuenta Turista.</p>
        </div>
      )}

      <button className="mt-6 w-full rounded bg-chinampa px-5 py-3 font-semibold text-white">Crear cuenta</button>
    </form>
  );
}
