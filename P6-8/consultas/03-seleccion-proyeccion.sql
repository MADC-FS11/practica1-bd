\echo [03] ¿Qué pedidos entregados tenemos y para qué cliente?
\echo π id_pedido, id_cliente (σ estado = 'entregado' (pedido))
SELECT id_pedido, id_cliente FROM pedido WHERE estado='entregado' ORDER BY id_pedido;
