import type { Config } from "tailwindcss";

const config: Config = {
  content: ["./app/**/*.{ts,tsx}", "./components/**/*.{ts,tsx}"],
  theme: {
    extend: {
      colors: {
        obsidian: "#17201C",
        chinampa: "#284F3B",
        jacaranda: "#6C4AB6",
        maiz: "#F2B84B",
        cantera: "#E7DED0",
        tezontle: "#C4492D"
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
