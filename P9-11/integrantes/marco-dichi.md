# Marco Dichi · consultas individuales

- [28](../consultas/28.sql), clientes con pedidos entregados y ninguno cancelado: el predicado correlacionado combina dos comprobaciones por id_cliente. En álgebra: proyectar id_cliente de pedidos entregados menos los de pedidos cancelados.
- [29](../consultas/29.sql), pedidos con al menos un renglón grande: π id_pedido (σ cantidad ≥ 4 (detalle_pedido)).
- [30](../consultas/30.sql), categorías con productos no disponibles o sin existencias: π categoria (σ cantidad_disponible = 0 ∨ disponible = falso (producto ⋈ inventario)).

El resultado de cada consulta se escribe en `evidencias/resultados-malu.md`. La explicación del disparador que pide el bloque completo corresponde al trabajo de P12.
