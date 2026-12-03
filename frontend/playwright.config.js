import { defineConfig, devices } from "@playwright/test";

const API = "http://localhost:8001";
const WEB = "http://localhost:5174";
const python = process.env.PYTHON ?? "python";
// Permite usar un Chromium ya instalado en vez del que descarga Playwright.
const launchOptions = { executablePath: process.env.CHROMIUM || undefined };

export default defineConfig({
  testDir: "./e2e",
  outputDir: "./test-results",
  reporter: "list",
  workers: 1, // todas las pruebas comparten el historial de la misma API
  use: { baseURL: WEB, locale: "es-PE", launchOptions },
  projects: [
    { name: "escritorio", use: { ...devices["Desktop Chrome"], viewport: { width: 1440, height: 900 } } },
    { name: "celular", use: { ...devices["Pixel 7"] } },
  ],
  webServer: [
    {
      command: `${python} ../riorutas-ml/tests/servidor_e2e.py 8001`,
      url: `${API}/api/modelo/`,
      env: { CORS_ALLOWED_ORIGINS: WEB, RIORUTAS_LIMITE: "1000/min" },
    },
    { command: "npm run dev -- --port 5174", url: WEB, env: { VITE_ML_URL: API } },
  ],
});
