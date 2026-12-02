# Práctica 3: Transformación del modelo entidad-relación extendido al modelo relacional

## Datos

- Integrante: Marco Dichi.
- Grupo: 3CV2.
- Carrera: Ingeniería en Sistemas Computacionales, ESCOM-IPN.
- Modalidad: individual.
- Repositorio de prácticas: https://github.com/MADC-FS11/practica1-bd
- Nombre de la rama (carpeta): P3
- Proyecto propio: **Los postres de Malu**, el problema elegido desde P1
- Proyecto asignado: **Obra pública municipal**.
- Repositorio original: https://github.com/gabrielhuav/PublicMunicipalWorks_DWH
- Fork propio: https://github.com/MADC-FS11/Data_Warehouse_static

## Verificación del esquema de Malu

El esquema se ejecutó en PostgreSQL y se verificó que la base `malu_p3` contiene las nueve tablas del modelo relacional. Las tres inserciones de prueba fueron rechazadas por las restricciones esperadas.

- [Ejecución del esquema en la base de evidencia](evidencias/01-esquema-ejecutado.png)
- [Listado de las nueve tablas en `malu_p3`](evidencias/02-tablas-malu.png)
- [CHECK: rechazo de un precio negativo](evidencias/03-precio-negativo.png)
- [NOT NULL: rechazo de un cliente sin teléfono](evidencias/04-telefono-obligatorio.png)
- [Clave foránea: rechazo de un pedido con cliente inexistente](evidencias/05-cliente-inexistente.png)

## Proyecto asignado: Obras Públicas

Pendiente: análisis del esquema y prueba del cambio propuesto en una copia de la base.