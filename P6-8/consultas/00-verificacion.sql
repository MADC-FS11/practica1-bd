SELECT 'cliente' AS tabla,count(*) FROM cliente
UNION ALL SELECT 'usuario',count(*) FROM usuario
UNION ALL SELECT 'cuenta_cliente',count(*) FROM cuenta_cliente
UNION ALL SELECT 'cuenta_personal',count(*) FROM cuenta_personal
UNION ALL SELECT 'pedido',count(*) FROM pedido
UNION ALL SELECT 'detalle_pedido',count(*) FROM detalle_pedido
UNION ALL SELECT 'producto',count(*) FROM producto
UNION ALL SELECT 'inventario',count(*) FROM inventario
UNION ALL SELECT 'movimiento_inventario',count(*) FROM movimiento_inventario;
SELECT count(*) AS pedidos_con_cliente,
       count(*) FILTER (WHERE c.id_cliente IS NULL) AS referencias_rotas
FROM pedido p LEFT JOIN cliente c USING(id_cliente);
