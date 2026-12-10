-- ¿Qué productos cuestan más que el promedio del catálogo?
SELECT id_producto,precio_base FROM producto WHERE precio_base>(SELECT AVG(precio_base) FROM producto) ORDER BY 1;
