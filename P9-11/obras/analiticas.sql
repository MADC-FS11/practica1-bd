-- 01. Clasificación de regiones por obras demoradas en el último corte.
WITH regiones AS (
 SELECT comunidad,COUNT(DISTINCT obra_id) AS obras_demora
 FROM warehouse.v_obras_retraso GROUP BY comunidad
)
SELECT *, DENSE_RANK() OVER(ORDER BY obras_demora DESC) AS lugar
FROM regiones ORDER BY lugar,comunidad;

-- 02. Acumulado de informes auditados por comunidad y día.
WITH diario AS (
 SELECT r.comunidad,e.tiempo_key,COUNT(*) AS informes
 FROM warehouse.fact_eventos_auditoria e
 JOIN warehouse.dim_tipo_evento t USING(tipo_evento_key)
 JOIN warehouse.dim_obra o USING(obra_key)
 LEFT JOIN warehouse.dim_region r ON r.region_key=o.region_key
 WHERE t.codigo_evento='INFORME_AVANCE'
 GROUP BY r.comunidad,e.tiempo_key
)
SELECT *,SUM(informes) OVER(PARTITION BY comunidad ORDER BY tiempo_key ROWS UNBOUNDED PRECEDING) AS acumulado
FROM diario ORDER BY comunidad,tiempo_key;

-- 03. Posición regional por votos dentro de cada convocatoria.
WITH region_anio AS (
 SELECT region,anio_convocatoria,SUM(total_votos) votos
 FROM warehouse.v_participacion_ciudadana GROUP BY region,anio_convocatoria
)
SELECT *, DENSE_RANK() OVER(PARTITION BY anio_convocatoria ORDER BY votos DESC) posicion
FROM region_anio ORDER BY anio_convocatoria,posicion,region;
