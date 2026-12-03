import Campo from "./Campo.jsx";
import { DISTANCIA, EMBARCACIONES, nombrePuerto, SENTIDOS, TEMPORADAS } from "./textos.js";
import { buscarRuta, destinosDe, origenesDe, sentidosDe } from "./viaje.js";

const opciones = (textos, valores = Object.keys(textos)) =>
  valores.map((valor) => <option key={valor} value={valor}>{textos[valor]}</option>);

const puertos = (lista) =>
  lista.map((puerto) => <option key={puerto} value={puerto}>{nombrePuerto(puerto)}</option>);

export default function FormularioViaje({ rutas, viaje, errores, cargandoRutas, estimando, onCambio, onEnviar }) {
  const ruta = buscarRuta(rutas, viaje);
  const sentidos = sentidosDe(rutas, viaje);
  const campo = (nombre) => ({
    nombre,
    value: viaje[nombre],
    error: errores[nombre],
    onChange: (evento) => onCambio(nombre, evento.target.value),
  });

  return (
    <form onSubmit={onEnviar} noValidate aria-busy={estimando}>
      <fieldset disabled={rutas.length === 0}>
        <legend className="solo-lector">Datos del viaje</legend>
        <Campo etiqueta="Origen" {...campo("origen")}>
          <option value="">{cargandoRutas ? "Cargando puertos…" : "Elige un origen"}</option>
          {puertos(origenesDe(rutas))}
        </Campo>
        <Campo etiqueta="Destino" {...campo("destino")} disabled={!viaje.origen}>
          <option value="">{viaje.origen ? "Elige un destino" : "Elige antes el origen"}</option>
          {puertos(destinosDe(rutas, viaje.origen))}
        </Campo>
        <Campo
          etiqueta="Distancia (km)" {...campo("distancia_km")}
          type="text" inputMode="decimal" autoComplete="off"
          ayuda={ruta ? "Habitual en esta ruta." : `Entre ${DISTANCIA.min} y ${DISTANCIA.max} km.`}
        />
        <Campo etiqueta="Embarcación" {...campo("tipo_embarcacion")}>{opciones(EMBARCACIONES)}</Campo>
        <Campo
          etiqueta="Sentido" {...campo("sentido")}
          ayuda={ruta && sentidos.length === 1 ? "El único de esta ruta en los datos." : undefined}
        >
          {opciones(SENTIDOS, sentidos)}
        </Campo>
        <Campo etiqueta="Temporada" {...campo("temporada")}>{opciones(TEMPORADAS)}</Campo>
        {/* aria-disabled y no disabled: así el botón conserva el foco mientras estima. */}
        <button type="submit" aria-disabled={estimando || undefined}>
          {estimando ? "Estimando…" : "Estimar viaje"}
        </button>
      </fieldset>
    </form>
  );
}
