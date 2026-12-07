\echo [05] ¿Qué clientes nunca han hecho un pedido?
\echo (π id_cliente (cliente)) - (π id_cliente (pedido))
SELECT id_cliente FROM cliente EXCEPT SELECT id_cliente FROM pedido ORDER BY id_cliente;
