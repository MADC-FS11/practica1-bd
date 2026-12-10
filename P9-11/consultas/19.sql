-- ¿Qué postres cuestan más que todas las galletas disponibles?
SELECT id_producto,nombre,precio_base FROM producto WHERE categoria='Postres' AND precio_base>ALL(SELECT precio_base FROM producto WHERE categoria='Galletas' AND disponible) ORDER BY 1;
