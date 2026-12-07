\echo [06] ¿Qué clientes tienen una cuenta y al menos un pedido?
\echo (π id_cliente (cuenta_cliente)) ∩ (π id_cliente (pedido))
SELECT id_cliente FROM cuenta_cliente INTERSECT SELECT id_cliente FROM pedido ORDER BY id_cliente;
