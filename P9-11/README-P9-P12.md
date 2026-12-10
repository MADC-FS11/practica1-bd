# Database Practices 9–12

With Docker Desktop running, open **CMD at the repository root** and run:

```cmd
docker compose -f compose.practica9-12.yaml run --rm runner
```

Expected: rebuilt test databases, the Part 3 questions and results in order, then the Part 4 tests and `OK: Partes 3 y 4 ejecutadas sin errores.` The runner has no host DB port, no database volume and no write access to the checkout. The first run may download the PostgreSQL image. It uses synthetic data for Malu and the earlier Public Works warehouse, and the unchanged course dataset for the university questionnaire. It creates a separate copy for the enrollment triggers. No live databases are used.

[![DB Practices CI](https://github.com/MADC-FS11/practica1-bd/actions/workflows/db-practices.yml/badge.svg)](https://github.com/MADC-FS11/practica1-bd/actions/workflows/db-practices.yml)

- [Malu and university queries, performance, and portability](P9-11/README.md)
- [University triggers, exercise 4.1](P12/universidad/LEEME.md)
- [Malu triggers, procedures and access, exercises 4.2–4.4](P12/README.md)
- [Public Works: fixture and official baseline comparison](P9-11/obras/comparacion-ijcopi.md)

## Integración y evidencias

1. Usa una copia limpia de tu repo para probar. El ZIP trae una copia de las carpetas anteriores para que se pueda ejecutar completo, pero **no sustituyas tus evidencias ni tus cambios locales**. Revisa el diff y agrega los archivos nuevos. Este README se llama `README-P9-P12.md` para no sobrescribir el principal: coloca el comando y la insignia en las primeras líneas de tu README principal.
2. El ZIP incluye los dos SQL originales del curso para repetir el cuestionario. Confirma que pueden versionarse en el repo público antes de publicarlos; si tu profesor restringe su distribución, usa un repo privado autorizado o acuerda con él cómo proveer esos insumos.
3. En un clon limpio, guarda la salida con el mismo comando seguido de `> evidencia-p9-p12.txt 2>&1`. Si el comando falla, revisa el primer error; no uses la evidencia como si hubiera pasado. Para el cierre, guarda el identificador del commit que probaste.
4. GitHub Actions arranca un servicio PostgreSQL 16, aplica las migraciones y compara las tres categorías esperadas de Malu. El YAML responde a cualquier pull request. La insignia no demuestra una ejecución por sí sola: guarda los enlaces de **dos PR reales**, uno con un fallo detectado y otro con la prueba aprobada. No se publicaron PR ni se generaron capturas con este ZIP.
5. Revisa el archivo individual, explica un disparador con tus palabras y confirma con el profesor cómo queda la revisión entre integrantes si entregas individualmente. Declara el uso de herramientas generativas en el README de acuerdo con la rúbrica.

## Prueba de referencia

Las rutas completa y de CI se ejecutaron con PostgreSQL embebido mediante un adaptador local de psql/createdb. Se validó el orden de las secciones, las 30 consultas de Malu, las 20 de Universidad, las tres de Obras, el benchmark y las 13 comprobaciones de P12. Una aserción modificada solo en una copia de prueba hizo fallar el runner. No se ejecutó Docker Desktop ni se disparó GitHub Actions en esta verificación.
