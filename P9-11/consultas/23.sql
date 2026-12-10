-- ¿Qué productos nunca aparecen en un detalle?
SELECT p.id_producto,p.nombre FROM producto p WHERE NOT EXISTS (SELECT 1 FROM detalle_pedido d WHERE d.id_producto=p.id_producto) ORDER BY 1;
