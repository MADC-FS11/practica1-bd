# Marco Dichi · trabajo individual

[Consultas individuales 14–16](../algebra.md#consultas-individuales): productos sin pedidos mediante reunión externa, cuentas administrativas y rango de precios por categoría. Los archivos ejecutables están en consultas/ y las expresiones en relax/.

La fila de importación mezclaba datos del pedido con datos del cliente. El nombre y el teléfono se repetían en cada pedido del mismo cliente. Se separaron por id_cliente para que una corrección del teléfono no dependa de editar varios pedidos. Al reunir las tablas por id_cliente se recuperan los pedidos de la fuente; 003-normalizacion.sql compara la reunión y la fuente en ambos sentidos antes de eliminar la tabla plana.
