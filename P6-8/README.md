# Practices 6–8 — Malu and Public Works. Normalización de bases de datos, Álgebra relacional con los operadores de selección, proyección y de la teoría de conjuntos, Álgebra relacional con los operadores de reunión, funciones agregadas, agrupación y división, Operaciones del álgebra relacional, Dependencias funcionales y Normalización.

From the repository root, with Docker Desktop running:

```console
docker compose -f P6-8/compose.yaml run --rm runner
```

The command starts two isolated PostgreSQL demo databases, applies the initialization scripts on new volumes, runs 16 Malu queries and three Public Works queries, and regenerates `P6-8/relax/grupo.txt` directly from the Malu database. It prints the query output and saves it to `P6-8/evidencias/ejecucion-compose.txt`. No host port is needed. These are synthetic demo datasets. The Public Works sample ships the original MIT-licensed SQL schema; it is separate from the full fork that runs on port 55432.

- [Normalization and dependencies](normalizacion.md)
- [Relational algebra and SQL](algebra.md)
- [Public Works dimensional design](almacen-y-formas-normales.md)
- [Public Works queries and trees](obras/README.md)
- [Individual work — Marco Dichi](integrantes/marco-dichi.md)
- [RelaX group](relax/grupo.txt)

## How to capture results

1. In `P6-8/relax/`, copy `grupo.txt` into **Group Editor** at [RelaX](https://dbis-uibk.github.io/relax/), execute it and select the resulting group. In **Relational Algebra**, run the numbered expressions from that same folder one at a time. Capture the operator tree and result for each in `evidencias/relax-NN.png`. Compare with the SQL log and link the actual screenshots in `algebra.md`.
2. In pgAdmin, use `obras_publicas` on port 55432 for the three files under `obras/`. Save the actual fork results as `evidencias/obras-01.png` to `obras-03.png`.
3. Test the published branch from a separate clone and use a **new Compose project name** to force new volumes. Example: `docker compose -p practica678-verificacion -f P6-8/compose.yaml run --rm runner`. Record the date, tester, `git rev-parse --short HEAD`, and outcome once verified. Team review or independent reproduction should only be recorded if performed.

Test credentials are in `.env.example`; defaults are for local demos. The volumes persist between invocations. The separate clone test uses another project name so it does not reuse the previous initialized databases.
