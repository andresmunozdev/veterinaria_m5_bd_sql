
Repositorio GitHub

https://github.com/andresmunozdev/veterinaria_m5_bd_sql.git 

URL Repo
https://github.com/andresmunozdev/veterinaria_m5_bd_sql


Archivos:

Esquema_BD_Clinica_Vet.png ==> Esquema BD exportado desde PGAdmin
scripts_BD_Clinica_Veterinaria_M5_AMuñoz.sql ==> Scritps Creación BD, Tablas, Update, Insert, Select 

Archivos Backups BD

bk_clinica_veterinaria.sql ==> Backup formato SQL 
orig_bk_bd_veterinaria_AMunoz_M5.tar ==> Backup formato tar 

 
-----------------


-- 1.- CREACIÓN DE BD.

-- BD: clinica_veterinaria


-- DROP DATABASE IF EXISTS clinica_veterinaria;

CREATE DATABASE clinica_veterinaria
    WITH
    OWNER = postgres
    ENCODING = 'UTF8'
    LC_COLLATE = 'C'
    LC_CTYPE = 'C'
    LOCALE_PROVIDER = 'libc'
    TABLESPACE = pg_default
    CONNECTION LIMIT = -1
    IS_TEMPLATE = False;

-- 2.- CREACIÓN DE TABLAS.

--Crear Tabla Dueño (dueno) ==> OK

CREATE TABLE dueno (
    id_dueno SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL CHECK (length(nombre) > 2),
    direccion VARCHAR(200),
    telefono VARCHAR(20) NOT NULL
);


--Crear Tabla mascota ==> OK +

CREATE TABLE mascota (
    id_mascota SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    tipo VARCHAR(50) NOT NULL CHECK (tipo IN ('Perro', 'Gato', 'Ave', 'Reptil', 'Otro')),
    fecha_nacimiento DATE NOT NULL CHECK (fecha_nacimiento <= CURRENT_DATE),
    id_dueno INT NOT NULL,
    CONSTRAINT fk_dueno FOREIGN KEY (id_dueno) 
        REFERENCES dueno(id_dueno) ON DELETE CASCADE
);

-- Crear tabla profesional ==> OK 

CREATE TABLE profesional (
    id_profesional SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    especialidad VARCHAR(100) NOT NULL
);


-- Crear Tabla atencion ==> OK

CREATE TABLE atencion (
    id_atencion SERIAL PRIMARY KEY,
    fecha_atencion DATE NOT NULL DEFAULT CURRENT_DATE,
    descripcion TEXT NOT NULL,
    id_mascota INT NOT NULL,
    id_profesional INT NOT NULL,
    CONSTRAINT fk_mascota FOREIGN KEY (id_mascota) 
        REFERENCES mascota(id_mascota) ON DELETE CASCADE,
    CONSTRAINT fk_profesional FOREIGN KEY (id_profesional) 
        REFERENCES profesional(id_profesional) ON DELETE RESTRICT
);


-- 3.- Carga o insersión de Datos en la BD.

INSERT INTO dueno (nombre, direccion, telefono) VALUES
('Juan Pérez', 'Calle Falsa 123', '555-1234'),
('Ana Gómez', 'Avenida Siempre Viva 456', '555-5678'),
('Carlos Ruiz', 'Calle 8 de Octubre 789', '555-8765');

INSERT INTO mascota (nombre, tipo, fecha_nacimiento, id_dueno) VALUES
('Rex', 'Perro', '2020-05-10', 1),
('Luna', 'Gato', '2019-02-20', 2),
('Fido', 'Perro', '2021-03-15', 3);

INSERT INTO profesional (nombre, especialidad) VALUES
('Dr. Martínez', 'Veterinario'),
('Dr. Pérez', 'Especialista en dermatología'),
('Dr. López', 'Cardiólogo veterinario');

INSERT INTO atencion (fecha_atencion, descripcion, id_mascota, id_profesional) VALUES
('2025-03-01', 'Chequeo general', 1, 1),
('2025-03-05', 'Tratamiento dermatológico', 2, 2),
('2025-03-07', 'Consulta cardiológica', 3, 3);


-- 4.- Consultas

-- 4.1: Obtener todos los dueños y sus mascotas
SELECT d.nombre AS dueño, m.nombre AS mascota, m.tipo
FROM dueno d
INNER JOIN mascota m ON d.id_dueno = m.id_dueno;



-- 4.2: Atenciones con detalles del profesional
SELECT a.fecha_atencion, m.nombre AS mascota, p.nombre AS veterinario, a.descripcion
FROM atencion a
JOIN mascota m ON a.id_mascota = m.id_mascota
JOIN profesional p ON a.id_profesional = p.id_profesional;


-- 4.3: Cantidad de atenciones por profesional
SELECT p.nombre, COUNT(a.id_atencion) AS total_atenciones
FROM profesional p
LEFT JOIN atencion a ON p.id_profesional = a.id_profesional
GROUP BY p.id_profesional, p.nombre;


-- 4.4: Actualizar dirección de un dueño
UPDATE dueno SET direccion = 'Nueva Dirección 2026' WHERE nombre = 'Juan Pérez';

-- 4.5: Eliminar una atención específica (Hard Delete)
DELETE FROM atencion WHERE id_atencion = 2;


--4.6 Agregar mascota nueva
INSERT INTO mascota (nombre, tipo, fecha_nacimiento, id_dueno) 
VALUES ('Michi', 'Gato', '2026-03-09', 2);


-- 4.7 Agregar su primera atención (usando subquery para el ID)
INSERT INTO atencion (fecha_atencion, descripcion, id_mascota, id_profesional) 
VALUES (
    CURRENT_DATE, 
    'Control preventivo felino', 
    (SELECT id_mascota FROM mascota WHERE nombre = 'Michi' AND id_dueno = 2 ORDER BY id_mascota DESC LIMIT 1), 
    1
);


-- 4.8 Actualización de contacto
UPDATE dueno SET telefono = '999-8877' WHERE id_dueno = 2;

COMMIT;


-------------- Validación de datos tablas completas

select * from atencion; 
select * from dueno; 
select * from mascota; 
select * from profesional; 
