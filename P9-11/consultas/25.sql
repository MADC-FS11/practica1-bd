-- ¿Cuánto suman por cliente los pedidos que no se cancelaron?
WITH totales AS (SELECT id_pedido,SUM(cantidad*precio_unitario) total FROM detalle_pedido GROUP BY id_pedido) SELECT p.id_cliente,SUM(t.total) monto FROM pedido p JOIN totales t USING(id_pedido) WHERE p.estado<>'cancelado' GROUP BY p.id_cliente ORDER BY 1;
