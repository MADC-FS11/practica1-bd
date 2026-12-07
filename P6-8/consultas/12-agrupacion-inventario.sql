\echo [12] ¿Cuántas unidades vendidas por producto aparecen en los pedidos entregados?
\echo γ id_producto; sum(cantidad) → unidades (detalle_pedido ⨝ (π id_pedido (σ estado = 'entregado' (pedido))))
SELECT d.id_producto,sum(d.cantidad) AS unidades FROM detalle_pedido d JOIN pedido p ON p.id_pedido=d.id_pedido WHERE p.estado='entregado' GROUP BY d.id_producto ORDER BY 1;
