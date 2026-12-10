-- ¿Qué lugar ocupa cada producto por precio dentro de su categoría?
SELECT categoria,id_producto,precio_base,DENSE_RANK() OVER (PARTITION BY categoria ORDER BY precio_base DESC) posicion FROM producto ORDER BY 1,4,2;
