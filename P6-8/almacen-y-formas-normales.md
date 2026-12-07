# P6 · Dimensiones de Obras Públicas IJCOPI

Fuente: [esquema upstream, revisión 5e38d47](https://github.com/gabrielhuav/PublicMunicipalWorks_IJCOPI/tree/5e38d47774747ef54560d6fda23ba90276b7d075/db). El DDL versionado está en `obras/upstream`. Analizamos dependencias del dominio; no inferimos unicidad de un conjunto de muestra. Cuando una dependencia es una hipótesis, se indica expresamente.

| Dimensión | Clave y forma normal razonada | Redundancia y utilidad |
|---|---|---|
| dim_tiempo | tiempo_key y fecha son claves. Con reglas de calendario, (anio, mes) → periodo_fiscal si usa el periodo del mes; mes → mes_nombre, mes_nombre_corto. Bajo mes → nombres, 2FN y no 3FN. | Guarda nombres y agrupaciones listos para reportes. |
| dim_tipo_evento | tipo_evento_key y codigo_evento son claves. FNBC con las dependencias declaradas; no se supone que subcategoria determine categoria sin una regla del catálogo. | Los niveles y etiquetas permiten explicar el hecho sin consultar la operación. |
| dim_obra | obra_key identifica la versión, no obra_id. Si etapa → etapa_nombre y estado → estado_nombre representan catálogos fijos, hay dependencias transitivas: 2FN y no 3FN. | Etiquetas de etapa y estado consultables en cada versión. |
| dim_region | region_key identifica la versión; region_id puede repetirse. FNBC bajo el supuesto de que nombres de barrios o colonias no son identificadores globales. | Conserva comunidad, barrio y colonia en la misma dimensión; si se define una clave geográfica que determine los niveles superiores, revisar 3FN. |
| dim_constructora | constructora_key identifica la versión. FNBC bajo las dependencias justificadas; no se supone que RFC opcional identifique una versión. | El histórico SCD2 conserva cambios de ejecutor y nombre. |
| dim_personal | personal_key identifica la versión. Si los indicadores de supervisor, proyectista, director y secretario son derivados del rol, rol → indicadores: 2FN y no 3FN bajo esa regla. | Las banderas agilizan el filtrado. |
| dim_fuente | fuente_key y fuente_id son claves. FNBC bajo las dependencias declaradas, sin asumir que programa determine nivel. | Los acumulados almacenados son una redundancia entre relaciones, no por sí sola una falta de 3FN dentro de la dimensión. |
| dim_presupuesto | presupuesto_key identifica la versión. FNBC salvo que se introduzca otra dependencia suficientemente justificada. | Retiene el monto asociado a cada versión para trazabilidad. |
| dim_poblador | poblador_key y poblador_id son claves. FNBC bajo F declarado; CURP opcional sin unicidad declarada. | Tipo 1 mantiene el padrón vigente. No se exportan identidades de la base real. |
| dim_propuesta | propuesta_key y propuesta_id son claves. FNBC si la región es atributo de la propuesta y no del poblador proponente. | Region y año agilizan agrupaciones sin recorrer todo el sistema operacional. |

`fact_obra_mensual` tiene una fila por obra y corte temporal; `fact_eventos_auditoria` registra eventos por corte e identificador. Materializar etiquetas o medidas puede valer la pena cuando acelera reportes frecuentes y es posible controlar cómo se actualizan. En Malu mantendría el catálogo y las transacciones separados; si se guarda una métrica derivada, contrastaría su valor con la suma de los movimientos o detalles de que proviene.
