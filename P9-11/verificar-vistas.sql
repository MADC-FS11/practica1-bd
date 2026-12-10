SELECT * FROM public.v_reporte_renglones ORDER BY id_pedido,nro_renglon LIMIT 3;
SET ROLE malu_consulta_p911;
SELECT * FROM public.v_cliente_publico ORDER BY id_cliente LIMIT 3;
DO $$ BEGIN
 BEGIN
  PERFORM telefono FROM public.cliente LIMIT 1;
  RAISE EXCEPTION 'La tabla original no debió ser accesible';
 EXCEPTION WHEN insufficient_privilege THEN
  RAISE NOTICE 'Acceso a cliente rechazado correctamente: %',SQLERRM;
 END;
END $$;
RESET ROLE;
BEGIN;
UPDATE public.v_catalogo_editable SET precio_base=55 WHERE id_producto=1 RETURNING *;
SELECT id_producto,precio_base FROM public.producto WHERE id_producto=1;
ROLLBACK;
