-- Crear base de datos
CREATE DATABASE IF NOT exists tienda;

-- Seleccionar base de datos
USE tienda;

-- Eliminar tabla clientes si existe, evitando errores si la tabla existe al crearla
DROP TABLE IF EXISTS clientes;
-- Crear tabla clientes
CREATE TABLE clientes (
	id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    telefono VARCHAR(20),
    ciudad VARCHAR(50),
    fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Agregar columna
ALTER TABLE clientes
	ADD COLUMN telefono VARCHAR(20);
    
-- Modificar columna
ALTER TABLE clientes
	MODIFY COLUMN nombre VARCHAR(150);
    
-- Eliminar tabla
-- DROP TABLE clientes;

-- Eliminar base de datos
-- DROP DATABASE tienda;

-- Insertar datos
INSERT INTO clientes (nombre, email)
    VALUES ('Ana Pérez', 'ana@example.com');

-- Insertar múltiples filas
INSERT INTO clientes (nombre, email) VALUES
('Juan López', 'juan@example.com'),
('María Ruiz', 'maria@example.com');

-- Actualizar datos
UPDATE clientes
SET email = 'ana.perez@example.com'
WHERE id = 1;

-- Eliminar datos
DELETE FROM clientes
WHERE id = 1;

-- Consultar todos los campos
SELECT * FROM clientes;

-- Consultar columnas específicas
SELECT nombre, email FROM clientes;

-- Filtrar resultados con WHERE
SELECT * FROM clientes WHERE id > 10;

-- Ordenar resultados de forma ascendente por nombre
SELECT * FROM clientes ORDER BY nombre ASC;

-- Limitar el número de filas, ordenado de forma descendente por id
SELECT * FROM clientes ORDER BY id DESC LIMIT 5;

-- Buscar patrones con LIKE
SELECT * FROM clientes WHERE nombre LIKE 'A%'; -- Nombres que empiezan con 'A'

-- Contar el número total de clientes
SELECT COUNT(*) AS total_clientes FROM clientes;

-- Agrupar por ciudad y contar clientes por ciudad
SELECT ciudad, COUNT(*) AS total
FROM clientes
GROUP BY ciudad;
