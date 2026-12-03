import pytest

from config.settings import lista_entorno


@pytest.mark.parametrize(("valor", "esperado"), [
    ("localhost,127.0.0.1", ["localhost", "127.0.0.1"]),
    (" localhost , ejemplo.test ,", ["localhost", "ejemplo.test"]),
    ("", []),
])
def test_lista_entorno_descarta_espacios_y_vacios(monkeypatch, valor, esperado):
    monkeypatch.setenv("PRUEBA_LISTA", valor)
    assert lista_entorno("PRUEBA_LISTA", "defecto") == esperado


def test_lista_entorno_usa_el_valor_por_defecto(monkeypatch):
    monkeypatch.delenv("PRUEBA_LISTA", raising=False)
    assert lista_entorno("PRUEBA_LISTA", "a,b") == ["a", "b"]
