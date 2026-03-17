-- Crear la base de datos
CREATE DATABASE cofradia_santelmo;

-- Conectarse a la base de datos
\c cofradia_santelmo;

-----------------------------------------
-- TABLAS
-----------------------------------------

-- Tabla de pescadores

CREATE TABLE pescadores (
    id_pescador SERIAL PRIMARY KEY,
    nombre_completo VARCHAR(200) NOT NULL,
    dni VARCHAR(12) UNIQUE,
    años_experiencia INT
);

-- Tabla de barcos

CREATE TABLE barcos (
    id_barco SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    matricula VARCHAR(20) UNIQUE,
    capacidad_kg INT,
    fk_patron INT,
    FOREIGN KEY (fk_patron) REFERENCES pescadores(id_pescador)
);

-- Tabla de capturas

CREATE TABLE capturas (
    id_captura SERIAL PRIMARY KEY,
    fk_barco INT,
    especie VARCHAR(100),
    kilos NUMERIC(10,2),
    fecha DATE,
    FOREIGN KEY (fk_barco) REFERENCES barcos(id_barco)
);

-- Tabla de subastas

CREATE TABLE subastas (
    id_subasta SERIAL PRIMARY KEY,
    fk_captura INT,
    precio_kg NUMERIC(10,2),
    comprador VARCHAR(200),
    total_pagado NUMERIC(10,2),
    FOREIGN KEY (fk_captura) REFERENCES capturas(id_captura)
);


-----------------------------------------
-- INSERCIONES
-----------------------------------------
-----------------------------------------
-- PESCADORES
-----------------------------------------
INSERT INTO pescadores (nombre_completo, dni, años_experiencia) VALUES
('Juan Pérez', '12345678A', 10),
('Antonio Ruiz', '23456789B', 15),
('Manuel López', '34567890C', 8),
('Pedro Gómez', '45678901D', 5); -- Pescador sin barco


-----------------------------------------
-- BARCOS
-----------------------------------------
INSERT INTO barcos (nombre, matricula, capacidad_kg, fk_patron) VALUES
('Mar Azul', 'MAT-001', 500, 1),
('La Esperanza', 'MAT-002', 750, 2),
('Nuevo Horizonte', 'MAT-003', 600, 3),
('Aventura Marina', 'MAT-004', 400, 1); -- Barco sin capturas


-----------------------------------------
-- CAPTURAS
-----------------------------------------
INSERT INTO capturas (especie, kilos, fecha, fk_barco) VALUES
('Atún', 200, '2026-03-10', 1),
('Sardina', 300, '2026-03-11', 2),
('Merluza', 150, '2026-03-12', 3),
('Pulpo', 100, '2026-03-13', 1),
('Calamar', 120, '2026-03-14', 2), -- Captura sin subasta
('Caballa', 250, '2026-03-15', 1); -- Captura con subasta


-----------------------------------------
-- SUBASTAS
-----------------------------------------
INSERT INTO subastas (fk_captura, precio_kg, comprador, total_pagado) VALUES
(1, 8.50, 'Pescados Sur S.L.', 1700),
(2, 3.20, 'Distribuciones Marinas', 960),
(3, 6.00, 'Mercado Central', 900),
(4, 10.00, 'Restaurante El Puerto', 1000),
(6, 5.50, 'Pescados Costa', 1375);
-- NOTA: La captura con id 5 ("Calamar") no tiene subasta

