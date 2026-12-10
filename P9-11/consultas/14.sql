-- ¿Qué cliente y qué producto aparecen en cada detalle?
SELECT d.id_pedido,d.nro_renglon,c.nombre cliente,pr.nombre producto FROM detalle_pedido d JOIN pedido p USING(id_pedido) JOIN cliente c USING(id_cliente) JOIN producto pr USING(id_producto) ORDER BY 1,2;
