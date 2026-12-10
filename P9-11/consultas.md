# Consultas de Malu · P9–P11

Datos sintéticos reutilizados de P6–P8. Los resultados y conteos se guardan al ejecutar `consultas.cmd`; el archivo de resultados se puede enlazar desde este documento.

## 01. ¿Qué categorías ofrece el catálogo?

**Proyección.** Categoría distinta una vez.

```sql
SELECT DISTINCT categoria FROM producto ORDER BY categoria;
```

[SQL](consultas/01.sql).

## 02. ¿Qué estados y fechas de pedido aparecen?

**Proyección.** Agrupa duplicados sobre el par exacto.

```sql
SELECT DISTINCT estado,fecha_pedido FROM pedido ORDER BY estado,fecha_pedido;
```

[SQL](consultas/02.sql).

## 03. ¿Qué productos de demostración cuestan entre 70 y 130?

**Condiciones.** Límites incluidos.

```sql
SELECT id_producto,nombre,precio_base FROM producto WHERE nombre LIKE 'Producto demo %' AND precio_base BETWEEN 70 AND 130 ORDER BY 1;
```

[SQL](consultas/03.sql).

## 04. ¿Qué pedidos están confirmados o entregados?

**Condiciones.** Solo esos estados.

```sql
SELECT id_pedido,estado FROM pedido WHERE estado IN ('confirmado','entregado') ORDER BY 1;
```

[SQL](consultas/04.sql).

## 05. ¿Qué clientes tienen dirección pendiente?

**Condiciones.** Contrasta COUNT(direccion) de 06.

```sql
SELECT id_cliente,nombre FROM cliente WHERE direccion IS NULL ORDER BY 1;
```

[SQL](consultas/05.sql).

## 06. ¿Cuántos clientes hay y cuántos registraron dirección?

**Agregación.** COUNT(columna) excluye nulos.

```sql
SELECT COUNT(*) total,COUNT(direccion) con_direccion FROM cliente;
```

[SQL](consultas/06.sql).

## 07. ¿Cuánto suman y cuál es el rango de precios base?

**Agregación.** Verifica con los límites del catálogo.

```sql
SELECT SUM(precio_base) suma,AVG(precio_base) promedio,MIN(precio_base) minimo,MAX(precio_base) maximo FROM producto;
```

[SQL](consultas/07.sql).

## 08. ¿Qué estados tienen al menos tres pedidos?

**Agrupación.** HAVING se aplica al conteo, no a la fila.

```sql
SELECT estado,COUNT(*) pedidos FROM pedido GROUP BY estado HAVING COUNT(*)>=3 ORDER BY 1;
```

[SQL](consultas/08.sql).

## 09. ¿Qué categorías disponibles promedian más de 100?

**Agrupación.** WHERE excluye productos no disponibles antes del promedio.

```sql
SELECT categoria,ROUND(AVG(precio_base),2) promedio FROM producto WHERE disponible GROUP BY categoria HAVING AVG(precio_base)>100 ORDER BY 1;
```

[SQL](consultas/09.sql).

## 10. ¿Qué pedidos incluyen más de un renglón?

**Agrupación.** Compara número de detalles por pedido.

```sql
SELECT id_pedido,COUNT(*) renglones FROM detalle_pedido GROUP BY id_pedido HAVING COUNT(*)>1 ORDER BY 1;
```

[SQL](consultas/10.sql).

## 11. ¿Qué nombre de cliente corresponde a cada pedido?

**Reunión.** Una fila por pedido.

```sql
SELECT p.id_pedido,c.nombre FROM pedido p JOIN cliente c USING(id_cliente) ORDER BY 1;
```

[SQL](consultas/11.sql).

## 12. ¿Cuántos pedidos tiene cada cliente, incluso sin pedidos?

**Reunión.** COUNT de la PK hija da cero para clientes sin compra; INNER JOIN los elimina.

```sql
SELECT c.id_cliente,COUNT(p.id_pedido) pedidos FROM cliente c LEFT JOIN pedido p USING(id_cliente) GROUP BY c.id_cliente ORDER BY 1;
```

[SQL](consultas/12.sql).

## 13. ¿Cuáles son los pares de pedidos del mismo cliente?

**Reunión.** La desigualdad evita espejos y pares consigo mismo.

```sql
SELECT a.id_cliente,a.id_pedido primero,b.id_pedido segundo FROM pedido a JOIN pedido b ON a.id_cliente=b.id_cliente AND a.id_pedido<b.id_pedido ORDER BY 1,2,3;
```

[SQL](consultas/13.sql).

## 14. ¿Qué cliente y qué producto aparecen en cada detalle?

**Reunión.** Una fila por clave (pedido,renglón).

```sql
SELECT d.id_pedido,d.nro_renglon,c.nombre cliente,pr.nombre producto FROM detalle_pedido d JOIN pedido p USING(id_pedido) JOIN cliente c USING(id_cliente) JOIN producto pr USING(id_producto) ORDER BY 1,2;
```

[SQL](consultas/14.sql).

## 15. ¿Qué productos fueron pedidos o no están disponibles?

**Conjuntos.** UNION elimina coincidencias.

```sql
SELECT id_producto FROM detalle_pedido UNION SELECT id_producto FROM producto WHERE NOT disponible ORDER BY 1;
```

[SQL](consultas/15.sql).

## 16. ¿Qué clientes que tienen cuenta todavía no han pedido?

**Conjuntos.** EXCEPT quita quienes tienen pedido.

```sql
SELECT id_cliente FROM cuenta_cliente EXCEPT SELECT id_cliente FROM pedido ORDER BY 1;
```

[SQL](consultas/16.sql).

## 17. ¿Qué productos cuestan más que el promedio del catálogo?

**Subconsulta WHERE.** El promedio es escalar.

```sql
SELECT id_producto,precio_base FROM producto WHERE precio_base>(SELECT AVG(precio_base) FROM producto) ORDER BY 1;
```

[SQL](consultas/17.sql).

## 18. ¿Qué productos figuran en renglones de más de dos unidades?

**Subconsulta WHERE.** IN trata los IDs como pertenencia.

```sql
SELECT id_producto,nombre FROM producto WHERE id_producto IN (SELECT id_producto FROM detalle_pedido WHERE cantidad>2) ORDER BY 1;
```

[SQL](consultas/18.sql).

## 19. ¿Qué postres cuestan más que todas las galletas disponibles?

**Subconsulta WHERE.** ALL exige superar cada precio de la categoría indicada.

```sql
SELECT id_producto,nombre,precio_base FROM producto WHERE categoria='Postres' AND precio_base>ALL(SELECT precio_base FROM producto WHERE categoria='Galletas' AND disponible) ORDER BY 1;
```

[SQL](consultas/19.sql).

## 20. ¿Qué pedidos tienen un subtotal superior a 250?

**Subconsulta FROM.** El subtotal se forma antes del filtro.

```sql
SELECT t.id_pedido,t.total FROM (SELECT id_pedido,SUM(cantidad*precio_unitario) total FROM detalle_pedido GROUP BY id_pedido) t WHERE t.total>250 ORDER BY 1;
```

[SQL](consultas/20.sql).

## 21. ¿Qué clientes tienen en promedio más de dos unidades por pedido?

**Subconsulta FROM.** Primero se suma por pedido; luego se promedia por cliente.

```sql
SELECT t.id_cliente,ROUND(AVG(t.unidades),2) promedio FROM (SELECT p.id_cliente,p.id_pedido,SUM(d.cantidad) unidades FROM pedido p JOIN detalle_pedido d USING(id_pedido) GROUP BY p.id_cliente,p.id_pedido) t GROUP BY t.id_cliente HAVING AVG(t.unidades)>2 ORDER BY 1;
```

[SQL](consultas/21.sql).

## 22. ¿Qué clientes hicieron al menos un pedido entregado?

**Correlacionada.** EXISTS no duplica clientes.

```sql
SELECT c.id_cliente,c.nombre FROM cliente c WHERE EXISTS (SELECT 1 FROM pedido p WHERE p.id_cliente=c.id_cliente AND p.estado='entregado') ORDER BY 1;
```

[SQL](consultas/22.sql).

## 23. ¿Qué productos nunca aparecen en un detalle?

**Correlacionada.** Solo productos sin detalle.

```sql
SELECT p.id_producto,p.nombre FROM producto p WHERE NOT EXISTS (SELECT 1 FROM detalle_pedido d WHERE d.id_producto=p.id_producto) ORDER BY 1;
```

[SQL](consultas/23.sql).

## 24. ¿Qué clientes pidieron todos los productos demo 1 y 2?

**Correlacionada.** Una falta en el conjunto requerido excluye al cliente; compara P6–P8 consulta 13.

```sql
SELECT DISTINCT p.id_cliente FROM pedido p WHERE NOT EXISTS (SELECT 1 FROM producto pr WHERE pr.id_producto<=2 AND NOT EXISTS (SELECT 1 FROM pedido x JOIN detalle_pedido d USING(id_pedido) WHERE x.id_cliente=p.id_cliente AND d.id_producto=pr.id_producto)) ORDER BY 1;
```

[SQL](consultas/24.sql).

## 25. ¿Cuánto suman por cliente los pedidos que no se cancelaron?

**Analítica WITH.** No suma pedidos cancelados.

```sql
WITH totales AS (SELECT id_pedido,SUM(cantidad*precio_unitario) total FROM detalle_pedido GROUP BY id_pedido) SELECT p.id_cliente,SUM(t.total) monto FROM pedido p JOIN totales t USING(id_pedido) WHERE p.estado<>'cancelado' GROUP BY p.id_cliente ORDER BY 1;
```

[SQL](consultas/25.sql).

## 26. ¿Qué lugar ocupa cada producto por precio dentro de su categoría?

**Analítica ventana.** DENSE_RANK conserva empates sin saltar posiciones.

```sql
SELECT categoria,id_producto,precio_base,DENSE_RANK() OVER (PARTITION BY categoria ORDER BY precio_base DESC) posicion FROM producto ORDER BY 1,4,2;
```

[SQL](consultas/26.sql).

## 27. ¿Cómo acumula su compra cada cliente pedido a pedido?

**Analítica ventana.** El acumulado del último renglón es la suma de los pedidos del cliente.

```sql
WITH t AS (SELECT p.id_cliente,p.id_pedido,p.fecha_pedido,SUM(d.cantidad*d.precio_unitario) total FROM pedido p JOIN detalle_pedido d USING(id_pedido) GROUP BY p.id_cliente,p.id_pedido,p.fecha_pedido) SELECT id_cliente,id_pedido,total,SUM(total) OVER (PARTITION BY id_cliente ORDER BY fecha_pedido,id_pedido ROWS UNBOUNDED PRECEDING) acumulado FROM t ORDER BY 1,2;
```

[SQL](consultas/27.sql).

## 28. ¿Qué clientes tuvieron un pedido entregado y ninguno cancelado?

**Individual.** Prueba existencia y ausencia por cliente.

```sql
SELECT c.id_cliente FROM cliente c WHERE EXISTS (SELECT 1 FROM pedido p WHERE p.id_cliente=c.id_cliente AND p.estado='entregado') AND NOT EXISTS (SELECT 1 FROM pedido p WHERE p.id_cliente=c.id_cliente AND p.estado='cancelado') ORDER BY 1;
```

[SQL](consultas/28.sql).

## 29. ¿Qué pedidos incluyen un renglón con cuatro o más unidades?

**Individual.** DISTINCT evita duplicados por pedido.

```sql
SELECT DISTINCT id_pedido FROM detalle_pedido WHERE cantidad>=4 ORDER BY 1;
```

[SQL](consultas/29.sql).

## 30. ¿Qué categorías tienen productos agotados o desactivados?

**Individual.** La categoría aparece una vez aunque varios productos cumplan.

```sql
SELECT DISTINCT p.categoria FROM producto p JOIN inventario i USING(id_producto) WHERE i.cantidad_disponible=0 OR NOT p.disponible ORDER BY 1;
```

[SQL](consultas/30.sql).
