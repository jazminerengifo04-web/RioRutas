import { vi } from "vitest";

// Valores sintéticos: solo sirven para las pruebas.
export const META = {
  version: "1.0",
  mae_test: 1.83,
  mae_base: 6.2,
  filas: 320,
  filas_prueba: 64,
  rutas: [
    { origen: "iquitos", destino: "requena", distancia_km: 160, sentidos: ["surcada"] },
    { origen: "iquitos", destino: "santa rosa", distancia_km: 480, sentidos: ["bajada"] },
    { origen: "requena", destino: "iquitos", distancia_km: 160, sentidos: ["bajada"] },
  ],
};

export const RESULTADO = { horas_estimadas: 11.5, mae_horas: 1.83, version_modelo: "1.0" };

export function json(cuerpo, status = 200) {
  return Promise.resolve(new Response(JSON.stringify(cuerpo), {
    status,
    headers: { "Content-Type": "application/json" },
  }));
}

/** Sustituye fetch: `modelo` y `predecir` son funciones que devuelven la respuesta. */
export function simularApi({ modelo = () => json(META), predecir = () => json(RESULTADO) } = {}) {
  const falso = vi.fn((url, opciones) =>
    String(url).endsWith("/api/modelo/") ? modelo(opciones) : predecir(opciones));
  vi.stubGlobal("fetch", falso);
  return falso;
}
