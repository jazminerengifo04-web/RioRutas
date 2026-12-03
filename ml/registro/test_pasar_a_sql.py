"""Pruebas de pasar_a_sql.py. Los viajes de aquí son inventados y solo sirven para probar."""
from datetime import date, datetime, time, timedelta

import pytest
from openpyxl import Workbook, load_workbook

import pasar_a_sql as p

AHORA = datetime(2026, 12, 1, 12, 0)
RUTA = ["Iquitos", "Requena", "surcada", 160, "Guía de la T07"]
VIAJE = [
    "Iquitos", "Requena", "rapido", "Nave A",
    date(2026, 11, 20), time(6, 15), date(2026, 11, 20), time(17, 45),
    "vaciante", "Lo viajé",
]


def cambiar(base, **cambios):
    columnas = list(p.COLUMNAS_VIAJES if len(base) == len(VIAJE) else p.COLUMNAS_RUTAS)
    return [cambios.get(columna, valor) for columna, valor in zip(columnas, base)]


def crear_libro(viajes=(VIAJE,), rutas=(RUTA,)):
    libro = Workbook()
    hoja = libro.active
    hoja.title = "Rutas"
    hoja.append(["Rutas"])
    hoja.append(list(p.COLUMNAS_RUTAS.values()))
    for fila in rutas:
        hoja.append(fila)
    hoja = libro.create_sheet("Viajes")
    hoja.append(["Viajes"])
    hoja.append([*p.COLUMNAS_VIAJES.values(), "Horas", "Revisar"])
    for fila in viajes:
        hoja.append(fila)
    return libro


def leer(**hojas):
    return p.leer_registro(crear_libro(**hojas), AHORA)


def errores(**hojas):
    with pytest.raises(p.RegistroInvalido) as caso:
        leer(**hojas)
    return caso.value.errores


def test_lee_un_viaje_completo():
    registro = leer()

    assert registro.rutas == [p.Ruta("Iquitos", "Requena", "surcada", 160.0, "Guía de la T07")]
    [viaje] = registro.viajes
    assert viaje.ruta is registro.rutas[0]
    assert (viaje.tipo, viaje.embarcacion, viaje.temporada) == ("rapido", "Nave A", "vaciante")
    assert viaje.salida == datetime(2026, 11, 20, 6, 15)
    assert viaje.llegada == datetime(2026, 11, 20, 17, 45)
    assert viaje.fuente == "Lo viajé"


def test_acepta_mayusculas_tildes_y_espacios_de_mas():
    fila = cambiar(VIAJE, origen="  IQUITOS ", destino="requena", tipo="Rápido", temporada="Vaciante", fuente="lo viaje")

    [viaje] = leer(viajes=[fila]).viajes

    assert (viaje.ruta.origen, viaje.ruta.destino) == ("Iquitos", "Requena")
    assert (viaje.tipo, viaje.temporada, viaje.fuente) == ("rapido", "vaciante", "Lo viajé")


def test_sin_nombre_de_embarcacion_usa_uno_generico():
    [viaje] = leer(viajes=[cambiar(VIAJE, embarcacion=None)]).viajes
    assert viaje.embarcacion == "Sin nombre"


def test_un_nombre_numerico_de_embarcacion_queda_como_texto():
    [viaje] = leer(viajes=[cambiar(VIAJE, embarcacion=3.0)]).viajes
    assert viaje.embarcacion == "3"


def test_la_misma_embarcacion_conserva_la_primera_escritura():
    otra = cambiar(VIAJE, embarcacion="NAVE A", fecha_salida=date(2026, 11, 22), fecha_llegada=date(2026, 11, 22))
    assert {viaje.embarcacion for viaje in leer(viajes=[VIAJE, otra]).viajes} == {"Nave A"}


def test_omite_filas_vacias_y_cuenta_las_que_no_llegaron():
    en_camino = cambiar(VIAJE, embarcacion="Nave B", fecha_llegada=None, hora_llegada=None)

    registro = leer(viajes=[[None] * len(VIAJE), VIAJE, en_camino])

    assert len(registro.viajes) == 1
    assert registro.sin_llegada == 1


def test_una_fila_con_formulas_pero_sin_datos_no_cuenta():
    vacia = [None] * len(VIAJE) + ["", "Revisar"]
    assert len(leer(viajes=[VIAJE, vacia]).viajes) == 1


@pytest.mark.parametrize("columna, encabezado", [
    ("origen", "Origen"), ("tipo", "Tipo"), ("hora_salida", "Hora de salida"),
    ("hora_llegada", "Hora de llegada"), ("temporada", "Temporada"), ("fuente", "Cómo se supo"),
])
def test_dice_que_falta_y_en_que_fila(columna, encabezado):
    [error] = errores(viajes=[cambiar(VIAJE, **{columna: None})])
    assert error == f"Viajes, fila 3: falta {encabezado}."


def test_junta_todos_los_errores():
    malos = [cambiar(VIAJE, tipo="canoa"), cambiar(VIAJE, temporada=None)]
    assert [error.split(":")[0] for error in errores(viajes=malos)] == ["Viajes, fila 3", "Viajes, fila 4"]


@pytest.mark.parametrize("cambios, parte", [
    ({"tipo": "canoa"}, "Tipo debe ser lancha, rapido o ferry"),
    ({"temporada": "verano"}, "Temporada debe ser creciente o vaciante"),
    ({"fuente": "internet"}, "Cómo se supo debe ser"),
    ({"fecha_salida": "ayer"}, "Fecha de salida no se entiende"),
    ({"hora_llegada": "en la tarde"}, "Hora de llegada no se entiende"),
    ({"hora_llegada": time(6, 15)}, "la llegada debe ser posterior a la salida"),
    ({"hora_llegada": time(6, 45)}, "320 km/h"),
    ({"fecha_llegada": date(2026, 11, 30), "fecha_salida": date(2026, 11, 1)}, "0,2 km/h"),
    ({"fecha_salida": date(2026, 12, 1), "fecha_llegada": date(2026, 12, 1)}, "está en el futuro"),
    ({"destino": "Nauta"}, "la ruta Iquitos - Nauta no está en la hoja Rutas"),
    ({"embarcacion": "x" * 81}, "Nombre de la embarcación tiene más de 80 caracteres"),
])
def test_rechaza_un_viaje_mal_llenado(cambios, parte):
    [error] = errores(viajes=[cambiar(VIAJE, **cambios)])
    assert error.startswith("Viajes, fila 3:") and parte in error


def test_rechaza_dos_veces_el_mismo_viaje():
    [error] = errores(viajes=[VIAJE, cambiar(VIAJE, embarcacion="nave a")])
    assert error.startswith("Viajes, fila 4: repite la fila 3")


@pytest.mark.parametrize("cambios, parte", [
    ({"origen": None}, "falta Origen"),
    ({"sentido": "abajo"}, "Sentido debe ser surcada o bajada"),
    ({"distancia_km": "lejos"}, "Distancia (km) debe ser un número entre 1 y 3000"),
    ({"distancia_km": 0}, "Distancia (km) debe ser un número entre 1 y 3000"),
    ({"distancia_km": True}, "Distancia (km) debe ser un número entre 1 y 3000"),
    ({"destino": "iquitos"}, "el origen y el destino son iguales"),
    ({"origen": "x" * 61}, "Origen tiene más de 60 caracteres"),
])
def test_rechaza_una_ruta_mal_llenada(cambios, parte):
    caso = errores(rutas=[RUTA, cambiar(RUTA, **cambios)])
    assert any(error.startswith("Rutas, fila 4:") and parte in error for error in caso)


def test_un_error_en_la_ruta_no_se_repite_en_cada_viaje():
    [error] = errores(rutas=[cambiar(RUTA, distancia_km=None)], viajes=[VIAJE, cambiar(VIAJE, embarcacion="Nave B")])
    assert error == "Rutas, fila 3: falta Distancia (km)."


def test_rechaza_una_ruta_repetida():
    [error] = errores(rutas=[RUTA, cambiar(RUTA, origen="IQUITOS")])
    assert error == "Rutas, fila 4: la ruta IQUITOS - Requena ya está en la fila 3."


def test_acepta_distancia_con_coma_decimal():
    assert leer(rutas=[cambiar(RUTA, distancia_km="160,5")]).rutas[0].distancia_km == 160.5


def test_sin_viajes_completos_lo_dice():
    assert errores(viajes=[]) == ["No hay ningún viaje completo en la hoja Viajes."]


def test_falta_una_hoja_o_una_columna():
    libro = crear_libro()
    del libro["Rutas"]
    with pytest.raises(p.RegistroInvalido, match="Falta la hoja Rutas"):
        p.leer_registro(libro, AHORA)

    libro = crear_libro()
    libro["Viajes"]["I2"] = "Otra cosa"
    with pytest.raises(p.RegistroInvalido, match="Temporada"):
        p.leer_registro(libro, AHORA)


@pytest.mark.parametrize("valor", [
    date(2026, 11, 20), datetime(2026, 11, 20, 0, 0), "20/11/2026", "2026-11-20", " 20/11/2026 ",
])
def test_entiende_varias_formas_de_fecha(valor):
    assert p.leer_fecha(valor) == date(2026, 11, 20)


@pytest.mark.parametrize("valor", [
    time(6, 15), datetime(1899, 12, 30, 6, 15), timedelta(hours=6, minutes=15), 6.25 / 24, "6:15", "06:15", "06:15:00",
])
def test_entiende_varias_formas_de_hora(valor):
    assert p.unir(date(2026, 11, 20), p.leer_hora(valor)) == datetime(2026, 11, 20, 6, 15)


@pytest.mark.parametrize("valor", [None, "", "25:00", 1.5, -0.1, timedelta(days=1), True])
def test_no_adivina_horas_invalidas(valor):
    assert p.leer_hora(valor) is None


@pytest.mark.parametrize("valor", [None, "", "31/02/2026", "11-20-2026", 46000, True])
def test_no_adivina_fechas_invalidas(valor):
    assert p.leer_fecha(valor) is None


def test_el_sql_inserta_y_actualiza_sin_duplicar():
    sql = p.crear_sql(leer())

    assert sql.index("START TRANSACTION;") < sql.index("INSERT INTO ruta") < sql.index("INSERT INTO embarcacion")
    assert sql.index("INSERT INTO embarcacion") < sql.index("INSERT INTO viaje") < sql.index("COMMIT;")
    assert "'2026-11-20 06:15:00', '2026-11-20 17:45:00', 'Lo viajé'" in sql
    assert sql.count("ON DUPLICATE KEY UPDATE") == 3
    assert "DELETE" not in sql and "DROP" not in sql


def test_el_sql_puede_ir_a_otra_base():
    sql = p.crear_sql(leer(), base="riorutas_simulado")
    assert "USE riorutas_simulado;" in sql and "USE riorutas;" not in sql


def test_la_plantilla_no_deja_marcar_un_viaje_como_simulado():
    [error] = errores(viajes=[cambiar(VIAJE, fuente="Simulado")])
    assert "Cómo se supo debe ser" in error


def test_el_sql_escapa_comillas_y_barras():
    sql = p.crear_sql(leer(viajes=[cambiar(VIAJE, embarcacion="O'Higgins \\ II'); DROP TABLE viaje; --")]))
    assert r"'O''Higgins \\ II''); DROP TABLE viaje; --'" in sql


def test_el_sql_no_repite_embarcaciones():
    otro = cambiar(VIAJE, fecha_salida=date(2026, 11, 22), fecha_llegada=date(2026, 11, 22))
    sql = p.crear_sql(leer(viajes=[VIAJE, otro]))
    assert sql.count("INSERT INTO embarcacion") == 1
    assert sql.count("INSERT INTO viaje") == 2


def test_el_programa_escribe_el_sql_y_avisa_cuantos_faltan(tmp_path, capsys):
    origen, destino = tmp_path / "registro.xlsx", tmp_path / "cargar.sql"
    crear_libro().save(origen)

    assert p.main([str(origen), str(destino)]) == 0

    assert "INSERT INTO viaje" in destino.read_text(encoding="utf-8")
    salida = capsys.readouterr().out
    assert "Viajes completos: 1" in salida and "Faltan 299" in salida


def test_con_errores_no_escribe_nada(tmp_path, capsys):
    origen, destino = tmp_path / "registro.xlsx", tmp_path / "cargar.sql"
    crear_libro(viajes=[cambiar(VIAJE, tipo="canoa")]).save(origen)

    assert p.main([str(origen), str(destino)]) == 1

    assert not destino.exists()
    assert "fila 3" in capsys.readouterr().err


@pytest.mark.parametrize("contenido", [None, b"no soy un excel"])
def test_un_archivo_que_no_se_puede_abrir(tmp_path, capsys, contenido):
    origen = tmp_path / "registro.xlsx"
    if contenido is not None:
        origen.write_bytes(contenido)

    assert p.main([str(origen), str(tmp_path / "cargar.sql")]) == 1
    assert "No se pudo abrir" in capsys.readouterr().err


def test_la_plantilla_entregada_tiene_las_columnas_y_ningun_viaje():
    libro = load_workbook(p.CARPETA / "registro_viajes.xlsx", data_only=True)
    with pytest.raises(p.RegistroInvalido) as caso:
        p.leer_registro(libro, AHORA)
    assert caso.value.errores == ["No hay ningún viaje completo en la hoja Viajes."]


def test_la_plantilla_entregada_se_puede_llenar(tmp_path):
    libro = load_workbook(p.CARPETA / "registro_viajes.xlsx")
    for nombre, columnas, valores in (("Rutas", p.COLUMNAS_RUTAS, RUTA), ("Viajes", p.COLUMNAS_VIAJES, VIAJE)):
        hoja = libro[nombre]
        fila = next(f for f in hoja.iter_rows() if f[0].value == next(iter(columnas.values())))[0].row + 1
        for columna, valor in enumerate(valores, start=1):
            hoja.cell(fila, columna, valor)
    libro.save(tmp_path / "lleno.xlsx")

    registro = p.leer_registro(load_workbook(tmp_path / "lleno.xlsx", data_only=True), AHORA)

    assert len(registro.viajes) == 1
