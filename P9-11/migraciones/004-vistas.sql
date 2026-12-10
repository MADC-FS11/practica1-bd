BEGIN;
CREATE VIEW public.v_reporte_renglones AS
SELECT p.id_pedido,d.nro_renglon,c.nombre AS cliente,r.nombre AS producto,
       d.cantidad,d.precio_unitario,d.cantidad*d.precio_unitario AS subtotal
FROM pedido p JOIN cliente c USING(id_cliente)
JOIN detalle_pedido d USING(id_pedido) JOIN producto r USING(id_producto);
CREATE VIEW public.v_cliente_publico AS SELECT id_cliente,nombre FROM public.cliente;
CREATE VIEW public.v_catalogo_editable AS
SELECT id_producto,nombre,precio_base,disponible FROM public.producto;
DO $$ BEGIN
 IF NOT EXISTS(SELECT 1 FROM pg_roles WHERE rolname='malu_consulta_p911') THEN
  CREATE ROLE malu_consulta_p911 NOLOGIN;
 END IF;
END $$;
REVOKE ALL ON public.cliente FROM malu_consulta_p911;
GRANT USAGE ON SCHEMA public TO malu_consulta_p911;
GRANT SELECT ON public.v_cliente_publico TO malu_consulta_p911;
COMMIT;
