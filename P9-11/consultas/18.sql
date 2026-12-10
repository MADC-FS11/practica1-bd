-- ¿Qué productos figuran en renglones de más de dos unidades?
SELECT id_producto,nombre FROM producto WHERE id_producto IN (SELECT id_producto FROM detalle_pedido WHERE cantidad>2) ORDER BY 1;
