# Xantus Tours and Travels

Plataforma de reservaciones turísticas para el centro de México con **recomendaciones basadas en clima**, **asistente con IA**, **pagos con tarjeta (Stripe sandbox)** y **pagos y propinas en cripto (testnet)** con evidencia on-chain.

- **Contrato de pagos** `BookingPayments` (Arbitrum Sepolia): [`0x1e2D804Dc4BfD2220B930e044f97C70F7B8dAF80`](https://sepolia.arbiscan.io/address/0x1e2D804Dc4BfD2220B930e044f97C70F7B8dAF80#code) · verificado.
- **Contrato de propinas** `TipJar` (Arbitrum Sepolia): [`0x5b43389Df86a1F3D1C7335a1d1719A24e3F831A4`](https://sepolia.arbiscan.io/address/0x5b43389Df86a1F3D1C7335a1d1719A24e3F831A4#code) · verificado.

---

## Stack

- **Monorepo** con `pnpm` workspaces + Turbo.
- **Web**: Next.js 15 (App Router), React 19, TypeScript, Tailwind CSS.
- **Animación/UX**: Framer Motion, GSAP.
- **Datos**: Turso / libSQL (SQLite en la nube) con esquema versionado.
- **Pagos tarjeta**: Stripe (modo prueba).
- **Blockchain**: Solidity 0.8.28, Hardhat 2, OpenZeppelin, ethers v6.
- **IA**: DeepSeek (chat con function-calling para recomendar actividades).
- **Clima**: Open-Meteo, cacheado en base de datos.

---

## Estructura del monorepo

```text
apps/web              Aplicación Next.js (frontend + API routes)
packages/shared       Tipos, motor de puntuación climática (scoreActivity)
packages/database     Migraciones SQL versionadas + runner (scripts/apply.mjs)
packages/contracts    Contratos BookingPayments y TipJar (Hardhat)
```

---

## Arquitectura

```mermaid
flowchart TD
    subgraph Cliente["Navegador"]
        UI["Next.js App Router<br/>React 19 + Tailwind"]
        Wallet["MetaMask<br/>(ethers v6)"]
    end

    subgraph Server["Next.js server (API routes)"]
        API["Rutas /api/*"]
        Score["Motor climático<br/>@xantus/shared"]
    end

    subgraph Externos["Servicios externos"]
        Turso["Turso / libSQL"]
        Stripe["Stripe (sandbox)"]
        Meteo["Open-Meteo"]
        Coin["CoinGecko"]
        DeepSeek["DeepSeek IA"]
    end

    subgraph Chain["Arbitrum Sepolia (testnet)"]
        Booking["BookingPayments"]
        Tip["TipJar"]
    end

    UI -->|fetch| API
    UI -->|recomendaciones| Score
    API --> Turso
    API --> Stripe
    API --> Meteo
    API --> Coin
    API --> DeepSeek

    Wallet -->|payBooking| Booking
    Wallet -->|tipProvider| Tip
    API -->|verifica tx / evento| Booking
    API -->|verifica evento TipSent| Tip
    API -->|refundBooking| Booking
```

**Flujo de pago cripto**: la wallet firma la transacción al contrato → el frontend envía el `txHash` a la API → la API verifica el recibo on-chain (estado, destino, evento) antes de registrar la orden/propina en Turso. La base de datos nunca "cree" en el cliente: la fuente de verdad del pago es la cadena.

---

## Funcionalidades de la web

### Público / Turista
- **Inicio** (`/`): hero animado, clima en vivo de CDMX y experiencias destacadas por temporada.
- **Catálogo** (`/actividades`): listado de excursiones con filtros y **puntuación climática** (de "Altamente recomendada" a "Advertencia climática").
- **Detalle de excursión** (`/actividades/[slug]`): información completa, fechas/cupos y caja de compra.
- **Asistente IA** (`/asistente`): chat que recomienda actividades según fecha y clima usando DeepSeek con herramientas.
- **Autenticación** (`/login`): registro e inicio de sesión por roles (turista, proveedor, admin).
- **Mi cuenta** (`/cuenta`):
  - Reservaciones con pago tarjeta y con wallet.
  - Estados de orden (pagada, confirmada, en revisión de participantes, parcial, reembolsada, etc.).
  - Solicitudes de **cancelación** y **reagendado**.
  - Solicitud y visualización de **reembolsos on-chain**.
  - **Propinas on-chain al guía/proveedor** (micropagos) con enlace al explorador.

### Compra y pagos
- **Checkout dual** en la caja de compra (`PurchaseBox`):
  - **Tarjeta**: redirección a Stripe Checkout (sandbox).
  - **Wallet**: conexión de MetaMask, cambio automático de red y pago al contrato `BookingPayments` en Arbitrum Sepolia.
- **Precios**: subtotal + comisión de plataforma del 12% (`computeOrderTotals`).
- **Conversión MXN→ETH** en vivo vía CoinGecko (con cache y fallback).
- **Datos de participantes** para grupos (nombre, edad, condiciones médicas/físicas) sujetos a revisión.

### Micropagos — Propinas on-chain (`TipJar`)
- Botón **"Dar propina al guía"** en órdenes completadas (tarjeta o cripto).
- Montos sugeridos ($20 / $50 / $100 MXN) o monto libre, convertidos a ETH.
- El **100% va directo a la wallet del proveedor**; si no tiene, cae a la wallet de plataforma.
- Cada propina emite el evento `TipSent` (trazable) y se registra en `provider_tips` tras verificar la transacción on-chain.

### Proveedor (`/proveedor`)
- Panel de operación con estadísticas del día.
- **Alta y edición de actividades** con imagen, precios, capacidad y **fechas/cupos** (`DateSlotsPicker`).
- **Wallet para propinas**: formulario para guardar/validar su dirección receptora.
- Listado y edición de sus excursiones.

### Administrador (`/admin`)
- **Resumen**: cuentas, citas próximas (7 días), reservaciones recientes y estadísticas.
- **Citas** (`/admin/citas`): salidas programadas.
- **Proveedores** (`/admin/proveedores`): operadores, excursiones y estado de verificación.
- **Participantes** (`/admin/revisiones`): revisión y aprobación/rechazo de participantes por orden.
- **Operaciones** (`/admin/operaciones`): gestión de cancelaciones y reagendados.
- **Reembolsos** (`/admin/reembolsos`): ejecución de reembolsos on-chain.

---

## API routes (`apps/web/app/api`)

| Ruta | Método | Descripción |
|------|--------|-------------|
| `/api/auth/register` · `/login` · `/logout` | POST | Autenticación por sesión (cookie). |
| `/api/activities` | GET | Catálogo de actividades. |
| `/api/weather/recommendations` | GET | Actividades puntuadas por clima. |
| `/api/crypto/quote` | GET | Tipo de cambio ETH/MXN (CoinGecko + cache). |
| `/api/stripe/checkout` · `/confirm` | POST | Pago con tarjeta (sandbox). |
| `/api/excursion-orders` | POST | Crear orden. |
| `/api/excursion-orders/crypto` | POST | Registrar orden pagada en cripto (verifica tx). |
| `/api/excursion-orders/refund` · `/refund-request` | POST | Reembolso on-chain y su solicitud. |
| `/api/excursion-orders/cancel-request` · `/reschedule-request` | POST | Solicitudes del turista. |
| `/api/tips` | POST | Registrar propina on-chain (verifica evento `TipSent`). |
| `/api/provider/wallet` | POST | Guardar la wallet receptora del proveedor. |
| `/api/provider/excursions` · `/[id]` | POST | Alta/edición de excursiones. |
| `/api/admin/orders/*` | POST | Aprobar/rechazar cancelaciones y reagendados. |
| `/api/admin/participants/review` · `/finalize` | POST | Revisión de participantes. |
| `/api/asistente/chat` | POST | Asistente IA (DeepSeek). |
| `/api/db/health` | GET | Verificación de conexión a la base de datos. |

---

## Base de datos

Esquema versionado en `packages/database/schema/*.sql` (001 → 023). Cubre:

- **Usuarios y perfiles**: `users` (roles TOURIST/PROVIDER/ADMIN, `wallet_address`), `provider_profiles`.
- **Catálogo**: `categories`, `activities`, `excursions`, `destinations`, `states`, imágenes y reglas de clima.
- **Disponibilidad**: `excursion_date_slots`, `activity_schedules`.
- **Órdenes**: `excursion_orders` (tarjeta y cripto), `order_participants`, `order_change_requests`.
- **Pagos**: `payments`, `blockchain_payments`, campos cripto (`payment_tx_hash`, `refund_tx_hash`, `wallet_address`, `chain_id`).
- **Propinas**: `provider_tips`.
- **Otros**: `reviews`, `favorites`, `notifications`, `weather_cache`.

### Aplicar migraciones

El runner es idempotente (ignora columnas/tablas ya existentes):

```bash
# Requiere TURSO_DATABASE_URL y TURSO_AUTH_TOKEN en el entorno
node packages/database/scripts/apply.mjs packages/database/schema/023_provider_wallets_and_tips.sql
```

---

## Contratos inteligentes (`packages/contracts`)

### `BookingPayments.sol`
Pagos de reserva retenidos por el contrato. `Ownable`, `Pausable`, `ReentrancyGuard`.
- `payBooking(bytes32 bookingId)` payable — registra el pago y emite `BookingPaid`.
- `refundBooking(bytes32 bookingId)` (solo owner) — reembolsa y emite `BookingRefunded`.
- `pause()` / `unpause()`.

### `TipJar.sol`
Micropagos: propinas que van 100% al proveedor. `ReentrancyGuard`.
- `tipProvider(bytes32 ref, address payable provider)` payable — reenvía la propina y emite `TipSent`.

### Comandos de contratos

```bash
pnpm --filter @xantus/contracts build     # compilar
pnpm --filter @xantus/contracts test      # tests (6 passing)

# Deploy (Arbitrum Sepolia) — requiere BLOCKCHAIN_PRIVATE_KEY
pnpm --filter @xantus/contracts deploy:arbitrumSepolia
pnpm --filter @xantus/contracts deploy:tipjar:arbitrumSepolia

# Verificar en Arbiscan — requiere ETHERSCAN_API_KEY (API v2)
pnpm --filter @xantus/contracts verify:arbitrumSepolia <address> [constructorArgs...]
```

---

## Variables de entorno

Copia `.env.example` a `.env.local` (raíz) y `apps/web/.env.local`, y complétalas:

| Variable | Uso |
|----------|-----|
| `TURSO_DATABASE_URL`, `TURSO_AUTH_TOKEN` | Base de datos libSQL. |
| `DEEPSEEK_API_KEY`, `DEEPSEEK_API_URL`, `DEEPSEEK_MODEL` | Asistente IA. |
| `PAYMENT_SECRET_KEY`, `NEXT_PUBLIC_PAYMENT_PUBLIC_KEY`, `PAYMENT_WEBHOOK_SECRET` | Stripe (sandbox). |
| `NEXT_PUBLIC_CHAIN_ID`, `NEXT_PUBLIC_RPC_URL`, `NEXT_PUBLIC_BLOCK_EXPLORER_URL` | Red testnet. |
| `NEXT_PUBLIC_CONTRACT_ADDRESS` | Dirección de `BookingPayments`. |
| `NEXT_PUBLIC_TIPJAR_ADDRESS` | Dirección de `TipJar`. |
| `NEXT_PUBLIC_PLATFORM_TIP_WALLET` | Wallet de respaldo para propinas. |
| `BLOCKCHAIN_RPC_URL`, `BLOCKCHAIN_PRIVATE_KEY`, `CONTRACT_OWNER_ADDRESS` | Deploy de contratos. |
| `ETHERSCAN_API_KEY` | Verificación en Arbiscan (API v2 de Etherscan). |

> Los archivos `.env.local` están en `.gitignore`. No pongas secretos en `.env.example`.

---

## Comandos principales

```bash
pnpm install          # instalar dependencias del monorepo
pnpm dev              # levantar la web (http://localhost:3000)
pnpm build            # build de producción de la web
pnpm lint             # eslint
pnpm typecheck        # tsc --noEmit
pnpm test             # tests de contratos
```

---

## Demo: flujo de propinas on-chain (paso a paso)

Requisitos previos: MetaMask instalado, con la red **Arbitrum Sepolia** y algo de ETH de testnet ([faucet](https://www.alchemy.com/faucets/arbitrum-sepolia)).

### 0. Preparación
1. Asegúrate de que `apps/web/.env.local` tenga `NEXT_PUBLIC_TIPJAR_ADDRESS` y `NEXT_PUBLIC_PLATFORM_TIP_WALLET`.
2. Aplica la migración de propinas si aún no está:
   ```bash
   node packages/database/scripts/apply.mjs packages/database/schema/023_provider_wallets_and_tips.sql
   ```
3. Levanta la app: `pnpm dev` → http://localhost:3000

### 1. (Opcional) El proveedor configura su wallet
1. Inicia sesión como **proveedor** y entra a `/proveedor`.
2. En **"Wallet para propinas"**, pulsa **"Usar mi wallet"** (o pega una dirección) y **Guardar**.
   > Si te saltas este paso, las propinas caen a `NEXT_PUBLIC_PLATFORM_TIP_WALLET`, así que la demo funciona igual.

### 2. El turista deja una propina
1. Inicia sesión como **turista** con una reservación en estado **PAID / CONFIRMED / PARTIALLY_CONFIRMED** (pagada con tarjeta o cripto; ambas permiten propina).
2. Ve a `/cuenta` y en la tarjeta de la orden pulsa **"Dar propina al guía"**.
3. Elige un monto ($20 / $50 / $100 MXN o libre); verás la conversión a ETH en vivo.
4. **"Conectar wallet"** → aprueba la conexión y el cambio a Arbitrum Sepolia.
5. **"Enviar"** → confirma la transacción en MetaMask (llama a `tipProvider`).

### 3. Verificación
- La app espera el recibo, valida on-chain el evento `TipSent` (destinatario y monto) y registra la propina en `provider_tips`.
- Aparece la confirmación con **"Ver propina on-chain"** enlazando a Arbiscan.
- El total de propinas de esa orden se muestra en el botón ("llevas $X").

### Qué mostrar al jurado
- La transacción `TipSent` en [Arbiscan](https://sepolia.arbiscan.io/address/0x5b43389Df86a1F3D1C7335a1d1719A24e3F831A4#code) (contrato verificado).
- Que el **100% llega directo a la wallet del proveedor** (sin intermediario que retenga fondos).
- El costo mínimo por transacción en L2, que es lo que hace viable el caso de micropagos.

---

## Modelo de negocio

Comisión del 12% por reserva confirmada, complementada con **micropagos (propinas)** directos al proveedor. Pensado para un piloto en CDMX con proveedores reales.
