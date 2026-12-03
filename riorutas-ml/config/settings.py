import os

from django.core.management.utils import get_random_secret_key


def lista_entorno(nombre, defecto):
    """Lee una lista separada por comas, sin espacios ni elementos vacíos."""
    return [valor.strip() for valor in os.getenv(nombre, defecto).split(",") if valor.strip()]


# La API no usa sesiones ni firmas: sin variable de entorno basta una clave nueva por proceso.
SECRET_KEY = os.getenv("DJANGO_SECRET_KEY") or get_random_secret_key()
DEBUG = os.getenv("DJANGO_DEBUG") == "1"
ALLOWED_HOSTS = lista_entorno("DJANGO_ALLOWED_HOSTS", "localhost,127.0.0.1")
ROOT_URLCONF = "config.urls"
INSTALLED_APPS = ["corsheaders", "rest_framework", "prediccion"]
MIDDLEWARE = [
    "corsheaders.middleware.CorsMiddleware",  # debe ir primero
    "django.middleware.security.SecurityMiddleware",
    "django.middleware.common.CommonMiddleware",
]
CORS_ALLOWED_ORIGINS = lista_entorno(
    "CORS_ALLOWED_ORIGINS", "http://localhost:5173,http://127.0.0.1:5173"
)
REST_FRAMEWORK = {
    # Servicio público de solo lectura: sin usuarios ni vista HTML.
    "DEFAULT_AUTHENTICATION_CLASSES": [],
    "UNAUTHENTICATED_USER": None,
    "DEFAULT_RENDERER_CLASSES": ["rest_framework.renderers.JSONRenderer"],
    "DEFAULT_PARSER_CLASSES": ["prediccion.parsers.JSONAcotadoParser"],
    "DEFAULT_THROTTLE_CLASSES": ["rest_framework.throttling.AnonRateThrottle"],
    "DEFAULT_THROTTLE_RATES": {"anon": os.getenv("RIORUTAS_LIMITE", "120/min")},
    "NUM_PROXIES": 0,  # sin proxy delante: X-Forwarded-For no es de fiar
}
LANGUAGE_CODE = "es"
TIME_ZONE = "America/Lima"
