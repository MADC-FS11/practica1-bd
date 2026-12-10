-- ¿Qué clientes hicieron al menos un pedido entregado?
SELECT c.id_cliente,c.nombre FROM cliente c WHERE EXISTS (SELECT 1 FROM pedido p WHERE p.id_cliente=c.id_cliente AND p.estado='entregado') ORDER BY 1;
