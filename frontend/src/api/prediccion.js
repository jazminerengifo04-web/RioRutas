const URL_BASE = (import.meta.env.VITE_ML_URL || "http://localhost:8000").replace(/\/$/, "");
// La primera consulta carga TensorFlow y puede tardar bastante.
const TIEMPO_MAXIMO_MS = 60_000;

const MENSAJES = {
  red: "No hay conexión con el servicio de estimación. Revisa tu señal y vuelve a intentarlo.",
  tiempo: "El servicio tardó demasiado en responder. Vuelve a intentarlo.",
  validacion: "El servicio no aceptó los datos. Revísalos y vuelve a intentarlo.",
  limite: "Hiciste muchas consultas seguidas. Espera un minuto y vuelve a intentarlo.",
  sin_estimacion: "El modelo no pudo estimar este viaje. Prueba con otra distancia o embarcación.",
  sin_modelo: "El modelo todavía no está disponible, así que aún no se puede estimar.",
  servidor: "El servicio respondió con un error. Vuelve a intentarlo en unos minutos.",
};
const TIPO_POR_ESTADO = { 429: "limite", 502: "sin_estimacion", 503: "sin_modelo" };

export class ErrorApi extends Error {
  constructor(tipo, { mensaje = MENSAJES[tipo], campos = {} } = {}) {
    super(mensaje);
    this.name = "ErrorApi";
    this.tipo = tipo;
    this.campos = campos;
  }
}

const unir = (mensaje) => [mensaje].flat().join(" ");

function errorDeValidacion(contenido) {
  const { detail, non_field_errors: generales, ...campos } = contenido ?? {};
  const general = detail ?? generales;
  return new ErrorApi("validacion", {
    mensaje: general && unir(general),
    campos: Object.fromEntries(Object.entries(campos).map(([campo, mensaje]) => [campo, unir(mensaje)])),
  });
}

async function llamar(ruta, opciones) {
  const limite = new AbortController();
  const reloj = setTimeout(() => limite.abort(new DOMException("", "TimeoutError")), TIEMPO_MAXIMO_MS);
  try {
    const respuesta = await fetch(`${URL_BASE}${ruta}`, { ...opciones, signal: limite.signal });
    return { respuesta, contenido: await respuesta.json().catch(() => null) };
  } catch (fallo) {
    throw new ErrorApi(fallo?.name === "TimeoutError" ? "tiempo" : "red");
  } finally {
    clearTimeout(reloj);
  }
}

async function pedir(ruta, opciones, esValida) {
  const { respuesta, contenido } = await llamar(ruta, opciones);
  if (respuesta.status === 400) throw errorDeValidacion(contenido);
  if (!respuesta.ok) throw new ErrorApi(TIPO_POR_ESTADO[respuesta.status] ?? "servidor");
  if (!esValida(contenido)) throw new ErrorApi("servidor");
  return contenido;
}

export function obtenerModelo() {
  return pedir("/api/modelo/", {}, (meta) => Array.isArray(meta?.rutas));
}

export function predecir(viaje) {
  return pedir("/api/predecir/", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(viaje),
  }, (r) => Number.isFinite(r?.horas_estimadas) && Number.isFinite(r?.mae_horas));
}
