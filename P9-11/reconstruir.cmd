@echo off
setlocal
pushd "%~dp0.."
docker compose -p practica911 -f P6-8/compose.yaml up -d --wait malu
if errorlevel 1 goto error
docker compose -p practica911 -f P6-8/compose.yaml exec -T malu psql -X -v ON_ERROR_STOP=1 -U practica -d postgres -c "DROP DATABASE IF EXISTS malu_p911 WITH (FORCE)"
if errorlevel 1 goto error
docker compose -p practica911 -f P6-8/compose.yaml exec -T malu psql -X -v ON_ERROR_STOP=1 -U practica -d postgres -c "CREATE DATABASE malu_p911"
if errorlevel 1 goto error
for %%F in (P6-8\migraciones\*.sql P9-11\migraciones\*.sql P6-8\consultas\00-verificacion.sql) do (
  echo Running %%F
  docker compose -p practica911 -f P6-8/compose.yaml exec -T malu psql -X -v ON_ERROR_STOP=1 -U practica -d malu_p911 < "%%F"
  if errorlevel 1 goto error
)
popd
exit /b 0
:error
popd
exit /b 1
