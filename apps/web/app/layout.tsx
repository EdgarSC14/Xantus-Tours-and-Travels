import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "Xantus Tours and Travels",
  description: "Reservaciones turísticas en Ciudad de México con recomendaciones basadas en el clima."
};

export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return (
    <html lang="es">
      <body suppressHydrationWarning>{children}</body>
    </html>
  );
}
