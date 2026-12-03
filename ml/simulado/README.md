# Viajes simulados de la T07

**No son viajes reales.** Se generaron porque el equipo no consiguió viajes registrados, y se declaran en todas partes.

## Cómo se avisa

| Dónde | Qué se ve |
|---|---|
| MySQL | Base aparte, `riorutas_simulado`, y `fuente = 'Simulado'` en cada viaje |
| `ml/viajes.csv` | Columna `procedencia` con `simulado` |
| Cuaderno | Aviso y títulos con «datos simulados». Se detiene si hay reales y simulados mezclados |
| API | `"datos": "simulados"` en `/api/modelo/` y en cada `/api/predecir/` |
| Página | Aviso que no se puede cerrar, y otro texto en el resultado |

## De dónde sale cada parámetro

| Parámetro | Valor | Origen |
|---|---|---|
| Distancias desde Iquitos | Nauta 115, Requena 157, Contamana 431, Yurimaguas 388, Caballococha 311 km | Publicado: [Perú Top Tours](http://perutoptours.com/index15lo_botes_deslizadores_lanchas_03.html). No dice si son por río |
| Lancha | 6,5 km/h | Supuesto: mediana de km / horas de esa misma página (4,0 a 8,3) |
| Rápido | 25 km/h | Supuesto: 388 km en 12 a 15 h de Yurimaguas a Iquitos ([Publitours](https://publitours.com/iquitos-loreto/informacion-util-de-iquitos-loreto.html)), sin la corriente |
| Ferry | 14 km/h | Supuesto: no se encontró ningún dato |
| Bajada frente a surcada | 1,27 veces más rápido | Supuesto: promedio de ida y vuelta de embarcaciones del río Napo ([tesis UPM, tabla 13](https://oa.upm.es/50856/1/TFM_LENNY_ALVARADO_PONCE.pdf)) |
| Vaciante | 8 % más lento, julio a noviembre | Supuesto el 8 %. Los meses son de Publitours, que pone julio en las dos temporadas |
| Variación entre viajes | 10 % | Supuesto: no se encontró ningún dato |

Fechas, horas y nombres de embarcación son inventados («Simulada 1» a «Simulada 9»). Con la misma semilla siempre salen los mismos 400 viajes.

## Repetirlo

1. `python -m pip install -r ../registro/requirements.txt` y `python generar.py`: escribe `simulado.sql`.
2. En MySQL Workbench ejecuta `simulado.sql`. Crea la base `riorutas_simulado`; no toca `riorutas`.
3. Elige `riorutas_simulado` como base activa, ejecuta `../exportar.sql` y guarda el resultado como `../viajes.csv`.
4. Sube `viajes.csv` a Colab, ejecuta el cuaderno y copia los artefactos como dice el `README.md` principal.

## Alcance

- La MAE mide qué tan bien la red aprendió la fórmula de `generar.py`. No describe viajes reales.
- Lo que muestra el trabajo es el recorrido: MySQL, limpieza, entrenamiento, API y página.
- Con viajes reales solo cambian los datos: se llena `ml/registro/`, se exporta y se vuelve a entrenar.
