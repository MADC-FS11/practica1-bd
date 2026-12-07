BEGIN;
INSERT INTO cliente(nombre, telefono)
SELECT 'Cliente demo ' || i, '000' || lpad(i::text, 7, '0')
FROM generate_series(1,20) g(i) ORDER BY i;

INSERT INTO producto(nombre, categoria, precio_base, disponible)
SELECT 'Producto demo ' || i, (ARRAY['Pasteles','Galletas','Postres'])[1+(i-1)%3],
       40+10*i, i%5<>0
FROM generate_series(1,20) g(i) ORDER BY i;

INSERT INTO inventario(id_producto,cantidad_disponible)
SELECT id_producto, 2*id_producto FROM producto ORDER BY id_producto;

INSERT INTO movimiento_inventario(id_inventario,nro_movimiento,tipo,cantidad,motivo)
SELECT id_inventario,1,'entrada',cantidad_disponible,'Carga de muestra'
FROM inventario;

INSERT INTO usuario(nombre_usuario,contrasena_hash,tipo_cuenta)
SELECT 'cuenta_demo_'||i,'no-es-credencial',
       CASE WHEN i<=10 THEN 'cliente'::tipo_cuenta ELSE 'personal'::tipo_cuenta END
FROM generate_series(1,20) g(i) ORDER BY i;

INSERT INTO cuenta_cliente(id_usuario,id_cliente,canal_preferido,fecha_alta_cliente)
SELECT id_usuario,id_usuario,CASE WHEN id_usuario%2=0 THEN 'web' ELSE 'WhatsApp' END,
       DATE '2026-11-01'
FROM usuario WHERE tipo_cuenta='cliente';

INSERT INTO cuenta_personal(id_usuario,rol,fecha_ingreso)
SELECT id_usuario,
       CASE WHEN id_usuario=11 THEN 'administrador'::rol_personal ELSE 'empleado'::rol_personal END,
       DATE '2026-11-01'
FROM usuario WHERE tipo_cuenta='personal';

-- Formato de importación deliberadamente redundante: datos de pedido + cliente.
CREATE SCHEMA importacion;
CREATE TABLE importacion.pedido_plano (
    id_pedido integer PRIMARY KEY, id_cliente integer NOT NULL,
    nombre varchar(100) NOT NULL, telefono varchar(20) NOT NULL,
    fecha_pedido timestamp NOT NULL, fecha_entrega timestamp NOT NULL,
    estado estado_pedido NOT NULL
);
INSERT INTO importacion.pedido_plano
SELECT i,c.id_cliente,c.nombre,c.telefono,DATE '2026-11-01'+i,
       DATE '2026-11-03'+i,
       (ARRAY['solicitado','confirmado','entregado','cancelado']::estado_pedido[])[1+(i-1)%4]
FROM generate_series(1,20) g(i)
JOIN cliente c ON c.id_cliente=1+(i-1)%16;
COMMIT;
