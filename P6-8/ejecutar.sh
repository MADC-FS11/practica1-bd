#!/bin/sh
set -eu
mkdir -p /work/evidencias
run() {
  psql -X -v ON_ERROR_STOP=1 -h "$1" -d "$2" -f "$3"
}
{
  printf '\n== MALU: datos sintéticos y comprobación de la migración ==\n'
  run malu malu_p678 consultas/00-verificacion.sql
  for f in consultas/??-*.sql; do
    case "$f" in consultas/00-*) continue ;; esac
    [ -f "$f" ] || continue
    run malu malu_p678 "$f"
  done
  printf '\n== OBRAS: muestra sintética incluida para probar las vistas del fork ==\n'
  for f in obras/0[1-3]-*.sql; do head -n 2 "$f"; run obras obras_p678 "$f"; done
  printf '\n== Exportación del grupo desde PostgreSQL ==\n'
  psql -X -Atq -v ON_ERROR_STOP=1 -h malu -d malu_p678 -f relax/exportar-grupo.sql > relax/grupo.tmp
  mv relax/grupo.tmp relax/grupo.txt
  printf 'OK: relax/grupo.txt generado.\n'
} > evidencias/ejecucion-compose.tmp 2>&1
mv evidencias/ejecucion-compose.tmp evidencias/ejecucion-compose.txt
cat evidencias/ejecucion-compose.txt
