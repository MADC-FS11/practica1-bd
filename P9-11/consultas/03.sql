-- ¿Qué productos de demostración cuestan entre 70 y 130?
SELECT id_producto,nombre,precio_base FROM producto WHERE nombre LIKE 'Producto demo %' AND precio_base BETWEEN 70 AND 130 ORDER BY 1;
