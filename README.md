# MySQL Database Administration Lab

## Descripción

Laboratorio personal enfocado en la administración básica de bases de datos MySQL sobre un entorno Ubuntu Linux.

El objetivo del proyecto es practicar fundamentos necesarios para un perfil de Administrador de Bases de Datos Junior (DBA Jr), incluyendo:

- Creación y administración de bases de datos relacionales.
- Diseño de tablas y relaciones.
- Consultas SQL.
- Gestión de usuarios y permisos.
- Procesos de backup y restore.
- Monitoreo básico del servicio MySQL en Linux.

---

# Tecnologías utilizadas

- Ubuntu Server 24.04 LTS
- MySQL Server
- SQL
- Bash
- Git / GitHub

---

# Arquitectura del laboratorio

El laboratorio está compuesto por un servidor Ubuntu con MySQL instalado y configurado para realizar tareas básicas de administración.

```
Ubuntu Linux
     |
     |
 MySQL Server
     |
     |
company_management database
```

---

# Estructura del proyecto

```
mysql-database-admin-lab/

├── docs/
│   ├── installation.md
│   ├── database_design.md
│   ├── users_permissions.md
│   ├── backup_restore.md
│   └── monitoring.md
│
├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_insert_data.sql
│   ├── 03_queries.sql
│   ├── 04_indexes.sql
│   └── 05_users.sql
│
├── scripts/
│   ├── backup.sh
│   └── mysql_health_check.sh
│
└── README.md
```

---

# Base de datos implementada

El proyecto utiliza una base de datos llamada:

```
company_management
```

La base representa un sistema básico de gestión empresarial compuesto por:

## Departments

Almacena información de departamentos.

## Employees

Almacena información de empleados relacionados con departamentos.

## Support Tickets

Representa solicitudes o incidentes generados por empleados.

Relación general:

```
Departments
      |
      | 1:N
      |
Employees
      |
      | 1:N
      |
Support Tickets
```

---

# Funcionalidades implementadas

## Administración de base de datos

- Creación de base de datos.
- Creación de tablas.
- Definición de llaves primarias.
- Implementación de llaves foráneas.
- Inserción de datos de prueba.

---

## Consultas SQL

Se implementaron consultas utilizando:

- SELECT.
- WHERE.
- ORDER BY.
- GROUP BY.
- INNER JOIN.
- LEFT JOIN.

---

## Administración de usuarios

Se practicó:

- Creación de usuarios MySQL.
- Asignación de permisos mediante GRANT.
- Usuarios con diferentes niveles de acceso.

Ejemplo:

- Usuario de aplicación.
- Usuario de solo lectura.

---

## Backup y recuperación

Se realizaron prácticas utilizando:

```
mysqldump
```

Incluyendo:

- Creación de respaldos.
- Restauración de bases de datos.
- Validación de información recuperada.

---

## Monitoreo básico

Se realizaron validaciones utilizando herramientas Linux:

```bash
systemctl
journalctl
ss
df
free
```

Se revisaron aspectos como:

- Estado del servicio MySQL.
- Uso de recursos del sistema.
- Puerto de escucha.
- Logs básicos.

---

# Ejecución del laboratorio

## 1. Crear la estructura de la base de datos

Ejecutar:

```bash
mysql -u root -p < sql/01_database_setup.sql
```

---

## 2. Insertar datos de prueba

```bash
mysql -u root -p company_management < sql/02_insert_data.sql
```

---

## 3. Ejecutar consultas

```bash
mysql -u root -p company_management < sql/03_queries.sql
```

---

## 4. Crear usuarios

```bash
mysql -u root -p < sql/05_users.sql
```

---

# Scripts Bash

## Backup

Script:

```
scripts/backup.sh
```

Realiza un respaldo lógico utilizando `mysqldump`.

## Health Check

Script:

```
scripts/mysql_health_check.sh
```

Realiza validaciones básicas:

- Estado del servicio MySQL.
- Puerto 3306.
- Uso de disco.
- Memoria disponible.

---

# Objetivos de aprendizaje

A través de este laboratorio se reforzaron conocimientos relacionados con:

- Administración básica de MySQL.
- Sistemas Linux.
- SQL.
- Seguridad mediante usuarios y permisos.
- Backup & Recovery.
- Monitoreo de servicios.

---

# Autor

Marco Morales

Laboratorio desarrollado como proyecto personal para fortalecer conocimientos en administración de bases de datos y sistemas Linux.
