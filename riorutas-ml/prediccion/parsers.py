from rest_framework.exceptions import ParseError
from rest_framework.parsers import JSONParser


class JSONAcotadoParser(JSONParser):
    """Un JSON con demasiados niveles responde 400 en vez de 500."""

    def parse(self, stream, media_type=None, parser_context=None):
        try:
            return super().parse(stream, media_type, parser_context)
        except RecursionError as error:
            raise ParseError("El JSON tiene demasiados niveles.") from error
