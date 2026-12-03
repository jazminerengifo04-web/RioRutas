/** Se muestra siempre que el modelo se entrenó con datos simulados. No se puede cerrar. */
export default function AvisoSimulado() {
  return (
    <p className="aviso-simulado" role="note">
      <strong>Datos simulados.</strong> Este modelo no aprendió de viajes reales. No uses estos tiempos para planear un viaje.
    </p>
  );
}
