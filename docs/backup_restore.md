# Backup y Restore en MySQL

## Descripción general

Este documento describe el proceso básico de respaldo y recuperación de una base de datos MySQL utilizando la herramienta `mysqldump`.

Los respaldos son una tarea fundamental en la administración de bases de datos, ya que permiten recuperar información ante errores humanos, fallos del sistema o pérdida de datos.

---

# Estrategia de Backup

En este laboratorio se utiliza un backup lógico mediante `mysqldump`.

Un backup lógico consiste en exportar la estructura y contenido de una base de datos en forma de instrucciones SQL que posteriormente pueden ser utilizadas para reconstruir la información.

## Herramienta utilizada

```
mysqldump
```

Características:

- Incluida con MySQL.
- Permite exportar bases de datos completas.
- Genera archivos SQL reutilizables.
- Facilita procesos de migración y recuperación.

---

# Creación de un Backup

Para realizar un respaldo de la base de datos:

```bash
mysqldump -u root -p company_management > company_management_backup.sql
```

Explicación del comando:

| Parámetro | Descripción |
|---|---|
| `mysqldump` | Herramienta de exportación de MySQL |
| `-u root` | Usuario utilizado para realizar el respaldo |
| `-p` | Solicita la contraseña del usuario |
| `company_management` | Base de datos a respaldar |
| `>` | Redirige la salida hacia un archivo |
| `.sql` | Archivo generado con la información exportada |

---

# Verificación del Backup

Después de crear el respaldo, se puede verificar que el archivo fue generado:

```bash
ls -lh company_management_backup.sql
```

También se puede revisar su contenido:

```bash
head company_management_backup.sql
```

El archivo debe contener instrucciones SQL como:

- Creación de tablas.
- Inserción de datos.
- Configuración de estructura.

---

# Restauración de una Base de Datos

Para realizar una restauración, primero se crea una base de datos nueva:

```sql
CREATE DATABASE company_management_restore;
```

Después se ejecuta la restauración utilizando el archivo generado:

```bash
mysql -u root -p company_management_restore < company_management_backup.sql
```

Este proceso ejecuta nuevamente las instrucciones SQL almacenadas en el archivo de respaldo.

---

# Validación de la Restauración

Después de restaurar la información, se valida que los datos estén disponibles:

Ingresar a MySQL:

```bash
mysql -u root -p
```

Seleccionar la base restaurada:

```sql
USE company_management_restore;
```

Verificar las tablas existentes:

```sql
SHOW TABLES;
```

Consultar información:

```sql
SELECT * FROM employees;
```

---

# Automatización del Backup

Los respaldos pueden automatizarse mediante scripts Bash y herramientas como `cron`.

Ejemplo básico:

```bash
#!/bin/bash

DATE=$(date +%Y-%m-%d)

mysqldump -u root -p company_management > backup_$DATE.sql

echo "Backup completed successfully"
```

Este script genera archivos de respaldo incluyendo la fecha de ejecución.

---

# Buenas Prácticas de Backup

Algunas recomendaciones básicas:

- Realizar respaldos periódicamente.
- Validar que los archivos generados no estén corruptos.
- Mantener copias en diferentes ubicaciones.
- Probar procesos de restauración.
- Evitar almacenar respaldos únicamente en el mismo servidor.

---

# Tipos de Backup (Conceptos Básicos)

## Backup Completo

Realiza una copia completa de la base de datos.

Ventajas:

- Restauración sencilla.
- Incluye toda la información.

Desventajas:

- Mayor espacio requerido.
- Mayor tiempo de ejecución.

---

## Backup Incremental

Guarda únicamente los cambios realizados después de un respaldo anterior.

Ventajas:

- Menor espacio utilizado.

Desventajas:

- Restauración más compleja.

---

# Conclusión

En este laboratorio se practican conceptos básicos de Backup & Recovery en MySQL:

- Creación de respaldos mediante `mysqldump`.
- Restauración de bases de datos.
- Validación de información recuperada.
