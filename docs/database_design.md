# Diseño de Base de Datos

## Descripción general

Este documento describe el diseño de la base de datos relacional implementada para este laboratorio de administración de MySQL.

El objetivo es practicar conceptos fundamentales de bases de datos relacionales:

- Estructura de bases de datos.
- Creación de tablas.
- Relaciones entre entidades.
- Llaves primarias (`Primary Keys`).
- Llaves foráneas (`Foreign Keys`).
- Integridad de datos.
- Principios básicos de normalización.

---

# Información de la Base de Datos

Nombre de la base de datos:

```
company_management
```

La base representa un sistema básico de gestión empresarial donde los empleados pertenecen a departamentos y pueden generar tickets de soporte.

---

# Modelo Entidad-Relación

La base de datos está compuesta por tres entidades principales:

- Departamentos.
- Empleados.
- Tickets de soporte.

Relación general:

```
Departamentos
      |
      | 1:N
      |
Empleados
      |
      | 1:N
      |
Tickets de soporte
```

---

# Diseño de Tablas

## Tabla: departments

La tabla `departments` almacena información relacionada con los departamentos de la organización.

### Estructura

| Columna | Tipo de dato | Descripción |
|---|---|---|
| id | INT | Identificador único del departamento |
| name | VARCHAR | Nombre del departamento |
| location | VARCHAR | Ubicación del departamento |

### Llave primaria

La columna `id` funciona como llave primaria para identificar cada departamento de forma única.

---

## Tabla: employees

La tabla `employees` almacena información de los empleados.

### Estructura

| Columna | Tipo de dato | Descripción |
|---|---|---|
| id | INT | Identificador único del empleado |
| first_name | VARCHAR | Nombre del empleado |
| last_name | VARCHAR | Apellido del empleado |
| email | VARCHAR | Correo electrónico |
| department_id | INT | Departamento asociado |
| salary | DECIMAL | Salario del empleado |
| hire_date | DATE | Fecha de contratación |

### Llave primaria

La columna `id` identifica de manera única cada empleado.

### Llave foránea

La columna `department_id` establece la relación con la tabla `departments`.

Relación:

```
Un departamento puede tener muchos empleados.
```

---

## Tabla: support_tickets

La tabla `support_tickets` representa solicitudes o incidentes generados por empleados.

Esta tabla permite simular un escenario relacionado con soporte de TI.

### Estructura

| Columna | Tipo de dato | Descripción |
|---|---|---|
| id | INT | Identificador único del ticket |
| employee_id | INT | Empleado que genera el ticket |
| title | VARCHAR | Descripción del incidente |
| status | VARCHAR | Estado actual del ticket |
| created_at | DATETIME | Fecha de creación |

### Llave primaria

La columna `id` identifica cada ticket.

### Llave foránea

La columna `employee_id` relaciona el ticket con un empleado.

Relación:

```
Un empleado puede tener múltiples tickets.
```

---

# Relaciones entre Tablas

## Departments - Employees

Un departamento puede contener múltiples empleados.

Ejemplo:

```
Departamento de TI

    |
    |-- Juan Pérez
    |-- María López
    |-- Carlos García
```

Relación implementada:

```
departments.id
        |
        |
employees.department_id
```

---

## Employees - Support Tickets

Un empleado puede generar múltiples tickets de soporte.

Ejemplo:

```
Juan Pérez

    |
    |-- Problema de VPN
    |-- Solicitud de acceso
```

Relación implementada:

```
employees.id
        |
        |
support_tickets.employee_id
```

---

# Integridad de Datos

La base de datos utiliza mecanismos básicos para mantener la consistencia de la información.

## Llaves primarias

Garantizan que cada registro tenga un identificador único.

Ejemplo:

```sql
PRIMARY KEY (id)
```

## Llaves foráneas

Permiten mantener relaciones válidas entre tablas.

Ejemplo:

```sql
FOREIGN KEY (department_id)
REFERENCES departments(id)
```

---

# Principios de Normalización Aplicados

El diseño aplica conceptos básicos de normalización:

- Separación de entidades independientes.
- Evitar duplicación innecesaria de información.
- Uso de relaciones mediante llaves foráneas.
- Cada tabla representa una entidad específica del sistema.

---

# Conclusión

Este diseño proporciona un entorno práctico para desarrollar habilidades básicas de administración de MySQL:

- Creación y administración de estructuras.
- Consultas SQL.
- Gestión de usuarios y permisos.
- Creación de índices.
- Procesos de backup y recuperación.
- Resolución básica de problemas.
```
