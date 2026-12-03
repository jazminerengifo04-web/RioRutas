import json
import logging
import math
from functools import lru_cache
from os import getenv
from pathlib import Path
from threading import Lock

registro = logging.getLogger(__name__)

CARPETA = Path(getenv("RIORUTAS_MODELOS", Path(__file__).parent / "modelos"))
ARCHIVOS = ("modelo_tiempo.keras", "preprocesador.joblib", "metadata.json")
CLAVES_METADATA = {"version", "mae_test", "rutas"}
SIMULADOS = "simulados"

# Cada petición llega en su propio hilo: se carga una vez y se predice de a una.
_candado_carga = Lock()
_candado_modelo = Lock()


class ModeloNoDisponible(Exception):
    """No hay artefactos entrenados o no se pueden cargar."""


class RutaDesconocida(Exception):
    """El par origen-destino no está en los datos de entrenamiento."""


class PrediccionInvalida(Exception):
    """El modelo devolvió una duración imposible."""


def _leer_metadata(archivo):
    meta = json.loads(archivo.read_text(encoding="utf-8"))
    faltan = CLAVES_METADATA - meta.keys()
    if faltan:
        raise ValueError(f"A {archivo.name} le faltan claves: {', '.join(sorted(faltan))}")
    return meta


def _leer_artefactos(modelo, prep, meta):
    metadata = _leer_metadata(meta)

    # Se importan aquí para que la validación funcione sin esperar a TensorFlow.
    import joblib
    import keras
    import pandas  # noqa: F401  (lo usa predecir; si falta, se avisa al cargar)

    return keras.models.load_model(modelo, compile=False), joblib.load(prep), metadata


@lru_cache(maxsize=1)
def _cargar(carpeta):
    archivos = [carpeta / nombre for nombre in ARCHIVOS]
    faltan = [archivo.name for archivo in archivos if not archivo.is_file()]
    if faltan:
        registro.warning("Faltan artefactos en %s: %s", carpeta, ", ".join(faltan))
        raise ModeloNoDisponible("El modelo todavía no está disponible.")
    try:
        return _leer_artefactos(*archivos)
    except Exception as error:  # versiones distintas a las de Colab o archivos dañados
        registro.exception("No se pudieron cargar los artefactos de %s", carpeta)
        raise ModeloNoDisponible("El modelo no se pudo cargar.") from error


def cargar():
    """Devuelve (modelo, preprocesador, metadata). Se leen una vez; un fallo no queda en caché."""
    with _candado_carga:
        return _cargar(CARPETA)


def normalizar(puerto):
    return puerto.strip().lower()


def predecir(datos):
    """Devuelve (horas, metadata) para un viaje ya validado."""
    modelo, prep, meta = cargar()
    import pandas as pd

    fila = {**datos, "origen": normalizar(datos["origen"]), "destino": normalizar(datos["destino"])}
    conocidas = {(ruta["origen"], ruta["destino"]) for ruta in meta["rutas"]}
    if (fila["origen"], fila["destino"]) not in conocidas:
        raise RutaDesconocida("La ruta no figura en los datos de entrenamiento.")

    variables = prep.transform(pd.DataFrame([fila]))
    with _candado_modelo:
        horas = float(modelo.predict(variables, verbose=0)[0][0])
    if not math.isfinite(horas) or horas <= 0:
        registro.error("Duración imposible (%s) para %s", horas, fila)
        raise PrediccionInvalida("El modelo no produjo una duración válida para este viaje.")
    return horas, meta
