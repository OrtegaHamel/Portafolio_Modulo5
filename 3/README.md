# **Requerimiento 3:** Utilizar lenguaje de manipulación de datos (DML) para la modificación de los datos existentes en una base de datos dando solución a un problema planteado.

## Implementar consultas de inserción (INSERT), actualización (UPDATE) y eliminación (DELETE) para modificar los datos dentro de las tablas.

## Ejemplo: Crear una consulta que actualice la dirección de un cliente en la base de datos o elimine un pedido que no fue procesado.

### Insertar clientes

```sql
INSERT INTO clientes (nombre, email, direccion)
VALUES 
  ('Ana López', 'ana.lopez@example.com', 'Calle Principal 123'),
  ('Carlos Pérez', 'carlos.perez@example.com', 'Avenida Siempre Viva 742'),
  ('María González', 'maria.gonzalez@example.com', 'Pasaje Los Olivos 45'),
  ('José Ramírez', 'jose.ramirez@example.com', 'Camino Real 567'),
  ('Laura Torres', 'laura.torres@example.com', 'Calle Las Flores 89');
```

### Insertar pedidos

```sql
INSERT INTO pedidos (id_cliente, fecha_pedido, total)
VALUES
  (1, '2025-09-01', 1500.00),
  (2, '2025-09-02', 3200.00),
  (3, '2025-09-03', 890.00),
  (4, '2025-09-04', 5400.00),
  (5, '2025-09-05', 450.00),
  (1, '2025-09-06', 2200.00),
  (2, '2025-09-07', 1290.00),
  (3, '2025-09-08', 3100.00),
  (4, '2025-09-09', 750.00),
  (5, '2025-09-10', 4990.00);
```

### Actualizar la dirección de un cliente específico

```sql
UPDATE clientes
SET direccion = 'Avenida Central 456'
WHERE id_cliente = 1;
```

- Con esta consulta se actualiza la dirección del cliente con `id_cliente = 1`.  

### Eliminar un pedido que no fue procesado

```sql
DELETE FROM pedidos
WHERE id_pedido = 10 AND fecha_pedido IS NULL;
```

- Elimina el pedido con `id_pedido = 10` solo si no tiene fecha de pedido registrada.  
