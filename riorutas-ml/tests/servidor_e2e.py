"""API real con un modelo falso, para las pruebas de extremo a extremo del frontend.

Uso: python tests/servidor_e2e.py [puerto]
"""
import os
import sys
from pathlib import Path

import numpy as np

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
os.environ.setdefault("DJANGO_SETTINGS_MODULE", "config.settings")

from django.core.management import execute_from_command_line  # noqa: E402

from prediccion import ml  # noqa: E402

PUERTO = "8001"
VELOCIDAD_KMH = {"surcada": 20, "bajada": 32}
META = {
    "version": "e2e",
    "mae_test": 1.25,
    "mae_base": 6.0,
    "filas": 320,
    "filas_prueba": 64,
    "rutas": [
        {"origen": "iquitos", "destino": "requena", "distancia_km": 160.5, "sentidos": ["surcada"]},
        {"origen": "requena", "destino": "iquitos", "distancia_km": 160.5, "sentidos": ["bajada"]},
    ],
}


class ModeloFalso:
    def predict(self, viajes, verbose=0):
        viaje = viajes.iloc[0]
        return np.array([[viaje["distancia_km"] / VELOCIDAD_KMH[viaje["sentido"]]]])


class PreprocesadorFalso:
    def transform(self, viajes):
        return viajes


if __name__ == "__main__":
    ml.cargar = lambda: (ModeloFalso(), PreprocesadorFalso(), META)
    puerto = sys.argv[1] if len(sys.argv) > 1 else PUERTO
    execute_from_command_line(["manage.py", "runserver", puerto, "--noreload"])
