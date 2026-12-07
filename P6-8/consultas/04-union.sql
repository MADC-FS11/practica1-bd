\echo [04] ¿Quién hizo al menos un pedido confirmado o entregado?
\echo (π id_cliente (σ estado = 'confirmado' (pedido))) ∪ (π id_cliente (σ estado = 'entregado' (pedido)))
SELECT id_cliente FROM pedido WHERE estado='confirmado' UNION SELECT id_cliente FROM pedido WHERE estado='entregado' ORDER BY id_cliente;
