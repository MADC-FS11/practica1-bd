# Ejercicio 3.4: cómo comparar el almacén de Obras Públicas

El ZIP usa una muestra sintética reproducible del almacén anterior de IJCOPI. Las tres consultas de `analiticas.sql` trabajan con retrasos, informes de avance y votos. La carga Docker básica de IJCOPI también es distinta de la carga federal oficial del lakehouse. Las capturas de P6–P8 sobre tu seed siguen documentando esa ejecución. [Fuentes y reconstrucción de IJCOPI](https://github.com/gabrielhuav/PublicMunicipalWorks_IJCOPI#rebuilding-it).

| Consulta de este paquete | Dimensión y ventana | Comparación válida |
| --- | --- | --- |
| Obras demoradas | Comunidad y clasificación por cantidad de obras distintas | En el mismo almacén y corte, comparar cantidad por comunidad contra la vista `warehouse.v_obras_retraso` agrupada sin la columna de clasificación. |
| Informes auditados | Comunidad y día; acumulado por comunidad | En el mismo almacén, filtrar `INFORME_AVANCE` y comparar los conteos diarios antes de comparar el acumulado. |
| Votos | Región y año de convocatoria; clasificación dentro de cada año | Usar los votos de las mismas convocatorias en la vista de participación del mismo almacén. |

En la corrida de referencia de la muestra, **Comunidad demo** tuvo dos obras demoradas (posición 1), tres informes el 1 de enero de 2026 (acumulado 3) y un voto en la convocatoria de 2026 (posición 1). Son datos de la muestra, no de tu instancia.

El reporte del lakehouse verifica otras consultas: **6 filas** (totales por ejercicio fiscal), **435 filas** (estado × clasificación, 2024) y **5 filas** (categoría de rezago, 2023). Son conteos de filas agrupadas de consultas publicadas, no resultados de las tres consultas del ZIP. Ninguna de esas métricas oficiales mide informes auditados, votos ni obras demoradas por comunidad. No se puede presentar una coincidencia directa. [Reporte de verificación de IJCOPI](https://github.com/gabrielhuav/PublicMunicipalWorks_IJCOPI/blob/main/lakehouse/verificacion/evidencia_lago.json#L8-L46).

Para completar una comparación cuantitativa con las fuentes oficiales, usa el lakehouse ya cargado y reproduce una consulta de referencia con el mismo año, filtro y nivel de agrupación antes de agregar una ventana. Si trabajas solo con el seed, documenta que los resultados son locales y la diferencia es de fuente, métrica y cobertura. Registra los números que devuelve tu ejecución, no copies los de la otra fuente como propios.
