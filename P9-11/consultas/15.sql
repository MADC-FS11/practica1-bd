-- ¿Qué productos fueron pedidos o no están disponibles?
SELECT id_producto FROM detalle_pedido UNION SELECT id_producto FROM producto WHERE NOT disponible ORDER BY 1;
