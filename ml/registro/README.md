# Registrar los viajes de la T07

Para reunir viajes reales y llevarlos a MySQL cuando el equipo no tiene una base con viajes.

> Si ya existe la base RíoRutas con viajes, no uses `esquema.sql`: ajusta los nombres en `../exportar.sql` y exporta.

| Archivo | Para qué |
|---|---|
| `registro_viajes.xlsx` | Plantilla que llena el equipo |
| `esquema.sql` | Crea las tablas `ruta`, `embarcacion` y `viaje` |
| `pasar_a_sql.py` | Revisa la plantilla y escribe `cargar_viajes.sql` |

## Pasos

1. **Llenar la plantilla.** Sube `registro_viajes.xlsx` a Google Drive y ábrela con Hojas de cálculo: así todos llenan el mismo archivo, también desde el celular. La hoja «Instrucciones» explica cada columna.
2. **Crear las tablas.** En MySQL Workbench abre `esquema.sql` y ejecútalo una vez.
3. **Revisar y generar el SQL.** Descarga la hoja como `.xlsx`, reemplaza la de esta carpeta y ejecuta:

   ```bash
   # en ml/registro (en Windows usa py -3.12 en lugar de python)
   python -m pip install -r requirements.txt
   python pasar_a_sql.py
   ```

   Si hay errores, dice la fila y qué corregir, y no escribe nada.
4. **Cargar.** En Workbench abre `cargar_viajes.sql` y ejecútalo. Al final muestra cuántos viajes completos hay.
5. **Exportar.** Ejecuta `../exportar.sql` y guarda el resultado como `ml/viajes.csv` (Export recordset).

## Ten en cuenta

- Puedes repetir los pasos 3 y 4 cuando agregues viajes: los ya cargados no se duplican.
- Si cambias la ruta, la embarcación o la salida de un viaje ya cargado, borra el anterior en MySQL. Se guardaría como otro viaje.
- `cargar_viajes.sql` usa la base `riorutas`. Si la tuya se llama distinto, cambia la línea `USE`.
- Solo van viajes que ocurrieron.
- Con menos de 300 viajes válidos el cuaderno de Colab avisa y continúa. Con menos de 50 se detiene.
- Sin nombres de pasajeros ni de tripulantes.

Pruebas: `python -m pip install pytest` y luego `python -m pytest`.
