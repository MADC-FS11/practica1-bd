-- ¿Qué clientes que tienen cuenta todavía no han pedido?
SELECT id_cliente FROM cuenta_cliente EXCEPT SELECT id_cliente FROM pedido ORDER BY 1;
