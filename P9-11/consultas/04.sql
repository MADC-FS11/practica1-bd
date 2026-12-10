-- ¿Qué pedidos están confirmados o entregados?
SELECT id_pedido,estado FROM pedido WHERE estado IN ('confirmado','entregado') ORDER BY 1;
