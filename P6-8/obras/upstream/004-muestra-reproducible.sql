-- Muestra SINTÉTICA de la práctica. No sustituye al seed ni a los datos del fork.
BEGIN;
SELECT warehouse.generar_dim_tiempo(DATE '2026-01-01', DATE '2026-02-01');
INSERT INTO warehouse.dim_region(region_id,comunidad,barrio)
VALUES ('DEMO-R1','Comunidad demo','Barrio demo');
INSERT INTO warehouse.dim_obra(obra_id,codigo_expediente,nombre_obra,region_key)
SELECT 'DEMO-O'||i,'DEMO-E'||i,'Obra demo '||i,region_key
FROM warehouse.dim_region CROSS JOIN generate_series(1,3) g(i);
INSERT INTO warehouse.fact_obra_mensual(tiempo_key,obra_key,presupuesto_total,costo_acumulado,dias_retraso,tiene_retraso)
SELECT 20260201,obra_key,10000*obra_key,4000*obra_key,
       CASE WHEN obra_id='DEMO-O1' THEN 0 ELSE 3 END, obra_id<>'DEMO-O1'
FROM warehouse.dim_obra;
INSERT INTO warehouse.fact_eventos_auditoria(tiempo_key,tipo_evento_key,obra_key)
SELECT 20260101,t.tipo_evento_key,o.obra_key
FROM warehouse.dim_obra o CROSS JOIN warehouse.dim_tipo_evento t
WHERE t.codigo_evento IN ('CREACION_OBRA','INFORME_AVANCE');
INSERT INTO warehouse.dim_propuesta(propuesta_id,titulo,region,anio_convocatoria)
VALUES (1,'Propuesta demo','Comunidad demo',2026);
INSERT INTO warehouse.dim_poblador(poblador_id,nombre_completo,comunidad)
VALUES (1,'Persona sintética','Comunidad demo');
INSERT INTO warehouse.fact_eventos_auditoria(tiempo_key,tipo_evento_key,poblador_key,propuesta_key)
SELECT 20260201,t.tipo_evento_key,p.poblador_key,pr.propuesta_key
FROM warehouse.dim_tipo_evento t CROSS JOIN warehouse.dim_poblador p CROSS JOIN warehouse.dim_propuesta pr
WHERE t.codigo_evento='VOTO_EMITIDO';
COMMIT;
