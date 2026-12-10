-- ¿Qué clientes pidieron todos los productos demo 1 y 2?
SELECT DISTINCT p.id_cliente FROM pedido p WHERE NOT EXISTS (SELECT 1 FROM producto pr WHERE pr.id_producto<=2 AND NOT EXISTS (SELECT 1 FROM pedido x JOIN detalle_pedido d USING(id_pedido) WHERE x.id_cliente=p.id_cliente AND d.id_producto=pr.id_producto)) ORDER BY 1;
