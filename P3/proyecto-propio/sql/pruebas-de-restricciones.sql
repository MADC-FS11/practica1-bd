-- En pgAdmin, seleccionar y ejecutar SOLO una instrucción a la vez.
-- 1. CHECK: precio negativo.
INSERT INTO producto (nombre,categoria,precio_base) VALUES ('Pastel de prueba','Pasteles',-1);

-- 2. NOT NULL: falta teléfono.
INSERT INTO cliente (nombre) VALUES ('Cliente de prueba');

-- 3. FK: pedido sin cliente existente. Ejecutar en la BD nueva.
INSERT INTO pedido (id_cliente,fecha_entrega) VALUES (-1, LOCALTIMESTAMP + INTERVAL '1 day');
