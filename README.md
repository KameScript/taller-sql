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
