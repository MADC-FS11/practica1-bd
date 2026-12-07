\echo [10] ¿Quiénes son los clientes y qué pedidos tienen, incluyendo quienes aún no compran?
\echo π cliente.id_cliente, nombre, id_pedido (cliente ⟕ cliente.id_cliente = pedido.id_cliente (pedido))
SELECT c.id_cliente,c.nombre,p.id_pedido FROM cliente c LEFT JOIN pedido p ON c.id_cliente=p.id_cliente ORDER BY 1,3;
