"""Genera viajes SIMULADOS y los escribe como SQL para la base riorutas_simulado.

No son viajes reales. Van en una base aparte para que nunca se mezclen con los reales,
y cada uno queda con fuente = 'Simulado'.

Uso: python generar.py [simulado.sql]
"""

from __future__ import annotations

import random
import sys
from dataclasses import dataclass
from datetime import datetime, timedelta
from pathlib import Path

CARPETA = Path(__file__).resolve().parent
REGISTRO = CARPETA.parent / "registro"
sys.path.insert(0, str(REGISTRO))

import pasar_a_sql as registro  # noqa: E402

BASE = "riorutas_simulado"
FUENTE = "Simulado"
SEMILLA = 530
CANTIDAD = 400
DESDE, HASTA = datetime(2025, 12, 1), datetime(2026, 11, 25)


@dataclass(frozen=True)
class Parametro:
    valor: float
    publicado: bool
    fuente: str


TOURS = "http://perutoptours.com/index15lo_botes_deslizadores_lanchas_03.html"
PUBLITOURS = "https://publitours.com/iquitos-loreto/informacion-util-de-iquitos-loreto.html"
NAPO = "https://oa.upm.es/50856/1/TFM_LENNY_ALVARADO_PONCE.pdf"

# Destino desde Iquitos: kilómetros y sentido de ida.
DISTANCIAS = {
    "Nauta": (Parametro(115, True, TOURS), "surcada"),
    "Requena": (Parametro(157, True, TOURS), "surcada"),
    "Contamana": (Parametro(431, True, TOURS), "surcada"),
    "Yurimaguas": (Parametro(388, True, TOURS), "surcada"),
    "Caballococha": (Parametro(311, True, TOURS), "bajada"),
}

# Velocidad media sin corriente, en km/h.
VELOCIDADES = {
    "lancha": Parametro(
        6.5, False, f"mediana de km / horas de las cinco duraciones en lancha de {TOURS}"
    ),
    "rapido": Parametro(
        25, False, f"388 km en 12 a 15 h, Yurimaguas-Iquitos en deslizador ({PUBLITOURS}), sin la corriente"
    ),
    "ferry": Parametro(14, False, "no se encontró ningún dato: valor entre lancha y rápido"),
}

# Cuánto más rápido se baja que se sube.
BAJADA_SOBRE_SURCADA = Parametro(
    1.27, False, f"promedio de 72/58, 96/72 y 15/12 h, ida y vuelta en el río Napo ({NAPO}, tabla 13)"
)
VACIANTE = Parametro(0.92, False, "no se encontró ningún dato: 8 % más lento que en creciente")
VARIACION = Parametro(0.10, False, "no se encontró ningún dato: desviación de 10 % entre viajes")
# Vaciante de julio a noviembre (PUBLITOURS). Julio aparece en las dos temporadas: se toma como vaciante.
MESES_VACIANTE = range(7, 12)


def crear_rutas() -> list[registro.Ruta]:
    rutas = []
    for puerto, (km, ida) in DISTANCIAS.items():
        vuelta = "bajada" if ida == "surcada" else "surcada"
        rutas += [
            registro.Ruta("Iquitos", puerto, ida, float(km.valor), km.fuente),
            registro.Ruta(puerto, "Iquitos", vuelta, float(km.valor), km.fuente),
        ]
    return rutas


def velocidad(tipo: str, sentido: str, temporada: str, azar: random.Random) -> float:
    corriente = BAJADA_SOBRE_SURCADA.valor**0.5
    base = VELOCIDADES[tipo].valor * (corriente if sentido == "bajada" else 1 / corriente)
    base *= VACIANTE.valor if temporada == "vaciante" else 1
    return base * min(max(azar.gauss(1, VARIACION.valor), 0.7), 1.3)


def crear_viaje(ruta: registro.Ruta, azar: random.Random) -> registro.Viaje:
    minutos = int((HASTA - DESDE) / timedelta(minutes=1))
    salida = DESDE + timedelta(minutes=azar.randrange(minutos))
    temporada = "vaciante" if salida.month in MESES_VACIANTE else "creciente"
    tipo = azar.choice(sorted(VELOCIDADES))
    horas = ruta.distancia_km / velocidad(tipo, ruta.sentido, temporada, azar)
    llegada = salida + timedelta(minutes=round(horas * 60))
    return registro.Viaje(ruta, tipo, f"Simulada {azar.randint(1, 9)}", temporada, salida, llegada, FUENTE)


def crear_registro() -> registro.Registro:
    azar = random.Random(SEMILLA)
    rutas = crear_rutas()
    unicos: dict[tuple, registro.Viaje] = {}
    while len(unicos) < CANTIDAD:
        viaje = crear_viaje(azar.choice(rutas), azar)
        unicos[(viaje.ruta, viaje.embarcacion, viaje.tipo, viaje.salida)] = viaje
    return registro.Registro(rutas, list(unicos.values()), 0)


def crear_sql() -> str:
    tablas = (REGISTRO / "esquema.sql").read_text(encoding="utf-8")
    creacion = tablas[tablas.index("CREATE DATABASE") :].replace("riorutas", BASE)
    viajes = registro.crear_sql(crear_registro(), BASE).split("\n\n", 1)[1]
    return f"-- DATOS SIMULADOS por generar.py. No son viajes reales. Ver README.md.\n\n{creacion}\n{viajes}"


def main(argumentos: list[str]) -> int:
    destino = Path(argumentos[0]) if argumentos else CARPETA / "simulado.sql"
    destino.write_text(crear_sql(), encoding="utf-8", newline="\n")
    print(f"{CANTIDAD} viajes SIMULADOS en {destino.name}. No son viajes reales.")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
