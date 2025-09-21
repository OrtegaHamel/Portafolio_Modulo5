# **Requerimiento 2:** Utilizar Lenguaje Estructurado de Consultas (SQL) para la obtención de información que satisface los requerimientos planteados a partir de un modelo de datos dado.

## Desarrollar consultas SQL para obtener información específica de las tablas, utilizando cláusulas como SELECT, WHERE, JOIN, GROUP BY, entre otras.

## Ejemplo: Crear una consulta que obtenga todos los pedidos realizados por un cliente específico.

### Consulta: obtener todos los pedidos realizados por un cliente específico

```sql
SELECT p.id_pedido, p.fecha_pedido, p.total
FROM pedidos p
JOIN clientes c ON p.id_cliente = c.id_cliente
WHERE c.nombre = 'Carlos Pérez';
```

- Se seleccionan los campos `id_pedido`, `fecha_pedido` y `total` de la tabla `pedidos`.  
- Se utiliza un `JOIN` para vincular la tabla `pedidos` con la tabla `clientes`.  
- Se filtran los resultados con `WHERE` para mostrar únicamente los pedidos del cliente llamado *Carlos Pérez*.  

### Consulta: Agrupación por cliente

```sql
SELECT c.nombre, SUM(p.total) AS total_gastado
FROM clientes c
JOIN pedidos p ON c.id_cliente = p.id_cliente
GROUP BY c.nombre;
```

- Se agrupan los pedidos por cliente utilizando `GROUP BY`.  
- La función `SUM()` calcula el total gastado por cada cliente.  
- El resultado muestra el nombre del cliente junto con el monto total de sus pedidos.  
