import { DISTANCIA, formatearKm, SENTIDOS } from "./textos.js";

export const VIAJE_INICIAL = {
  origen: "",
  destino: "",
  tipo_embarcacion: "lancha",
  sentido: "bajada",
  temporada: "creciente",
  distancia_km: "",
};

// Hasta dos decimales con coma o punto. «1,200» o «1.200» se rechazan: no se sabe si son mil o uno.
const FORMATO_DISTANCIA = /^\d{1,4}([.,]\d{1,2})?$/;

const ordenar = (puertos) => [...new Set(puertos)].sort((a, b) => a.localeCompare(b, "es"));

export const origenesDe = (rutas) => ordenar(rutas.map((ruta) => ruta.origen));

export const destinosDe = (rutas, origen) =>
  ordenar(rutas.filter((ruta) => ruta.origen === origen).map((ruta) => ruta.destino));

export const buscarRuta = (rutas, { origen, destino }) =>
  rutas.find((ruta) => ruta.origen === origen && ruta.destino === destino);

/** Sentidos registrados en la ruta, o todos si aún no hay ruta. */
export function sentidosDe(rutas, viaje) {
  const registrados = buscarRuta(rutas, viaje)?.sentidos;
  const todos = Object.keys(SENTIDOS);
  return registrados?.length ? todos.filter((sentido) => registrados.includes(sentido)) : todos;
}

export function leerDistancia(texto) {
  const limpio = texto.trim();
  return FORMATO_DISTANCIA.test(limpio) ? Number(limpio.replace(",", ".")) : NaN;
}

/** Aplica un cambio y completa lo que la ruta ya determina. */
export function cambiarViaje(viaje, campo, valor, rutas) {
  const nuevo = { ...viaje, [campo]: valor };
  if (campo !== "origen" && campo !== "destino") return nuevo;

  const ruta = buscarRuta(rutas, nuevo);
  if (!ruta) return { ...nuevo, destino: campo === "origen" ? "" : nuevo.destino, distancia_km: "" };
  const sentidos = sentidosDe(rutas, nuevo);
  return {
    ...nuevo,
    distancia_km: formatearKm(ruta.distancia_km),
    sentido: sentidos.includes(nuevo.sentido) ? nuevo.sentido : sentidos[0],
  };
}

export function validarViaje(viaje) {
  const distancia = leerDistancia(viaje.distancia_km);
  const distanciaValida = distancia >= DISTANCIA.min && distancia <= DISTANCIA.max;
  return {
    ...(!viaje.origen && { origen: "Elige el puerto de origen." }),
    ...(viaje.origen && !viaje.destino && { destino: "Elige el puerto de destino." }),
    ...(!distanciaValida && {
      distancia_km: `Escribe una distancia entre ${DISTANCIA.min} y ${DISTANCIA.max} km, por ejemplo 160 o 159,9.`,
    }),
  };
}

export const prepararEnvio = (viaje) => ({ ...viaje, distancia_km: leerDistancia(viaje.distancia_km) });

export const sonIguales = (a, b) => JSON.stringify(a) === JSON.stringify(b);
