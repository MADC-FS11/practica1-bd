-- ¿Qué pedidos incluyen un renglón con cuatro o más unidades?
SELECT DISTINCT id_pedido FROM detalle_pedido WHERE cantidad>=4 ORDER BY 1;
