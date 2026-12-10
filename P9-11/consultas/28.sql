-- ¿Qué clientes tuvieron un pedido entregado y ninguno cancelado?
SELECT c.id_cliente FROM cliente c WHERE EXISTS (SELECT 1 FROM pedido p WHERE p.id_cliente=c.id_cliente AND p.estado='entregado') AND NOT EXISTS (SELECT 1 FROM pedido p WHERE p.id_cliente=c.id_cliente AND p.estado='cancelado') ORDER BY 1;
