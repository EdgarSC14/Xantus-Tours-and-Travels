import type { Config } from "tailwindcss";

const config: Config = {
  content: ["./app/**/*.{ts,tsx}", "./components/**/*.{ts,tsx}"],
  theme: {
    extend: {
      colors: {
        obsidian: "#111827",
        chinampa: "#0B6B57",
        jacaranda: "#6D5BD0",
        maiz: "#E9B44C",
        cantera: "#DCE7DF",
        tezontle: "#E85D4F",
        niebla: "#F4F7F2",
        papel: "#FFFDF7"
      },
      fontFamily: {
        display: ["var(--font-display)", "Georgia", "serif"],
        sans: ["var(--font-sans)", "Inter", "system-ui", "sans-serif"],
        mono: ["var(--font-mono)", "ui-monospace", "monospace"]
      },
      boxShadow: {
        soft: "0 22px 70px rgba(17, 24, 39, 0.12)"
      }
    }
  },
  plugins: []
};

export default config;
