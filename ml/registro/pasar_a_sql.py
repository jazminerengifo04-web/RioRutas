"""Revisa registro_viajes.xlsx y escribe cargar_viajes.sql para MySQL.

Uso: python pasar_a_sql.py [registro_viajes.xlsx] [cargar_viajes.sql]
"""

from __future__ import annotations

import argparse
import math
import sys
import unicodedata
from collections.abc import Iterator
from dataclasses import dataclass, replace
from datetime import date, datetime, time, timedelta
from pathlib import Path
from typing import Any
from zipfile import BadZipFile

from openpyxl import Workbook, load_workbook
from openpyxl.utils.exceptions import InvalidFileException

CARPETA = Path(__file__).resolve().parent
META = 300  # viajes que pide la T07
VELOCIDAD_KMH = (1, 80)  # la misma regla del cuaderno
DISTANCIA_KM = (1, 3000)
FILAS_PARA_ENCABEZADO = 10
SEGUNDOS_DIA = 86_400
SIN_NOMBRE = "Sin nombre"

COLUMNAS_RUTAS = {
    "origen": "Origen",
    "destino": "Destino",
    "sentido": "Sentido",
    "distancia_km": "Distancia (km)",
    "fuente_distancia": "Fuente de la distancia",
}
COLUMNAS_VIAJES = {
    "origen": "Origen",
    "destino": "Destino",
    "tipo": "Tipo",
    "embarcacion": "Nombre de la embarcación",
    "fecha_salida": "Fecha de salida",
    "hora_salida": "Hora de salida",
    "fecha_llegada": "Fecha de llegada",
    "hora_llegada": "Hora de llegada",
    "temporada": "Temporada",
    "fuente": "Cómo se supo",
}
OPCIONALES = {"embarcacion", "fuente_distancia"}
LARGOS = {"origen": 60, "destino": 60, "embarcacion": 80, "fuente_distancia": 200}
OPCIONES = {
    "sentido": ("surcada", "bajada"),
    "tipo": ("lancha", "rapido", "ferry"),
    "temporada": ("creciente", "vaciante"),
    "fuente": (
        "Lo viajé",
        "Boleto o ticket",
        "Chat o foto con hora",
        "Me lo contaron",
        "Registro de la empresa",
    ),
}

Fila = dict[str, Any]
Par = tuple[str, str]


class RegistroInvalido(Exception):
    """La plantilla tiene errores. Los trae todos, para corregirlos de una vez."""

    def __init__(self, errores: list[str]) -> None:
        super().__init__("\n".join(errores))
        self.errores = errores


@dataclass(frozen=True)
class Ruta:
    origen: str
    destino: str
    sentido: str
    distancia_km: float
    fuente_distancia: str


@dataclass(frozen=True)
class Viaje:
    ruta: Ruta
    tipo: str
    embarcacion: str
    temporada: str
    salida: datetime
    llegada: datetime
    fuente: str


@dataclass(frozen=True)
class Registro:
    rutas: list[Ruta]
    viajes: list[Viaje]
    sin_llegada: int


# --- Leer celdas ---------------------------------------------------------


def leer_texto(valor: Any) -> str:
    if isinstance(valor, float) and valor.is_integer():
        valor = int(valor)
    return " ".join(str(valor).split()) if valor is not None else ""


def clave(valor: Any) -> str:
    """Sin tildes ni mayúsculas, como compara MySQL 8."""
    partes = unicodedata.normalize("NFD", leer_texto(valor).casefold())
    return "".join(letra for letra in partes if not unicodedata.combining(letra))


def leer_numero(valor: Any) -> float | None:
    if isinstance(valor, bool):
        return None
    try:
        numero = float(leer_texto(valor).replace(",", "."))
    except ValueError:
        return None
    return numero if math.isfinite(numero) else None


def leer_fecha(valor: Any) -> date | None:
    if isinstance(valor, datetime):
        return valor.date()
    if isinstance(valor, date):
        return valor
    return _leer_formato(valor, ("%d/%m/%Y", "%Y-%m-%d"), datetime.date)


def leer_hora(valor: Any) -> time | None:
    if isinstance(valor, datetime):
        return valor.time()
    if isinstance(valor, time):
        return valor
    if isinstance(valor, timedelta):
        return _hora_de_segundos(valor.total_seconds())
    if isinstance(valor, (int, float)) and not isinstance(valor, bool):
        return _hora_de_segundos(valor * SEGUNDOS_DIA)
    return _leer_formato(valor, ("%H:%M", "%H:%M:%S"), datetime.time)


def _hora_de_segundos(segundos: float) -> time | None:
    if not 0 <= segundos < SEGUNDOS_DIA:
        return None
    return (datetime.min + timedelta(seconds=min(round(segundos), SEGUNDOS_DIA - 1))).time()


def _leer_formato(valor: Any, formatos: tuple[str, ...], parte: Any) -> Any:
    if not isinstance(valor, str):
        return None
    for formato in formatos:
        try:
            return parte(datetime.strptime(valor.strip(), formato))
        except ValueError:
            continue
    return None


def unir(fecha: date, hora: time) -> datetime:
    """Fecha y hora juntas, al minuto más cercano."""
    exacto = datetime.combine(fecha, hora) + timedelta(seconds=30)
    return exacto.replace(second=0, microsecond=0)


def _decimal(valor: float) -> str:
    return f"{round(valor, 1):g}".replace(".", ",")


# --- Leer hojas ----------------------------------------------------------


def leer_hoja(libro: Workbook, nombre: str, columnas: dict[str, str]) -> Iterator[tuple[int, Fila]]:
    """Las filas con datos. El encabezado se busca por sus nombres."""
    if nombre not in libro.sheetnames:
        raise RegistroInvalido([f"Falta la hoja {nombre}."])
    hoja = libro[nombre]
    encabezado, posiciones = _buscar_encabezado(hoja, nombre, columnas)
    for numero, celdas in enumerate(
        hoja.iter_rows(min_row=encabezado + 1, values_only=True), start=encabezado + 1
    ):
        fila = {columna: celdas[i] for columna, i in posiciones.items()}
        if any(leer_texto(valor) for valor in fila.values()):
            yield numero, fila


def _buscar_encabezado(hoja: Any, nombre: str, columnas: dict[str, str]) -> tuple[int, dict[str, int]]:
    mejor: dict[str, int] = {}
    for numero, celdas in enumerate(
        hoja.iter_rows(max_row=FILAS_PARA_ENCABEZADO, values_only=True), start=1
    ):
        lugar = {clave(celda): i for i, celda in enumerate(celdas)}
        posiciones = {c: lugar[clave(titulo)] for c, titulo in columnas.items() if clave(titulo) in lugar}
        if len(posiciones) == len(columnas):
            return numero, posiciones
        mejor = max(mejor, posiciones, key=len)
    faltan = ", ".join(titulo for columna, titulo in columnas.items() if columna not in mejor)
    raise RegistroInvalido([f"En la hoja {nombre} falta la columna: {faltan}."])


def _revisar_fila(fila: Fila, columnas: dict[str, str]) -> tuple[Fila, list[str]]:
    """Lo que vale igual en las dos hojas: vacíos, largos y opciones."""
    textos = {columna: leer_texto(valor) for columna, valor in fila.items()}
    faltan = [columnas[c] for c, texto in textos.items() if not texto and c not in OPCIONALES]
    if faltan:
        return textos, [f"falta {', '.join(faltan)}."]
    errores = [
        f"{columnas[c]} tiene más de {largo} caracteres."
        for c, largo in LARGOS.items()
        if len(textos.get(c, "")) > largo
    ]
    limpios = dict(textos)
    for columna, opciones in OPCIONES.items():
        if columna not in textos:
            continue
        elegida = next((o for o in opciones if clave(o) == clave(textos[columna])), None)
        if elegida is None:
            lista = f"{', '.join(opciones[:-1])} o {opciones[-1]}"
            errores.append(f"{columnas[columna]} debe ser {lista}.")
        limpios[columna] = elegida
    return limpios, errores


def leer_rutas(libro: Workbook) -> tuple[dict[Par, Ruta], set[Par], list[str]]:
    """Las rutas válidas, las claves ya vistas (aunque tengan errores) y los errores."""
    rutas: dict[Par, Ruta] = {}
    vistas: dict[Par, int] = {}
    errores: list[str] = []
    for numero, fila in leer_hoja(libro, "Rutas", COLUMNAS_RUTAS):
        datos, propios = _revisar_fila(fila, COLUMNAS_RUTAS)
        par = (clave(datos["origen"]), clave(datos["destino"]))
        distancia = leer_numero(fila["distancia_km"])
        if not propios:
            propios = _revisar_ruta(datos, par, distancia, vistas)
        vistas = {**vistas, par: vistas.get(par, numero)}
        errores += [f"Rutas, fila {numero}: {error}" for error in propios]
        if not propios:
            rutas[par] = Ruta(
                datos["origen"], datos["destino"], datos["sentido"], distancia, datos["fuente_distancia"]
            )
    return rutas, set(vistas), errores


def _revisar_ruta(datos: Fila, par: Par, distancia: float | None, vistas: dict[Par, int]) -> list[str]:
    errores = []
    if par[0] == par[1]:
        errores.append("el origen y el destino son iguales.")
    if distancia is None or not DISTANCIA_KM[0] <= distancia <= DISTANCIA_KM[1]:
        errores.append(
            f"Distancia (km) debe ser un número entre {DISTANCIA_KM[0]} y {DISTANCIA_KM[1]}."
        )
    if par in vistas:
        errores.append(
            f"la ruta {datos['origen']} - {datos['destino']} ya está en la fila {vistas[par]}."
        )
    return errores


def leer_viajes(
    libro: Workbook, rutas: dict[Par, Ruta], conocidas: set[Par], ahora: datetime
) -> tuple[list[Viaje], int, list[str]]:
    viajes: list[Viaje] = []
    errores: list[str] = []
    filas: dict[tuple, int] = {}
    nombres: dict[str, str] = {}
    sin_llegada = 0
    for numero, fila in leer_hoja(libro, "Viajes", COLUMNAS_VIAJES):
        if not leer_texto(fila["fecha_llegada"]) and not leer_texto(fila["hora_llegada"]):
            sin_llegada += 1
            continue
        viaje, propios = _leer_viaje(fila, rutas, conocidas, ahora)
        if viaje is not None:
            nombre = nombres.setdefault(clave(viaje.embarcacion), viaje.embarcacion)
            viaje = replace(viaje, embarcacion=nombre)
            llave = (viaje.ruta, clave(nombre), viaje.tipo, viaje.salida)
            if llave in filas:
                propios = [
                    f"repite la fila {filas[llave]} (misma ruta, embarcación y salida). "
                    "Si son dos embarcaciones distintas, escribe sus nombres."
                ]
            else:
                filas[llave] = numero
                viajes.append(viaje)
        errores += [f"Viajes, fila {numero}: {error}" for error in propios]
    return viajes, sin_llegada, errores


def _leer_viaje(
    fila: Fila, rutas: dict[Par, Ruta], conocidas: set[Par], ahora: datetime
) -> tuple[Viaje | None, list[str]]:
    datos, errores = _revisar_fila(fila, COLUMNAS_VIAJES)
    if errores:
        return None, errores
    partes = {
        "fecha_salida": leer_fecha(fila["fecha_salida"]),
        "hora_salida": leer_hora(fila["hora_salida"]),
        "fecha_llegada": leer_fecha(fila["fecha_llegada"]),
        "hora_llegada": leer_hora(fila["hora_llegada"]),
    }
    raras = [COLUMNAS_VIAJES[c] for c, valor in partes.items() if valor is None]
    if raras:
        return None, [f"{', '.join(raras)} no se entiende. Usa dd/mm/aaaa y HH:MM."]
    par = (clave(datos["origen"]), clave(datos["destino"]))
    if par not in rutas:
        ajena = f"la ruta {datos['origen']} - {datos['destino']} no está en la hoja Rutas."
        return None, [] if par in conocidas else [ajena]
    salida = unir(partes["fecha_salida"], partes["hora_salida"])
    llegada = unir(partes["fecha_llegada"], partes["hora_llegada"])
    problema = _revisar_horas(salida, llegada, rutas[par].distancia_km, ahora)
    if problema:
        return None, [problema]
    nombre = datos["embarcacion"] or SIN_NOMBRE
    viaje = Viaje(rutas[par], datos["tipo"], nombre, datos["temporada"], salida, llegada, datos["fuente"])
    return viaje, []


def _revisar_horas(salida: datetime, llegada: datetime, km: float, ahora: datetime) -> str:
    if llegada <= salida:
        return "la llegada debe ser posterior a la salida."
    if llegada > ahora:
        return "la llegada está en el futuro. Solo van viajes que ya ocurrieron."
    velocidad = km / ((llegada - salida) / timedelta(hours=1))
    if VELOCIDAD_KMH[0] <= velocidad <= VELOCIDAD_KMH[1]:
        return ""
    return f"saldría a {_decimal(velocidad)} km/h. Revisa las fechas, las horas o la distancia."


def leer_registro(libro: Workbook, ahora: datetime) -> Registro:
    rutas, conocidas, errores_rutas = leer_rutas(libro)
    viajes, sin_llegada, errores_viajes = leer_viajes(libro, rutas, conocidas, ahora)
    errores = errores_rutas + errores_viajes
    if errores:
        raise RegistroInvalido(errores)
    if not viajes:
        raise RegistroInvalido(["No hay ningún viaje completo en la hoja Viajes."])
    return Registro(list(rutas.values()), viajes, sin_llegada)


# --- Escribir SQL --------------------------------------------------------


def _sql(valor: Any) -> str:
    if isinstance(valor, datetime):
        return f"'{valor:%Y-%m-%d %H:%M:%S}'"
    if isinstance(valor, float):
        return f"{valor:.1f}"
    if not valor:
        return "NULL"
    escapado = valor.replace("\\", "\\\\").replace("'", "''")
    return f"'{escapado}'"


def _sql_ruta(ruta: Ruta) -> str:
    km, fuente = _sql(ruta.distancia_km), _sql(ruta.fuente_distancia)
    return (
        "INSERT INTO ruta (origen, destino, distancia_km, fuente_distancia)\n"
        f"VALUES ({_sql(ruta.origen)}, {_sql(ruta.destino)}, {km}, {fuente})\n"
        f"ON DUPLICATE KEY UPDATE distancia_km = {km}, fuente_distancia = {fuente};"
    )


def _sql_embarcacion(nombre: str, tipo: str) -> str:
    return (
        f"INSERT INTO embarcacion (nombre, tipo) VALUES ({_sql(nombre)}, {_sql(tipo)})\n"
        "ON DUPLICATE KEY UPDATE tipo = tipo;"
    )


def _sql_viaje(viaje: Viaje) -> str:
    ruta = viaje.ruta
    sentido, temporada = _sql(ruta.sentido), _sql(viaje.temporada)
    llegada, fuente = _sql(viaje.llegada), _sql(viaje.fuente)
    return (
        "INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)\n"
        f"SELECT r.id, e.id, {sentido}, {temporada}, {_sql(viaje.salida)}, {llegada}, {fuente}\n"
        "FROM ruta AS r CROSS JOIN embarcacion AS e\n"
        f"WHERE r.origen = {_sql(ruta.origen)} AND r.destino = {_sql(ruta.destino)}\n"
        f"  AND e.nombre = {_sql(viaje.embarcacion)} AND e.tipo = {_sql(viaje.tipo)}\n"
        f"ON DUPLICATE KEY UPDATE sentido = {sentido}, temporada = {temporada}, "
        f"llegada = {llegada}, fuente = {fuente};"
    )


def crear_sql(registro: Registro, base: str = "riorutas") -> str:
    embarcaciones = dict.fromkeys((viaje.embarcacion, viaje.tipo) for viaje in registro.viajes)
    return "\n\n".join(
        [
            "-- Generado por pasar_a_sql.py. Para corregir algo, cambia la plantilla y vuelve a generarlo.",
            f"SET NAMES utf8mb4;\nUSE {base};\nSTART TRANSACTION;",
            *(_sql_ruta(ruta) for ruta in registro.rutas),
            *(_sql_embarcacion(*embarcacion) for embarcacion in embarcaciones),
            *(_sql_viaje(viaje) for viaje in registro.viajes),
            "COMMIT;",
            "SELECT COUNT(*) AS viajes_completos FROM viaje WHERE llegada IS NOT NULL;\n",
        ]
    )


def _abrir(archivo: Path) -> Workbook:
    try:
        return load_workbook(archivo, data_only=True)
    except (OSError, InvalidFileException, BadZipFile, KeyError, ValueError) as causa:
        raise RegistroInvalido([f"No se pudo abrir {archivo}. Debe ser un archivo .xlsx."]) from causa


def main(argumentos: list[str] | None = None) -> int:
    opciones = argparse.ArgumentParser(description="Revisa la plantilla y escribe el SQL para MySQL.")
    opciones.add_argument("plantilla", nargs="?", type=Path, default=CARPETA / "registro_viajes.xlsx")
    opciones.add_argument("sql", nargs="?", type=Path, default=CARPETA / "cargar_viajes.sql")
    rutas = opciones.parse_args(argumentos)
    try:
        registro = leer_registro(_abrir(rutas.plantilla), datetime.now())
    except RegistroInvalido as error:
        print(f"{error}\n\nNo se escribió {rutas.sql.name}. Corrige la plantilla.", file=sys.stderr)
        return 1
    rutas.sql.write_text(crear_sql(registro), encoding="utf-8", newline="\n")
    completos = len(registro.viajes)
    print(f"Viajes completos: {completos} | Sin llegada todavía: {registro.sin_llegada}")
    if completos < META:
        print(f"Faltan {META - completos} para llegar a {META}.")
    print(f"Ejecuta {rutas.sql.name} en MySQL Workbench.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
