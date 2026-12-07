\echo [07] ¿Qué combinaciones habría entre los dos primeros clientes y los dos primeros productos?
\echo (π id_cliente (σ id_cliente <= 2 (cliente))) ⨯ (π id_producto (σ id_producto <= 2 (producto)))
SELECT c.id_cliente,p.id_producto FROM cliente c CROSS JOIN producto p WHERE c.id_cliente<=2 AND p.id_producto<=2 ORDER BY 1,2;
