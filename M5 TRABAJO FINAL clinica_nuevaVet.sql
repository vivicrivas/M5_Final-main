CREATE DATABASE clinica_nuevaVet;

--CREAMOS LAS TABLAS
CREATE TABLE Dueno (
    id_dueno INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(100),
    direccion VARCHAR(200),
    telefono VARCHAR(20)
);

CREATE TABLE Mascota (
    id_mascota INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(100),
    tipo VARCHAR(50),
    fecha_nacimiento DATE,
    id_dueno INT,
    FOREIGN KEY (id_dueno) REFERENCES Dueno(id_dueno)
);

CREATE TABLE Profesional (
    id_profesional INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(100),
    especialidad VARCHAR(100)
);

CREATE TABLE Atencion (
    id_atencion INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    fecha_atencion DATE,
    descripcion TEXT,
    id_mascota INT,
    id_profesional INT,
    FOREIGN KEY (id_mascota) REFERENCES Mascota(id_mascota),
    FOREIGN KEY (id_profesional) REFERENCES Profesional(id_profesional)
);

--AHORA INSERTAMOS LOS DATOS:

--Dueños
INSERT INTO Dueno (nombre, direccion, telefono)
VALUES 
('Juan Pérez', 'Calle Falsa 123', '555-1234'),
('Ana Gómez', 'Avenida Siempre Viva 456', '555-5678'),
('Carlos Ruiz', 'Calle 8 de Octubre 789', '555-8765');

-- Mascotas
INSERT INTO Mascota (nombre, tipo, fecha_nacimiento, id_dueno)
VALUES 
('Rex', 'Perro', '2020-05-10', 1),
('Luna', 'Gato', '2019-02-20', 2),
('Fido', 'Perro', '2021-03-15', 3);

--Profesionales
INSERT INTO Profesional (nombre, especialidad)
VALUES 
('Dr. Martínez', 'Veterinario'),
('Dr. Pérez', 'Especialista en dermatología'),
('Dr. López', 'Cardiólogo veterinario');

--Atenciones
INSERT INTO Atencion (fecha_atencion, descripcion, id_mascota, id_profesional)
VALUES 
('2025-03-01', 'Chequeo general', 1, 1),
('2025-03-05', 'Tratamiento dermatológico', 2, 2),
('2025-03-07', 'Consulta cardiológica', 3, 3);

--CONSULTAS

-- A. Obtener todos los dueños y sus mascotas
SELECT Dueno.nombre AS Dueno, Mascota.nombre AS Mascota, Mascota.tipo
FROM Dueno
JOIN Mascota ON Dueno.id_dueno = Mascota.id_dueno;

-- B. Atenciones con detalles del profesional
SELECT A.fecha_atencion, A.descripcion, P.nombre AS Veterinario, P.especialidad
FROM Atencion A
JOIN Profesional P ON A.id_profesional = P.id_profesional;

-- C. Contar atenciones por profesional
SELECT P.nombre, COUNT(A.id_atencion) AS total_atenciones
FROM Profesional P
LEFT JOIN Atencion A ON P.id_profesional = A.id_profesional
GROUP BY P.nombre;

-- D. Actualizar dirección del dueño
UPDATE Dueno 
SET direccion = 'Calle Chamullo 911' 
WHERE id_dueno = 2;

-- E. Eliminar una atención
DELETE FROM Atencion WHERE id_atencion = 2;

-- F. Agregamos nueva mascota, atención y actualizamos info con BLOQUE ANÓNIMO (SENTENCIA DO)
DO $$ 
DECLARE nuevo_id INT;
BEGIN
    -- 1. Insertamos y capturamos el ID
    INSERT INTO Mascota (nombre, tipo, fecha_nacimiento, id_dueno) 
    VALUES ('Asesino', 'Perro', '2023-01-01', 1) 
    RETURNING id_mascota INTO nuevo_id;

    -- 2. Usamos el ID capturado para la atención
    INSERT INTO Atencion (fecha_atencion, descripcion, id_mascota, id_profesional)
    VALUES (CURRENT_DATE, 'Primer control perrito sano', nuevo_id, 1);

    -- 3. Actualizamos el teléfono (Esto es directo)
    UPDATE Dueno 
    SET telefono = '555-9876' 
    WHERE id_dueno = 1;
    
END $$;

-- Para ver si resultó poner a Asesino
SELECT * FROM Mascota WHERE nombre = 'Asesino';

-- Para ver si la atención de Asesino se creó
SELECT * FROM Atencion WHERE descripcion = 'Primer control perrito sano'; 

--TRABAJO REALIZADO POR VIVIANA CANALES Y SEBASTIÁN TOLEDO