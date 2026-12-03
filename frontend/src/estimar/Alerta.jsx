export default function Alerta({ mensaje, accion, onAccion }) {
  return (
    <div className="alerta" role="alert">
      <p>{mensaje}</p>
      {accion && <button type="button" onClick={onAccion}>{accion}</button>}
    </div>
  );
}
