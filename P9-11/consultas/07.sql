-- ¿Cuánto suman y cuál es el rango de precios base?
SELECT SUM(precio_base) suma,AVG(precio_base) promedio,MIN(precio_base) minimo,MAX(precio_base) maximo FROM producto;
