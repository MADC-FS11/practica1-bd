\echo [01] ¿Qué productos están disponibles y cuestan hasta 100 pesos?
\echo σ disponible = true ∧ precio_base <= 100 (producto)
SELECT * FROM producto WHERE disponible AND precio_base <= 100 ORDER BY id_producto;
