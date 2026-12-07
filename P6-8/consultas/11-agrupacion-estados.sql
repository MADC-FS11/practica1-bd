\echo [11] ¿Cuántos pedidos hay por estado?
\echo γ estado; count(*) → total (pedido)
SELECT estado,count(*) AS total FROM pedido GROUP BY estado ORDER BY estado;
