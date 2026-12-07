\echo [09] ¿Qué renglones superan dos unidades y su precio unitario es menor al doble del precio base?
\echo π id_pedido, nro_renglon, nombre (detalle_pedido ⨝ detalle_pedido.id_producto = producto.id_producto ∧ cantidad > 2 ∧ precio_unitario < precio_base * 2 (producto))
SELECT d.id_pedido,d.nro_renglon,p.nombre FROM detalle_pedido d JOIN producto p ON d.id_producto=p.id_producto AND d.cantidad>2 AND d.precio_unitario<p.precio_base*2 ORDER BY 1,2;
