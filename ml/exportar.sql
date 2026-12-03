-- La última columna marca los viajes simulados. Si tu tabla no tiene `fuente`, quita esa línea.
SELECT r.origen, r.destino, e.tipo AS tipo_embarcacion,
       v.sentido, v.temporada, r.distancia_km,
       TIMESTAMPDIFF(SECOND, v.salida, v.llegada) / 3600.0 AS duracion_horas
     , IF(v.fuente = 'Simulado', 'simulado', 'real') AS procedencia
FROM viaje AS v
JOIN ruta AS r ON r.id = v.ruta_id
JOIN embarcacion AS e ON e.id = v.embarcacion_id
WHERE v.salida IS NOT NULL AND v.llegada > v.salida;
