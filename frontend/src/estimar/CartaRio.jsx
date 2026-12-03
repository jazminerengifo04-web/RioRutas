import {
  alturaRio, crearEscala, flechasLibres, pendienteRio, POSICION, ROTULO_ORIGEN, TECHO_ROTULO, TRAZO_RIO, ubicarDestino,
} from "./escala.js";
import { abreviarPuerto, formatearHoras, nombrePuerto } from "./textos.js";

const TRAMOS_VACIOS = 12;

const recorte = (desde, hasta) => ({ clipPath: `inset(0 ${100 - hasta}% 0 ${desde}%)` });

/** Reparte el espacio para que el nombre abarque `x` sin salirse de su zona. */
function zona(x, { desde, hasta, lado }) {
  const horizontal = { left: `${desde}%`, width: `${hasta - desde}%` };
  if (lado === "abajo") return { ...horizontal, textAlign: x === desde ? "start" : "end" };
  return {
    ...horizontal,
    bottom: `${100 - TECHO_ROTULO}%`,
    gridTemplateColumns: `minmax(0, ${x - desde}fr) auto minmax(0, ${hasta - x}fr)`,
  };
}

function Capa({ clase, children, ...resto }) {
  return (
    <svg className={clase} viewBox="0 0 100 100" preserveAspectRatio="none" {...resto}>
      {children ?? <path d={TRAZO_RIO} />}
    </svg>
  );
}

function Puerto({ x, nombre, rotulo }) {
  const y = alturaRio(x);
  return (
    <>
      {rotulo.lado === "arriba" && (
        <i className="guia" style={{ left: `${x}%`, top: `${TECHO_ROTULO}%`, height: `${y - TECHO_ROTULO}%` }} />
      )}
      <i className="punto" style={{ left: `${x}%`, top: `${y}%` }} />
      <div className={`nombre ${rotulo.lado}`} style={zona(x, rotulo)}>
        <span>{abreviarPuerto(nombrePuerto(nombre))}</span>
      </div>
    </>
  );
}

function Marco({ escala, horas }) {
  const ancho = (POSICION.fin - POSICION.inicio) / TRAMOS_VACIOS;
  const tramos = escala?.tramos
    ?? Array.from({ length: TRAMOS_VACIOS }, (_, i) => ({ hora: i, x: POSICION.inicio + i * ancho, ancho }));
  return (
    <div className="marco">
      {tramos.map(({ hora, x, ancho: largo }) => (
        <i key={hora} style={{ left: `${x}%`, width: `calc(${largo}% + 1px)` }} />
      ))}
      {escala && (
        <>
          <b style={{ left: `${escala.llegada.desde}%`, width: `${escala.llegada.hasta - escala.llegada.desde}%` }} />
          {escala.marcas.map(({ hora, x, cercania }) => (
            <span key={hora} data-cercania={cercania} style={{ left: `${x}%` }}>{formatearHoras(hora)} h</span>
          ))}
          <em style={{ left: `${escala.llegada.centro}%` }} />
          <strong className="cota" style={{ "--x": `${escala.llegada.centro}%`, "--letras": formatearHoras(horas).length + 4 }}>
            ≈ {formatearHoras(horas)} h
          </strong>
        </>
      )}
    </div>
  );
}

function describir(viaje, resultado) {
  const { origen, destino, sentido } = viaje;
  const ruta = origen && destino ? `Esquema del viaje de ${nombrePuerto(origen)} a ${nombrePuerto(destino)}` : "Esquema del río";
  const corriente = sentido === "surcada" ? "La corriente va en contra." : "La corriente va a favor.";
  const duracion = resultado
    && ` Duración estimada: ${formatearHoras(resultado.horas_estimadas)} horas, con un margen de error de ${formatearHoras(resultado.mae_horas)} horas.`;
  return `${ruta}, sin escala geográfica. ${corriente}${duracion ?? ""}`;
}

function Leyenda({ conEscala }) {
  return (
    <p className="leyenda">
      Esquema sin escala geográfica. Las flechas muestran la corriente
      {conEscala ? " y el marco, las horas de viaje. La franja sombreada es el margen de error." : "."}
    </p>
  );
}

/** Tira del río: un esquema cuyo marco inferior mide horas de viaje cuando hay una estimación. */
export default function CartaRio({ viaje, resultado, nueva = false }) {
  const escala = resultado && crearEscala(resultado.horas_estimadas, resultado.mae_horas);
  const llegada = escala?.llegada;
  const xDestino = llegada?.centro ?? POSICION.fin;
  return (
    <>
      <div
        className="tira"
        data-sentido={viaje.sentido}
        data-temporada={viaje.temporada}
        data-fija={escala ? "" : undefined}
        role="img"
        aria-label={describir(viaje, resultado)}
      >
        <div className="cauce">
          <Capa clase="agua">
            <path className="orilla" d={TRAZO_RIO} />
            <path className="playa" d={TRAZO_RIO} />
            <path className="corriente" d={TRAZO_RIO} />
          </Capa>
          {llegada && <Capa clase="margen" style={recorte(llegada.desde, llegada.hasta)} />}
          {flechasLibres([POSICION.inicio, xDestino]).map((x) => (
            <svg
              key={x} className="flecha" viewBox="0 0 40 12"
              style={{ left: `${x}%`, top: `${alturaRio(x)}%`, "--pendiente": pendienteRio(x) }}
            >
              <path d="M2 6H36M29 1.5 37 6 29 10.5" />
            </svg>
          ))}
          {llegada && (
            <>
              <Capa clase="derrota" data-nueva={nueva ? "" : undefined} style={recorte(POSICION.inicio, llegada.centro)} />
              <i className="plomada" style={{ left: `${llegada.centro}%`, top: `${alturaRio(llegada.centro)}%` }} />
            </>
          )}
          {viaje.origen && <Puerto x={POSICION.inicio} nombre={viaje.origen} rotulo={ROTULO_ORIGEN} />}
          {viaje.destino && <Puerto x={xDestino} nombre={viaje.destino} rotulo={ubicarDestino(xDestino)} />}
        </div>
        <Marco escala={escala} horas={resultado?.horas_estimadas} />
      </div>
      <Leyenda conEscala={Boolean(escala)} />
    </>
  );
}
