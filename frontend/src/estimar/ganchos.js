import { useCallback, useEffect, useRef, useState } from "react";
import { obtenerModelo } from "../api/prediccion.js";

const ESPERA_LARGA_MS = 2500;

/** Carga la metadata y las rutas del modelo; `cargar` permite reintentar. */
export function useModelo() {
  const [estado, setEstado] = useState({ meta: null, error: null, cargando: true });

  const cargar = useCallback(async () => {
    setEstado({ meta: null, error: null, cargando: true });
    try {
      setEstado({ meta: await obtenerModelo(), error: null, cargando: false });
    } catch (error) {
      setEstado({ meta: null, error, cargando: false });
    }
  }, []);

  useEffect(() => { cargar(); }, [cargar]);
  return { ...estado, cargar };
}

/** Verdadero cuando `activo` lleva más de ESPERA_LARGA_MS. */
export function useEsperaLarga(activo) {
  const [larga, setLarga] = useState(false);
  useEffect(() => {
    if (!activo) return undefined;
    const reloj = setTimeout(() => setLarga(true), ESPERA_LARGA_MS);
    return () => { clearTimeout(reloj); setLarga(false); };
  }, [activo]);
  return larga;
}

/**
 * Devuelve [ref, avisar]. Cada `avisar()` ejecuta `accion(elemento)` una vez, tras pintar.
 * Así el foco o el desplazamiento responden a un envío y no a cualquier cambio de estado.
 */
export function useAviso(accion) {
  const ref = useRef(null);
  const [veces, setVeces] = useState(0);
  const ultima = useRef(accion);
  useEffect(() => { ultima.current = accion; });
  useEffect(() => { if (veces > 0 && ref.current) ultima.current(ref.current); }, [veces]);
  return [ref, useCallback(() => setVeces((n) => n + 1), [])];
}
