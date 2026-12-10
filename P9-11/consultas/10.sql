-- ¿Qué pedidos incluyen más de un renglón?
SELECT id_pedido,COUNT(*) renglones FROM detalle_pedido GROUP BY id_pedido HAVING COUNT(*)>1 ORDER BY 1;
