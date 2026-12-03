export const EMBARCACIONES = { lancha: "Lancha", rapido: "Rápido", ferry: "Ferry" };
export const SENTIDOS = { bajada: "Bajada (río abajo)", surcada: "Surcada (río arriba)" };
export const TEMPORADAS = { creciente: "Creciente", vaciante: "Vaciante" };
export const DISTANCIA = { min: 1, max: 3000 };

const MAXIMO_ROTULO = 26;
const NEXOS = new Set(["de", "del", "la", "las", "los", "el", "y"]);
const horas = new Intl.NumberFormat("es", { maximumFractionDigits: 1, useGrouping: false });
const kilometros = new Intl.NumberFormat("es", { maximumFractionDigits: 2, useGrouping: false });

export const formatearHoras = (valor) => horas.format(valor);
export const formatearKm = (valor) => kilometros.format(valor);

export function nombrePuerto(puerto) {
  return puerto.split(" ").map((palabra, i) =>
    i > 0 && NEXOS.has(palabra) ? palabra : palabra.charAt(0).toUpperCase() + palabra.slice(1),
  ).join(" ");
}

/** Acorta un nombre muy largo por palabra y lo indica con «…». Entero sigue en el formulario y el resultado. */
export function abreviarPuerto(nombre) {
  if (nombre.length <= MAXIMO_ROTULO) return nombre;
  const espacio = nombre.lastIndexOf(" ", MAXIMO_ROTULO - 1);
  const palabras = nombre.slice(0, espacio > 0 ? espacio : MAXIMO_ROTULO - 1).split(" ");
  const ultima = palabras.findLastIndex((palabra) => !NEXOS.has(palabra));
  return `${palabras.slice(0, ultima + 1).join(" ")}…`;
}

export function describirViaje(viaje) {
  return `${nombrePuerto(viaje.origen)} a ${nombrePuerto(viaje.destino)}, ${EMBARCACIONES[viaje.tipo_embarcacion].toLowerCase()}, ${viaje.sentido}, ${viaje.temporada}, ${formatearKm(viaje.distancia_km)} km`;
}

/** La API lo dice en el modelo y en cada estimación. */
export const sonSimulados = (origen) => origen?.datos === "simulados";
