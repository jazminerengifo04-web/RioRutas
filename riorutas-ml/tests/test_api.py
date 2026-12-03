"""Contrato HTTP de la API. El modelo se reemplaza por un doble: no hace falta TensorFlow."""
import sys

import pytest
from rest_framework.throttling import SimpleRateThrottle

from .conftest import META

VIAJE = {
    "origen": "Iquitos",
    "destino": "Requena",
    "tipo_embarcacion": "rapido",
    "sentido": "surcada",
    "temporada": "vaciante",
    "distancia_km": 160,
}


def predecir(cliente, **cambios):
    return cliente.post("/api/predecir/", {**VIAJE, **cambios}, format="json")


class TestEstimacion:
    def test_responde_horas_margen_y_version(self, cliente, con_modelo):
        con_modelo()
        respuesta = predecir(cliente)
        assert respuesta.status_code == 200
        assert respuesta.json() == {"horas_estimadas": 11.5, "mae_horas": 1.83, "version_modelo": "1.0"}

    def test_declara_si_el_modelo_se_entreno_con_datos_simulados(self, cliente, con_modelo):
        con_modelo(meta={**META, "datos": "simulados"})
        assert predecir(cliente).json()["datos"] == "simulados"
        assert cliente.get("/api/modelo/").json()["datos"] == "simulados"

    def test_con_datos_reales_no_agrega_nada_a_la_respuesta(self, cliente, con_modelo):
        con_modelo(meta={**META, "datos": "reales"})
        assert "datos" not in predecir(cliente).json()

    def test_normaliza_puertos_antes_de_predecir(self, cliente, con_modelo):
        prep = con_modelo()
        assert predecir(cliente, origen="  IQUITOS ", destino="requena").status_code == 200
        assert prep.recibido.iloc[0]["origen"] == "iquitos"
        assert prep.recibido.iloc[0]["destino"] == "requena"

    def test_usa_los_artefactos_de_la_carpeta(self, cliente, artefactos):
        artefactos()
        assert predecir(cliente).json()["horas_estimadas"] == 11.5

    @pytest.mark.parametrize("horas", [float("nan"), float("inf"), 0.0, -3.0])
    def test_502_si_el_modelo_produce_una_duracion_imposible(self, cliente, con_modelo, horas):
        con_modelo(horas=horas)
        respuesta = predecir(cliente)
        assert respuesta.status_code == 502
        assert "detail" in respuesta.json()


class TestValidacion:
    @pytest.mark.parametrize("campo", list(VIAJE))
    def test_400_si_falta_un_campo(self, cliente, con_modelo, campo):
        con_modelo()
        datos = {clave: valor for clave, valor in VIAJE.items() if clave != campo}
        respuesta = cliente.post("/api/predecir/", datos, format="json")
        assert respuesta.status_code == 400
        assert campo in respuesta.json()

    @pytest.mark.parametrize(("campo", "valor"), [
        ("tipo_embarcacion", "canoa"),
        ("sentido", "norte"),
        ("temporada", "verano"),
        ("distancia_km", 0),
        ("distancia_km", -5),
        ("distancia_km", 3001),
        ("distancia_km", "lejos"),
        ("distancia_km", "NaN"),
        ("distancia_km", "Infinity"),
        ("distancia_km", "-Infinity"),
        ("origen", ""),
        ("origen", "x" * 61),
    ])
    def test_400_si_un_valor_esta_fuera_de_las_opciones(self, cliente, con_modelo, campo, valor):
        con_modelo()
        respuesta = predecir(cliente, **{campo: valor})
        assert respuesta.status_code == 400
        assert campo in respuesta.json()

    def test_400_si_origen_y_destino_son_iguales(self, cliente, con_modelo):
        con_modelo()
        respuesta = predecir(cliente, destino=" iquitos")
        assert respuesta.status_code == 400
        assert "destino" in respuesta.json()

    @pytest.mark.parametrize("cuerpo", ["{mal", "[]", '"texto"', "null", "[" * 100_000], ids=lambda c: c[:8])
    def test_400_si_el_cuerpo_no_es_un_objeto_json(self, cliente, con_modelo, cuerpo):
        con_modelo()
        respuesta = cliente.post("/api/predecir/", cuerpo, content_type="application/json")
        assert respuesta.status_code == 400

    def test_400_con_ruta_que_el_modelo_no_vio(self, cliente, con_modelo):
        con_modelo()
        respuesta = predecir(cliente, destino="Caballococha")
        assert respuesta.status_code == 400
        assert "entrenamiento" in respuesta.json()["detail"]

    def test_datos_invalidos_responden_400_aunque_no_haya_modelo(self, cliente, carpeta):
        assert predecir(cliente, sentido="norte").status_code == 400


class TestSinModelo:
    def test_503_sin_artefactos_y_sin_estimacion_de_reserva(self, cliente, carpeta):
        respuesta = predecir(cliente)
        assert respuesta.status_code == 503
        assert list(respuesta.json()) == ["detail"]

    def test_503_en_info_modelo(self, cliente, carpeta):
        assert cliente.get("/api/modelo/").status_code == 503

    def test_503_si_los_archivos_estan_danados_sin_revelar_la_ruta(self, cliente, artefactos):
        carpeta = artefactos(meta="no es json")
        respuesta = predecir(cliente)
        assert respuesta.status_code == 503
        assert str(carpeta) not in respuesta.content.decode()

    @pytest.mark.parametrize("clave", ["rutas", "mae_test", "version"])
    def test_503_si_la_metadata_esta_incompleta(self, cliente, artefactos, clave):
        artefactos(meta={k: v for k, v in META.items() if k != clave})
        assert predecir(cliente).status_code == 503
        assert cliente.get("/api/modelo/").status_code == 503

    def test_503_si_keras_no_puede_abrir_el_modelo(self, cliente, artefactos):
        def fallar(ruta, compile):
            raise ValueError("versión distinta")

        artefactos(load_model=fallar)
        assert predecir(cliente).status_code == 503

    def test_503_si_tensorflow_no_esta_instalado(self, cliente, artefactos, monkeypatch):
        artefactos()
        monkeypatch.setitem(sys.modules, "keras", None)
        assert predecir(cliente).status_code == 503

    def test_se_recupera_cuando_llegan_los_artefactos(self, cliente, carpeta, artefactos):
        assert predecir(cliente).status_code == 503
        artefactos()
        assert predecir(cliente).status_code == 200


class TestServicio:
    def test_info_modelo_devuelve_metadata_con_rutas(self, cliente, con_modelo):
        con_modelo()
        respuesta = cliente.get("/api/modelo/")
        assert respuesta.status_code == 200
        assert respuesta.json() == META

    def test_responde_json_si_se_abre_en_el_navegador(self, cliente, con_modelo):
        con_modelo()
        respuesta = cliente.get("/api/modelo/", HTTP_ACCEPT="text/html,application/xhtml+xml,*/*;q=0.8")
        assert respuesta.status_code == 200
        assert respuesta.headers["content-type"] == "application/json"

    def test_ignora_credenciales_que_no_usa(self, cliente, con_modelo):
        con_modelo()
        respuesta = cliente.get("/api/modelo/", HTTP_AUTHORIZATION="Basic dXN1YXJpbzpjbGF2ZQ==")
        assert respuesta.status_code == 200

    def test_predecir_solo_acepta_post(self, cliente):
        assert cliente.get("/api/predecir/").status_code == 405

    def test_cors_permite_el_frontend_y_rechaza_otros_origenes(self, cliente, con_modelo):
        con_modelo()
        permitido = cliente.get("/api/modelo/", HTTP_ORIGIN="http://localhost:5173")
        ajeno = cliente.get("/api/modelo/", HTTP_ORIGIN="http://ejemplo.test")
        assert permitido.headers["access-control-allow-origin"] == "http://localhost:5173"
        assert "access-control-allow-origin" not in ajeno.headers

    def test_el_limite_no_se_elude_con_una_cabecera_falsa(self, cliente, con_modelo, monkeypatch):
        con_modelo()
        monkeypatch.setattr(SimpleRateThrottle, "THROTTLE_RATES", {"anon": "2/min"})
        estados = [
            cliente.get("/api/modelo/", HTTP_X_FORWARDED_FOR=f"10.0.0.{i}").status_code for i in range(3)
        ]
        assert estados == [200, 200, 429]

    def test_429_al_exceder_el_limite_de_consultas(self, cliente, con_modelo, monkeypatch):
        con_modelo()
        monkeypatch.setattr(SimpleRateThrottle, "THROTTLE_RATES", {"anon": "2/min"})
        estados = [cliente.get("/api/modelo/").status_code for _ in range(3)]
        assert estados == [200, 200, 429]
