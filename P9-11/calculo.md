# P9 · Cálculo relacional de Los postres de Malu

Carga el `grupo.txt` de P6–P8, abre **TRC**, ejecuta cada expresión por separado y guarda la salida con el número correspondiente en evidencias. En caso de que la versión de RelaX cambie su sintaxis, comprueba su ejemplo de TRC. Los resultados equivalentes se obtienen en las consultas SQL enlazadas.

### 1. Clientes con pedidos entregados ([SQL 22](consultas/22.sql))
```text
{ c.id_cliente, c.nombre | cliente(c) and exists p (pedido(p) and p.id_cliente = c.id_cliente and p.estado = 'entregado') }
```

### 2. Productos nunca pedidos ([SQL 23](consultas/23.sql))
```text
{ p.id_producto, p.nombre | producto(p) and not exists d (detalle_pedido(d) and d.id_producto = p.id_producto) }
```

### 3. Clientes que pidieron todos los productos demo 1 y 2 ([SQL 24](consultas/24.sql))
```text
{ c.id_cliente | cliente(c) and exists z (pedido(z) and z.id_cliente = c.id_cliente) and
  not exists r (producto(r) and r.id_producto <= 2 and
    not exists p (pedido(p) and p.id_cliente = c.id_cliente and
      exists d (detalle_pedido(d) and d.id_pedido = p.id_pedido and d.id_producto = r.id_producto))) }
```
No existe producto requerido que le falte. Fijamos los candidatos a quienes tienen pedido, igual que el SQL; con esta muestra la división de P6–P8 usa un conjunto requerido no vacío y el resultado es idéntico.

### 4. Pedidos confirmados o entregados ([SQL 04](consultas/04.sql))
```text
{ p.id_pedido, p.estado | pedido(p) and (p.estado = 'confirmado' or p.estado = 'entregado') }
```

### 5. Productos que figuran en detalles de más de dos unidades ([SQL 18](consultas/18.sql))
```text
{ p.id_producto, p.nombre | producto(p) and exists d (detalle_pedido(d) and d.id_producto = p.id_producto and d.cantidad > 2) }
```

## Cálculo de dominios: consulta 5
{⟨i,n⟩ | ∃x,c,b,v,m (Producto(i,n,x,c,b,v,m) ∧ ∃p,r,q,u,s (DetallePedido(p,r,i,q,u,s) ∧ q>2))}. La versión de tuplas cuantifica dos filas y nombra sus columnas; la de dominios liga cada componente por posición. La de tuplas es más clara en este esquema porque permite leer qué atributos participan sin contar posiciones.

## Una pregunta en tres lenguajes
En [P6–P8, división](../P6-8/relax/13-division.txt) el álgebra indica las reuniones y proyecciones para construir Compras y el conjunto Requeridos antes de dividir. El cálculo anterior declara qué clientes cumplen la propiedad universal. El SQL equivalente usa dos NOT EXISTS; el optimizador elige cómo ejecutarlo. Ejecuta los tres sobre la misma muestra y compara el conjunto de identificadores.
