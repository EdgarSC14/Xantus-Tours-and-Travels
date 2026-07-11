# Pitch — Xantus Tours and Travels (5 minutos)

> Guion para presentar el proyecto. Los tiempos son orientativos (~5 min en total).
> Texto en **negrita** = lo que dices; texto normal = notas / qué mostrar.

---

## 0:00 – 0:30 · Gancho

**"¿Alguna vez reservaste un tour al aire libre y te llovió todo el día? En Ciudad de México, donde el clima cambia cada tarde, eso arruina la experiencia del turista y le genera cancelaciones y reembolsos al proveedor."**

**"Xantus Tours and Travels es una plataforma de reservaciones turísticas para CDMX que pone el clima en el centro de la decisión: te recomienda qué hacer según el pronóstico real, y te deja pagar con tarjeta o con cripto."**

---

## 0:30 – 1:15 · El problema

**"Hoy el turista arma su itinerario a ciegas: apps de reservas que no saben si va a llover, reseñas viejas y precios sin contexto. El resultado son planes fallidos, malas experiencias y dinero perdido."**

**"Y del otro lado, los proveedores locales —museos, tours, experiencias— pierden ventas y cargan con cancelaciones de último minuto por causas que no controlan, como el clima."**

Nota: aquí puedes poner un dato o anécdota local (temporada de lluvias en CDMX de mayo a octubre).

---

## 1:15 – 2:30 · La solución (demo)

**"Xantus resuelve esto con tres ideas:"**

**1. Recomendaciones que entienden el clima.**
Muestra la home: el clima actual de CDMX y las actividades ordenadas.
**"Traemos el pronóstico real de CDMX y cada actividad tiene reglas: si tolera lluvia, viento, temperatura, rayos UV. Un motor de puntuación calcula un score de 0 a 100 y ordena el catálogo de 'Altamente recomendada' a 'Advertencia climática'. Si va a llover, sube lo indoor; si hace sol, sube lo outdoor."**

**2. Catálogo real y roles separados.**
**"Turistas reservan, proveedores publican y administran, y hay un rol admin. Cada uno con sus pantallas y permisos desde el diseño."**

**3. Pagos duales.**
**"El checkout contempla pago con tarjeta (sandbox) y pago en cripto sobre un contrato inteligente en testnet, con evidencia on-chain de cada reserva."**

---

## 2:30 – 3:30 · Cómo está construido (lo técnico)

**"Todo está en un monorepo con una arquitectura moderna y lista para escalar:"**

- **"Frontend y API: Next.js 15, React 19, TypeScript y Tailwind."**
- **"Base de datos: Turso / libSQL, con esquema versionado — usuarios, actividades, reservas, pagos, reseñas y caché de clima."**
- **"Clima: integración con Open-Meteo, cacheada en base de datos para ser rápida y barata."**
- **"Blockchain: un contrato `BookingPayments` en Solidity, con OpenZeppelin, protegido contra reentrancy, pausable y con reembolsos controlados por el owner."**

**"Y no es una maqueta: el contrato ya está desplegado y verificado en la testnet de Arbitrum Sepolia, con la base de datos poblada con 16 actividades reales de CDMX."**

Nota: si hay pantalla, muestra el contrato en el explorador (sepolia.arbiscan.io) y la app corriendo en localhost.

---

## 3:30 – 4:15 · Por qué importa / diferenciador

**"¿Qué nos hace distintos? Tres cosas:"**

- **"Clima primero: no es un filtro más, es el criterio que ordena todo el catálogo."**
- **"Pagos flexibles: tarjeta para el usuario tradicional y cripto para el usuario Web3, con transparencia on-chain."**
- **"Enfoque local: pensado para CDMX, con proveedores reales y experiencias curadas."**

**"Para el turista: mejores planes y menos sorpresas. Para el proveedor: más ventas y menos cancelaciones. Para la plataforma: una comisión por cada reserva confirmada."**

---

## 4:15 – 5:00 · Estado, siguiente paso y cierre

**"Estado actual: MVP funcional. Tenemos catálogo con puntuación climática, autenticación por roles, endpoints de actividades, recomendaciones y reservas, esquema de base de datos y el contrato de pagos desplegado en testnet."**

**"Los siguientes pasos son conectar el checkout de pagos punta a punta, sumar proveedores reales y lanzar un piloto en CDMX."**

**"Xantus Tours and Travels: descubre la ciudad según el clima, reserva sin sorpresas y paga como quieras. Gracias."**

---

### Chuleta rápida (si te preguntan)

- **Nombre:** Xantus Tours and Travels
- **Qué es:** reservas turísticas en CDMX con recomendaciones por clima + pagos tarjeta/cripto
- **Stack:** Next.js · React · TypeScript · Tailwind · Turso/libSQL · Solidity/Hardhat
- **On-chain:** contrato `BookingPayments` en Arbitrum Sepolia — `0x1e2D804Dc4BfD2220B930e044f97C70F7B8dAF80`
- **Datos:** 16 actividades y 8 categorías cargadas
- **Modelo de negocio:** comisión por reserva confirmada
