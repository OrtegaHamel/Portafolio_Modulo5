# **Requerimiento 1:** Distinguir las características, rol y elementos fundamentales de una base de datos relacional para la gestión de la información en una organización.

## Respuestas en archivo `respuestas_1.pdf`:
Describir los componentes básicos de una base de datos relacional: tablas, registros, campos, claves primarias y foráneas.  

Explicar cómo se gestionan y almacenan los datos en tablas y cómo se establece la relación entre ellas para satisfacer necesidades organizacionales.

## Ejemplo: Crear una tabla de clientes y otra de pedidos, relacionándolas por una clave foránea.

### Propósito del código

**Crear una base de datos llamada `portafolio_M5_db`:**

```sql
CREATE DATABASE portafolio_M5_db;
```

Esto genera una nueva base de datos en tu motor SQL (ej: MySQL).

**Seleccionar esa base de datos para trabajar en ella:**

```sql
USE portafolio_M5_db;
```

Indica que todas las tablas y consultas siguientes se harán dentro de `portafolio_M5_db`.

**Crear tabla clientes:**

```sql
CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    direccion VARCHAR(200)
);
```

- `id_cliente` → clave primaria (`PRIMARY KEY`), autoincremental.  
- `nombre` → obligatorio (`NOT NULL`).  
- `email` → único, no se pueden repetir correos (`UNIQUE`).  
- `direccion` → opcional, hasta 200 caracteres.  

**Crear tabla pedidos:**

```sql
CREATE TABLE pedidos (
    id_pedido INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    fecha_pedido DATE,
    total DECIMAL(10, 2),
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);
```

- `id_pedido` → clave primaria (`PRIMARY KEY`), autoincremental.  
- `id_cliente` → clave foránea (`FOREIGN KEY`) que conecta con `clientes.id_cliente`.  
- `fecha_pedido` → almacena la fecha del pedido.  
- `total` → almacena el monto total con 2 decimales.  

De esta manera, cada pedido está asociado a un cliente.

---

### Cómo ejecutar las consultas

1. Abre tu motor de base de datos (MySQL Workbench, phpMyAdmin, VS Code con extensión SQL, o la terminal MySQL).  
2. Copia y pega el código completo:  

```sql
CREATE DATABASE portafolio_M5_db;
USE portafolio_M5_db;

CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    direccion VARCHAR(200)
);

CREATE TABLE pedidos (
    id_pedido INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    fecha_pedido DATE,
    total DECIMAL(10, 2),
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);
```
