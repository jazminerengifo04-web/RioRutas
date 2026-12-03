import { describe, expect, test, vi } from "vitest";
import { json, META, RESULTADO, simularApi } from "../pruebas/datos.js";
import { obtenerModelo, predecir } from "./prediccion.js";

const VIAJE = { origen: "iquitos", destino: "requena", distancia_km: 160 };

describe("predecir", () => {
  test("envía el viaje como JSON y devuelve la estimación", async () => {
    const fetchFalso = simularApi();
    await expect(predecir(VIAJE)).resolves.toEqual(RESULTADO);
    const [url, opciones] = fetchFalso.mock.calls[0];
    expect(url).toBe("http://localhost:8000/api/predecir/");
    expect(opciones.method).toBe("POST");
    expect(JSON.parse(opciones.body)).toEqual(VIAJE);
  });

  test("traduce un 400 por campo", async () => {
    simularApi({ predecir: () => json({ distancia_km: ["Debe ser mayor."] }, 400) });
    await expect(predecir(VIAJE)).rejects.toMatchObject({
      tipo: "validacion", campos: { distancia_km: "Debe ser mayor." },
    });
  });

  test("conserva el detalle de un 400 general", async () => {
    simularApi({ predecir: () => json({ detail: "La ruta no figura." }, 400) });
    await expect(predecir(VIAJE)).rejects.toMatchObject({
      tipo: "validacion", message: "La ruta no figura.", campos: {},
    });
  });

  test("convierte en mensaje un 400 que no es de un campo", async () => {
    simularApi({ predecir: () => json({ non_field_errors: ["Datos inválidos."] }, 400) });
    await expect(predecir(VIAJE)).rejects.toMatchObject({
      tipo: "validacion", message: "Datos inválidos.", campos: {},
    });
  });

  test.each([[429, "limite"], [502, "sin_estimacion"]])("explica un %s", async (estado, tipo) => {
    simularApi({ predecir: () => json({ detail: "x" }, estado) });
    await expect(predecir(VIAJE)).rejects.toMatchObject({ tipo });
  });

  test("distingue que no hay modelo", async () => {
    simularApi({ predecir: () => json({ detail: "x" }, 503) });
    await expect(predecir(VIAJE)).rejects.toMatchObject({ tipo: "sin_modelo" });
  });

  test("no muestra HTML de un error del servidor", async () => {
    simularApi({ predecir: () => Promise.resolve(new Response("<h1>Traceback</h1>", { status: 500 })) });
    const error = await predecir(VIAJE).catch((e) => e);
    expect(error.tipo).toBe("servidor");
    expect(error.message).not.toContain("Traceback");
  });

  test("avisa si no hay conexión", async () => {
    simularApi({ predecir: () => Promise.reject(new TypeError("Failed to fetch")) });
    await expect(predecir(VIAJE)).rejects.toMatchObject({ tipo: "red" });
  });

  test("avisa si la API tarda demasiado", async () => {
    vi.useFakeTimers();
    simularApi({
      predecir: ({ signal }) => new Promise((_, rechazar) => {
        signal.addEventListener("abort", () => rechazar(signal.reason));
      }),
    });
    const espera = expect(predecir(VIAJE)).rejects.toMatchObject({ tipo: "tiempo" });
    await vi.advanceTimersByTimeAsync(60_000);
    await espera;
    vi.useRealTimers();
  });

  test.each([{}, { horas_estimadas: "11" }, { horas_estimadas: 11, mae_horas: null }])(
    "rechaza una respuesta sin horas o sin margen: %j",
    async (cuerpo) => {
      simularApi({ predecir: () => json(cuerpo) });
      await expect(predecir(VIAJE)).rejects.toMatchObject({ tipo: "servidor" });
    },
  );
});

describe("obtenerModelo", () => {
  test("devuelve la metadata con rutas", async () => {
    simularApi();
    await expect(obtenerModelo()).resolves.toEqual(META);
  });

  test("rechaza una metadata sin rutas", async () => {
    simularApi({ modelo: () => json({ version: "1.0" }) });
    await expect(obtenerModelo()).rejects.toMatchObject({ tipo: "servidor" });
  });
});
