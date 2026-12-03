# RíoRutas · T07 Predicción del tiempo de viaje

> **T07: DATOS SIMULADOS.** El equipo no consiguió viajes reales. El modelo de tiempo se entrenó con 400 viajes generados por `ml/simulado/generar.py`, cargados y exportados desde MySQL. Sus estimaciones y su MAE no describen viajes reales. El cuaderno, la API y la página también lo avisan.

Estima cuántas horas dura un viaje fluvial. Un modelo de regresión en Keras se entrena una vez en Colab, Django lo sirve como API y React muestra la estimación con su margen de error.

Curso PIAD-530 · NRC 53384 · SNT26-1 · Equipo: **PENDIENTE**

## Estructura

| Carpeta | Contenido |
|---|---|
| `ml/` | Consulta de exportación, cuaderno de entrenamiento y `viajes.csv` |
| `ml/simulado/` | Generador de los viajes simulados, con la fuente o el supuesto de cada parámetro |
| `ml/registro/` | Plantilla para registrar viajes, tablas de MySQL y programa que pasa una a las otras |
| `riorutas-ml/` | API Django: `POST /api/predecir/` y `GET /api/modelo/` |
| `frontend/` | Página «Estimar tiempo» en React 19 + Vite |

## Resultados del modelo

| Métrica | Valor |
|---|---|
| MAE del modelo | 2,33 h (viajes simulados) |
| MAE base (predecir siempre el promedio) | 15,51 h (viajes simulados) |
| Número de filas | 400, todas simuladas (80 de prueba) |

Los valores salen de `riorutas-ml/prediccion/modelos/metadata.json`. La MAE solo mide qué tan bien la red aprendió la fórmula del generador: **no dice cuánto se equivocaría con un viaje real.** El cuaderno de esta entrega se ejecutó en un entorno local con las versiones de `requirements.txt`. **PENDIENTE: ejecutarlo en Colab.**

## 1. Exportar los datos

Si el equipo no tiene una base con viajes, empieza por [`ml/registro/`](ml/registro/README.md): plantilla para reunirlos y tablas de MySQL.

1. En MySQL Workbench ejecuta `ml/exportar.sql`. Si tus tablas usan otros nombres, ajústalos y conserva los alias.
2. Exporta el resultado (Export recordset) como `ml/viajes.csv`. La T07 pide 300 viajes válidos o más después de la limpieza. La columna `procedencia` marca los viajes simulados; si tu tabla `viaje` no tiene `fuente`, quita esa línea de la consulta.

## 2. Entrenar en Colab

1. Abre `ml/S05_T07_Entrenamiento_Equipo.ipynb` en Colab y sube `viajes.csv`.
2. Ejecuta todas las celdas. Con menos de 300 viajes válidos el cuaderno avisa y continúa; se detiene con menos de 50 o si la red no supera al modelo base.
3. Descarga `riorutas-artefactos.zip` y reparte su contenido:
   - `modelo_tiempo.keras`, `preprocesador.joblib` y `metadata.json` van en `riorutas-ml/prediccion/modelos/`.
   - `requirements.txt` reemplaza a `riorutas-ml/requirements.txt`. Trae las mismas versiones que usó Colab.
4. Guarda el cuaderno ya ejecutado en `ml/`, con sus gráficos y las dos MAE.

Usa solo los artefactos que generó tu equipo: un `.joblib` ejecuta código al cargarse. Antes de instalar el `requirements.txt` del zip, revisa que solo tenga los paquetes esperados con su versión.

## 3. Levantar la API

Requiere Python 3.12.

```bash
cd riorutas-ml
python -m venv .venv
source .venv/bin/activate          # en Windows: .venv\Scripts\activate
pip install -r requirements.txt
python manage.py runserver 8000
```

Prueba con Postman o Thunder Client:

```http
POST http://localhost:8000/api/predecir/
Content-Type: application/json

{ "origen": "Iquitos", "destino": "Requena", "tipo_embarcacion": "rapido",
  "sentido": "surcada", "temporada": "vaciante", "distancia_km": 160 }
```

| Código | Cuándo |
|---|---|
| 200 | Devuelve `horas_estimadas`, `mae_horas` y `version_modelo` |
| 400 | Falta un campo, un valor no es válido o la ruta no estaba en el entrenamiento |
| 502 | El modelo produjo una duración imposible |
| 429 | Más de 120 consultas por minuto desde la misma dirección |
| 503 | Todavía no hay modelo entrenado o no se pudo cargar (la consola dice por qué) |

La primera petición tarda varios segundos porque carga el modelo. Las siguientes usan la caché.

## 4. Levantar el frontend

Requiere Node 24 (24.15 o superior).

```bash
cd frontend
cp .env.example .env               # en Windows: copy .env.example .env
npm ci
npm run dev
```

Abre <http://localhost:5173/estimar>. Los puertos, la distancia y el sentido de cada ruta salen de `GET /api/modelo/`, así que solo se ofrecen rutas que el modelo conoce.

## Pruebas

```bash
cd riorutas-ml && pip install -r requirements-dev.txt && pytest --cov=prediccion
cd ml/registro && pip install -r requirements.txt pytest && python -m pytest
cd frontend && npm test
```

Las de extremo a extremo levantan la API real con un modelo falso y recorren la página en escritorio y celular. Necesitan el entorno de Python activo y, la primera vez, descargar el navegador:

```bash
cd frontend && npx playwright install chromium && npm run e2e
```

## Qué significa el margen

El «±» es el error absoluto medio (MAE) en viajes que el modelo no vio. Es un promedio: un viaje puede desviarse más.

## Declaración de uso de IA

- Herramienta(s): Claude Code (modelo Claude Opus 5.5), con la skill de diseño Impeccable. **PENDIENTE: agregar las demás que usó el equipo.**
- Para qué la usamos (pasos concretos): preparar la plantilla de registro y las tablas de MySQL (paso 1), ampliar el cuaderno (paso 2), corregir la API Django (paso 3), rediseñar y programar la página de React (paso 4), escribir las pruebas automáticas, revisar el código, la seguridad y el diseño, y redactar este README. **PENDIENTE: agregar los usos anteriores al 30 de noviembre de 2026.**
- Qué parte del código o del texto vino de la IA: todo `ml/registro/` y `ml/simulado/`, **incluidos los 400 viajes simulados y el modelo entrenado con ellos**; en `riorutas-ml/`, los cambios de `config/settings.py`, `ml.py`, `serializers.py` y `views.py`, más `parsers.py` y `tests/`; en `frontend/`, todo `src/`, `e2e/` y la configuración; en el cuaderno, la limpieza por velocidad, el gráfico por embarcación y sentido y el catálogo `rutas`; además de `README.md`. **PENDIENTE: que el equipo lo revise y complete.**
- Cómo verificamos que funcionaba: pruebas automáticas de la API, del frontend y de extremo a extremo, y una ejecución completa de plantilla, MySQL, cuaderno, API y página con datos sintéticos. Los viajes simulados de la entrega también pasaron por MySQL, cuaderno, API y página. **PENDIENTE: agregar la verificación del equipo con los datos reales.**
- Qué cambiamos de lo que propuso: **PENDIENTE: lo escribe el equipo.**
