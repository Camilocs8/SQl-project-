
-- ============================================
-- PROYECTO FINAL: TORNEO INTERFACULTADES 2025
-- Autor: Camilo Pobliti (modelo normalizado)
-- VERSIÓN: 8.0.34
-- ============================================


DROP DATABASE IF EXISTS torneointerfacultades1;
CREATE DATABASE IF NOT EXISTS torneointerfacultades1;
USE torneointerfacultades1;

-- ==============================
-- TABLA DE TORNEOS
-- ==============================
CREATE TABLE IF NOT EXISTS torneo (
    id_torneo INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    fecha_inicio DATETIME NOT NULL,
    fecha_fin DATETIME NOT NULL,
    deporte VARCHAR(50) NOT NULL
);

-- ==============================
-- TABLA DE EQUIPOS
-- ==============================
CREATE TABLE IF NOT EXISTS equipo (
    id_equipo INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    ciudad VARCHAR(50) NOT NULL
);

-- ==============================
-- TABLA INTERMEDIA EQUIPO - TORNEO
-- (Equipo inscripto en un torneo)
-- ==============================
CREATE TABLE IF NOT EXISTS equipo_torneo (
    id_equipo_torneo INT PRIMARY KEY AUTO_INCREMENT,
    id_equipo INT NOT NULL,
    id_torneo INT NOT NULL,
    UNIQUE (id_equipo, id_torneo),
    FOREIGN KEY (id_equipo) REFERENCES equipo(id_equipo),
    FOREIGN KEY (id_torneo) REFERENCES torneo(id_torneo)
);

-- ==============================
-- TABLA DE ESTADIOS
-- ==============================
CREATE TABLE IF NOT EXISTS estadio (
    id_estadio INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    ciudad VARCHAR(50) NOT NULL,
    capacidad INT,
    direccion VARCHAR(100)
);

-- ==============================
-- TABLA DE JUGADORES
-- ==============================
CREATE TABLE IF NOT EXISTS jugador (
    id_jugador INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    posicion VARCHAR(30) NOT NULL,
    id_equipo_torneo INT NOT NULL,
    FOREIGN KEY (id_equipo_torneo) REFERENCES equipo_torneo(id_equipo_torneo)
);

-- ==============================
-- TABLA DE PARTIDOS
-- 100% NORMALIZADA:
-- - referencia a equipo_torneo (no a equipo)
-- - sin id_torneo (se deduce por equipo_torneo)
-- - estadio obligatorio
-- ==============================
CREATE TABLE IF NOT EXISTS partido (
    id_partido INT PRIMARY KEY AUTO_INCREMENT,
    fecha_partido DATETIME NOT NULL,
    fase ENUM('Grupos', 'Cuartos', 'Semifinal', 'Final') NOT NULL,
    id_equipo_local INT NOT NULL,
    id_equipo_visitante INT NOT NULL,
    id_estadio INT NOT NULL,
    puntos_local INT DEFAULT 0,
    puntos_visitante INT DEFAULT 0,
    FOREIGN KEY (id_equipo_local) REFERENCES equipo_torneo(id_equipo_torneo),
    FOREIGN KEY (id_equipo_visitante) REFERENCES equipo_torneo(id_equipo_torneo),
    FOREIGN KEY (id_estadio) REFERENCES estadio(id_estadio)
);

-- ==============================
-- TABLA DE CLASIFICACION
-- (estadísticas por equipo_torneo)
-- ==============================
CREATE TABLE IF NOT EXISTS clasificacion (
    id_clasificacion INT PRIMARY KEY AUTO_INCREMENT,
    victorias INT DEFAULT 0,
    empates INT DEFAULT 0,
    derrotas INT DEFAULT 0,
    tantos_a_favor INT DEFAULT 0,
    tantos_en_contra INT DEFAULT 0,
    puntos_sumados INT DEFAULT 0,
    id_equipo_torneo INT NOT NULL,
    FOREIGN KEY (id_equipo_torneo) REFERENCES equipo_torneo(id_equipo_torneo)
);

-- ==============================
-- TABLA DE LESIONES
-- ==============================
CREATE TABLE IF NOT EXISTS lesion (
    id_lesion INT PRIMARY KEY AUTO_INCREMENT,
    id_jugador INT NOT NULL,
    fecha_lesion DATE NOT NULL,
    descripcion VARCHAR(255) NOT NULL,
    dias_estimados_baja INT NOT NULL,
    fecha_retorno_estimado DATE NOT NULL,
    registrado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_lesion_jugador
        FOREIGN KEY (id_jugador) REFERENCES jugador(id_jugador)
);



-- ==============================
-- INSERTS DE DATOS
-- ==============================

-- TORNEOS
INSERT INTO torneo (nombre, fecha_inicio, fecha_fin, deporte)
VALUES
('Interfacultades 2025', '2025-05-01', '2025-10-01', 'Básquet'),
('Torneo de Verano', '2025-11-22', '2025-12-23', 'Básquet');

-- EQUIPOS
INSERT INTO equipo (nombre, ciudad)
VALUES
('ECONOMICAS', 'Buenos Aires'),
('DERECHO', 'Buenos Aires'),
('BIOQUIMICAS', 'Buenos Aires'),
('POLITICAS', 'Buenos Aires'),
('MEDICINA', 'Buenos Aires'),
('ARQUITECTURA', 'Buenos Aires'),
('INGENIERIA', 'Buenos Aires'),
('PSICOLOGIA', 'Buenos Aires'),
('AGRARIAS', 'Buenos Aires'),
('HUMANIDADES', 'Buenos Aires'),
('POLITECNICO', 'Buenos Aires'),
('VETERINARIAS', 'Buenos Aires'),
('ODONTOLOGIA', 'Buenos Aires');

-- EQUIPO-TORNEO (todos en el torneo 1)
-- Se fuerzan los id_equipo_torneo para que sean estables y coherentes
INSERT INTO equipo_torneo (id_equipo_torneo, id_equipo, id_torneo)
VALUES
(1,  1, 1),
(2,  2, 1),
(3,  3, 1),
(4,  4, 1),
(5,  5, 1),
(6,  6, 1),
(7,  7, 1),
(8,  8, 1),
(9,  9, 1),
(10, 10, 1),
(11, 11, 1),
(12, 12, 1),
(13, 13, 1);

-- ESTADIOS
INSERT INTO estadio (nombre, ciudad, capacidad, direccion)
VALUES
('Estadio Universitario', 'Buenos Aires', 5000, 'Av. Córdoba 3500'),
('Polideportivo Central', 'Buenos Aires', 2500, 'Av. San Martín 4500');

-- ==============================
-- JUGADORES
-- (se mantienen igual, referenciando a equipo_torneo)
-- ==============================

-- JUGADORES DE ECONOMICAS (equipo_torneo = 1)
INSERT INTO jugador (nombre, apellido, fecha_nacimiento, posicion, id_equipo_torneo)
VALUES
('Camilo', 'Pobliti', '2003-11-08', 'Escolta', 1),
('Simón', 'Morales', '2000-12-05', 'Pívot', 1),
('Juan', 'Morales', '2007-04-02', 'Escolta', 1),
('Luciano', 'Silva', '2006-05-30', 'Base', 1),
('Felipe', 'Vega', '2007-10-18', 'Escolta', 1),
('Axel', 'Torres', '2006-03-23', 'Alero', 1),
('Luciano', 'Suárez', '2007-03-26', 'Alero', 1),
('Benjamín', 'López', '2000-08-07', 'Ala-Pívot', 1),
('Facundo', 'Pérez', '2007-06-10', 'Base', 1),
('Ignacio', 'Benítez', '2004-05-11', 'Alero', 1),
('Santiago', 'Rojas', '2004-11-17', 'Base', 1),
('Martín', 'Díaz', '2001-08-06', 'Pívot', 1);

-- JUGADORES DE DERECHO (equipo_torneo = 2)
INSERT INTO jugador (nombre, apellido, fecha_nacimiento, posicion, id_equipo_torneo) VALUES
('Martín', 'López', '2002-06-06', 'Base', 2),
('Ezequiel', 'Benítez', '2007-10-14', 'Base', 2),
('Ignacio', 'Domínguez', '2000-08-28', 'Base', 2),
('Dylan', 'Rodríguez', '2000-10-08', 'Escolta', 2),
('Dylan', 'Vega', '2006-01-18', 'Pívot', 2),
('Felipe', 'Pérez', '2001-03-12', 'Ala-Pívot', 2),
('Lucas', 'López', '2003-01-13', 'Escolta', 2),
('Emiliano', 'Suárez', '2001-04-10', 'Base', 2),
('Lucas', 'Rojas', '2003-07-16', 'Pívot', 2),
('Joaquín', 'Gómez', '2001-12-14', 'Base', 2),
('Dylan', 'Gómez', '2006-01-09', 'Pívot', 2),
('Lucas', 'López', '2007-03-15', 'Ala-Pívot', 2);

-- JUGADORES DE BIOQUIMICAS (equipo_torneo = 3)
INSERT INTO jugador (nombre, apellido, fecha_nacimiento, posicion, id_equipo_torneo) VALUES
('Lautaro', 'Alvarez', '2007-05-31', 'Escolta', 3),
('Juan', 'Rodríguez', '2005-10-24', 'Pívot', 3),
('Luciano', 'Vega', '2003-06-04', 'Base', 3),
('Martín', 'Rodríguez', '2002-02-25', 'Base', 3),
('Ignacio', 'Morales', '2000-04-06', 'Alero', 3),
('Agustín', 'Pérez', '2003-11-19', 'Pívot', 3),
('Martín', 'Vega', '2002-12-28', 'Pívot', 3),
('Ezequiel', 'Herrera', '2001-03-30', 'Base', 3),
('Felipe', 'Gómez', '2005-12-28', 'Ala-Pívot', 3),
('Thiago', 'Suárez', '2004-01-22', 'Escolta', 3),
('Nicolás', 'Aguirre', '2006-06-08', 'Escolta', 3),
('Bautista', 'Benítez', '2007-09-27', 'Alero', 3);

-- JUGADORES DE POLITICAS (equipo_torneo = 4)
INSERT INTO jugador (nombre, apellido, fecha_nacimiento, posicion, id_equipo_torneo) VALUES
('Facundo', 'González', '2004-10-21', 'Alero', 4),
('Santiago', 'Pérez', '2006-02-09', 'Base', 4),
('Axel', 'López', '2001-06-25', 'Ala-Pívot', 4),
('Agustín', 'Herrera', '2007-01-28', 'Escolta', 4),
('Simón', 'Romero', '2000-12-30', 'Base', 4),
('Franco', 'Torres', '2003-03-05', 'Pívot', 4),
('Tomás', 'Rojas', '2005-08-19', 'Escolta', 4),
('Luciano', 'Morales', '2004-07-16', 'Alero', 4),
('Felipe', 'Díaz', '2001-09-02', 'Ala-Pívot', 4),
('Thiago', 'Gómez', '2006-05-08', 'Pívot', 4),
('Mateo', 'Silva', '2003-11-23', 'Base', 4),
('Emiliano', 'Ruiz', '2005-12-11', 'Escolta', 4);

-- JUGADORES DE MEDICINA (equipo_torneo = 5)
INSERT INTO jugador (nombre, apellido, fecha_nacimiento, posicion, id_equipo_torneo) VALUES
('Tomás', 'Molina', '2007-03-02', 'Base', 5),
('Mateo', 'López', '2004-12-19', 'Alero', 5),
('Luciano', 'Benítez', '2000-07-17', 'Ala-Pívot', 5),
('Joaquín', 'Rodríguez', '2001-10-05', 'Escolta', 5),
('Ignacio', 'Rojas', '2006-09-30', 'Pívot', 5),
('Franco', 'Ruiz', '2002-06-25', 'Alero', 5),
('Agustín', 'Domínguez', '2003-01-13', 'Escolta', 5),
('Santiago', 'Romero', '2005-05-29', 'Base', 5),
('Juan', 'Aguirre', '2006-07-21', 'Pívot', 5),
('Martín', 'Silva', '2004-04-14', 'Base', 5),
('Axel', 'Suárez', '2003-10-03', 'Ala-Pívot', 5),
('Felipe', 'Herrera', '2001-12-09', 'Escolta', 5);

-- JUGADORES DE ARQUITECTURA (equipo_torneo = 6)
INSERT INTO jugador (nombre, apellido, fecha_nacimiento, posicion, id_equipo_torneo) VALUES
('Benjamín', 'Rodríguez', '2005-06-23', 'Alero', 6),
('Juan', 'Gómez', '2003-01-27', 'Base', 6),
('Santiago', 'Torres', '2004-05-04', 'Pívot', 6),
('Mateo', 'Rojas', '2007-09-22', 'Escolta', 6),
('Luciano', 'Díaz', '2001-03-30', 'Ala-Pívot', 6),
('Ezequiel', 'Benítez', '2002-07-10', 'Escolta', 6),
('Tomás', 'Fernández', '2000-05-14', 'Base', 6),
('Nicolás', 'González', '2005-01-09', 'Pívot', 6),
('Lautaro', 'Ruiz', '2006-02-26', 'Base', 6),
('Felipe', 'Morales', '2003-08-02', 'Alero', 6),
('Dylan', 'Suárez', '2004-11-18', 'Escolta', 6),
('Martín', 'Vega', '2006-10-16', 'Ala-Pívot', 6);

-- JUGADORES DE INGENIERIA (equipo_torneo = 7)
INSERT INTO jugador (nombre, apellido, fecha_nacimiento, posicion, id_equipo_torneo) VALUES
('Agustín', 'Molina', '2000-02-21', 'Pívot', 7),
('Franco', 'Rodríguez', '2006-01-04', 'Base', 7),
('Luciano', 'López', '2003-10-06', 'Alero', 7),
('Juan', 'Aguirre', '2005-03-13', 'Escolta', 7),
('Ignacio', 'Rojas', '2001-07-28', 'Ala-Pívot', 7),
('Thiago', 'Suárez', '2004-04-12', 'Escolta', 7),
('Santiago', 'Pérez', '2006-06-30', 'Base', 7),
('Lucas', 'Benítez', '2002-09-01', 'Ala-Pívot', 7),
('Felipe', 'Morales', '2007-02-19', 'Pívot', 7),
('Joaquín', 'Gómez', '2003-05-21', 'Alero', 7),
('Dylan', 'Domínguez', '2005-12-25', 'Escolta', 7),
('Martín', 'Silva', '2001-11-29', 'Base', 7);

-- JUGADORES DE PSICOLOGIA (equipo_torneo = 8)
INSERT INTO jugador (nombre, apellido, fecha_nacimiento, posicion, id_equipo_torneo) VALUES
('Thiago', 'Herrera', '2004-02-02', 'Base', 8),
('Santiago', 'Rodríguez', '2006-09-26', 'Alero', 8),
('Mateo', 'Pérez', '2007-07-21', 'Escolta', 8),
('Luciano', 'Benítez', '2003-08-31', 'Pívot', 8),
('Agustín', 'Morales', '2002-04-17', 'Ala-Pívot', 8),
('Franco', 'Rojas', '2005-06-15', 'Escolta', 8),
('Benjamín', 'Silva', '2001-02-18', 'Base', 8),
('Lucas', 'Aguirre', '2000-03-10', 'Alero', 8),
('Martín', 'Gómez', '2007-10-14', 'Escolta', 8),
('Felipe', 'Fernández', '2004-05-23', 'Pívot', 8),
('Joaquín', 'Domínguez', '2001-01-25', 'Base', 8),
('Nicolás', 'Ruiz', '2003-09-29', 'Ala-Pívot', 8);

-- JUGADORES DE AGRARIAS (equipo_torneo = 9)
INSERT INTO jugador (nombre, apellido, fecha_nacimiento, posicion, id_equipo_torneo) VALUES
('Ignacio', 'Suárez', '2007-03-15', 'Ala-Pívot', 9),
('Lautaro', 'Herrera', '2000-11-12', 'Escolta', 9),
('Tomás', 'González', '2004-02-22', 'Base', 9),
('Juan', 'Rojas', '2003-10-18', 'Alero', 9),
('Franco', 'Morales', '2006-06-02', 'Pívot', 9),
('Felipe', 'López', '2001-04-29', 'Alero', 9),
('Luciano', 'Torres', '2002-09-09', 'Escolta', 9),
('Santiago', 'Domínguez', '2005-12-08', 'Base', 9),
('Mateo', 'Silva', '2000-07-13', 'Ala-Pívot', 9),
('Benjamín', 'Pérez', '2007-09-28', 'Pívot', 9),
('Martín', 'Benítez', '2005-05-17', 'Escolta', 9),
('Ezequiel', 'Aguirre', '2003-06-30', 'Base', 9);

-- JUGADORES DE HUMANIDADES (equipo_torneo = 10)
INSERT INTO jugador (nombre, apellido, fecha_nacimiento, posicion, id_equipo_torneo) VALUES
('Mateo', 'Ruiz', '2002-03-21', 'Base', 10),
('Thiago', 'Morales', '2001-08-19', 'Escolta', 10),
('Agustín', 'Aguirre', '2006-04-12', 'Alero', 10),
('Luciano', 'Benítez', '2003-05-29', 'Pívot', 10),
('Franco', 'Pérez', '2005-01-07', 'Ala-Pívot', 10),
('Joaquín', 'Suárez', '2004-09-17', 'Escolta', 10),
('Juan', 'López', '2000-12-25', 'Base', 10),
('Felipe', 'Domínguez', '2002-10-03', 'Ala-Pívot', 10),
('Santiago', 'González', '2007-06-22', 'Pívot', 10),
('Tomás', 'Herrera', '2003-02-14', 'Escolta', 10),
('Martín', 'Rodríguez', '2001-11-26', 'Base', 10),
('Lautaro', 'Rojas', '2006-08-05', 'Alero', 10);

-- JUGADORES DE POLITECNICO (equipo_torneo = 11)
INSERT INTO jugador (nombre, apellido, fecha_nacimiento, posicion, id_equipo_torneo) VALUES
('Ignacio', 'Ruiz', '2006-03-30', 'Base', 11),
('Felipe', 'Fernández', '2000-05-14', 'Escolta', 11),
('Luciano', 'Morales', '2003-12-21', 'Ala-Pívot', 11),
('Mateo', 'Benítez', '2002-02-10', 'Alero', 11),
('Ezequiel', 'Romero', '2007-01-19', 'Pívot', 11),
('Juan', 'Aguirre', '2001-09-13', 'Escolta', 11),
('Martín', 'Suárez', '2004-07-28', 'Ala-Pívot', 11),
('Santiago', 'Gómez', '2003-06-18', 'Base', 11),
('Axel', 'Silva', '2005-05-24', 'Alero', 11),
('Thiago', 'Rodríguez', '2006-11-07', 'Pívot', 11),
('Tomás', 'López', '2000-09-30', 'Escolta', 11),
('Franco', 'Vega', '2002-12-04', 'Base', 11);

-- JUGADORES DE VETERinARIAS (equipo_torneo = 12)
INSERT INTO jugador (nombre, apellido, fecha_nacimiento, posicion, id_equipo_torneo) VALUES
('Lucas', 'González', '2004-05-12', 'Base', 12),
('Agustín', 'Torres', '2003-09-05', 'Escolta', 12),
('Benjamín', 'Morales', '2006-01-27', 'Pívot', 12),
('Santiago', 'Rojas', '2002-03-17', 'Ala-Pívot', 12),
('Thiago', 'Silva', '2005-02-14', 'Alero', 12),
('Martín', 'Rodríguez', '2000-04-26', 'Escolta', 12),
('Felipe', 'López', '2001-07-09', 'Base', 12),
('Franco', 'Domínguez', '2007-08-20', 'Pívot', 12),
('Luciano', 'Ruiz', '2003-12-23', 'Ala-Pívot', 12),
('Ezequiel', 'Benítez', '2004-06-15', 'Alero', 12),
('Juan', 'Pérez', '2006-10-30', 'Escolta', 12),
('Tomás', 'Suárez', '2002-09-02', 'Base', 12);

-- JUGADORES DE ODONTOLOGIA (equipo_torneo = 13)
INSERT INTO jugador (nombre, apellido, fecha_nacimiento, posicion, id_equipo_torneo) VALUES
('Mateo', 'Fernández', '2003-01-07', 'Base', 13),
('Lautaro', 'Rodríguez', '2001-02-22', 'Escolta', 13),
('Ignacio', 'Aguirre', '2004-09-29', 'Alero', 13),
('Joaquín', 'Molina', '2007-04-05', 'Ala-Pívot', 13),
('Felipe', 'Morales', '2002-06-10', 'Pívot', 13),
('Lucas', 'Suárez', '2006-12-16', 'Escolta', 13),
('Tomás', 'Vega', '2003-05-20', 'Ala-Pívot', 13),
('Franco', 'Rojas', '2005-08-12', 'Alero', 13),
('Agustín', 'Benítez', '2001-11-04', 'Base', 13),
('Nicolás', 'López', '2000-07-15', 'Pívot', 13),
('Santiago', 'Domínguez', '2004-02-09', 'Escolta', 13),
('Juan', 'Pérez', '2005-10-28', 'Base', 13);

-- ==============================
-- INSERTS DE PARTIDOS
-- Ahora: id_equipo_local / id_equipo_visitante = id_equipo_torneo
--        id_estadio obligatorio
-- El orden de inserción preserva los id_partido 1..22
-- ==============================

-- PARTIDOS INICIALES (id_partido = 1,2)
INSERT INTO partido (fecha_partido, fase, id_equipo_local, id_equipo_visitante, id_estadio, puntos_local, puntos_visitante)
VALUES
('2025-06-01', 'Grupos', 1, 2, 1, 80, 75),  -- ECONOMICAS vs DERECHO (Estadio 1)
('2025-06-02', 'Grupos', 2, 1, 2, 65, 90);  -- DERECHO vs ECONOMICAS (Estadio 2)

-- FASE DE GRUPOS - INTERFACULTADES 2025

-- Lunes 1/9  (id_partido = 3,4,5)
INSERT INTO partido (fecha_partido, fase, id_equipo_local, id_equipo_visitante, id_estadio, puntos_local, puntos_visitante)
VALUES
('2025-09-01', 'Grupos', 2, 3, 2, 78, 72),   -- DERECHO vs BIOQUIMICAS (ZONA A)    Estadio 2
('2025-09-01', 'Grupos', 4, 1, 2, 77, 81),   -- POLITICAS vs ECONOMICAS (ZONA B)  Estadio 2
('2025-09-01', 'Grupos', 5, 6, 1, 69, 74);   -- MEDICINA vs ARQUITECTURA (ZONA C) Estadio 1

-- Miércoles 3/9 (id_partido = 6,7,8)
INSERT INTO partido (fecha_partido, fase, id_equipo_local, id_equipo_visitante, id_estadio, puntos_local, puntos_visitante)
VALUES
('2025-09-03', 'Grupos', 7, 8, 1, 83, 79),   -- INGENIERIA vs PSICOLOGIA (ZONA D) Estadio 1
('2025-09-03', 'Grupos', 9, 10, 1, 71, 67),  -- AGRARIAS vs HUMANIDADES (ZONA D) Estadio 1
('2025-09-03', 'Grupos', 3, 11, 1, 65, 70);  -- BIOQUIMICAS vs POLITECNICO (ZONA A) Estadio 1

-- Lunes 8/9 (id_partido = 9,10,11)
INSERT INTO partido (fecha_partido, fase, id_equipo_local, id_equipo_visitante, id_estadio, puntos_local, puntos_visitante)
VALUES
('2025-09-08', 'Grupos', 1, 12, 1, 84, 79),  -- ECONOMICAS vs VETERINARIAS (ZONA B) Estadio 1
('2025-09-08', 'Grupos', 6, 13, 2, 73, 66),  -- ARQUITECTURA vs ODONTOLOGIA (ZONA C) Estadio 2
('2025-09-08', 'Grupos', 7, 9, 1, 77, 80);   -- INGENIERIA vs AGRARIAS (ZONA D) Estadio 1

-- Miércoles 10/9 (id_partido = 12,13,14)
INSERT INTO partido (fecha_partido, fase, id_equipo_local, id_equipo_visitante, id_estadio, puntos_local, puntos_visitante)
VALUES
('2025-09-10', 'Grupos', 2, 11, 2, 88, 81),  -- DERECHO vs POLITECNICO (ZONA A) Estadio 2
('2025-09-10', 'Grupos', 4, 12, 2, 75, 69),  -- POLITICAS vs VETERINARIAS (ZONA B) Estadio 2
('2025-09-10', 'Grupos', 5, 13, 1, 79, 83);  -- MEDICINA vs ODONTOLOGIA (ZONA C) Estadio 1

-- Lunes 15/9 (id_partido = 15)
INSERT INTO partido (fecha_partido, fase, id_equipo_local, id_equipo_visitante, id_estadio, puntos_local, puntos_visitante)
VALUES
('2025-09-15', 'Grupos', 7, 9, 1, 86, 78);   -- INGENIERIA vs AGRARIAS (ZONA D) Estadio 1

-- Cuartos de final (id_partido = 16..19)
INSERT INTO partido (fecha_partido, fase, id_equipo_local, id_equipo_visitante, id_estadio, puntos_local, puntos_visitante)
VALUES
('2025-07-01', 'Cuartos', 1, 4, 1, 85, 77),   -- ECONOMICAS vs POLITICAS     Estadio 1
('2025-07-02', 'Cuartos', 6, 8, 2, 63, 58),   -- ARQUITECTURA vs PSICOLOGIA  Estadio 2
('2025-07-03', 'Cuartos', 10, 12, 2, 79, 82), -- HUMANIDADES vs VETERINARIAS Estadio 2
('2025-07-04', 'Cuartos', 3, 7, 1, 75, 83);   -- BIOQUIMICAS vs INGENIERIA   Estadio 1

-- Semifinales (id_partido = 20,21)
INSERT INTO partido (fecha_partido, fase, id_equipo_local, id_equipo_visitante, id_estadio, puntos_local, puntos_visitante)
VALUES
('2025-07-10', 'Semifinal', 1, 6, 1, 92, 88), -- ECONOMICAS vs ARQUITECTURA Estadio 1
('2025-07-11', 'Semifinal', 7, 12, 1, 85, 79);-- INGENIERIA vs VETERINARIAS Estadio 1

-- Final (id_partido = 22)
INSERT INTO partido (fecha_partido, fase, id_equipo_local, id_equipo_visitante, id_estadio, puntos_local, puntos_visitante)
VALUES
('2025-07-20', 'Final', 1, 7, 1, 91, 60);     -- ECONOMICAS vs INGENIERIA Estadio 1

-- CLASIFICACIÓN (se mantiene igual, vinculado a equipo_torneo)
INSERT INTO clasificacion (victorias, empates, derrotas, tantos_a_favor, tantos_en_contra, puntos_sumados, id_equipo_torneo)
VALUES
(1, 0, 0, 80, 75, 3, 1),
(0, 0, 1, 75, 80, 0, 2);

-- lesiones 
INSERT INTO lesion (
    id_jugador,
    fecha_lesion,
    descripcion,
    dias_estimados_baja,
    fecha_retorno_estimado
) VALUES
-- Jugador lesionado (BIOQUIMICAS)
(25, '2025-09-15', 'Rotura fibrilar leve durante fase de grupos', 21, DATE_ADD('2025-09-15', INTERVAL 21 DAY)),
-- Jugador lesionado (INGENIERIA)
(61, '2025-07-12', 'Esguince de rodilla en semifinal vs Medicina', 30, DATE_ADD('2025-07-12', INTERVAL 30 DAY));


-- ==============================
--            VISTAS
-- Ajustadas al modelo normalizado
-- ==============================

/* Vista 1:
   Equipos inscriptos en torneos, ciudad y deporte. */
CREATE OR REPLACE VIEW vista_equipo_torneo AS
SELECT 
    et.id_equipo_torneo,
    e.nombre AS equipo,
    e.ciudad,
    t.nombre AS torneo,
    t.deporte
FROM equipo_torneo et
JOIN equipo e ON et.id_equipo = e.id_equipo
JOIN torneo t ON et.id_torneo = t.id_torneo;

SELECT * FROM vista_equipo_torneo;

/* Vista 2:
   Promedio de puntos por partido de cada equipo_torneo
   (mostrado por nombre de equipo y torneo). */
CREATE OR REPLACE VIEW vista_puntos_por_partido_equipo AS
SELECT 
    e.nombre AS equipo,
    t.nombre AS torneo,
    ROUND(
        SUM(
            CASE 
                WHEN p.id_equipo_local = et.id_equipo_torneo  THEN p.puntos_local
                WHEN p.id_equipo_visitante = et.id_equipo_torneo THEN p.puntos_visitante
                ELSE 0
            END
        )
        /
        COUNT(
            CASE 
                WHEN p.id_equipo_local = et.id_equipo_torneo
                  OR p.id_equipo_visitante = et.id_equipo_torneo
                THEN 1
            END
        )
    , 2) AS puntos_por_partido
FROM equipo_torneo et
JOIN equipo e ON et.id_equipo = e.id_equipo
JOIN torneo t ON et.id_torneo = t.id_torneo
JOIN partido p 
    ON p.id_equipo_local = et.id_equipo_torneo
    OR p.id_equipo_visitante = et.id_equipo_torneo
GROUP BY e.nombre, t.nombre
ORDER BY puntos_por_partido DESC;

SELECT * FROM vista_puntos_por_partido_equipo;

/* Vista 3:
   Clasificación general calculada a partir de los partidos
   (Victorias, Derrotas, +/- promedio), por equipo_torneo. */
CREATE OR REPLACE VIEW vista_clasificacion_general AS 
SELECT 
    e.nombre AS `Equipo`,
    t.nombre AS `Torneo`,

    SUM(
        CASE 
            WHEN (p.id_equipo_local = et.id_equipo_torneo AND p.puntos_local > p.puntos_visitante)
              OR (p.id_equipo_visitante = et.id_equipo_torneo AND p.puntos_visitante > p.puntos_local)
            THEN 1 ELSE 0
        END
    ) AS `Victorias`,

    SUM(
        CASE 
            WHEN (p.id_equipo_local = et.id_equipo_torneo AND p.puntos_local < p.puntos_visitante)
              OR (p.id_equipo_visitante = et.id_equipo_torneo AND p.puntos_visitante < p.puntos_local)
            THEN 1 ELSE 0
        END
    ) AS `Derrotas`,

    ROUND(AVG(
        CASE 
            WHEN p.id_equipo_local = et.id_equipo_torneo 
                 THEN p.puntos_local - p.puntos_visitante
            WHEN p.id_equipo_visitante = et.id_equipo_torneo 
                 THEN p.puntos_visitante - p.puntos_local
            ELSE NULL
        END
    ), 2) AS `Promedio +/-`

FROM equipo_torneo et
JOIN equipo e ON et.id_equipo = e.id_equipo
JOIN torneo t ON et.id_torneo = t.id_torneo
LEFT JOIN partido p 
    ON p.id_equipo_local = et.id_equipo_torneo
    OR p.id_equipo_visitante = et.id_equipo_torneo

GROUP BY e.nombre, t.nombre
ORDER BY `Promedio +/-` DESC, `Victorias` DESC;

SELECT * FROM vista_clasificacion_general;

/* Vista 4:
   Resultados de partidos: quién jugó, marcador, torneo y estadio. */
CREATE OR REPLACE VIEW vista_partidos_resultados AS
SELECT 
    p.id_partido,
    p.fecha_partido,
    p.fase,
    e_local.nombre  AS equipo_local,
    e_visit.nombre  AS equipo_visitante,
    p.puntos_local,
    p.puntos_visitante,
    t.nombre        AS torneo,
    es.nombre       AS estadio
FROM partido p
JOIN equipo_torneo et_local 
    ON p.id_equipo_local = et_local.id_equipo_torneo
JOIN equipo e_local 
    ON et_local.id_equipo = e_local.id_equipo
JOIN equipo_torneo et_visit 
    ON p.id_equipo_visitante = et_visit.id_equipo_torneo
JOIN equipo e_visit 
    ON et_visit.id_equipo = e_visit.id_equipo
JOIN torneo t 
    ON et_local.id_torneo = t.id_torneo
JOIN estadio es 
    ON p.id_estadio = es.id_estadio;

SELECT * FROM vista_partidos_resultados;


-- ============================================
--              FUNCIONES
-- Adaptadas a id_equipo_torneo
-- ============================================

DELIMITER $$

/* FUNCIÓN 1
   Promedio de puntos convertidos por un equipo_torneo
   en todos los partidos que jugó. */
DROP FUNCTION IF EXISTS fn_promedio_puntos_equipo $$
CREATE FUNCTION fn_promedio_puntos_equipo(
    p_id_equipo_torneo INT
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE v_promedio DECIMAL(10,2);

    SELECT AVG(puntos)
    INTO v_promedio
    FROM (
        SELECT 
            CASE
                WHEN p.id_equipo_local = p_id_equipo_torneo THEN p.puntos_local
                WHEN p.id_equipo_visitante = p_id_equipo_torneo THEN p.puntos_visitante
            END AS puntos
        FROM partido p
        WHERE p.id_equipo_local = p_id_equipo_torneo
           OR p.id_equipo_visitante = p_id_equipo_torneo
    ) AS sub;

    RETURN v_promedio;
END $$

/* FUNCIÓN 2
   Promedio de puntos recibidos en contra por un equipo_torneo. */
DROP FUNCTION IF EXISTS fn_promedio_puntos_recibidos $$
CREATE FUNCTION fn_promedio_puntos_recibidos(
    p_id_equipo_torneo INT
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN (
        SELECT AVG(
            CASE
                WHEN p.id_equipo_local = p_id_equipo_torneo THEN p.puntos_visitante
                WHEN p.id_equipo_visitante = p_id_equipo_torneo THEN p.puntos_local
            END
        )
        FROM partido p
        WHERE p.id_equipo_local = p_id_equipo_torneo
           OR p.id_equipo_visitante = p_id_equipo_torneo
    );
END $$

DELIMITER ;

-- Ver FUNCION N°1 se vera en una tabla que muestra informacion sobre el equipo 
SELECT  fn_promedio_puntos_equipo(1)   AS promedio_puntos_a_favor_equipo;

-- ------------------------------------------------------
-- SELECT para la tabla de la FUNC 1  mostrada en el pdf 
-- ------------------------------------------------------


SELECT 
    e.nombre AS equipo,
    
    -- cantidad de partidos jugados
    (
        SELECT COUNT(*) 
        FROM partido p 
        WHERE p.id_equipo_local = e.id_equipo
           OR p.id_equipo_visitante = e.id_equipo
    ) AS partidos_jugados,
    
    -- puntos totales anotados
    (
        SELECT SUM(
            CASE
                WHEN p.id_equipo_local = e.id_equipo THEN p.puntos_local
                WHEN p.id_equipo_visitante = e.id_equipo THEN p.puntos_visitante
            END
        )
        FROM partido p
        WHERE p.id_equipo_local = e.id_equipo
           OR p.id_equipo_visitante = e.id_equipo
    ) AS puntos_totales,
    
    -- función solicitada
    fn_promedio_puntos_equipo(e.id_equipo) AS promedio_puntos

FROM equipo e
ORDER BY promedio_puntos DESC;


-- Ver FUNCION N°2


-- ============================================
--  			STORED PROCEDURES 
-- ============================================



-- =========================================
-- Stored Procedure N°  
-- Actualiza el resultado de un partido de ser necesario.s
-- =========================================
DROP PROCEDURE IF EXISTS sp_listar_partidos_equipo;
DELIMITER $$

CREATE PROCEDURE sp_listar_partidos_equipo(
    IN p_id_equipo_torneo INT
)
BEGIN
    SELECT 
        p.id_partido,
        p.fecha_partido,
        p.fase,
        e_local.nombre  AS equipo_local,
        e_visit.nombre  AS equipo_visitante,
        p.puntos_local,
        p.puntos_visitante,
        es.nombre AS estadio
    FROM partido p
    JOIN equipo_torneo etl ON p.id_equipo_local = etl.id_equipo_torneo
    JOIN equipo_torneo etv ON p.id_equipo_visitante = etv.id_equipo_torneo
    JOIN equipo e_local ON etl.id_equipo = e_local.id_equipo
    JOIN equipo e_visit ON etv.id_equipo = e_visit.id_equipo
    JOIN estadio es ON p.id_estadio = es.id_estadio
    WHERE etl.id_equipo_torneo = p_id_equipo_torneo
       OR etv.id_equipo_torneo = p_id_equipo_torneo
    ORDER BY p.fecha_partido;
END$$

DELIMITER ;


-- =========================================
-- Stored Procedure N° 2 
-- Registra una lesión para un jugador.
-- =========================================
DROP PROCEDURE IF EXISTS sp_registrar_lesion;
DELIMITER $$

CREATE PROCEDURE sp_registrar_lesion(
    IN  p_id_jugador INT,
    IN  p_fecha_lesion DATE,
    IN  p_descripcion VARCHAR(255),
    IN  p_dias_baja INT,
    OUT p_mensaje VARCHAR(255)
)
BEGIN
    DECLARE v_existe INT DEFAULT 0;
    DECLARE v_fecha_retorno DATE;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET p_mensaje = 'Error interno: la operación no pudo completarse.';
    END;

    -- VALIDACIONES
    IF p_descripcion IS NULL OR p_descripcion = '' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La descripción no puede estar vacía.';
    END IF;

    IF p_dias_baja < 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Los días de baja no pueden ser negativos.';
    END IF;

    SELECT COUNT(*) INTO v_existe
    FROM jugador
    WHERE id_jugador = p_id_jugador;

    IF v_existe = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El jugador no existe.';
    END IF;

    -- CALCULAR FECHA DE RETORNO
    SET v_fecha_retorno = DATE_ADD(p_fecha_lesion, INTERVAL p_dias_baja DAY);

    START TRANSACTION;

        INSERT INTO lesion (
            id_jugador,
            fecha_lesion,
            descripcion,
            dias_estimados_baja,
            fecha_retorno_estimado
        ) VALUES (
            p_id_jugador,
            p_fecha_lesion,
            p_descripcion,
            p_dias_baja,
            v_fecha_retorno
        );

    COMMIT;

    -- SELECT FINAL COMPLETO
    SELECT 
        j.nombre,
        j.apellido,
        j.posicion,
        e.nombre AS equipo,
        t.nombre AS torneo,
        p_descripcion AS lesion,
        v_fecha_retorno AS fecha_retorno_estimado
    FROM jugador j
    JOIN equipo_torneo et ON j.id_equipo_torneo = et.id_equipo_torneo
    JOIN equipo e ON et.id_equipo = e.id_equipo
    JOIN torneo t ON et.id_torneo = t.id_torneo
    WHERE j.id_jugador = p_id_jugador;

    SET p_mensaje = CONCAT(
        'Lesión registrada correctamente. Retorno estimado: ',
        v_fecha_retorno
    );
END$$

DELIMITER ;


-- =========================================
-- Llamar SP 1
-- =========================================


CALL sp_listar_partidos_equipo(1);




-- =========================================
-- Llamar SP 2
-- =========================================

CALL sp_registrar_lesion(
    12,
    '2025-07-12',
    'Rotura de ligamento cruzado anterior',
    30,
    @msg
);



-- ============================================
--                TRIGGERS
-- ============================================

DELIMITER $$

-- ============================
-- TRIGGER 1 
-- ============================
DROP TRIGGER IF EXISTS trg_bloquear_cambio_de_equipo;
DELIMITER $$

CREATE TRIGGER trg_bloquear_cambio_de_equipo
BEFORE UPDATE ON jugador
FOR EACH ROW
BEGIN
    -- Si el jugador intenta cambiar de equipo_torneo, se bloquea
    IF NEW.id_equipo_torneo <> OLD.id_equipo_torneo THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No se puede cambiar un jugador de equipo durante el torneo.';
    END IF;
END$$

DELIMITER ;



-- ============================
-- TRIGGER 2
-- ============================
 
 DROP TRIGGER IF EXISTS trg_estadio_horario_ocupado;
DELIMITER $$

CREATE TRIGGER trg_estadio_horario_ocupado
BEFORE INSERT ON partido
FOR EACH ROW
BEGIN
    -- Verifica si ya existe un partido en el mismo estadio y misma fecha/hora
    IF EXISTS (
        SELECT 1
        FROM partido
        WHERE id_estadio = NEW.id_estadio
          AND fecha_partido = NEW.fecha_partido
    ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No se puede programar un partido en el mismo estadio y misma hora.';
    END IF;
END$$

DELIMITER ;


-- ============================
-- TRIGGER 3
-- ============================

DROP TRIGGER IF EXISTS trg_jugador_equipo_unico;
DELIMITER $$

CREATE TRIGGER trg_jugador_equipo_unico
BEFORE INSERT ON jugador
FOR EACH ROW
BEGIN
    -- Verificar si ya está inscripto en otro equipo
    IF EXISTS (
        SELECT 1
        FROM jugador
        WHERE nombre = NEW.nombre
          AND apellido = NEW.apellido
          AND id_equipo_torneo <> NEW.id_equipo_torneo
    ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El jugador ya pertenece a otro equipo del torneo.';
    END IF;
END$$

DELIMITER ;
