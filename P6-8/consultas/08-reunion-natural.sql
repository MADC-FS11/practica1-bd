\echo [08] ¿A nombre de quién está cada pedido?
\echo π id_pedido, nombre (pedido ⨝ cliente)
SELECT id_pedido,nombre FROM pedido NATURAL JOIN cliente ORDER BY id_pedido;
