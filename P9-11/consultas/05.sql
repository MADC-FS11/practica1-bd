-- ¿Qué clientes tienen dirección pendiente?
SELECT id_cliente,nombre FROM cliente WHERE direccion IS NULL ORDER BY 1;
