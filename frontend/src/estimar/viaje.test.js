import { describe, expect, test } from "vitest";
import { META } from "../pruebas/datos.js";
import { cambiarViaje, leerDistancia, prepararEnvio, sentidosDe, validarViaje, VIAJE_INICIAL } from "./viaje.js";

const enRuta = (origen, destino) =>
  cambiarViaje(cambiarViaje(VIAJE_INICIAL, "origen", origen, META.rutas), "destino", destino, META.rutas);

describe("leerDistancia", () => {
  test.each([["160", 160], ["159,9", 159.9], ["159.9", 159.9], [" 3000 ", 3000], ["1", 1]])(
    "acepta %j", (texto, km) => expect(leerDistancia(texto)).toBe(km),
  );

  test.each(["", "abc", "-5", "1e3", "1,200", "1.200", "12345", "160 km", "1,2,3"])(
    "rechaza %j, que es ambigua o no es una distancia", (texto) => expect(leerDistancia(texto)).toBeNaN(),
  );
});

describe("cambiarViaje", () => {
  test("no modifica el viaje recibido", () => {
    const copia = { ...VIAJE_INICIAL };
    cambiarViaje(VIAJE_INICIAL, "origen", "iquitos", META.rutas);
    expect(VIAJE_INICIAL).toEqual(copia);
  });

  test("escribe la distancia con coma decimal", () => {
    const rutas = [{ origen: "a", destino: "b", distancia_km: 159.9, sentidos: ["bajada"] }];
    const viaje = cambiarViaje({ ...VIAJE_INICIAL, origen: "a" }, "destino", "b", rutas);
    expect(viaje.distancia_km).toBe("159,9");
    expect(prepararEnvio(viaje).distancia_km).toBe(159.9);
  });

  test("conserva el sentido elegido si la ruta lo tiene", () => {
    const rutas = [{ origen: "a", destino: "b", distancia_km: 10, sentidos: ["bajada", "surcada"] }];
    const viaje = cambiarViaje({ ...VIAJE_INICIAL, origen: "a", sentido: "surcada" }, "destino", "b", rutas);
    expect(viaje.sentido).toBe("surcada");
  });
});

describe("sentidosDe", () => {
  test("solo ofrece los sentidos registrados en la ruta", () => {
    expect(sentidosDe(META.rutas, enRuta("iquitos", "requena"))).toEqual(["surcada"]);
  });

  test("ofrece ambos mientras no hay ruta", () => {
    expect(sentidosDe(META.rutas, VIAJE_INICIAL)).toEqual(["bajada", "surcada"]);
  });
});

test("un viaje completo no tiene errores", () => {
  expect(validarViaje(enRuta("iquitos", "requena"))).toEqual({});
});
