import { describe, expect, test } from "vitest";
import {
  alturaRio, crearEscala, flechasLibres, MEDIO_CAUCE, POSICION, ROTULO_ORIGEN, TECHO_ROTULO, ubicarDestino,
} from "./escala.js";

const CASOS = [[0.5, 0.1], [3, 1.8], [6.5, 1.4], [11.5, 1.8], [24, 3], [72, 9], [187.4, 24.6], [400, 60]];

describe("crearEscala", () => {
  test.each(CASOS)("con %s h ± %s h la llegada más tardía cabe en el marco", (horas, mae) => {
    const { maximo, llegada, posicion } = crearEscala(horas, mae);
    expect(maximo).toBeGreaterThanOrEqual(horas + mae);
    expect(posicion(0)).toBe(POSICION.inicio);
    expect(posicion(maximo)).toBe(POSICION.fin);
    expect(llegada.hasta).toBeLessThanOrEqual(POSICION.fin);
  });

  test.each(CASOS)("con %s h ± %s h el marco es legible y termina en una graduación rotulada", (horas, mae) => {
    const { maximo, tramos, marcas } = crearEscala(horas, mae);
    expect(tramos.length).toBeGreaterThanOrEqual(3);
    expect(tramos.length).toBeLessThanOrEqual(18);
    expect(marcas.length).toBeLessThanOrEqual(9);
    expect(marcas[0].hora).toBe(0);
    expect(marcas.at(-1).hora).toBe(maximo);
  });

  test("ubica la llegada en el centro del margen", () => {
    const { llegada } = crearEscala(20, 2);
    expect(llegada.centro).toBeCloseTo((llegada.desde + llegada.hasta) / 2);
  });

  test("no baja de cero si el margen supera la duración", () => {
    expect(crearEscala(1, 4).llegada.desde).toBe(POSICION.inicio);
  });

  test("marca como cercanas las graduaciones que taparían el rótulo de llegada", () => {
    const { marcas, llegada } = crearEscala(6.5, 1.4);
    const masCercana = marcas.reduce((a, b) => (Math.abs(a.x - llegada.centro) < Math.abs(b.x - llegada.centro) ? a : b));
    expect(masCercana.cercania).toBe(1);
    expect(marcas[0].cercania).toBe(0);
  });
});

describe("río", () => {
  test("queda siempre dentro de la tira", () => {
    for (let x = 0; x <= 100; x += 1) {
      expect(alturaRio(x) - MEDIO_CAUCE).toBeGreaterThan(5);
      expect(alturaRio(x) + MEDIO_CAUCE).toBeLessThan(95);
    }
  });
});

describe("nombres de los puertos", () => {
  const sobreTierra = ({ desde, hasta }) => {
    for (let i = desde; i <= hasta; i += 0.5) {
      expect(alturaRio(i) - MEDIO_CAUCE).toBeGreaterThan(TECHO_ROTULO);
    }
  };

  test("el origen va sobre tierra y empieza en su línea", () => {
    expect(ROTULO_ORIGEN).toMatchObject({ lado: "arriba", desde: POSICION.inicio });
    sobreTierra(ROTULO_ORIGEN);
  });

  test.each([62, 66, 75, 85, 90.8, POSICION.fin])("con la llegada en %s el destino va encima de la orilla", (x) => {
    const rotulo = ubicarDestino(x);
    expect(rotulo.lado).toBe("arriba");
    expect(rotulo.desde).toBeLessThanOrEqual(x);
    expect(rotulo.hasta).toBeGreaterThanOrEqual(x);
    expect(rotulo.desde).toBeGreaterThan(ROTULO_ORIGEN.hasta);
    sobreTierra(rotulo);
  });

  test.each([63, 90.8, POSICION.fin])("cerca de un borde (x=%s) el nombre se alinea con su línea", (x) => {
    const { desde, hasta } = ubicarDestino(x);
    expect([desde, hasta]).toContain(x);
  });

  test.each([8, 20, 28, 40, 54, 61])("con la llegada en %s el destino va debajo y no choca con el origen", (x) => {
    const { lado, desde, hasta } = ubicarDestino(x);
    expect(lado).toBe("abajo");
    expect([desde, hasta]).toContain(x);
    // Se escribe hacia el lado con más espacio, que nunca baja de la mitad de la tira.
    expect(hasta - desde).toBeGreaterThanOrEqual(49);
    // Debajo queda tierra libre para un renglón.
    for (let i = desde; i <= hasta; i += 0.5) expect(alturaRio(i) + MEDIO_CAUCE).toBeLessThan(83);
  });
});

test("ninguna flecha de corriente choca con un puerto", () => {
  for (let x = POSICION.inicio; x <= POSICION.fin; x += 0.5) {
    for (const flecha of flechasLibres([POSICION.inicio, x])) {
      expect(Math.abs(flecha - x)).toBeGreaterThan(6);
    }
  }
});
