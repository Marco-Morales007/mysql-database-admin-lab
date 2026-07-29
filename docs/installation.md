# Instalación y Configuración de MySQL

## Descripción general

Este documento describe la instalación y configuración inicial de MySQL Server en un entorno Linux basado en Ubuntu.

El objetivo de este laboratorio es practicar tareas básicas de administración de bases de datos que normalmente realiza un Administrador de Bases de Datos Junior (DBA Jr).

## Entorno

- Sistema operativo: Ubuntu Server 24.04 LTS
- Motor de base de datos: MySQL Server
- Método de acceso: Interfaz de línea de comandos de MySQL (CLI)

---

# Instalación de MySQL Server

## Actualización de paquetes del sistema

Antes de instalar MySQL, se actualizan los repositorios de paquetes del sistema:

```bash
sudo apt update
```

## Instalación de MySQL Server

MySQL Server se instala utilizando el administrador de paquetes de Ubuntu:

```bash
sudo apt install mysql-server
```

## Verificación del servicio MySQL

Se valida que el servicio de MySQL se encuentre activo:

```bash
sudo systemctl status mysql
```

Se habilita el inicio automático del servicio después de reiniciar el sistema:

```bash
sudo systemctl enable mysql
```

---

# Configuración inicial de seguridad

MySQL incluye una herramienta para aplicar configuraciones básicas de seguridad:

```bash
sudo mysql_secure_installation
```

Este proceso permite realizar configuraciones como:

- Configuración del método de autenticación.
- Eliminación de usuarios anónimos.
- Eliminación de bases de datos de prueba.
- Aplicación de recomendaciones básicas de seguridad.

---

# Conexión a MySQL

Para acceder al cliente de línea de comandos de MySQL:

```bash
sudo mysql
```

Verificar la versión instalada de MySQL:

```sql
SELECT VERSION();
```

Mostrar las bases de datos disponibles:

```sql
SHOW DATABASES;
```

---

# Validación de configuración

Se verifica que MySQL se encuentre escuchando en su puerto predeterminado:

```bash
sudo ss -tulnp | grep 3306
```

Puerto utilizado por defecto:

```
3306/TCP
```

---

# Conclusión

MySQL ha sido instalado y configurado correctamente en un entorno Ubuntu Linux.

El entorno queda preparado para practicar:

- Creación y administración de bases de datos.
- Creación y modificación de tablas.
- Ejecución de consultas SQL.
- Administración de usuarios y permisos.
- Procesos de respaldo y recuperación.
- Monitoreo básico del servicio.
```
