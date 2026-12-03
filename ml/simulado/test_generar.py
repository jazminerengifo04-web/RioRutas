import generar as g


def test_todos_los_viajes_se_declaran_simulados():
    viajes = g.crear_registro().viajes
    assert len(viajes) == g.CANTIDAD
    assert {viaje.fuente for viaje in viajes} == {"Simulado"}
    assert all(viaje.embarcacion.startswith("Simulada ") for viaje in viajes)


def test_van_a_una_base_aparte():
    sql = g.crear_sql()
    assert sql.startswith("-- DATOS SIMULADOS")
    assert "CREATE DATABASE IF NOT EXISTS riorutas_simulado" in sql
    assert "USE riorutas;" not in sql and "EXISTS riorutas " not in sql
    assert "DROP" not in sql and "DELETE" not in sql


def test_siempre_salen_los_mismos():
    assert g.crear_sql() == g.crear_sql()


def test_pasan_la_limpieza_del_cuaderno():
    minimo, maximo = g.registro.VELOCIDAD_KMH
    for viaje in g.crear_registro().viajes:
        horas = (viaje.llegada - viaje.salida).total_seconds() / 3600
        assert minimo <= viaje.ruta.distancia_km / horas <= maximo
        assert viaje.llegada.year <= 2026


def test_estan_todas_las_opciones():
    viajes = g.crear_registro().viajes
    assert {viaje.tipo for viaje in viajes} == {"lancha", "rapido", "ferry"}
    assert {viaje.temporada for viaje in viajes} == {"creciente", "vaciante"}
    assert {viaje.ruta.sentido for viaje in viajes} == {"surcada", "bajada"}


def test_bajar_es_mas_rapido_que_subir():
    azar = g.random.Random(1)
    medias = [
        sum(g.velocidad("rapido", sentido, "creciente", azar) for _ in range(500)) / 500
        for sentido in ("bajada", "surcada")
    ]
    assert abs(medias[0] / medias[1] - g.BAJADA_SOBRE_SURCADA.valor) < 0.05


def test_todo_parametro_dice_de_donde_sale():
    parametros = [km for km, _ in g.DISTANCIAS.values()] + list(g.VELOCIDADES.values())
    parametros += [g.BAJADA_SOBRE_SURCADA, g.VACIANTE, g.VARIACION]
    assert all(parametro.fuente for parametro in parametros)
    assert all(parametro.fuente.startswith("http") for parametro in parametros if parametro.publicado)
