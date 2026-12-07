\echo [14] ¿Qué productos del catálogo aparecen en algún renglón, incluyendo los no solicitados?
\echo π producto.id_producto, nombre, id_pedido, nro_renglon (producto ⟕ producto.id_producto = detalle_pedido.id_producto (detalle_pedido))
SELECT p.id_producto,p.nombre,d.id_pedido,d.nro_renglon FROM producto p LEFT JOIN detalle_pedido d ON p.id_producto=d.id_producto ORDER BY 1,3,4;
