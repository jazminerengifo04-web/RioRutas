import { useState } from "react";
import { predecir } from "../api/prediccion.js";
import Alerta from "../estimar/Alerta.jsx";
import AvisoSimulado from "../estimar/AvisoSimulado.jsx";
import CartaRio from "../estimar/CartaRio.jsx";
import FormularioViaje from "../estimar/FormularioViaje.jsx";
import { useAviso, useEsperaLarga, useModelo } from "../estimar/ganchos.js";
import Resultado from "../estimar/Resultado.jsx";
import { sonSimulados } from "../estimar/textos.js";
import { cambiarViaje, prepararEnvio, sonIguales, validarViaje, VIAJE_INICIAL } from "../estimar/viaje.js";

const enfocarError = (seccion) => seccion.querySelector("[aria-invalid]")?.focus();

// En pantallas angostas el resultado queda debajo del formulario.
function mostrar(panel) {
  const sinMovimiento = window.matchMedia?.("(prefers-reduced-motion: reduce)").matches;
  panel.scrollIntoView?.({ block: "nearest", behavior: sinMovimiento ? "auto" : "smooth" });
}

function alertaDelModelo({ error, meta, cargando }) {
  if (error) return error.message;
  return !cargando && meta.rutas.length === 0 ? "El modelo no tiene rutas registradas." : "";
}

function medirVigencia(consulta, viaje, fallo) {
  if (fallo) return "fallo";
  return consulta && sonIguales(consulta.viaje, prepararEnvio(viaje)) ? "actual" : "cambio";
}

const sinEstrenar = (consulta) => consulta && { ...consulta, nueva: false };

export default function EstimarTiempo() {
  const modelo = useModelo();
  const [viaje, setViaje] = useState(VIAJE_INICIAL);
  const [errores, setErrores] = useState({});
  const [fallo, setFallo] = useState(null);
  const [consulta, setConsulta] = useState(null);
  const [estimando, setEstimando] = useState(false);
  const lento = useEsperaLarga(estimando);
  const [formulario, avisarError] = useAviso(enfocarError);
  const [panel, avisarResultado] = useAviso(mostrar);

  const rutas = modelo.meta?.rutas ?? [];
  const vigencia = medirVigencia(consulta, viaje, fallo);
  const alerta = alertaDelModelo(modelo);
  const simulados = sonSimulados(modelo.meta) || sonSimulados(consulta?.respuesta);

  function cambiar(campo, valor) {
    const nuevo = cambiarViaje(viaje, campo, valor, rutas);
    setViaje(nuevo);
    setErrores(Object.fromEntries(Object.entries(errores).filter(([clave]) => nuevo[clave] === viaje[clave])));
    setFallo(null);
    setConsulta(sinEstrenar);
  }

  function rechazar(campos) {
    setErrores(campos);
    avisarError();
  }

  async function estimar() {
    const envio = prepararEnvio(viaje);
    setEstimando(true);
    setConsulta(sinEstrenar);
    try {
      const respuesta = await predecir(envio);
      setConsulta({ viaje: envio, respuesta, nueva: true });
      avisarResultado();
    } catch (error) {
      if (Object.keys(error.campos ?? {}).length > 0) return rechazar(error.campos);
      setFallo(error);
      avisarResultado();
    } finally {
      setEstimando(false);
    }
  }

  function enviar(evento) {
    evento.preventDefault();
    if (estimando) return;
    const faltas = validarViaje(viaje);
    setErrores(faltas);
    setFallo(null);
    if (Object.keys(faltas).length > 0) avisarError();
    else estimar();
  }

  return (
    <>
      <CartaRio viaje={viaje} resultado={vigencia === "actual" ? consulta.respuesta : null} nueva={consulta?.nueva} />
      <div className="mesa">
        <section ref={formulario} aria-labelledby="titulo">
          <h1 id="titulo">Estimar tiempo de viaje</h1>
          {simulados && <AvisoSimulado />}
          {alerta && <Alerta mensaje={alerta} accion="Reintentar" onAccion={modelo.cargar} />}
          <FormularioViaje
            rutas={rutas} viaje={viaje} errores={errores}
            cargandoRutas={modelo.cargando} estimando={estimando}
            onCambio={cambiar} onEnviar={enviar}
          />
        </section>
        <section ref={panel} className="resultado" aria-label="Resultado">
          {fallo && <Alerta mensaje={fallo.message} />}
          <div role="status">
            <Resultado
              consulta={consulta} meta={modelo.meta} vigencia={vigencia}
              disponible={modelo.cargando || rutas.length > 0} estimando={estimando} lento={lento}
            />
          </div>
        </section>
      </div>
    </>
  );
}
