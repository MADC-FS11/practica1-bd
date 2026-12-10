PRAGMA foreign_keys=ON;

CREATE TABLE usuario (
 id_usuario integer PRIMARY KEY,
 nombre_usuario varchar(50) NOT NULL UNIQUE,
 contrasena_hash text NOT NULL,
 tipo_cuenta TEXT NOT NULL
);
CREATE TABLE cliente (
 id_cliente integer PRIMARY KEY,
 nombre varchar(100) NOT NULL,
 telefono varchar(20) NOT NULL,
 direccion text
);
CREATE TABLE cuenta_cliente (
 id_usuario integer PRIMARY KEY REFERENCES usuario ON DELETE CASCADE,
 id_cliente integer NOT NULL UNIQUE REFERENCES cliente ON DELETE RESTRICT,
 fecha_alta_cliente date NOT NULL DEFAULT CURRENT_DATE,
 canal_preferido varchar(20) NOT NULL CHECK (canal_preferido IN ('WhatsApp','web'))
);
CREATE TABLE cuenta_personal (
 id_usuario integer PRIMARY KEY REFERENCES usuario ON DELETE CASCADE,
 rol TEXT NOT NULL,
 fecha_ingreso date NOT NULL
);
CREATE TABLE pedido (
 id_pedido integer PRIMARY KEY,
 id_cliente integer NOT NULL REFERENCES cliente ON DELETE RESTRICT,
 fecha_pedido timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
 fecha_entrega timestamp NOT NULL,
 estado TEXT NOT NULL DEFAULT 'solicitado',
 CONSTRAINT pedido_fecha_valida CHECK (fecha_entrega >= fecha_pedido)
);
CREATE TABLE producto (
 id_producto integer PRIMARY KEY,
 nombre varchar(100) NOT NULL,
 descripcion text,
 categoria varchar(50) NOT NULL,
 precio_base numeric(10,2) NOT NULL CHECK (precio_base >= 0),
 disponible boolean NOT NULL DEFAULT true,
 imagen text
);
CREATE TABLE detalle_pedido (
 id_pedido integer NOT NULL REFERENCES pedido ON DELETE CASCADE,
 nro_renglon integer NOT NULL CHECK (nro_renglon > 0),
 id_producto integer NOT NULL REFERENCES producto ON DELETE RESTRICT,
 cantidad integer NOT NULL CHECK (cantidad > 0),
 precio_unitario numeric(10,2) NOT NULL CHECK (precio_unitario >= 0),
 personalizacion text,
 PRIMARY KEY (id_pedido,nro_renglon)
);
CREATE TABLE inventario (
 id_inventario integer PRIMARY KEY,
 id_producto integer NOT NULL UNIQUE REFERENCES producto ON DELETE RESTRICT,
 cantidad_disponible integer NOT NULL DEFAULT 0 CHECK (cantidad_disponible >= 0),
 fecha_actualizacion timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE movimiento_inventario (
 id_inventario integer NOT NULL REFERENCES inventario ON DELETE CASCADE,
 nro_movimiento integer NOT NULL CHECK (nro_movimiento > 0),
 fecha timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
 tipo TEXT NOT NULL,
 cantidad integer NOT NULL CHECK (cantidad > 0),
 motivo text,
 PRIMARY KEY (id_inventario,nro_movimiento)
);

