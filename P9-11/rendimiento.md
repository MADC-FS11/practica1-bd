# Rendimiento

Ejecuta `rendimiento.sql` sobre `malu_p911`. Guarda EXPLAIN ANALYZE antes y después del índice, con estadísticas actualizadas. El filtro id_cliente=17 es selectivo y total>325 no corresponde a la columna indexada. Anota los nodos que eligió el gestor, los dos execution time, su cociente y el tamaño real del índice. Luego compara los tiempos de los dos INSERT de 10 000 filas. La transacción se revierte; las mediciones pueden variar según caché y máquina. Registra los tiempos observados, no los de referencia.
