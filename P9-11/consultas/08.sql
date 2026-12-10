-- ¿Qué estados tienen al menos tres pedidos?
SELECT estado,COUNT(*) pedidos FROM pedido GROUP BY estado HAVING COUNT(*)>=3 ORDER BY 1;
