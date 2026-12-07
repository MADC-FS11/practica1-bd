-- ¿Qué obras aparecen con retraso en el último corte del almacén?
-- π obra_id,nombre_obra,dias_retraso (v_obras_retraso)
SELECT DISTINCT obra_id,nombre_obra,dias_retraso
FROM warehouse.v_obras_retraso
ORDER BY dias_retraso DESC NULLS LAST,obra_id,nombre_obra;
