# P6 · Normalización de Los postres de Malu

## Semántica, anomalías, nulos y tuplas espurias

| Tabla | Cada fila es… | Regla que evita anomalías y controla nulos |
|---|---|---|
| usuario | Una cuenta del sistema | Clave única por nombre de usuario; tipo obligatorio. El subtipo correspondiente se comprueba al confirmar. |
| cliente | Una persona que puede solicitar pedidos | El contacto se guarda una vez por cliente; dirección opcional. |
| cuenta_cliente | La cuenta asociada a un cliente | Ambas claves son únicas; no se copia el contacto. |
| cuenta_personal | La cuenta de un empleado o administrador | Rol obligatorio solamente para el subtipo que lo necesita. |
| pedido | Un pedido de un cliente | Clave del cliente obligatoria; los datos del cliente no se repiten. |
| detalle_pedido | Un renglón dentro de un pedido | PK compuesta; el precio unitario es el pactado, no un duplicado del precio vigente; personalización opcional. |
| producto | Un producto del catálogo | Precio y categoría obligatorios; imagen y descripción opcionales. |
| inventario | El saldo de un producto | Producto único; el saldo no se duplica en el catálogo. |
| movimiento_inventario | Un movimiento en un inventario | PK compuesta y cantidad positiva; motivo opcional. |

Las reuniones se hacen entre una FK y la PK o clave única que referencia. Una reunión por nombre puede cruzar clientes homónimos e introducir combinaciones espurias. Los nulos son atributos opcionales; no se usa NULL para completar claves obligatorias.

## Dependencias funcionales, claves y formas normales

Las dependencias salen de las restricciones y del significado del modelo, no de la coincidencia de valores en los datos de ejemplo. En la tabla, «resto» significa todas las columnas de esa relación excepto el determinante indicado.

| Relación | F agrupado | Claves candidatas y su cierre | Forma normal bajo F |
|---|---|---|---|
| usuario | id_usuario → resto; nombre_usuario → id_usuario | id_usuario⁺ y nombre_usuario⁺ abarcan toda la fila | FNBC |
| cliente | id_cliente → nombre, telefono, direccion | id_cliente⁺ = {id_cliente, nombre, telefono, direccion} | FNBC |
| cuenta_cliente | id_usuario → id_cliente, fecha_alta_cliente, canal_preferido; id_cliente → id_usuario | Ambas claves alcanzan las cuatro columnas | FNBC |
| cuenta_personal | id_usuario → rol, fecha_ingreso | id_usuario⁺ = {id_usuario, rol, fecha_ingreso} | FNBC |
| pedido | id_pedido → id_cliente, fecha_pedido, fecha_entrega, estado | id_pedido⁺ abarca las cinco columnas | FNBC |
| detalle_pedido | (id_pedido,nro_renglon) → id_producto, cantidad, precio_unitario, personalizacion | El par alcanza toda la fila; cada parte sola se cierra sobre sí misma | FNBC |
| producto | id_producto → nombre, descripcion, categoria, precio_base, disponible, imagen | id_producto⁺ abarca las siete columnas | FNBC |
| inventario | id_inventario → id_producto, cantidad_disponible, fecha_actualizacion; id_producto → id_inventario | Ambos determinantes alcanzan las cuatro columnas | FNBC |
| movimiento_inventario | (id_inventario,nro_movimiento) → fecha, tipo, cantidad, motivo | El par alcanza toda la fila; cada parte sola se cierra sobre sí misma | FNBC |

Para calcular el cierre, inicia con la clave, aplica las flechas cuyo lado izquierdo ya está en el conjunto y repite hasta que deje de crecer. Ejemplo: nombre_usuario → id_usuario; luego id_usuario añade tipo_cuenta y contrasena_hash. En los tres pares de claves alternativas, los atributos no clave no permiten iniciar ninguna flecha, así que no hay otras claves mínimas bajo estas reglas.

**Cobertura mínima.** Se separa cada lista del lado derecho en dependencias con un solo atributo. Las claves simples no tienen atributos sobrantes: el cierre del vacío es vacío. En las dos claves compuestas, quitar cualquiera de las dos columnas deja un cierre que no alcanza el lado derecho. Para claves alternativas conservamos una flecha hacia la PK: por ejemplo, nombre_usuario → tipo_cuenta es redundante porque, al quitarla, nombre_usuario⁺ todavía llega a id_usuario y de ahí a tipo_cuenta. En la cobertura presentada no quedan flechas redundantes: al quitar una flecha hacia un atributo no clave, ningún otro lado derecho lo recupera; al quitar una flecha entre claves, la clave de partida deja de alcanzar la otra. Todo determinante no trivial en estas relaciones es una superclave, lo cual también cubre 3FN.

## Ejemplo ejecutado de 3FN y reunión sin pérdida

La relación plana de importación tiene id_pedido como clave. Conserva id_pedido → id_cliente, fecha_pedido, fecha_entrega, estado e id_cliente → nombre, telefono. Está en 2FN porque la clave es simple; la dependencia transitiva id_pedido → id_cliente → nombre, telefono impide 3FN. El cierre id_cliente⁺ contiene esos dos datos de contacto pero no llega a id_pedido.

La migración separa los atributos de cliente de los del pedido y usa las tablas normalizadas existentes. Su intersección es id_cliente, que determina la parte de cliente, por lo que la reunión es sin pérdida. Cada dependencia queda en una tabla y ambas tablas resultantes satisfacen FNBC bajo esas dependencias. El script compara la reunión con las filas importadas mediante EXCEPT en ambas direcciones antes de quitar la tabla de importación. La tabla cliente incluye además clientes sin pedidos: la reunión por pedido devuelve solamente los que participaron en la importación.

**Archivos:** 001 crea el esquema de P3; 002 lo puebla y carga la tabla plana; 003 migra la tabla plana, crea sus detalles y verifica los datos. Se usan datos de demostración, no datos personales reales. La cobertura de otro equipo y su comparación deben documentarse si se realizan; no se afirma que se hayan hecho.
