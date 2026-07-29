-- Crear usuarios básicos para administrar permisos

-- Usuario con permisos de aplicación
CREATE USER 'app_user'@'localhost'
IDENTIFIED BY 'password';

GRANT SELECT, INSERT, UPDATE, DELETE
ON company_management.*
TO 'app_user'@'localhost';


-- Usuario únicamente de lectura
CREATE USER 'readonly_user'@'localhost'
IDENTIFIED BY 'password';

GRANT SELECT
ON company_management.*
TO 'readonly_user'@'localhost';

-- Revisar permisos asignados

SHOW GRANTS FOR 'app_user'@'localhost';
SHOW GRANTS FOR 'readonly_user'@'localhost';