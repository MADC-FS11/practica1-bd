@echo off
setlocal
pushd "%~dp0.."
if not exist P9-11\evidencias mkdir P9-11\evidencias
> P9-11\evidencias\resultados-malu.md echo # Resultados de Malu
for %%F in (P9-11\consultas\*.sql) do (
  echo %%F
  >> P9-11\evidencias\resultados-malu.md echo.
  >> P9-11\evidencias\resultados-malu.md echo ## %%~nF
  >> P9-11\evidencias\resultados-malu.md echo ^<pre^>
  docker compose -p practica911 -f P6-8/compose.yaml exec -T malu psql -X -v ON_ERROR_STOP=1 -U practica -d malu_p911 < "%%F" >> P9-11\evidencias\resultados-malu.md
  if errorlevel 1 goto error
  >> P9-11\evidencias\resultados-malu.md echo ^</pre^>
)
popd
exit /b 0
:error
popd
exit /b 1
