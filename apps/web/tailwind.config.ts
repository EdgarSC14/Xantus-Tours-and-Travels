import type { Config } from "tailwindcss";

const config: Config = {
  content: ["./app/**/*.{ts,tsx}", "./components/**/*.{ts,tsx}"],
  theme: {
    extend: {
      colors: {
        obsidian: "#0f172a",
        chinampa: "#0f766e",
        jacaranda: "#7c3aed",
        maiz: "#f59e0b",
        cantera: "#e2e8f0",
        tezontle: "#e11d48"
      },
      fontFamily: {
        display: ["var(--font-display)", "Georgia", "serif"],
        sans: ["var(--font-sans)", "Inter", "system-ui", "sans-serif"],
        mono: ["var(--font-mono)", "ui-monospace", "monospace"]
      },
      boxShadow: {
        soft: "0 22px 70px rgba(23, 32, 28, 0.12)"
      }
    }
  },
  plugins: []
};

export default config;
