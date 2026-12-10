-- ¿Qué categorías tienen productos agotados o desactivados?
SELECT DISTINCT p.categoria FROM producto p JOIN inventario i USING(id_producto) WHERE i.cantidad_disponible=0 OR NOT p.disponible ORDER BY 1;
