# **Requerimiento 4:** Implementar estructuras de datos relacionales utilizando lenguaje de definición de datos (DDL) a partir de un modelo de datos para la creación y mantención de las definiciones de los objetos de una base de datos.

## Utilizar el lenguaje DDL para crear, modificar y eliminar tablas, índices y otros objetos dentro de una base de datos.

## Ejemplo: Crear una tabla para almacenar información de empleados, con las columnas correspondientes como nombre, salario y fecha de ingreso.  

- Crear una tabla de empleados

```sql

CREATE TABLE empleados (
    id_empleado INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    salario DECIMAL(10, 2),
    fecha_ingreso DATE
);
```

- Agregar la columna `departamento` a la tabla `empleados`

```sql

ALTER TABLE empleados
ADD COLUMN departamento VARCHAR(50);
```

- Eliminar la tabla `empleados`

```sql
 
DROP TABLE IF EXISTS empleados;
```
