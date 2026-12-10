BEGIN;
CREATE TEMP TABLE lote ON COMMIT DROP AS SELECT id_pedido FROM pedido WHERE estado='cancelado';
CREATE TEMP TABLE totales_antes ON COMMIT DROP AS
 SELECT (SELECT count(*) FROM pedido)+(SELECT count(*) FROM historico_pedido) pedidos,
        (SELECT count(*) FROM detalle_pedido)+(SELECT count(*) FROM historico_detalle) detalles;
SELECT 'antes' fase,* FROM totales_antes;
INSERT INTO historico_pedido(id_pedido,id_cliente,fecha_pedido,fecha_entrega,estado)
 SELECT id_pedido,id_cliente,fecha_pedido,fecha_entrega,estado FROM pedido JOIN lote USING(id_pedido);
INSERT INTO historico_detalle SELECT d.* FROM detalle_pedido d JOIN lote USING(id_pedido);
UPDATE historico_pedido SET fecha_archivo=LOCALTIMESTAMP WHERE id_pedido IN (SELECT id_pedido FROM lote);
DELETE FROM pedido WHERE id_pedido IN (SELECT id_pedido FROM lote);
SELECT 'despues' fase,(SELECT count(*) FROM pedido)+(SELECT count(*) FROM historico_pedido) pedidos,
       (SELECT count(*) FROM detalle_pedido)+(SELECT count(*) FROM historico_detalle) detalles,
       (SELECT count(*) FROM historico_pedido) archivados;
DO $$ BEGIN
 IF (SELECT pedidos FROM totales_antes) <>
      (SELECT count(*) FROM pedido)+(SELECT count(*) FROM historico_pedido)
    OR (SELECT detalles FROM totales_antes) <>
      (SELECT count(*) FROM detalle_pedido)+(SELECT count(*) FROM historico_detalle)
    OR EXISTS (SELECT id_pedido FROM pedido INTERSECT SELECT id_pedido FROM historico_pedido)
    OR EXISTS (SELECT 1 FROM historico_pedido h JOIN lote USING(id_pedido) WHERE h.fecha_archivo IS NULL)
 THEN RAISE EXCEPTION 'Archivo inconsistente'; END IF;
END $$;
-- Demostración repetible: conserva los datos base para las consultas.
ROLLBACK;
