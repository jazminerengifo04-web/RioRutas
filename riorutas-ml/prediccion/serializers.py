import math

from rest_framework import serializers

from .ml import normalizar


class ViajeSerializer(serializers.Serializer):
    origen = serializers.CharField(max_length=60)
    destino = serializers.CharField(max_length=60)
    tipo_embarcacion = serializers.ChoiceField(choices=["lancha", "rapido", "ferry"])
    sentido = serializers.ChoiceField(choices=["surcada", "bajada"])
    temporada = serializers.ChoiceField(choices=["creciente", "vaciante"])
    distancia_km = serializers.FloatField(min_value=1, max_value=3000)

    def validate_distancia_km(self, value):
        if not math.isfinite(value):
            raise serializers.ValidationError("Ingresa una distancia finita.")
        return value

    def validate(self, attrs):
        if normalizar(attrs["origen"]) == normalizar(attrs["destino"]):
            raise serializers.ValidationError({"destino": "El destino debe ser distinto del origen."})
        return attrs
