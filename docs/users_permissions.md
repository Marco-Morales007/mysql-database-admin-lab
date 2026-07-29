# Administración de Usuarios y Permisos en MySQL

## Descripción general

Este documento describe la creación y administración básica de usuarios en MySQL, incluyendo asignación de permisos y control de acceso a bases de datos.

La gestión adecuada de usuarios permite mantener la seguridad de la información y aplicar el principio de mínimo privilegio, donde cada usuario recibe únicamente los permisos necesarios para realizar sus funciones.

---

# Usuarios en MySQL

MySQL utiliza cuentas de usuario para controlar quién puede conectarse al servidor y qué acciones puede realizar dentro de las bases de datos.

La estructura de un usuario en MySQL es:

```sql
'usuario'@'host'
```

Ejemplo:

```sql
'admin_user'@'localhost'
```

Donde:

- `usuario` representa el nombre de la cuenta.
- `host` indica desde dónde puede conectarse.

---

# Creación de Usuarios

## Usuario administrador de la aplicación

Se crea un usuario con permisos específicos para operar la base de datos:

```sql
CREATE USER 'app_user'@'localhost'
IDENTIFIED BY 'password';
```

Este usuario será utilizado para realizar operaciones controladas sobre la base de datos.

---

# Asignación de Permisos

Los permisos determinan qué operaciones puede realizar un usuario.

Ejemplo:

```sql
GRANT SELECT, INSERT, UPDATE, DELETE
ON company_management.*
TO 'app_user'@'localhost';
```

Los permisos asignados permiten:

- `SELECT`: Consultar información.
- `INSERT`: Insertar nuevos registros.
- `UPDATE`: Modificar registros existentes.
- `DELETE`: Eliminar registros.

---

# Usuario de Solo Lectura

En algunos escenarios es necesario crear usuarios que únicamente puedan consultar información.

Ejemplo:

```sql
CREATE USER 'readonly_user'@'localhost'
IDENTIFIED BY 'password';
```

Asignación de permisos:

```sql
GRANT SELECT
ON company_management.*
TO 'readonly_user'@'localhost';
```

Este usuario puede consultar información, pero no modificar datos.

---

# Verificación de Permisos

Para consultar los permisos asignados a un usuario:

```sql
SHOW GRANTS FOR 'app_user'@'localhost';
```

Ejemplo de resultado esperado:

```
GRANT SELECT, INSERT, UPDATE, DELETE
ON company_management.*
TO 'app_user'@'localhost'
```

---

# Revocación de Permisos

Los permisos pueden retirarse utilizando `REVOKE`.

Ejemplo:

```sql
REVOKE DELETE
ON company_management.*
FROM 'app_user'@'localhost';
```

Esto elimina únicamente el permiso de eliminación de registros.

---

# Eliminación de Usuarios

Cuando un usuario ya no es necesario, puede eliminarse:

```sql
DROP USER 'readonly_user'@'localhost';
```

---

# Buenas Prácticas Aplicadas

Durante la administración de usuarios se consideran las siguientes prácticas:

- Evitar utilizar el usuario root para aplicaciones.
- Asignar únicamente los permisos necesarios.
- Separar usuarios administrativos y usuarios de aplicación.
- Revisar periódicamente permisos asignados.
- Utilizar contraseñas seguras.

---

# Conclusión

La administración de usuarios y permisos es una tarea fundamental dentro de la administración de bases de datos.

En este laboratorio se practican conceptos básicos de seguridad en MySQL mediante:

- Creación de usuarios.
- Asignación de privilegios.
- Control de acceso.
- Revisión y modificación de permisos.
```
