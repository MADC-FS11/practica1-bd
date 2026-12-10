-- ¿Qué clientes tienen en promedio más de dos unidades por pedido?
SELECT t.id_cliente,ROUND(AVG(t.unidades),2) promedio FROM (SELECT p.id_cliente,p.id_pedido,SUM(d.cantidad) unidades FROM pedido p JOIN detalle_pedido d USING(id_pedido) GROUP BY p.id_cliente,p.id_pedido) t GROUP BY t.id_cliente HAVING AVG(t.unidades)>2 ORDER BY 1;
