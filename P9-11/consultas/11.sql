-- ¿Qué nombre de cliente corresponde a cada pedido?
SELECT p.id_pedido,c.nombre FROM pedido p JOIN cliente c USING(id_cliente) ORDER BY 1;
