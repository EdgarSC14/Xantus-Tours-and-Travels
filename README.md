# Xantus Tours and Travels

Plataforma de reservaciones turísticas en Ciudad de México con recomendaciones basadas en clima, pagos sandbox y pagos cripto en testnet.

## Stack

- `pnpm` workspaces.
- Next.js, React, TypeScript y Tailwind CSS.
- Turso/libSQL con esquema versionado en `packages/database`.
- Hardhat 3 y Solidity para el contrato de pagos.

## Comandos

```bash
pnpm install
pnpm dev
pnpm build
pnpm test
pnpm lint
```

## Estructura

```text
apps/web              Aplicación Next.js
packages/shared       Tipos, datos semilla y motor climático
packages/database     Esquema SQL para Turso
packages/contracts    Contrato BookingPayments
```

## MVP incluido

- Catálogo visual de actividades.
- Puntuación de compatibilidad climática.
- Pantallas iniciales de turista y proveedor.
- Endpoints iniciales para actividades, recomendaciones y reservas.
- Esquema SQL base.
- Contrato inteligente para pagos de reservaciones.
