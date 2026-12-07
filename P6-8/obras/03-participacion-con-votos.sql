-- ¿Qué regiones y convocatorias tienen al menos un voto registrado?
-- π region,anio_convocatoria,total_propuestas,total_votos (σ total_votos > 0 (v_participacion_ciudadana))
SELECT DISTINCT region,anio_convocatoria,total_propuestas,total_votos
FROM warehouse.v_participacion_ciudadana
WHERE total_votos>0
ORDER BY region,anio_convocatoria;
