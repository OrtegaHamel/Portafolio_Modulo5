-- Crear una consulta que obtenga todos los pedidos realizados por un cliente específico.

SELECT p.id_pedido, p.fecha_pedido, p.total
FROM pedidos p
JOIN clientes c ON p.id_cliente = c.id_cliente
WHERE c.nombre = 'Carlos Pérez';

-- Agrupación por cliente

SELECT c.nombre, SUM(p.total) AS total_gastado
FROM clientes c
JOIN pedidos p ON c.id_cliente = p.id_cliente
GROUP BY c.nombre;

