# P7–P8 · Álgebra relacional de Los postres de Malu

Los datos son sintéticos. Se usa el mismo conjunto completo en SQL y RelaX: cada tabla tiene de 10 a 24 filas. Compara conjuntos de filas, sin depender del orden de visualización. Las fechas de tipo timestamp se exportan como fecha para esta práctica; ninguna consulta evalúa la hora. La columna de hash no se exporta.

Abre los archivos `relax/01-….txt` a `relax/16-….txt` uno por uno. En **Relational Algebra** ejecuta la expresión contra `relax/grupo.txt`. Guarda cada resultado y árbol como `evidencias/relax-NN.png`; añade el enlace y la comparación cuando la hayas comprobado. Los resultados SQL se generan en `evidencias/ejecucion-compose.txt`.

### 01. ¿Qué productos están disponibles y cuestan hasta 100 pesos?

```text
σ disponible = true ∧ precio_base <= 100 (producto)
```

```sql
SELECT * FROM producto WHERE disponible AND precio_base <= 100 ORDER BY id_producto;
```

[Archivo SQL](consultas/01-seleccion-disponibles.sql) · [Expresión para RelaX](relax/01-seleccion-disponibles.txt).

### 02. ¿Qué categorías distintas ofrece el catálogo?

```text
π categoria (producto)
```

```sql
SELECT DISTINCT categoria FROM producto ORDER BY categoria;
```

[Archivo SQL](consultas/02-proyeccion-categorias.sql) · [Expresión para RelaX](relax/02-proyeccion-categorias.txt).

### 03. ¿Qué pedidos entregados tenemos y para qué cliente?

```text
π id_pedido, id_cliente (σ estado = 'entregado' (pedido))
```

```sql
SELECT id_pedido, id_cliente FROM pedido WHERE estado='entregado' ORDER BY id_pedido;
```

[Archivo SQL](consultas/03-seleccion-proyeccion.sql) · [Expresión para RelaX](relax/03-seleccion-proyeccion.txt).

### 04. ¿Quién hizo al menos un pedido confirmado o entregado?

```text
(π id_cliente (σ estado = 'confirmado' (pedido))) ∪ (π id_cliente (σ estado = 'entregado' (pedido)))
```

```sql
SELECT id_cliente FROM pedido WHERE estado='confirmado' UNION SELECT id_cliente FROM pedido WHERE estado='entregado' ORDER BY id_cliente;
```

[Archivo SQL](consultas/04-union.sql) · [Expresión para RelaX](relax/04-union.txt).

### 05. ¿Qué clientes nunca han hecho un pedido?

```text
(π id_cliente (cliente)) - (π id_cliente (pedido))
```

```sql
SELECT id_cliente FROM cliente EXCEPT SELECT id_cliente FROM pedido ORDER BY id_cliente;
```

[Archivo SQL](consultas/05-diferencia.sql) · [Expresión para RelaX](relax/05-diferencia.txt).

### 06. ¿Qué clientes tienen una cuenta y al menos un pedido?

```text
(π id_cliente (cuenta_cliente)) ∩ (π id_cliente (pedido))
```

```sql
SELECT id_cliente FROM cuenta_cliente INTERSECT SELECT id_cliente FROM pedido ORDER BY id_cliente;
```

[Archivo SQL](consultas/06-interseccion.sql) · [Expresión para RelaX](relax/06-interseccion.txt).

### 07. ¿Qué combinaciones habría entre los dos primeros clientes y los dos primeros productos?

```text
(π id_cliente (σ id_cliente <= 2 (cliente))) ⨯ (π id_producto (σ id_producto <= 2 (producto)))
```

```sql
SELECT c.id_cliente,p.id_producto FROM cliente c CROSS JOIN producto p WHERE c.id_cliente<=2 AND p.id_producto<=2 ORDER BY 1,2;
```

[Archivo SQL](consultas/07-producto-cartesiano.sql) · [Expresión para RelaX](relax/07-producto-cartesiano.txt).

### 08. ¿A nombre de quién está cada pedido?

```text
π id_pedido, nombre (pedido ⨝ cliente)
```

```sql
SELECT id_pedido,nombre FROM pedido NATURAL JOIN cliente ORDER BY id_pedido;
```

[Archivo SQL](consultas/08-reunion-natural.sql) · [Expresión para RelaX](relax/08-reunion-natural.txt).

### 09. ¿Qué renglones superan dos unidades y su precio unitario es menor al doble del precio base?

```text
π id_pedido, nro_renglon, nombre (detalle_pedido ⨝ detalle_pedido.id_producto = producto.id_producto ∧ cantidad > 2 ∧ precio_unitario < precio_base * 2 (producto))
```

```sql
SELECT d.id_pedido,d.nro_renglon,p.nombre FROM detalle_pedido d JOIN producto p ON d.id_producto=p.id_producto AND d.cantidad>2 AND d.precio_unitario<p.precio_base*2 ORDER BY 1,2;
```

[Archivo SQL](consultas/09-reunion-theta.sql) · [Expresión para RelaX](relax/09-reunion-theta.txt).

### 10. ¿Quiénes son los clientes y qué pedidos tienen, incluyendo quienes aún no compran?

```text
π cliente.id_cliente, nombre, id_pedido (cliente ⟕ cliente.id_cliente = pedido.id_cliente (pedido))
```

```sql
SELECT c.id_cliente,c.nombre,p.id_pedido FROM cliente c LEFT JOIN pedido p ON c.id_cliente=p.id_cliente ORDER BY 1,3;
```

[Archivo SQL](consultas/10-reunion-externa.sql) · [Expresión para RelaX](relax/10-reunion-externa.txt).

### 11. ¿Cuántos pedidos hay por estado?

```text
γ estado; count(*) → total (pedido)
```

```sql
SELECT estado,count(*) AS total FROM pedido GROUP BY estado ORDER BY estado;
```

[Archivo SQL](consultas/11-agrupacion-estados.sql) · [Expresión para RelaX](relax/11-agrupacion-estados.txt).

### 12. ¿Cuántas unidades vendidas por producto aparecen en los pedidos entregados?

```text
γ id_producto; sum(cantidad) → unidades (detalle_pedido ⨝ (π id_pedido (σ estado = 'entregado' (pedido))))
```

```sql
SELECT d.id_producto,sum(d.cantidad) AS unidades FROM detalle_pedido d JOIN pedido p ON p.id_pedido=d.id_pedido WHERE p.estado='entregado' GROUP BY d.id_producto ORDER BY 1;
```

[Archivo SQL](consultas/12-agrupacion-inventario.sql) · [Expresión para RelaX](relax/12-agrupacion-inventario.txt).

### 13. ¿Qué clientes pidieron todos los productos del conjunto demo 1 y 2?

```text
Compras = π id_cliente, id_producto (pedido ⨝ detalle_pedido)
Requeridos = π id_producto (σ id_producto <= 2 (producto))
Compras ÷ Requeridos
```

```sql
WITH compras AS (
 SELECT DISTINCT p.id_cliente,d.id_producto FROM pedido p JOIN detalle_pedido d USING(id_pedido)
), requeridos AS (SELECT id_producto FROM producto WHERE id_producto<=2)
SELECT DISTINCT c.id_cliente FROM compras c WHERE NOT EXISTS (
 SELECT 1 FROM requeridos r WHERE NOT EXISTS (
  SELECT 1 FROM compras x WHERE x.id_cliente=c.id_cliente AND x.id_producto=r.id_producto
 )
) ORDER BY 1;
```

[Archivo SQL](consultas/13-division.sql) · [Expresión para RelaX](relax/13-division.txt).

## Consultas individuales

### 14. ¿Qué productos del catálogo aparecen en algún renglón, incluyendo los no solicitados?

```text
π producto.id_producto, nombre, id_pedido, nro_renglon (producto ⟕ producto.id_producto = detalle_pedido.id_producto (detalle_pedido))
```

```sql
SELECT p.id_producto,p.nombre,d.id_pedido,d.nro_renglon FROM producto p LEFT JOIN detalle_pedido d ON p.id_producto=d.id_producto ORDER BY 1,3,4;
```

[Archivo SQL](consultas/14-individual-externa.sql) · [Expresión para RelaX](relax/14-individual-externa.txt).

### 15. ¿Qué cuentas de administrador existen?

```text
π nombre_usuario, rol (σ rol = 'administrador' (usuario ⨝ cuenta_personal))
```

```sql
SELECT u.nombre_usuario,c.rol FROM usuario u JOIN cuenta_personal c USING(id_usuario) WHERE c.rol='administrador' ORDER BY 1;
```

[Archivo SQL](consultas/15-individual-personal.sql) · [Expresión para RelaX](relax/15-individual-personal.txt).

### 16. ¿Cuál es el precio base mínimo y máximo por categoría?

```text
γ categoria; min(precio_base) → minimo, max(precio_base) → maximo (producto)
```

```sql
SELECT categoria,min(precio_base) AS minimo,max(precio_base) AS maximo FROM producto GROUP BY categoria ORDER BY 1;
```

[Archivo SQL](consultas/16-individual-categorias.sql) · [Expresión para RelaX](relax/16-individual-categorias.txt).
