import json
import sys
from types import SimpleNamespace

import numpy as np
import pytest
from django.core.cache import cache
from rest_framework.test import APIClient

from prediccion import ml

META = {
    "version": "1.0",
    "mae_test": 1.83,
    "mae_base": 6.2,
    "filas": 320,
    "rutas": [
        {"origen": "iquitos", "destino": "requena", "distancia_km": 160.0, "sentidos": ["surcada"]},
    ],
}


class ModeloFalso:
    def __init__(self, horas=11.52):
        self.horas = horas

    def predict(self, variables, verbose=0):
        return np.array([[self.horas]])


class PreprocesadorFalso:
    def __init__(self):
        self.recibido = None

    def transform(self, tabla):
        self.recibido = tabla
        return tabla


@pytest.fixture(autouse=True)
def sin_limite_acumulado():
    """El límite de consultas se cuenta en la caché: cada prueba empieza de cero."""
    cache.clear()


@pytest.fixture
def cliente():
    return APIClient(raise_request_exception=False)


@pytest.fixture
def con_modelo(monkeypatch):
    """Sustituye los artefactos ya cargados."""
    def preparar(horas=11.52, meta=META):
        prep = PreprocesadorFalso()
        monkeypatch.setattr(ml, "cargar", lambda: (ModeloFalso(horas), prep, meta))
        return prep

    return preparar


@pytest.fixture
def carpeta(monkeypatch, tmp_path):
    """Carpeta de artefactos vacía y propia de la prueba."""
    monkeypatch.setattr(ml, "CARPETA", tmp_path)
    return tmp_path


@pytest.fixture
def artefactos(carpeta, monkeypatch):
    """Escribe los tres archivos y sustituye keras y joblib, que leerían los binarios."""
    def preparar(meta=META, load_model=lambda ruta, compile: ModeloFalso()):
        for nombre in ml.ARCHIVOS:
            (carpeta / nombre).write_text(meta if isinstance(meta, str) else json.dumps(meta), encoding="utf-8")
        monkeypatch.setitem(sys.modules, "keras", SimpleNamespace(models=SimpleNamespace(load_model=load_model)))
        monkeypatch.setitem(sys.modules, "joblib", SimpleNamespace(load=lambda ruta: PreprocesadorFalso()))
        return carpeta

    return preparar
