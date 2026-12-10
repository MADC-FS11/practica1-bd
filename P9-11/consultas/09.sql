-- ¿Qué categorías disponibles promedian más de 100?
SELECT categoria,ROUND(AVG(precio_base),2) promedio FROM producto WHERE disponible GROUP BY categoria HAVING AVG(precio_base)>100 ORDER BY 1;
