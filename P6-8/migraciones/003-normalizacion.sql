BEGIN;
DO $$
BEGIN
  IF EXISTS (
    SELECT id_cliente FROM importacion.pedido_plano GROUP BY id_cliente
    HAVING COUNT(DISTINCT (nombre,telefono)) > 1
  ) OR EXISTS (
    SELECT 1 FROM importacion.pedido_plano p JOIN cliente c USING(id_cliente)
    WHERE (p.nombre,p.telefono) IS DISTINCT FROM (c.nombre,c.telefono)
  ) THEN
    RAISE EXCEPTION 'La fuente plana contradice la dependencia id_cliente -> nombre, telefono';
  END IF;
END $$;

INSERT INTO cliente(id_cliente,nombre,telefono)
SELECT DISTINCT id_cliente,nombre,telefono FROM importacion.pedido_plano
ON CONFLICT (id_cliente) DO NOTHING;
SELECT setval(pg_get_serial_sequence('cliente','id_cliente'),(SELECT max(id_cliente) FROM cliente));

INSERT INTO pedido(id_pedido,id_cliente,fecha_pedido,fecha_entrega,estado)
SELECT id_pedido,id_cliente,fecha_pedido,fecha_entrega,estado
FROM importacion.pedido_plano;
SELECT setval(pg_get_serial_sequence('pedido','id_pedido'),(SELECT max(id_pedido) FROM pedido));

-- Líneas de pedido de demostración; los dos clientes repetidos tienen patrones distintos.
INSERT INTO detalle_pedido(id_pedido,nro_renglon,id_producto,cantidad,precio_unitario)
SELECT p.id_pedido, 1, pr.id_producto, 1+p.id_pedido%4, pr.precio_base
FROM pedido p JOIN producto pr ON pr.id_producto=1+(p.id_pedido-1)%12
UNION ALL
SELECT p.id_pedido, 2, pr.id_producto, 2, pr.precio_base
FROM pedido p JOIN producto pr ON pr.id_producto=2
WHERE p.id_pedido IN (1,5,9,13);

DO $$
BEGIN
 IF EXISTS (
    SELECT * FROM importacion.pedido_plano
    EXCEPT
    SELECT p.id_pedido,p.id_cliente,c.nombre,c.telefono,p.fecha_pedido,p.fecha_entrega,p.estado
    FROM pedido p JOIN cliente c USING(id_cliente)
 ) OR EXISTS (
    SELECT p.id_pedido,p.id_cliente,c.nombre,c.telefono,p.fecha_pedido,p.fecha_entrega,p.estado
    FROM pedido p JOIN cliente c USING(id_cliente)
    EXCEPT SELECT * FROM importacion.pedido_plano
 ) THEN RAISE EXCEPTION 'La reunión no reproduce la fuente plana'; END IF;
END $$;
DROP TABLE importacion.pedido_plano;
DROP SCHEMA importacion;
COMMIT;
