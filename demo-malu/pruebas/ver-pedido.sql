-- pgAdmin / Query Tool conectado a malu_demo.
-- Sustituye 21 por el folio que mostró el formulario.
SELECT p.id_pedido AS folio, c.nombre, c.telefono, pr.nombre AS producto,
       d.cantidad, p.fecha_entrega::date AS entrega, p.estado
FROM public.pedido p
JOIN public.cliente c ON c.id_cliente=p.id_cliente
JOIN public.detalle_pedido d ON d.id_pedido=p.id_pedido
JOIN public.producto pr ON pr.id_producto=d.id_producto
WHERE p.id_pedido=21;
