import { describirViaje, formatearHoras, sonSimulados } from "./textos.js";

function Procedencia({ meta, version, simulados }) {
  const viajes = Number.isFinite(meta?.filas_prueba) ? `${meta.filas_prueba} viajes` : "viajes";
  const clase = simulados ? " simulados" : "";
  return <p className="procedencia">Modelo v{version}. Error medido en {viajes}{clase} que el modelo no vio.</p>;
}

function Explicacion({ vigencia, margen, simulados }) {
  if (vigencia === "cambio") {
    return <p className="aviso">Cambiaste los datos. Vuelve a estimar para actualizar este resultado.</p>;
  }
  if (vigencia === "fallo") return <p className="aviso">Esta es la estimación anterior.</p>;
  if (simulados) {
    return <p>En viajes simulados, el modelo se desvía {margen} h en promedio. No dice cuánto se desvía un viaje real.</p>;
  }
  return <p>La duración real se desvía {margen} h de lo estimado, en promedio. Algunos viajes se salen de ese margen.</p>;
}

function Vacio({ disponible }) {
  return (
    <p className="vacio">
      {disponible
        ? "Elige la ruta y pulsa «Estimar viaje». Aquí verás las horas de viaje y su margen de error."
        : "La estimación aparecerá aquí cuando el modelo esté disponible."}
    </p>
  );
}

/**
 * Panel de la estimación. El «±» es un error promedio, no un máximo.
 * `vigencia`: "actual", "cambio" (el formulario ya es otro) o "fallo" (el último envío falló).
 */
export default function Resultado({ consulta, meta, vigencia, disponible, estimando, lento }) {
  if (estimando) {
    return (
      <div className="espera">
        <p>Estimando el viaje…</p>
        {lento && <p>La primera consulta carga el modelo y puede tardar unos segundos más.</p>}
      </div>
    );
  }
  if (!consulta) return <Vacio disponible={disponible} />;

  const { viaje, respuesta } = consulta;
  const margen = formatearHoras(respuesta.mae_horas);
  const simulados = sonSimulados(respuesta) || sonSimulados(meta);
  return (
    <div className={vigencia === "actual" ? "respuesta" : "respuesta vieja"}>
      <p className="viaje">{describirViaje(viaje)}</p>
      <p className="horas">≈ {formatearHoras(respuesta.horas_estimadas)} h</p>
      <p className="mas-menos">(± {margen} h)</p>
      <Explicacion vigencia={vigencia} margen={margen} simulados={simulados} />
      <Procedencia meta={meta} version={respuesta.version_modelo} simulados={simulados} />
    </div>
  );
}
