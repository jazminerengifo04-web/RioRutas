-- DATOS SIMULADOS por generar.py. No son viajes reales. Ver README.md.

CREATE DATABASE IF NOT EXISTS riorutas_simulado CHARACTER SET utf8mb4;
USE riorutas_simulado;

CREATE TABLE IF NOT EXISTS ruta (
  id               INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  origen           VARCHAR(60)  NOT NULL,
  destino          VARCHAR(60)  NOT NULL,
  distancia_km     DECIMAL(6,1) NOT NULL,
  fuente_distancia VARCHAR(200) NULL,
  CONSTRAINT ruta_unica UNIQUE (origen, destino),
  CONSTRAINT ruta_distancia CHECK (distancia_km BETWEEN 1 AND 3000),
  CONSTRAINT ruta_extremos CHECK (origen <> destino)
);

CREATE TABLE IF NOT EXISTS embarcacion (
  id     INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(80)  NOT NULL DEFAULT 'Sin nombre',
  tipo   ENUM('lancha', 'rapido', 'ferry') NOT NULL,
  CONSTRAINT embarcacion_unica UNIQUE (nombre, tipo)
);

CREATE TABLE IF NOT EXISTS viaje (
  id             INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  ruta_id        INT UNSIGNED NOT NULL,
  embarcacion_id INT UNSIGNED NOT NULL,
  sentido        ENUM('surcada', 'bajada') NOT NULL,
  temporada      ENUM('creciente', 'vaciante') NOT NULL,
  salida         DATETIME NOT NULL,
  llegada        DATETIME NULL,
  -- Cómo se supo del viaje: sirve para demostrar que es real.
  fuente         VARCHAR(40) NOT NULL,
  CONSTRAINT viaje_unico UNIQUE (ruta_id, embarcacion_id, salida),
  CONSTRAINT viaje_ruta FOREIGN KEY (ruta_id) REFERENCES ruta (id),
  CONSTRAINT viaje_embarcacion FOREIGN KEY (embarcacion_id) REFERENCES embarcacion (id),
  CONSTRAINT viaje_horas CHECK (llegada IS NULL OR llegada > salida)
);

SET NAMES utf8mb4;
USE riorutas_simulado;
START TRANSACTION;

INSERT INTO ruta (origen, destino, distancia_km, fuente_distancia)
VALUES ('Iquitos', 'Nauta', 115.0, 'http://perutoptours.com/index15lo_botes_deslizadores_lanchas_03.html')
ON DUPLICATE KEY UPDATE distancia_km = 115.0, fuente_distancia = 'http://perutoptours.com/index15lo_botes_deslizadores_lanchas_03.html';

INSERT INTO ruta (origen, destino, distancia_km, fuente_distancia)
VALUES ('Nauta', 'Iquitos', 115.0, 'http://perutoptours.com/index15lo_botes_deslizadores_lanchas_03.html')
ON DUPLICATE KEY UPDATE distancia_km = 115.0, fuente_distancia = 'http://perutoptours.com/index15lo_botes_deslizadores_lanchas_03.html';

INSERT INTO ruta (origen, destino, distancia_km, fuente_distancia)
VALUES ('Iquitos', 'Requena', 157.0, 'http://perutoptours.com/index15lo_botes_deslizadores_lanchas_03.html')
ON DUPLICATE KEY UPDATE distancia_km = 157.0, fuente_distancia = 'http://perutoptours.com/index15lo_botes_deslizadores_lanchas_03.html';

INSERT INTO ruta (origen, destino, distancia_km, fuente_distancia)
VALUES ('Requena', 'Iquitos', 157.0, 'http://perutoptours.com/index15lo_botes_deslizadores_lanchas_03.html')
ON DUPLICATE KEY UPDATE distancia_km = 157.0, fuente_distancia = 'http://perutoptours.com/index15lo_botes_deslizadores_lanchas_03.html';

INSERT INTO ruta (origen, destino, distancia_km, fuente_distancia)
VALUES ('Iquitos', 'Contamana', 431.0, 'http://perutoptours.com/index15lo_botes_deslizadores_lanchas_03.html')
ON DUPLICATE KEY UPDATE distancia_km = 431.0, fuente_distancia = 'http://perutoptours.com/index15lo_botes_deslizadores_lanchas_03.html';

INSERT INTO ruta (origen, destino, distancia_km, fuente_distancia)
VALUES ('Contamana', 'Iquitos', 431.0, 'http://perutoptours.com/index15lo_botes_deslizadores_lanchas_03.html')
ON DUPLICATE KEY UPDATE distancia_km = 431.0, fuente_distancia = 'http://perutoptours.com/index15lo_botes_deslizadores_lanchas_03.html';

INSERT INTO ruta (origen, destino, distancia_km, fuente_distancia)
VALUES ('Iquitos', 'Yurimaguas', 388.0, 'http://perutoptours.com/index15lo_botes_deslizadores_lanchas_03.html')
ON DUPLICATE KEY UPDATE distancia_km = 388.0, fuente_distancia = 'http://perutoptours.com/index15lo_botes_deslizadores_lanchas_03.html';

INSERT INTO ruta (origen, destino, distancia_km, fuente_distancia)
VALUES ('Yurimaguas', 'Iquitos', 388.0, 'http://perutoptours.com/index15lo_botes_deslizadores_lanchas_03.html')
ON DUPLICATE KEY UPDATE distancia_km = 388.0, fuente_distancia = 'http://perutoptours.com/index15lo_botes_deslizadores_lanchas_03.html';

INSERT INTO ruta (origen, destino, distancia_km, fuente_distancia)
VALUES ('Iquitos', 'Caballococha', 311.0, 'http://perutoptours.com/index15lo_botes_deslizadores_lanchas_03.html')
ON DUPLICATE KEY UPDATE distancia_km = 311.0, fuente_distancia = 'http://perutoptours.com/index15lo_botes_deslizadores_lanchas_03.html';

INSERT INTO ruta (origen, destino, distancia_km, fuente_distancia)
VALUES ('Caballococha', 'Iquitos', 311.0, 'http://perutoptours.com/index15lo_botes_deslizadores_lanchas_03.html')
ON DUPLICATE KEY UPDATE distancia_km = 311.0, fuente_distancia = 'http://perutoptours.com/index15lo_botes_deslizadores_lanchas_03.html';

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 8', 'rapido')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 7', 'lancha')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 9', 'ferry')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 5', 'rapido')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 3', 'ferry')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 1', 'ferry')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 5', 'lancha')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 8', 'ferry')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 1', 'rapido')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 6', 'lancha')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 9', 'rapido')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 1', 'lancha')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 6', 'rapido')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 9', 'lancha')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 7', 'ferry')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 3', 'lancha')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 4', 'rapido')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 2', 'lancha')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 6', 'ferry')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 4', 'lancha')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 5', 'ferry')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 8', 'lancha')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 2', 'rapido')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 2', 'ferry')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 7', 'rapido')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 3', 'rapido')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO embarcacion (nombre, tipo) VALUES ('Simulada 4', 'ferry')
ON DUPLICATE KEY UPDATE tipo = tipo;

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-01-08 11:31:00', '2026-01-09 01:49:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-01-09 01:49:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-06-19 21:56:00', '2026-06-20 17:00:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-06-20 17:00:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-13 05:37:00', '2025-12-13 20:25:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-13 20:25:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-10-07 21:55:00', '2026-10-08 23:14:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-10-08 23:14:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2025-12-10 00:56:00', '2025-12-11 02:55:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2025-12-11 02:55:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-10-16 00:50:00', '2026-10-17 10:19:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-10-17 10:19:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-08-24 09:12:00', '2026-08-27 18:02:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-08-27 18:02:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-05 08:44:00', '2025-12-06 09:22:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-06 09:22:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-07-10 11:50:00', '2026-07-10 17:14:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-07-10 17:14:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-09-08 12:54:00', '2026-09-09 14:45:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-09-09 14:45:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-07-18 21:31:00', '2026-07-19 08:12:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-07-19 08:12:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-03-27 07:44:00', '2026-03-28 07:49:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-03-28 07:49:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-05-04 22:27:00', '2026-05-07 14:59:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-05-07 14:59:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-08-07 06:14:00', '2026-08-07 14:46:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-08-07 14:46:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-01-20 14:31:00', '2026-01-21 13:29:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-01-21 13:29:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-08-19 05:00:00', '2026-08-20 01:45:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-08-20 01:45:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-10-18 23:39:00', '2026-10-20 21:00:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-10-20 21:00:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-03-20 12:35:00', '2026-03-20 19:27:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-03-20 19:27:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-01-27 08:00:00', '2026-01-28 06:59:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-01-28 06:59:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-03-10 03:38:00', '2026-03-10 22:23:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-03-10 22:23:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-05-01 15:34:00', '2026-05-05 01:26:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-05-05 01:26:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-03-28 11:12:00', '2026-03-29 18:41:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-03-29 18:41:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-05-23 19:19:00', '2026-05-25 13:01:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-05-25 13:01:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-16 11:32:00', '2025-12-17 08:29:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-17 08:29:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-08-30 22:25:00', '2026-08-31 10:06:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-08-31 10:06:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-08-26 02:39:00', '2026-08-26 06:37:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-08-26 06:37:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-01-25 18:37:00', '2026-01-27 18:33:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-01-27 18:33:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-11-07 12:54:00', '2026-11-10 13:08:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-11-10 13:08:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-02-16 07:12:00', '2026-02-17 06:41:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-02-17 06:41:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-04-06 03:09:00', '2026-04-08 13:00:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-04-08 13:00:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-05-28 19:57:00', '2026-05-29 17:05:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-05-29 17:05:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-10-19 21:38:00', '2026-10-21 04:07:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-10-21 04:07:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-03-27 06:07:00', '2026-03-27 10:11:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-03-27 10:11:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-04-22 14:56:00', '2026-04-23 07:26:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-04-23 07:26:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-17 20:38:00', '2025-12-18 08:42:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-18 08:42:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-01-08 08:57:00', '2026-01-08 23:01:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-01-08 23:01:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-01-13 02:44:00', '2026-01-14 01:08:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-01-14 01:08:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-03-21 15:03:00', '2026-03-22 15:24:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-03-22 15:24:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-06-11 19:09:00', '2026-06-12 22:22:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-06-12 22:22:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-11-11 10:18:00', '2026-11-12 20:43:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-11-12 20:43:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-02-07 10:40:00', '2026-02-08 10:56:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-02-08 10:56:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2025-12-10 05:02:00', '2025-12-10 23:28:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2025-12-10 23:28:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-09-23 09:48:00', '2026-09-24 09:14:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-09-24 09:14:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-10-09 02:04:00', '2026-10-12 05:53:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-10-12 05:53:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-10-12 22:24:00', '2026-10-15 18:10:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-10-15 18:10:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-30 04:58:00', '2025-12-31 02:48:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-31 02:48:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-04-11 01:32:00', '2026-04-11 10:49:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-04-11 10:49:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-07-12 08:40:00', '2026-07-13 15:41:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-07-13 15:41:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-07-15 07:44:00', '2026-07-16 10:55:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-07-16 10:55:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-07-10 06:11:00', '2026-07-12 06:38:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-07-12 06:38:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-08-16 21:18:00', '2026-08-17 01:45:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-08-17 01:45:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-02-01 09:52:00', '2026-02-02 00:24:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-02-02 00:24:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-06-15 13:14:00', '2026-06-17 20:55:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-06-17 20:55:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-10-06 02:17:00', '2026-10-06 07:07:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-10-06 07:07:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-04-17 13:13:00', '2026-04-19 04:37:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-04-19 04:37:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-08-22 05:46:00', '2026-08-23 02:48:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-08-23 02:48:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-02-08 10:36:00', '2026-02-11 06:24:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-02-11 06:24:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-11-08 23:19:00', '2026-11-11 16:48:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-11-11 16:48:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-05-08 22:21:00', '2026-05-09 10:43:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-05-09 10:43:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-04-24 18:45:00', '2026-04-25 18:06:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-04-25 18:06:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-05-17 06:31:00', '2026-05-17 16:51:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-05-17 16:51:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-06-22 04:52:00', '2026-06-23 08:22:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-06-23 08:22:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-08-29 20:57:00', '2026-08-31 01:40:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-08-31 01:40:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-07-29 23:59:00', '2026-07-31 02:04:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-07-31 02:04:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-03-20 16:15:00', '2026-03-20 22:03:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-03-20 22:03:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2025-12-09 22:54:00', '2025-12-12 10:11:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2025-12-12 10:11:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-06-29 04:04:00', '2026-07-02 06:26:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-07-02 06:26:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-04-04 20:01:00', '2026-04-05 00:33:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-04-05 00:33:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2025-12-05 23:57:00', '2025-12-06 18:32:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2025-12-06 18:32:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-07-09 09:58:00', '2026-07-09 17:19:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-07-09 17:19:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-11-16 07:39:00', '2026-11-16 15:33:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-11-16 15:33:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-05-03 06:28:00', '2026-05-03 10:35:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-05-03 10:35:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-05-22 09:06:00', '2026-05-23 10:06:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-05-23 10:06:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-05-15 20:42:00', '2026-05-16 17:36:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-05-16 17:36:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-08-01 04:45:00', '2026-08-02 11:45:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-08-02 11:45:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-03-23 17:08:00', '2026-03-24 05:08:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-03-24 05:08:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-08-15 10:02:00', '2026-08-15 14:14:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-08-15 14:14:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-01-15 15:19:00', '2026-01-16 13:41:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-01-16 13:41:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-08-14 21:58:00', '2026-08-15 03:37:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-08-15 03:37:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-03-06 04:10:00', '2026-03-06 15:42:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-03-06 15:42:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-05-29 03:59:00', '2026-06-01 11:27:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-06-01 11:27:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-12 06:31:00', '2025-12-12 13:27:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-12 13:27:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-01-04 07:02:00', '2026-01-07 11:11:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-01-07 11:11:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-01-26 21:21:00', '2026-01-27 18:16:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-01-27 18:16:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-05-24 11:18:00', '2026-05-25 13:32:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-05-25 13:32:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-04-10 02:27:00', '2026-04-10 09:49:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-04-10 09:49:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-08-30 23:55:00', '2026-08-31 18:57:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-08-31 18:57:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-09-27 00:37:00', '2026-09-27 05:30:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-09-27 05:30:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-06-03 06:02:00', '2026-06-03 12:46:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-06-03 12:46:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-01-27 11:41:00', '2026-01-27 21:12:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-01-27 21:12:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-03-31 13:37:00', '2026-04-02 21:18:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-04-02 21:18:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-09-17 23:02:00', '2026-09-18 12:00:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-09-18 12:00:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2025-12-27 09:44:00', '2025-12-28 07:28:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2025-12-28 07:28:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-09-30 15:13:00', '2026-10-01 04:51:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-10-01 04:51:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-02-18 02:47:00', '2026-02-19 05:30:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-02-19 05:30:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-04-25 22:25:00', '2026-04-26 05:18:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-04-26 05:18:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-03-20 02:31:00', '2026-03-20 22:31:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-03-20 22:31:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-02-23 20:34:00', '2026-02-24 18:20:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-02-24 18:20:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-01-11 21:12:00', '2026-01-12 13:50:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-01-12 13:50:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-10-04 19:10:00', '2026-10-05 03:37:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-10-05 03:37:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-10-10 08:49:00', '2026-10-10 20:31:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-10-10 20:31:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-04-08 18:29:00', '2026-04-08 22:19:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-04-08 22:19:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-01-06 08:31:00', '2026-01-07 00:14:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-01-07 00:14:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-04-02 09:41:00', '2026-04-02 21:14:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-04-02 21:14:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-05-02 03:58:00', '2026-05-04 10:20:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-05-04 10:20:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-09-26 22:57:00', '2026-09-27 15:26:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-09-27 15:26:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-06-21 02:45:00', '2026-06-22 11:22:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-06-22 11:22:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-04-11 21:49:00', '2026-04-15 03:23:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-04-15 03:23:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-10-25 19:51:00', '2026-10-27 06:26:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-10-27 06:26:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-01-31 20:34:00', '2026-02-01 03:08:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-02-01 03:08:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-01-12 21:45:00', '2026-01-13 02:43:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-01-13 02:43:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-05-19 17:44:00', '2026-05-20 01:27:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-05-20 01:27:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-03-25 15:13:00', '2026-03-25 23:40:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-03-25 23:40:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-03-03 12:51:00', '2026-03-04 07:04:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-03-04 07:04:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-02-01 21:22:00', '2026-02-04 00:12:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-02-04 00:12:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2025-12-04 10:37:00', '2025-12-05 01:19:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2025-12-05 01:19:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-19 05:54:00', '2025-12-19 10:53:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-19 10:53:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-04-22 14:57:00', '2026-04-24 16:02:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-04-24 16:02:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-04-07 11:19:00', '2026-04-08 19:28:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-04-08 19:28:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-01-10 14:09:00', '2026-01-12 18:08:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-01-12 18:08:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-31 12:45:00', '2025-12-31 18:48:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-31 18:48:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-06-09 16:06:00', '2026-06-12 19:48:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-06-12 19:48:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-05-29 17:00:00', '2026-05-29 23:31:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-05-29 23:31:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-02-18 04:39:00', '2026-02-18 20:16:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-02-18 20:16:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-01-20 21:26:00', '2026-01-21 02:15:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-01-21 02:15:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-04-30 05:05:00', '2026-04-30 17:12:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-04-30 17:12:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-03-15 20:16:00', '2026-03-16 01:23:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-03-16 01:23:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-09-21 19:32:00', '2026-09-24 12:45:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-09-24 12:45:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-03-21 15:41:00', '2026-03-23 14:32:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-03-23 14:32:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-10-15 04:36:00', '2026-10-17 06:16:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-10-17 06:16:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-27 15:12:00', '2025-12-28 07:12:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-28 07:12:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-05-25 21:36:00', '2026-05-28 11:05:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-05-28 11:05:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-01-18 00:57:00', '2026-01-19 12:47:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-01-19 12:47:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-30 17:00:00', '2025-12-31 11:59:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-31 11:59:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-11-16 03:07:00', '2026-11-16 13:44:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-11-16 13:44:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-10-22 02:27:00', '2026-10-23 09:07:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-10-23 09:07:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-01-06 08:26:00', '2026-01-07 22:45:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-01-07 22:45:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-05-22 12:34:00', '2026-05-23 13:01:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-05-23 13:01:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-03-09 18:45:00', '2026-03-09 22:54:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-03-09 22:54:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-08-06 11:36:00', '2026-08-07 13:40:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-08-07 13:40:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-04-11 10:32:00', '2026-04-12 16:10:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-04-12 16:10:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-04-20 00:58:00', '2026-04-21 20:09:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-04-21 20:09:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-05-20 09:18:00', '2026-05-21 00:16:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-05-21 00:16:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2025-12-07 14:23:00', '2025-12-08 12:13:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2025-12-08 12:13:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-09-27 09:32:00', '2026-09-27 15:21:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-09-27 15:21:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-06-03 12:37:00', '2026-06-04 07:41:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-06-04 07:41:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-08-08 20:09:00', '2026-08-09 02:36:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-08-09 02:36:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-09-09 19:52:00', '2026-09-10 20:28:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-09-10 20:28:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2025-12-15 13:56:00', '2025-12-18 03:51:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2025-12-18 03:51:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-03-16 18:02:00', '2026-03-16 21:43:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-03-16 21:43:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-07-21 21:17:00', '2026-07-23 08:02:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-07-23 08:02:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-11-23 20:08:00', '2026-11-25 00:33:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-11-25 00:33:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-04-12 05:01:00', '2026-04-13 07:05:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-04-13 07:05:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-09-11 21:39:00', '2026-09-14 23:45:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-09-14 23:45:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-05-13 21:54:00', '2026-05-15 10:51:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-05-15 10:51:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-01-31 22:19:00', '2026-02-01 10:28:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-02-01 10:28:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-07-26 08:51:00', '2026-07-28 12:38:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-07-28 12:38:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-01-01 06:27:00', '2026-01-02 01:37:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-01-02 01:37:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-03-23 23:42:00', '2026-03-26 09:06:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-03-26 09:06:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-10-03 17:06:00', '2026-10-05 15:52:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-10-05 15:52:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-04-25 03:41:00', '2026-04-25 13:29:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-04-25 13:29:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-06-28 18:04:00', '2026-06-29 15:51:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-06-29 15:51:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-25 21:18:00', '2025-12-26 02:37:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-26 02:37:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-08-14 07:43:00', '2026-08-14 14:42:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-08-14 14:42:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-04-17 12:00:00', '2026-04-18 14:16:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-04-18 14:16:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-07-16 02:37:00', '2026-07-16 19:45:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-07-16 19:45:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-08-28 16:13:00', '2026-08-29 11:08:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-08-29 11:08:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-01-07 17:05:00', '2026-01-07 21:45:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-01-07 21:45:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-08-20 05:21:00', '2026-08-21 02:31:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-08-21 02:31:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-16 09:23:00', '2025-12-17 07:29:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-17 07:29:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-09-27 00:18:00', '2026-09-27 06:20:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-09-27 06:20:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-02-08 18:56:00', '2026-02-10 01:49:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-02-10 01:49:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-04-02 08:44:00', '2026-04-02 21:55:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-04-02 21:55:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-03-14 15:24:00', '2026-03-15 13:31:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-03-15 13:31:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-06-21 04:07:00', '2026-06-21 14:09:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-06-21 14:09:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-11-08 09:38:00', '2026-11-11 23:07:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-11-11 23:07:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2025-12-20 07:13:00', '2025-12-21 19:28:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2025-12-21 19:28:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-07-02 01:59:00', '2026-07-03 06:53:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-07-03 06:53:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-01 12:39:00', '2025-12-02 13:38:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-02 13:38:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-03-03 23:45:00', '2026-03-05 00:20:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-03-05 00:20:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-06-06 00:48:00', '2026-06-06 18:27:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-06-06 18:27:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-06-03 20:38:00', '2026-06-05 15:28:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-06-05 15:28:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-06-05 00:15:00', '2026-06-05 15:53:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-06-05 15:53:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-11-11 14:18:00', '2026-11-11 21:32:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-11-11 21:32:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-02 06:28:00', '2025-12-03 00:41:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-03 00:41:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-06-02 06:11:00', '2026-06-03 10:55:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-06-03 10:55:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-06-08 21:20:00', '2026-06-11 03:24:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-06-11 03:24:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-08-01 04:50:00', '2026-08-01 14:14:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-08-01 14:14:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-04-04 11:21:00', '2026-04-04 15:42:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-04-04 15:42:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-08-20 13:53:00', '2026-08-23 03:05:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-08-23 03:05:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-04-08 15:01:00', '2026-04-09 10:07:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-04-09 10:07:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-04-02 00:45:00', '2026-04-02 16:27:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-04-02 16:27:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-06-02 12:23:00', '2026-06-03 08:39:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-06-03 08:39:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-02-18 23:25:00', '2026-02-20 12:02:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-02-20 12:02:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-28 11:52:00', '2025-12-30 16:23:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-30 16:23:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-10-13 09:25:00', '2026-10-15 10:54:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-10-15 10:54:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-03-10 22:56:00', '2026-03-11 18:39:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-03-11 18:39:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-10-31 06:23:00', '2026-11-01 08:46:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-11-01 08:46:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-04-27 00:20:00', '2026-04-27 06:14:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-04-27 06:14:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-04-26 15:33:00', '2026-04-27 10:50:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-04-27 10:50:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-04-27 16:49:00', '2026-04-28 00:23:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-04-28 00:23:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-04-14 08:40:00', '2026-04-14 20:42:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-04-14 20:42:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-08-15 05:02:00', '2026-08-17 13:25:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-08-17 13:25:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-10-02 21:57:00', '2026-10-04 11:45:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-10-04 11:45:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-09-07 21:59:00', '2026-09-09 06:52:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-09-09 06:52:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-10-12 10:03:00', '2026-10-13 07:56:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-10-13 07:56:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-14 22:27:00', '2025-12-16 12:11:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-16 12:11:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-07-14 08:44:00', '2026-07-15 02:21:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-07-15 02:21:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-02-26 02:41:00', '2026-03-01 08:22:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-03-01 08:22:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-09-18 08:59:00', '2026-09-19 22:06:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-09-19 22:06:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-05-25 00:11:00', '2026-05-26 19:48:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-05-26 19:48:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-10-22 11:09:00', '2026-10-23 11:00:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-10-23 11:00:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-11-14 14:20:00', '2026-11-15 01:04:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-11-15 01:04:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-03-01 11:34:00', '2026-03-02 20:09:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-03-02 20:09:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-02-17 01:14:00', '2026-02-17 06:18:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-02-17 06:18:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-11-11 01:23:00', '2026-11-12 04:44:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-11-12 04:44:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2025-12-27 23:29:00', '2025-12-28 03:26:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2025-12-28 03:26:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-27 19:16:00', '2025-12-28 01:55:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-28 01:55:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-06-23 06:46:00', '2026-06-25 00:59:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-06-25 00:59:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-03-15 02:53:00', '2026-03-15 11:42:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-03-15 11:42:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-01-01 12:38:00', '2026-01-01 16:45:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-01-01 16:45:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-10-12 00:54:00', '2026-10-12 11:46:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-10-12 11:46:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-05-30 02:42:00', '2026-05-30 13:47:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-05-30 13:47:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-06-01 04:24:00', '2026-06-02 05:25:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-06-02 05:25:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-05-23 17:18:00', '2026-05-25 20:17:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-05-25 20:17:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-04-06 00:15:00', '2026-04-08 12:53:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-04-08 12:53:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-10-13 03:05:00', '2026-10-13 08:19:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-10-13 08:19:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-03-30 15:05:00', '2026-03-31 03:56:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-03-31 03:56:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-04-08 18:40:00', '2026-04-09 08:44:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-04-09 08:44:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-10-27 09:06:00', '2026-10-28 18:28:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-10-28 18:28:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-09-30 16:28:00', '2026-10-01 00:09:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-10-01 00:09:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-08-15 03:20:00', '2026-08-15 19:24:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-08-15 19:24:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-03-04 05:03:00', '2026-03-04 09:48:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-03-04 09:48:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-10-27 04:47:00', '2026-10-28 03:32:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-10-28 03:32:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-08-02 21:47:00', '2026-08-03 02:20:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-08-03 02:20:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-11-09 11:01:00', '2026-11-09 16:17:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-11-09 16:17:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2025-12-12 08:24:00', '2025-12-12 19:41:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2025-12-12 19:41:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-03-12 19:15:00', '2026-03-12 23:47:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-03-12 23:47:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-10-29 18:13:00', '2026-10-30 18:30:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-10-30 18:30:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-04-05 17:59:00', '2026-04-06 09:16:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-04-06 09:16:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-08-01 21:33:00', '2026-08-03 00:29:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-08-03 00:29:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-08-18 18:11:00', '2026-08-21 16:08:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-08-21 16:08:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2025-12-16 03:14:00', '2025-12-17 01:03:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2025-12-17 01:03:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-01-22 09:02:00', '2026-01-24 18:45:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-01-24 18:45:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-01-25 00:42:00', '2026-01-25 13:36:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-01-25 13:36:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-08-20 21:07:00', '2026-08-21 03:18:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-08-21 03:18:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-01-11 11:49:00', '2026-01-12 19:49:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-01-12 19:49:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-08-10 21:41:00', '2026-08-11 12:43:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-08-11 12:43:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-03-22 17:34:00', '2026-03-23 03:41:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-03-23 03:41:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-03-02 09:27:00', '2026-03-04 08:00:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-03-04 08:00:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-25 21:01:00', '2025-12-27 08:22:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-27 08:22:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-05-25 00:54:00', '2026-05-26 03:26:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-05-26 03:26:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-06-14 17:39:00', '2026-06-15 23:11:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-06-15 23:11:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-17 08:07:00', '2025-12-17 16:45:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-17 16:45:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-01-08 04:32:00', '2026-01-08 21:39:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-01-08 21:39:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-06 19:48:00', '2025-12-07 02:22:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-07 02:22:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-05-02 20:32:00', '2026-05-03 15:15:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-05-03 15:15:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-07-10 23:30:00', '2026-07-14 00:44:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-07-14 00:44:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-02-03 04:56:00', '2026-02-04 07:33:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-02-04 07:33:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-06-20 08:07:00', '2026-06-22 20:49:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-06-22 20:49:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-06-28 02:26:00', '2026-06-29 03:26:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-06-29 03:26:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-10-05 13:18:00', '2026-10-06 03:58:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-10-06 03:58:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-05-06 06:01:00', '2026-05-06 21:13:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-05-06 21:13:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-04-03 16:25:00', '2026-04-03 21:40:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-04-03 21:40:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-09-21 11:00:00', '2026-09-22 04:18:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-09-22 04:18:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-07-01 12:20:00', '2026-07-02 03:25:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-07-02 03:25:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-01-17 22:56:00', '2026-01-18 08:07:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-01-18 08:07:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2025-12-24 19:45:00', '2025-12-25 12:42:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2025-12-25 12:42:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-04-18 06:33:00', '2026-04-19 08:39:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-04-19 08:39:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-01-15 04:56:00', '2026-01-15 09:20:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-01-15 09:20:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-10-11 20:24:00', '2026-10-12 14:32:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-10-12 14:32:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-09-03 23:26:00', '2026-09-04 05:07:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-09-04 05:07:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-09-15 11:13:00', '2026-09-15 18:01:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-09-15 18:01:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-01-31 11:50:00', '2026-02-01 03:56:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-02-01 03:56:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-03-12 12:21:00', '2026-03-13 02:15:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-03-13 02:15:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-05 08:18:00', '2025-12-05 12:51:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-05 12:51:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-05-11 14:12:00', '2026-05-14 18:47:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-05-14 18:47:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-06-10 23:23:00', '2026-06-12 08:03:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-06-12 08:03:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-06-23 13:38:00', '2026-06-24 13:29:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-06-24 13:29:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-07-12 18:19:00', '2026-07-13 08:39:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-07-13 08:39:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-09-01 18:35:00', '2026-09-02 11:13:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-09-02 11:13:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-07-04 04:15:00', '2026-07-04 17:00:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-07-04 17:00:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-03-09 03:14:00', '2026-03-09 07:35:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-03-09 07:35:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-05-08 02:37:00', '2026-05-09 10:33:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-05-09 10:33:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-06-20 02:36:00', '2026-06-20 20:17:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-06-20 20:17:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-09-04 07:43:00', '2026-09-04 20:50:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-09-04 20:50:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-05-20 02:05:00', '2026-05-20 17:07:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-05-20 17:07:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-03-24 04:25:00', '2026-03-24 14:19:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-03-24 14:19:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-01-14 21:24:00', '2026-01-16 21:02:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-01-16 21:02:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-03-03 18:55:00', '2026-03-04 20:59:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-03-04 20:59:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-18 05:45:00', '2025-12-19 20:59:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-19 20:59:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-04-21 21:57:00', '2026-04-24 04:48:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-04-24 04:48:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-01-21 09:43:00', '2026-01-24 04:55:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-01-24 04:55:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-05-26 13:29:00', '2026-05-27 21:01:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-05-27 21:01:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-01-10 04:52:00', '2026-01-12 18:51:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-01-12 18:51:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-02-28 05:19:00', '2026-03-01 03:20:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-03-01 03:20:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2025-12-11 09:33:00', '2025-12-11 14:44:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2025-12-11 14:44:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-05-09 21:20:00', '2026-05-10 14:59:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-05-10 14:59:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-10-03 01:19:00', '2026-10-03 20:18:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-10-03 20:18:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-03-15 20:58:00', '2026-03-18 18:27:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-03-18 18:27:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-04-01 04:24:00', '2026-04-03 15:32:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-04-03 15:32:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-01-25 12:14:00', '2026-01-27 22:46:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-01-27 22:46:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2025-12-24 00:03:00', '2025-12-24 20:35:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2025-12-24 20:35:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-09-06 21:39:00', '2026-09-08 02:49:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-09-08 02:49:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-01-14 05:37:00', '2026-01-14 21:20:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-01-14 21:20:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-06-03 15:02:00', '2026-06-04 18:21:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-06-04 18:21:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-06-21 23:10:00', '2026-06-23 04:17:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-06-23 04:17:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-10-18 02:31:00', '2026-10-21 04:24:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-10-21 04:24:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-01-06 12:12:00', '2026-01-07 18:46:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-01-07 18:46:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-06-13 01:43:00', '2026-06-14 20:16:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-06-14 20:16:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-05-09 05:58:00', '2026-05-09 22:39:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-05-09 22:39:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-04-28 12:00:00', '2026-04-29 06:18:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-04-29 06:18:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-11-23 10:55:00', '2026-11-24 10:46:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-11-24 10:46:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-02-26 13:42:00', '2026-02-27 22:27:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-02-27 22:27:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-06-13 22:17:00', '2026-06-14 05:28:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-06-14 05:28:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-08-17 09:09:00', '2026-08-18 14:14:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-08-18 14:14:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-14 06:03:00', '2025-12-16 13:47:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-16 13:47:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-04-17 18:16:00', '2026-04-18 00:49:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-04-18 00:49:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-06-01 08:37:00', '2026-06-01 14:33:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-06-01 14:33:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-01-26 22:47:00', '2026-01-27 07:18:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-01-27 07:18:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-06-21 15:41:00', '2026-06-22 18:37:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-06-22 18:37:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-09-18 11:39:00', '2026-09-18 18:44:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-09-18 18:44:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-01-11 06:18:00', '2026-01-12 11:30:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-01-12 11:30:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-03-31 01:24:00', '2026-03-31 18:49:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-03-31 18:49:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-30 06:44:00', '2025-12-31 00:47:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-31 00:47:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2025-12-16 14:42:00', '2025-12-16 18:37:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2025-12-16 18:37:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-09-15 09:00:00', '2026-09-15 15:50:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-09-15 15:50:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-06-15 09:10:00', '2026-06-16 14:31:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-06-16 14:31:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-11-20 01:21:00', '2026-11-22 05:45:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-11-22 05:45:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-05-29 01:18:00', '2026-05-29 07:27:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-05-29 07:27:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-04-01 18:58:00', '2026-04-02 20:32:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-04-02 20:32:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-11-11 22:55:00', '2026-11-12 15:22:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-11-12 15:22:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-04-19 19:34:00', '2026-04-22 12:42:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-04-22 12:42:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-03-19 20:47:00', '2026-03-21 00:28:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-03-21 00:28:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-10-18 19:42:00', '2026-10-19 03:10:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-10-19 03:10:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-10 03:00:00', '2025-12-11 07:37:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-11 07:37:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-03-19 21:45:00', '2026-03-20 16:32:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-03-20 16:32:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-05-27 23:11:00', '2026-05-30 07:48:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-05-30 07:48:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-08-20 07:38:00', '2026-08-21 21:14:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-08-21 21:14:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-07-09 14:10:00', '2026-07-10 05:59:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-07-10 05:59:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-04-21 13:02:00', '2026-04-24 19:23:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-04-24 19:23:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-02-15 16:32:00', '2026-02-17 08:30:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-02-17 08:30:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-02-06 16:19:00', '2026-02-08 03:16:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-02-08 03:16:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-09-23 23:26:00', '2026-09-24 16:44:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-09-24 16:44:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-03-31 13:11:00', '2026-04-01 12:44:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-04-01 12:44:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-08-30 07:15:00', '2026-08-30 19:35:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-08-30 19:35:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-11-08 15:32:00', '2026-11-08 23:58:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-11-08 23:58:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-08-31 22:54:00', '2026-09-03 10:29:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-09-03 10:29:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-06-30 08:20:00', '2026-06-30 12:19:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-06-30 12:19:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-11-10 22:05:00', '2026-11-13 18:09:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-11-13 18:09:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-10-01 09:13:00', '2026-10-02 05:20:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-10-02 05:20:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-06-17 08:25:00', '2026-06-17 23:18:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-06-17 23:18:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-08-03 23:39:00', '2026-08-04 06:21:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-08-04 06:21:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2025-12-14 10:39:00', '2025-12-15 02:00:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2025-12-15 02:00:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-04-28 22:32:00', '2026-05-01 09:32:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-05-01 09:32:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-02-25 01:54:00', '2026-02-25 10:51:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-02-25 10:51:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-07-28 21:21:00', '2026-07-29 05:05:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-07-29 05:05:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-05-30 07:52:00', '2026-05-30 22:25:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-05-30 22:25:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-08-06 18:30:00', '2026-08-07 04:02:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-08-07 04:02:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-07-02 03:58:00', '2026-07-02 14:26:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-07-02 14:26:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-07-11 20:09:00', '2026-07-12 03:50:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-07-12 03:50:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-01-09 17:45:00', '2026-01-10 19:32:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-01-10 19:32:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-05-08 00:35:00', '2026-05-08 18:41:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-05-08 18:41:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-01-09 10:16:00', '2026-01-10 12:21:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-01-10 12:21:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-04-02 01:34:00', '2026-04-02 14:58:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-04-02 14:58:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2025-12-23 05:12:00', '2025-12-24 05:16:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2025-12-24 05:16:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-08-16 22:13:00', '2026-08-17 19:28:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-08-17 19:28:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-01-20 01:19:00', '2026-01-21 11:08:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-01-21 11:08:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-05-19 05:04:00', '2026-05-20 18:22:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-05-20 18:22:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-07-10 09:10:00', '2026-07-13 22:43:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-07-13 22:43:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-02-26 20:12:00', '2026-02-27 19:29:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-02-27 19:29:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-06-01 00:11:00', '2026-06-01 09:49:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-06-01 09:49:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-10-22 00:57:00', '2026-10-22 08:21:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-10-22 08:21:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-06-06 05:51:00', '2026-06-07 07:46:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-06-07 07:46:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-11-04 19:00:00', '2026-11-07 13:06:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-11-07 13:06:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-03-25 13:32:00', '2026-03-26 10:16:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-03-26 10:16:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-10-04 12:27:00', '2026-10-05 03:31:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-10-05 03:31:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-07-26 15:58:00', '2026-07-26 21:37:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-07-26 21:37:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-02-20 05:16:00', '2026-02-21 03:36:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-02-21 03:36:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-10-15 20:54:00', '2026-10-18 04:41:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-10-18 04:41:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-04-08 07:22:00', '2026-04-08 23:35:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-04-08 23:35:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-11-18 16:30:00', '2026-11-19 07:48:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-11-19 07:48:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-02-26 13:26:00', '2026-02-26 17:44:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 7' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-02-26 17:44:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-04-12 02:53:00', '2026-04-14 23:54:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-04-14 23:54:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-09-10 09:36:00', '2026-09-11 07:57:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-09-11 07:57:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-04-23 05:38:00', '2026-04-26 06:25:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 9' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-04-26 06:25:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-02-19 16:02:00', '2026-02-20 05:36:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-02-20 05:36:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-06-17 15:21:00', '2026-06-18 09:17:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-06-18 09:17:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-03-29 15:01:00', '2026-03-30 13:12:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-03-30 13:12:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-06-24 22:12:00', '2026-06-25 09:09:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-06-25 09:09:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-09-14 07:58:00', '2026-09-14 16:51:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-09-14 16:51:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-03-12 21:07:00', '2026-03-13 11:27:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-03-13 11:27:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'creciente', '2026-06-30 03:22:00', '2026-06-30 16:23:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 4' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'creciente', llegada = '2026-06-30 16:23:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-03-11 15:19:00', '2026-03-12 17:48:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-03-12 17:48:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-01-14 13:02:00', '2026-01-15 02:11:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
  AND e.nombre = 'Simulada 3' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-01-15 02:11:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-08-22 11:20:00', '2026-08-22 16:59:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 6' AND e.tipo = 'rapido'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-08-22 16:59:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'surcada', 'vaciante', '2026-09-23 00:31:00', '2026-09-26 14:41:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
  AND e.nombre = 'Simulada 5' AND e.tipo = 'lancha'
ON DUPLICATE KEY UPDATE sentido = 'surcada', temporada = 'vaciante', llegada = '2026-09-26 14:41:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'creciente', '2026-06-12 14:41:00', '2026-06-12 23:08:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 2' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'creciente', llegada = '2026-06-12 23:08:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-09-28 05:29:00', '2026-09-28 14:59:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 1' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-09-28 14:59:00', fuente = 'Simulado';

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada, fuente)
SELECT r.id, e.id, 'bajada', 'vaciante', '2026-09-11 14:45:00', '2026-09-12 03:16:00', 'Simulado'
FROM ruta AS r CROSS JOIN embarcacion AS e
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
  AND e.nombre = 'Simulada 8' AND e.tipo = 'ferry'
ON DUPLICATE KEY UPDATE sentido = 'bajada', temporada = 'vaciante', llegada = '2026-09-12 03:16:00', fuente = 'Simulado';

COMMIT;

SELECT COUNT(*) AS viajes_completos FROM viaje WHERE llegada IS NOT NULL;
