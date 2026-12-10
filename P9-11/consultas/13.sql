-- ¿Cuáles son los pares de pedidos del mismo cliente?
SELECT a.id_cliente,a.id_pedido primero,b.id_pedido segundo FROM pedido a JOIN pedido b ON a.id_cliente=b.id_cliente AND a.id_pedido<b.id_pedido ORDER BY 1,2,3;
