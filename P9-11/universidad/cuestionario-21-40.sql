-- Base: universidad_avanzada con DDL y DML revisados para 2027-1.
-- 21. Profesores y departamento; se conservan profesores sin adscripción.
SELECT p.dni,p.nombre||' '||p.apellido AS profesor,d.nombre AS departamento
FROM profesores p LEFT JOIN departamentos d USING(id_departamento) ORDER BY p.dni;

-- 22. Estudiantes distintos con inscripción en asignaturas de Computación.
SELECT COUNT(DISTINCT i.matricula_estudiante) AS estudiantes
FROM inscripciones i JOIN grupos g USING(id_grupo) JOIN asignaturas a ON a.codigo=g.codigo_asignatura
JOIN departamentos d USING(id_departamento) WHERE d.nombre='Ciencias de la Computación';

-- 23. Asignaturas y nombres de sus prerrequisitos.
SELECT a.codigo,a.nombre AS asignatura,b.nombre AS prerrequisito
FROM prerequisitos r JOIN asignaturas a ON a.codigo=r.asignatura
JOIN asignaturas b ON b.codigo=r.prerequisito ORDER BY a.codigo,b.codigo;

-- 24. Profesores TIT distintos con grupos en 2024-1.
SELECT COUNT(DISTINCT p.dni) AS profesores_tit
FROM profesores p JOIN grupos g ON g.dni_profesor=p.dni
WHERE p.categoria='TIT' AND g.semestre='2024-1';

-- 25. Estudiantes con tutor de Matemáticas.
SELECT COUNT(*) AS estudiantes
FROM estudiantes e JOIN profesores p ON p.dni=e.tutor_dni JOIN departamentos d USING(id_departamento)
WHERE d.nombre='Matemáticas';

-- 26. Todos los profesores empatados en salario máximo.
SELECT dni,nombre||' '||apellido AS profesor,salario FROM profesores
WHERE salario=(SELECT MAX(salario) FROM profesores) ORDER BY dni;

-- 27. Profesores por encima del salario medio.
SELECT COUNT(*) AS profesores FROM profesores WHERE salario>(SELECT AVG(salario) FROM profesores);

-- 28. Todos los estudiantes empatados en promedio máximo.
SELECT matricula,nombre||' '||apellido AS estudiante,promedio FROM estudiantes
WHERE promedio=(SELECT MAX(promedio) FROM estudiantes) ORDER BY matricula;

-- 29. Asignaturas por encima del promedio de créditos totales.
SELECT COUNT(*) AS asignaturas FROM asignaturas
WHERE creditos_teoria+creditos_practica>(SELECT AVG(creditos_teoria+creditos_practica) FROM asignaturas);

-- 30. Todos los departamentos con presupuesto máximo.
SELECT nombre,presupuesto FROM departamentos
WHERE presupuesto=(SELECT MAX(presupuesto) FROM departamentos) ORDER BY nombre;

-- 31. Todos los departamentos empatados en número de profesores.
WITH conteos AS (
 SELECT d.nombre,COUNT(p.dni) cantidad FROM departamentos d LEFT JOIN profesores p USING(id_departamento)
 GROUP BY d.id_departamento,d.nombre
)
SELECT * FROM conteos WHERE cantidad=(SELECT MAX(cantidad) FROM conteos) ORDER BY nombre;

-- 32. Todos los profesores que imparten más grupos en 2024-1.
WITH conteos AS (
 SELECT p.dni,p.nombre||' '||p.apellido profesor,COUNT(*) cantidad
 FROM profesores p JOIN grupos g ON g.dni_profesor=p.dni WHERE g.semestre='2024-1'
 GROUP BY p.dni,p.nombre,p.apellido
)
SELECT * FROM conteos WHERE cantidad=(SELECT MAX(cantidad) FROM conteos) ORDER BY dni;

-- 33. Tutores con más de dos estudiantes.
SELECT p.dni,p.nombre||' '||p.apellido AS tutor,COUNT(*) AS estudiantes
FROM profesores p JOIN estudiantes e ON e.tutor_dni=p.dni
GROUP BY p.dni,p.nombre,p.apellido HAVING COUNT(*)>2 ORDER BY p.dni;

-- 34. Promedio de calificaciones finales con estado Aprobado.
SELECT ROUND(AVG(calificacion_final),2) AS promedio_aprobados FROM inscripciones WHERE estado='Aprobado';

-- 35. Asignaturas por nivel.
SELECT nivel,COUNT(*) AS asignaturas FROM asignaturas GROUP BY nivel ORDER BY nivel;

-- 36. Control escolar: inscritos es la cifra oficial.
SELECT COUNT(*) AS grupos_al_limite_o_sobrecupo FROM grupos WHERE inscritos>=cupo;

-- 37. Asignaturas que no necesitan prerrequisitos.
SELECT COUNT(*) AS asignaturas FROM asignaturas a
WHERE NOT EXISTS (SELECT 1 FROM prerequisitos p WHERE p.asignatura=a.codigo);

-- 38. Profesores que no imparten grupos en 2024-1.
SELECT COUNT(*) AS profesores FROM profesores p
WHERE NOT EXISTS (SELECT 1 FROM grupos g WHERE g.dni_profesor=p.dni AND g.semestre='2024-1');

-- 39. Estudiantes por encima del promedio general.
SELECT COUNT(*) AS estudiantes FROM estudiantes WHERE promedio>(SELECT AVG(promedio) FROM estudiantes);

-- 40. Todas las asignaturas con el máximo de inscripciones en 2024-1.
WITH conteos AS (
 SELECT a.codigo,a.nombre,COUNT(*) AS inscripciones FROM inscripciones i
 JOIN grupos g USING(id_grupo) JOIN asignaturas a ON a.codigo=g.codigo_asignatura
 WHERE g.semestre='2024-1' GROUP BY a.codigo,a.nombre
)
SELECT * FROM conteos WHERE inscripciones=(SELECT MAX(inscripciones) FROM conteos) ORDER BY codigo;
