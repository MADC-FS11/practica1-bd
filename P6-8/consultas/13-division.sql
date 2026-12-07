\echo [13] ¿Qué clientes pidieron todos los productos del conjunto demo 1 y 2?
\echo Compras = π id_cliente, id_producto (pedido ⨝ detalle_pedido)
\echo Requeridos = π id_producto (σ id_producto <= 2 (producto))
\echo Compras ÷ Requeridos
WITH compras AS (
 SELECT DISTINCT p.id_cliente,d.id_producto FROM pedido p JOIN detalle_pedido d USING(id_pedido)
), requeridos AS (SELECT id_producto FROM producto WHERE id_producto<=2)
SELECT DISTINCT c.id_cliente FROM compras c WHERE NOT EXISTS (
 SELECT 1 FROM requeridos r WHERE NOT EXISTS (
  SELECT 1 FROM compras x WHERE x.id_cliente=c.id_cliente AND x.id_producto=r.id_producto
 )
) ORDER BY 1;
