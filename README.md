# Taller: Introducción a SQL y Bases de Datos Relacionales

Material de apoyo para el taller sobre los fundamentos del lenguaje **SQL** y el uso de bases de datos relacionales, utilizando **MySQL** como motor principal para la práctica.

---

## 🎯 Objetivo del taller

Que el estudiante **conozca, comprenda y aplique** los comandos fundamentales del lenguaje SQL para:

- Crear bases de datos relacionales.
- Definir y modificar tablas.
- Insertar, actualizar y eliminar datos.
- Consultar y filtrar información mediante sentencias `SELECT`.

---

## 🛠️ Herramientas recomendadas

Para seguir el taller y practicar los ejercicios:

- **MySQL Community Server** (servidor de base de datos).
- **Cliente gráfico**:
  - MySQL Workbench, o  
  - DBeaver, o  
  - phpMyAdmin (si usas XAMPP/LAMP), o  
  - Consola (`mysql`) si prefieres terminal.
- Opcional:
  - Entorno con XAMPP/MAMP.
  - Docker (para quien ya esté familiarizado).

---

## 📂 Estructura del material

El taller está dividido en **dos bloques**:

### 🧱 Bloque 1 – Fundamentos teóricos de SQL

En este bloque se responde a las preguntas:

1. **¿Qué es SQL?**
   - SQL = *Structured Query Language*.
   - Lenguaje estándar para trabajar con bases de datos relacionales.
   - No es una base de datos, es el lenguaje para comunicarse con ella.

2. **Motores de bases de datos más usados**
   - MySQL / MariaDB.
   - PostgreSQL.
   - Microsoft SQL Server.
   - Oracle Database.
   - SQLite.
   - Motores en la nube: Amazon RDS, Azure SQL Database, Cloud SQL, etc.

3. **¿Por qué MySQL para principiantes?**
   - Gratuito, popular y bien documentado.
   - Mucho material y comunidad.
   - Herramientas gráficas amigables.
   - SQL aprendido aquí es transferible a otros motores.

4. **Conceptos básicos de bases de datos relacionales**
   - Base de datos, tabla, fila (registro), columna (campo).
   - Clave primaria.
   - Clave foránea.
   - Relación entre tablas (ej. clientes y pedidos).

5. **Clasificación de comandos SQL**
   - **DDL** (Data Definition Language): estructura  
     `CREATE`, `ALTER`, `DROP`.
   - **DML** (Data Manipulation Language): datos  
     `INSERT`, `UPDATE`, `DELETE`.
   - **DQL** (Data Query Language): consultas  
     `SELECT`.
   - **DCL** (Data Control Language): permisos  
     `GRANT`, `REVOKE`.
   - **TCL** (Transaction Control Language): transacciones  
     `COMMIT`, `ROLLBACK`.

6. **Comandos DDL básicos**
   - Crear base de datos:

     ```sql
     CREATE DATABASE tienda;
     ```

   - Seleccionar base de datos:

     ```sql
     USE tienda;
     ```

   - Crear tabla:

     ```sql
     CREATE TABLE clientes (
       id INT PRIMARY KEY AUTO_INCREMENT,
       nombre VARCHAR(100) NOT NULL,
       email VARCHAR(100) UNIQUE,
       fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP
     );
     ```

   - Modificar tabla:

     ```sql
     ALTER TABLE clientes ADD COLUMN telefono VARCHAR(20);
     ALTER TABLE clientes MODIFY COLUMN nombre VARCHAR(150);
     ```

   - Eliminar tabla o base de datos:

     ```sql
     DROP TABLE clientes;
     DROP DATABASE tienda;  -- ¡Cuidado!
     ```

7. **Comandos DML**
   - Insertar datos:

     ```sql
     INSERT INTO clientes (nombre, email)
     VALUES ('Ana Pérez', 'ana@example.com');
     ```

   - Insertar múltiples filas:

     ```sql
     INSERT INTO clientes (nombre, email) VALUES
     ('Juan López', 'juan@example.com'),
     ('María Ruiz', 'maria@example.com');
     ```

   - Actualizar datos:

     ```sql
     UPDATE clientes
     SET email = 'ana.perez@example.com'
     WHERE id = 1;
     ```

   - Eliminar datos:

     ```sql
     DELETE FROM clientes
     WHERE id = 1;
     ```

   > ⚠️ **Regla de oro**: no usar `UPDATE`/`DELETE` sin `WHERE` a menos que realmente quieras afectar toda la tabla.

8. **Consultas (DQL) con SELECT**
   - Básico:

     ```sql
     SELECT * FROM clientes;
     SELECT nombre, email FROM clientes;
     ```

   - Filtros (`WHERE`):

     ```sql
     SELECT * FROM clientes WHERE id > 10;
     SELECT * FROM clientes WHERE ciudad = 'Lake Evieburgh';
     ```

   - Ordenar y limitar:

     ```sql
     SELECT * FROM clientes ORDER BY nombre ASC;
     SELECT * FROM clientes ORDER BY id DESC LIMIT 5;
     ```

   - Búsquedas con `LIKE`:

     ```sql
     SELECT * FROM clientes WHERE nombre LIKE 'A%';
     ```

   - Funciones agregadas y `GROUP BY` (introducción):

     ```sql
     SELECT COUNT(*) AS total_clientes FROM clientes;

     SELECT ciudad, COUNT(*) AS total
     FROM clientes
     GROUP BY ciudad;
     ```

9. **Buenas prácticas**
   - Evitar `SELECT *` en producción.
   - Siempre usar `WHERE` en `UPDATE` y `DELETE`.
   - Hacer respaldos antes de cambios importantes.
   - Comentar consultas complejas.
   - Probar primero con `SELECT` la condición que luego se usará en `UPDATE`/`DELETE`.

---

## 🎯 Retos propuestos

Retos diseñados para aplicar DDL, DML y DQL en un contexto similar a un sistema real.

---

### 🧩 Reto 1 – Diseña tu propia tabla `productos`

**Objetivo:** practicar diseño de estructura (DDL) y carga inicial de datos (DML).

Crea una tabla `productos` con al menos estos campos:

- `id` INT, **PRIMARY KEY**, **AUTO_INCREMENT**
- `nombre` VARCHAR(100), **NOT NULL**
- `precio` DECIMAL(10,2), **NOT NULL**
- `existencias` INT, **NOT NULL**
- `categoria` VARCHAR(50)
- `creado_en` DATETIME, DEFAULT CURRENT_TIMESTAMP (opcional recomendado)

**Entregables del reto:**
1. Script `CREATE TABLE productos`.
2. Insertar **al menos 5 productos**.
3. Validar con un `SELECT *`.

---

### 🧩 Reto 2 – Consultas con filtros y orden

**Objetivo:** dominar `SELECT` con `WHERE`, `ORDER BY` y `LIMIT`.

Usando la tabla `productos`, escribe consultas para:

1. Productos con **precio > 100**.
2. Productos de una **categoría específica**.
3. Ordenar por **precio descendente**.
4. Mostrar los **3 productos más baratos**.
5. Productos con **existencias <= 10**.
6. Búsquedas por nombre con `LIKE`.

---

### 🧩 Reto 3 – Reportes con funciones agregadas

**Objetivo:** introducir pensamiento de reportes usando agregaciones.

Usa `clientes` o `productos` para resolver:

1. Contar registros totales.
2. Contar clientes por ciudad.
3. Calcular el **precio promedio**.
4. Obtener el **producto más caro**.
5. Obtener el **producto más barato**.
6. (Opcional) Calcular el valor total estimado del inventario.

---

### 🧩 Reto extra – Modificar estructura (ALTER TABLE)

**Objetivo:** practicar cambios controlados en el modelo de datos.

Sobre la tabla clientes o productos:

1. Agregar una nueva columna: telefono VARCHAR(20) a clientes, o descuento DECIMAL(5,2) a productos.
2. Modificar el tamaño de una columna existente.
3. (Opcional) Eliminar una columna que no se necesite.

Usa ALTER TABLE para cada cambio.

> Nota: en sistemas reales estos cambios se gestionan con migraciones y se prueban antes de aplicarlos en producción.

---

## ✅ Conclusiones del bloque de ejercicios

Al finalizar este bloque, tu objetivo es poder:

- **Crear** una base de datos y **definir** tablas correctamente (DDL).
- **Insertar**, **actualizar** y **eliminar** información de forma segura (DML).
- **Consultar** datos usando filtros, ordenamientos y límites (DQL).
- Construir consultas para **reportes básicos** con agregaciones.

---

