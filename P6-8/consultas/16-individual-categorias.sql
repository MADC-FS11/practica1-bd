\echo [16] ¿Cuál es el precio base mínimo y máximo por categoría?
\echo γ categoria; min(precio_base) → minimo, max(precio_base) → maximo (producto)
SELECT categoria,min(precio_base) AS minimo,max(precio_base) AS maximo FROM producto GROUP BY categoria ORDER BY 1;
