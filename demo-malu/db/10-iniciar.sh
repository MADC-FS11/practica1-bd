#!/bin/sh
(
set -eu
for archivo in /base-migrations/*.sql; do
  psql -X -v ON_ERROR_STOP=1 -U "$POSTGRES_USER" -d "$POSTGRES_DB" -f "$archivo"
done
psql -X -v ON_ERROR_STOP=1 -U "$POSTGRES_USER" -d "$POSTGRES_DB" -v web_password="$MALU_WEB_PASSWORD" -f /demo-db/004-registro.sql
)
