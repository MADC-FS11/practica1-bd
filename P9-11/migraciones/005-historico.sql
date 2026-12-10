BEGIN;
CREATE TABLE public.historico_pedido (
 id_pedido integer PRIMARY KEY, id_cliente integer NOT NULL,
 fecha_pedido timestamp NOT NULL, fecha_entrega timestamp NOT NULL,
 estado estado_pedido NOT NULL, fecha_archivo timestamp
);
CREATE TABLE public.historico_detalle (
 id_pedido integer NOT NULL REFERENCES historico_pedido,
 nro_renglon integer NOT NULL, id_producto integer NOT NULL, cantidad integer NOT NULL,
 precio_unitario numeric(10,2) NOT NULL, personalizacion text,
 PRIMARY KEY(id_pedido,nro_renglon)
);
COMMIT;
