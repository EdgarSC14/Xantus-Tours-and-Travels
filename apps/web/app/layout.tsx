import type { Metadata } from "next";
import { Footer } from "@/components/Footer";
import "./globals.css";

export const metadata: Metadata = {
  title: "Xantus Tours and Travels",
  description: "Reservaciones turísticas en Ciudad de México con recomendaciones basadas en el clima.",
  icons: {
    icon: "/logo.png",
    apple: "/logo.png"
  },
  openGraph: {
    title: "Xantus Tours and Travels",
    description: "Reservaciones turísticas en Ciudad de México con recomendaciones basadas en el clima.",
    images: ["/logo.png"]
  }
};

export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return (
    <html lang="es">
      <body suppressHydrationWarning>
        {children}
        <Footer />
      </body>
    </html>
  );
}
