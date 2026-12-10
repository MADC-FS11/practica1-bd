# Practices 9–11 — Malu, Public Works and university queries

From the repository root on Windows **CMD**, with the P6–P8 files available and Docker Desktop running:

```cmd
P9-11\reconstruir.cmd
P9-11\reconstruir.cmd > P9-11\evidencias\segunda-reconstruccion.txt 2>&1
P9-11\consultas.cmd
```

The rebuild uses the dedicated Compose project `practica911` and recreates its test database `malu_p911` only. It applies the nine-table schema, data and migrations, views and archive tables. The query runner writes `evidencias/resultados-malu.md` with 27 checks and three individual queries.

- [Tuple and domain calculus](calculo.md): run the five TRC expressions in RelaX with the P6–P8 group and save the actual results.
- [Query questions and SQL](consultas.md).
- [Portability](portabilidad.md): run `py -3 P9-11\portabilidad.py` (or `python P9-11\portabilidad.py`) and save its output.
- [University questions 21 to 40](universidad/cuestionario-21-40.sql): in pgAdmin open Query Tool under the loaded `universidad_avanzada` database. Verify that it contains the revised data. Execute individually to capture results, or use psql `-f` to export all. Questions 24, 32, 38 and 40 explicitly ask about 2024-1 within the revised dataset. Question 36 uses `grupos.inscritos`.
- [Public Works analytics](obras/analiticas.sql): run the three SELECTs on the IJCOPI database in pgAdmin. The synthetic counts cannot be compared directly with official national lakehouse figures; compare filters and grain with the same warehouse or tag the difference in source.
- [Performance](rendimiento.md).
- [Individual work](integrantes/marco-dichi.md).

To execute the verification, archive and index scripts from CMD:

```cmd
docker compose -p practica911 -f P6-8/compose.yaml exec -T malu psql -X -v ON_ERROR_STOP=1 -U practica -d malu_p911 < P9-11\verificar-vistas.sql
docker compose -p practica911 -f P6-8/compose.yaml exec -T malu psql -X -v ON_ERROR_STOP=1 -U practica -d malu_p911 < P9-11\edicion-lote.sql
docker compose -p practica911 -f P6-8/compose.yaml exec -T malu psql -X -v ON_ERROR_STOP=1 -U practica -d malu_p911 < P9-11\rendimiento.sql > P9-11\evidencias\rendimiento.txt 2>&1
```

The report view joins four tables. The read role can select the security view without reading the underlying contact column in the original table. The catalogue projection is updatable because it selects ordinary columns from a single table, with no group, join or distinct. The two demonstrations roll back their DML so they can be repeated. P12 triggers, stored procedures and the full-block CI requirement are separate pending work.
