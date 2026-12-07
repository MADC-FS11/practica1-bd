# Obras Públicas · tres consultas del backend

Origen: `backend/routes/analitica.py` y el archivo de vistas y disparadores del [upstream IJCOPI, revisión 5e38d47](https://github.com/gabrielhuav/PublicMunicipalWorks_IJCOPI/tree/5e38d47774747ef54560d6fda23ba90276b7d075). Las consultas proyectan o filtran tres vistas del backend; no son tres rutas nuevas. SQL con DISTINCT para comparar conjuntos en álgebra. ORDER BY es solo de presentación.

## 01 · Obras con retraso
`π obra_id,nombre_obra,dias_retraso (v_obras_retraso)`. La vista reúne el hecho mensual con la versión actual de la obra; filtra las filas con retraso del último corte y conserva dimensiones opcionales con reuniones externas. Para las tres columnas elegidas, las reuniones a región, constructora y supervisor no cambian el resultado porque sus claves son únicas.
```text
π obra_id, nombre_obra, dias_retraso
└─ σ tiene_retraso ∧ tiempo_key = último_corte
   └─ ⋈ por obra_key, con es_actual
      ├─ fact_obra_mensual
      └─ dim_obra
último_corte ← γ ; max(tiempo_key) (fact_obra_mensual)
```
Operador principal: reunión hecho–obra; la selección determina qué retrasos se muestran. [SQL](01-obras-con-retraso.sql)

## 02 · Informes de avance auditados
`π obra_id,nombre_obra,fecha_evento (σ codigo_evento='INFORME_AVANCE' (v_trazabilidad_obra))`. La unión interna con evento, obra y tiempo identifica los informes y les da su fecha. La reunión externa con personal no modifica las columnas elegidas.
```text
π obra_id, nombre_obra, fecha_evento
└─ ⋈ con dim_tiempo por tiempo_key
   ├─ ⋈ con dim_obra por obra_key
   │  ├─ fact_eventos_auditoria
   │  └─ dim_obra
   └─ dim_tiempo
El hecho se restringe con ⋈ por tipo_evento_key a σ codigo_evento='INFORME_AVANCE' (dim_tipo_evento).
```
Operador principal: selección del tipo de evento. [SQL](02-informes-auditados.sql)

## 03 · Participación con votos
`π region,anio_convocatoria,total_propuestas,total_votos (σ total_votos>0 (v_participacion_ciudadana))`. Expansión en álgebra extendida: `votos ← fact_eventos_auditoria ⋈ σ codigo_evento='VOTO_EMITIDO'(dim_tipo_evento)` por tipo_evento_key. Reunir externamente dim_propuesta con votos por propuesta_key y agrupar por región y año, contando propuestas distintas y evento_key no nulos.
```text
π región, año, total_propuestas, total_votos
└─ σ total_votos > 0
   └─ γ región, año; count(distinct propuesta_id), count(evento_key)
      └─ ⟕ por propuesta_key
         ├─ dim_propuesta
         └─ ⋈ por tipo_evento_key
            ├─ fact_eventos_auditoria
            └─ σ codigo_evento = 'VOTO_EMITIDO' (dim_tipo_evento)
```
Operador principal: agrupación, que reduce las filas de eventos a una fila por región y año. [SQL](03-participacion-con-votos.sql)

## Dos entornos de prueba
Compose levanta el esquema original y una muestra sintética pequeña; sus resultados quedan etiquetados en el log. Para documentar los resultados de tu montaje, ejecuta los tres SQL **uno por uno** en Query Tool de `obras_publicas`, puerto 55432, y guarda `obras-01.png`, `obras-02.png` y `obras-03.png`. Los archivos no escriben en esa base. Si una vista devuelve cero filas, registra el resultado y verifica si el seed pobló los hechos; nunca copies conteos de la muestra diciendo que son del montaje real.
