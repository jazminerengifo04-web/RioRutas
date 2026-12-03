from rest_framework.decorators import api_view
from rest_framework.response import Response

from . import ml
from .serializers import ViajeSerializer


def respuesta_error(error, estado):
    return Response({"detail": str(error)}, status=estado)


@api_view(["POST"])
def predecir(request):
    viaje = ViajeSerializer(data=request.data)
    viaje.is_valid(raise_exception=True)  # responde 400 con el campo que falló
    try:
        horas, meta = ml.predecir(viaje.validated_data)
    except ml.RutaDesconocida as error:
        return respuesta_error(error, 400)
    except ml.PrediccionInvalida as error:
        return respuesta_error(error, 502)
    except ml.ModeloNoDisponible as error:
        return respuesta_error(error, 503)
    respuesta = {
        "horas_estimadas": round(horas, 1),
        "mae_horas": meta["mae_test"],
        "version_modelo": meta["version"],
    }
    # Una estimación hecha con datos simulados nunca sale sin decirlo.
    if meta.get("datos") == ml.SIMULADOS:
        respuesta["datos"] = ml.SIMULADOS
    return Response(respuesta)


@api_view(["GET"])
def info_modelo(request):
    try:
        _, _, meta = ml.cargar()
    except ml.ModeloNoDisponible as error:
        return respuesta_error(error, 503)
    return Response(meta)
