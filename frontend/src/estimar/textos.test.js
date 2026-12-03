import { describe, expect, test } from "vitest";
import { abreviarPuerto, describirViaje, formatearHoras, formatearKm, nombrePuerto } from "./textos.js";

test("escribe los nombres de puerto con mayúsculas y respeta los nexos", () => {
  expect(nombrePuerto("santa rosa de yavarí")).toBe("Santa Rosa de Yavarí");
  expect(nombrePuerto("el estrecho")).toBe("El Estrecho");
});

test("usa coma decimal y no separa miles", () => {
  expect(formatearHoras(11.52)).toBe("11,5");
  expect(formatearHoras(72)).toBe("72");
  expect(formatearKm(2400)).toBe("2400");
  expect(formatearKm(159.95)).toBe("159,95");
});

test("describe el viaje completo", () => {
  expect(describirViaje({
    origen: "iquitos", destino: "requena", tipo_embarcacion: "rapido", sentido: "surcada", temporada: "vaciante", distancia_km: 160,
  })).toBe("Iquitos a Requena, rápido, surcada, vaciante, 160 km");
});

describe("abreviarPuerto", () => {
  test.each(["Iquitos", "Yurimaguas", "San Antonio del Estrecho"])("deja entero «%s»", (nombre) => {
    expect(abreviarPuerto(nombre)).toBe(nombre);
  });

  test("corta por palabra y siempre muestra que está cortado", () => {
    expect(abreviarPuerto("Santa Rosa de Yavarí Bajo Amazonas")).toBe("Santa Rosa de Yavarí Bajo…");
    expect(abreviarPuerto("San Antonio del Estrecho del Alto Putumayo")).toBe("San Antonio del Estrecho…");
  });

  test("corta también un nombre sin espacios", () => {
    const corto = abreviarPuerto("x".repeat(60));
    expect(corto).toMatch(/^x+…$/);
    expect(corto.length).toBeLessThanOrEqual(26);
  });
});
