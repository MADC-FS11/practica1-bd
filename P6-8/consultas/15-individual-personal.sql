\echo [15] ¿Qué cuentas de administrador existen?
\echo π nombre_usuario, rol (σ rol = 'administrador' (usuario ⨝ cuenta_personal))
SELECT u.nombre_usuario,c.rol FROM usuario u JOIN cuenta_personal c USING(id_usuario) WHERE c.rol='administrador' ORDER BY 1;
