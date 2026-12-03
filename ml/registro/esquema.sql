-- Tablas de RíoRutas para registrar viajes (MySQL 8).
-- No borra nada: si una tabla ya existe, la deja como está.
-- Si tu equipo ya tiene su base RíoRutas con viajes, no ejecutes este archivo:
-- usa esa base y ajusta los nombres en ml/exportar.sql.

CREATE DATABASE IF NOT EXISTS riorutas CHARACTER SET utf8mb4;
USE riorutas;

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
