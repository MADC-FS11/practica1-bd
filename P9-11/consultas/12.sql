-- ¿Cuántos pedidos tiene cada cliente, incluso sin pedidos?
SELECT c.id_cliente,COUNT(p.id_pedido) pedidos FROM cliente c LEFT JOIN pedido p USING(id_cliente) GROUP BY c.id_cliente ORDER BY 1;
