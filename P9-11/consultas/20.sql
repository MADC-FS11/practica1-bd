-- ¿Qué pedidos tienen un subtotal superior a 250?
SELECT t.id_pedido,t.total FROM (SELECT id_pedido,SUM(cantidad*precio_unitario) total FROM detalle_pedido GROUP BY id_pedido) t WHERE t.total>250 ORDER BY 1;
