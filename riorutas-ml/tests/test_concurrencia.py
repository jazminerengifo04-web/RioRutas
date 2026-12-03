"""runserver atiende cada petición en su propio hilo."""
import threading
import time

from prediccion import ml

from .conftest import META, ModeloFalso, PreprocesadorFalso

HILOS = 8


def en_paralelo(tarea):
    errores = []

    def ejecutar():
        try:
            tarea()
        except Exception as error:  # se informa en el hilo principal
            errores.append(error)

    hilos = [threading.Thread(target=ejecutar) for _ in range(HILOS)]
    for hilo in hilos:
        hilo.start()
    for hilo in hilos:
        hilo.join()
    assert errores == []


def test_el_modelo_se_carga_una_sola_vez(artefactos):
    cargas = []

    def cargar_lento(ruta, compile):
        cargas.append(ruta)
        time.sleep(0.05)
        return ModeloFalso()

    artefactos(load_model=cargar_lento)
    en_paralelo(ml.cargar)
    assert len(cargas) == 1


def test_las_predicciones_no_se_solapan(monkeypatch):
    dentro, solapes = [], []

    class ModeloQueVigila(ModeloFalso):
        def predict(self, variables, verbose=0):
            dentro.append(1)
            if len(dentro) > 1:
                solapes.append(1)
            time.sleep(0.01)
            dentro.pop()
            return super().predict(variables)

    modelo = ModeloQueVigila()
    monkeypatch.setattr(ml, "cargar", lambda: (modelo, PreprocesadorFalso(), META))
    viaje = {"origen": "iquitos", "destino": "requena"}
    en_paralelo(lambda: ml.predecir(viaje))
    assert solapes == []
