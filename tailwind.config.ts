import type { Config } from "tailwindcss";

const config: Config = {
  content: [
    "./src/pages/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/components/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/app/**/*.{js,ts,jsx,tsx,mdx}",
  ],
  theme: {
    extend: {
      colors: {
        background: "var(--background)",
        foreground: "var(--foreground)",
        primary: {
          DEFAULT: "#00353a", // Deep Green/Teal from PDF Page 13 (#00353a)
          light: "#004d54",
          dark: "#002023",
          soft: "#f2f7f7",
        },
        gold: {
          DEFAULT: "#a28c6d", // Metallic Bronze/Gold from PDF Page 13 (#a28c6d)
          light: "#c4b39b",
          dark: "#7e694e",
          sand: "#faf8f5",
        },
        accent: {
          DEFAULT: "#a28c6d",
          foreground: "#00353a",
        },
      },
      fontFamily: {
        sans: ["var(--font-inter)", "sans-serif"],
        arabic: ["var(--font-ibm-arabic)", "sans-serif"],
      },
      backgroundImage: {
        "gold-gradient": "linear-gradient(135deg, #7e694e 0%, #a28c6d 50%, #c4b39b 100%)",
        "green-gradient": "linear-gradient(135deg, #002023 0%, #00353a 50%, #004d54 100%)",
      },
      boxShadow: {
        "gold-glow": "0 4px 20px -2px rgba(162, 140, 109, 0.15)",
        "gold-glow-hover": "0 10px 25px -2px rgba(162, 140, 109, 0.25)",
      },
    },
  },
  plugins: [],
};
export default config;
