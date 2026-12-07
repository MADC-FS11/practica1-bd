BEGIN;
CREATE ROLE malu_demo_web LOGIN PASSWORD :'web_password';
REVOKE CREATE ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO malu_demo_web;

CREATE VIEW public.demo_catalogo AS
SELECT id_producto,nombre,precio_base
FROM public.producto WHERE disponible;
GRANT SELECT ON public.demo_catalogo TO malu_demo_web;

CREATE FUNCTION public.demo_registrar_pedido(
 p_nombre text, p_telefono text, p_producto integer, p_cantidad integer, p_entrega date
) RETURNS integer
LANGUAGE plpgsql SECURITY DEFINER SET search_path = pg_catalog, pg_temp AS $$
DECLARE nuevo_cliente integer; nuevo_pedido integer; precio numeric;
BEGIN
 IF p_nombre IS NULL OR char_length(btrim(p_nombre)) NOT BETWEEN 2 AND 100
    OR p_telefono IS NULL OR p_telefono !~ '^[0-9]{10}$'
    OR p_producto IS NULL OR p_cantidad IS NULL OR p_cantidad NOT BETWEEN 1 AND 20
    OR p_entrega IS NULL OR p_entrega <= CURRENT_DATE THEN
   RAISE EXCEPTION USING ERRCODE='22023', MESSAGE='Nombre, teléfono, producto, cantidad o fecha no válidos.';
 END IF;
 SELECT precio_base INTO precio FROM public.producto
 WHERE id_producto=p_producto AND disponible FOR SHARE;
 IF NOT FOUND THEN
   RAISE EXCEPTION USING ERRCODE='22023', MESSAGE='El producto no está disponible.';
 END IF;

 INSERT INTO public.cliente(nombre,telefono) VALUES(btrim(p_nombre),p_telefono)
 RETURNING id_cliente INTO nuevo_cliente;
 INSERT INTO public.pedido(id_cliente,fecha_entrega)
 VALUES(nuevo_cliente,p_entrega::timestamp + interval '17 hours')
 RETURNING id_pedido INTO nuevo_pedido;
 INSERT INTO public.detalle_pedido(id_pedido,nro_renglon,id_producto,cantidad,precio_unitario)
 VALUES(nuevo_pedido,1,p_producto,p_cantidad,precio);
 RETURN nuevo_pedido;
END $$;

REVOKE ALL ON FUNCTION public.demo_registrar_pedido(text,text,integer,integer,date) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.demo_registrar_pedido(text,text,integer,integer,date) TO malu_demo_web;
COMMIT;
