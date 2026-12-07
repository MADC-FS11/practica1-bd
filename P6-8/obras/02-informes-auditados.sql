-- ¿Qué eventos de informes de avance quedaron registrados por obra y día?
-- π obra_id,nombre_obra,fecha_evento (σ codigo_evento = 'INFORME_AVANCE' (v_trazabilidad_obra))
SELECT DISTINCT obra_id,nombre_obra,fecha_evento
FROM warehouse.v_trazabilidad_obra
WHERE codigo_evento='INFORME_AVANCE'
ORDER BY obra_id,fecha_evento,nombre_obra;
