/** Geometría de la tira del río. Todas las posiciones son porcentajes del ancho o del alto. */

export const POSICION = { inicio: 4, fin: 96 };
export const MEDIO_CAUCE = 17;
/** Altura en la que termina un nombre de puerto escrito sobre tierra. */
export const TECHO_ROTULO = 33;

const MAX_TRAMOS = 16;
const MAX_ROTULOS = 8;
const HOLGURA = 1.06;
const PASOS_HORAS = [0.25, 0.5, 1, 2, 3, 6, 12, 24, 48];
// Distancia a la llegada por debajo de la cual un rótulo del marco chocaría con ella:
// en tiras anchas (1), medianas (2) y angostas (3). El último rótulo va alineado a su derecha.
const CERCANIAS = [7, 11, 17];
const AJUSTE_ULTIMO = 6;

// Tramos en los que el río baja y deja tierra libre encima para escribir.
const ORILLA_ORIGEN = { desde: POSICION.inicio, hasta: 32 };
const ORILLA_DESTINO = { desde: 62, hasta: POSICION.fin };
const ENGANCHE = 6;
// Debajo del río hay un solo renglón: se aprovecha hasta casi el borde de la tira.
const RENGLON = { desde: 1, hasta: 99 };
const FLECHAS = [17, 33, 51, 67, 84];
const SEPARACION_FLECHA = 7;

const elegirPaso = (limite) =>
  PASOS_HORAS.find((paso) => limite / paso <= MAX_TRAMOS) ?? PASOS_HORAS.at(-1);

/** 0 si el rótulo está lejos de la llegada; si no, el menor nivel de ancho en que choca. */
function medirCercania(distancia) {
  return CERCANIAS.findIndex((limite) => distancia < limite) + 1;
}

export function crearEscala(horas, mae) {
  const limite = (horas + mae) * HOLGURA;
  const paso = elegirPaso(limite);
  const minimo = Math.max(3, Math.ceil(limite / paso));
  const cada = Math.ceil(minimo / MAX_ROTULOS);
  const cantidad = Math.ceil(minimo / cada) * cada;
  const maximo = cantidad * paso;

  const ancho = POSICION.fin - POSICION.inicio;
  const posicion = (hora) => POSICION.inicio + (ancho * Math.min(Math.max(hora, 0), maximo)) / maximo;
  const llegada = { desde: posicion(horas - mae), centro: posicion(horas), hasta: posicion(horas + mae) };
  const limites = Array.from({ length: cantidad + 1 }, (_, i) => ({ hora: i * paso, x: posicion(i * paso) }));

  return {
    maximo,
    posicion,
    llegada,
    tramos: limites.slice(0, -1).map(({ hora, x }, i) => ({ hora, x, ancho: limites[i + 1].x - x })),
    marcas: limites.filter((_, i) => i % cada === 0).map(({ hora, x }) => ({
      hora,
      x,
      cercania: medirCercania(Math.abs(x - llegada.centro) - (hora === maximo ? AJUSTE_ULTIMO : 0)),
    })),
  };
}

/** Curva fija: no representa el trazado real de ningún río. */
export function alturaRio(x) {
  return 50 + 15 * Math.sin(x / 11.5 + 0.6) + 7 * Math.sin(x / 5.3 + 2.1);
}

export function pendienteRio(x) {
  return alturaRio(x + 0.5) - alturaRio(x - 0.5);
}

export const TRAZO_RIO = Array.from({ length: 111 }, (_, i) => i - 5)
  .map((x, i) => `${i === 0 ? "M" : "L"}${x} ${alturaRio(x).toFixed(2)}`)
  .join("");

export const ROTULO_ORIGEN = { lado: "arriba", ...ORILLA_ORIGEN };

/** Elige dónde hay tierra libre para el nombre del destino, según dónde cae la llegada. */
export function ubicarDestino(x) {
  const { desde, hasta } = ORILLA_DESTINO;
  if (x < desde) {
    const haciaLaDerecha = RENGLON.hasta - x > x - RENGLON.desde;
    return haciaLaDerecha
      ? { lado: "abajo", desde: x, hasta: RENGLON.hasta }
      : { lado: "abajo", desde: RENGLON.desde, hasta: x };
  }
  return {
    lado: "arriba",
    desde: x - desde < ENGANCHE ? x : desde,
    hasta: hasta - x < ENGANCHE ? x : hasta,
  };
}

/** Flechas de corriente que no chocan con los puertos dibujados. */
export const flechasLibres = (puertos) =>
  FLECHAS.filter((flecha) => puertos.every((x) => Math.abs(flecha - x) > SEPARACION_FLECHA));
