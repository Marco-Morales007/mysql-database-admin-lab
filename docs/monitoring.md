# Monitoreo Básico de MySQL

## Descripción general

Este documento describe las tareas básicas de monitoreo de un servidor MySQL ejecutándose en un entorno Ubuntu Linux.

El monitoreo permite identificar problemas relacionados con disponibilidad del servicio, consumo de recursos, conexiones y estado general de la base de datos.

---

# Objetivos del Monitoreo

Las principales métricas revisadas en este laboratorio son:

- Estado del servicio MySQL.
- Uso de CPU y memoria.
- Espacio disponible en disco.
- Conexiones activas.
- Estado general del servidor de base de datos.
- Identificación básica de problemas operativos.

---

# Verificación del Servicio MySQL

El primer paso para validar la disponibilidad de la base de datos es revisar el estado del servicio:

```bash
systemctl status mysql
```

También puede utilizarse:

```bash
systemctl is-active mysql
```

Resultado esperado:

```
active
```

Si el servicio no está disponible, se pueden revisar los registros del sistema:

```bash
journalctl -u mysql
```

---

# Monitoreo de Recursos del Sistema

El rendimiento de una base de datos depende directamente de los recursos disponibles del servidor.

## Uso de CPU y memoria

Consultar memoria disponible:

```bash
free -m
```

Monitorear procesos del sistema:

```bash
top
```

o:

```bash
htop
```

Aspectos a revisar:


# Monitoreo de Espacio en Disco
Consultar uso de disco:

```bash
df -h
```

Puntos importantes:

- Espacio disponible en la partición donde se encuentra MySQL.
- Crecimiento de archivos de datos.
- Archivos de logs.

---

# Verificación del Puerto de MySQL

MySQL utiliza normalmente el puerto:

```
3306/TCP
```

Para verificar que el servicio está escuchando:

```bash
ss -tulnp | grep 3306
```

Un resultado esperado sería:

```
LISTEN 0 151 0.0.0.0:3306
```

---

---

## Usuario conectado

```sql
SELECT USER();
```

---

## Estado general del servidor

```sql
SHOW STATUS;
```

Este comando muestra información relacionada con:

- Conexiones.
- Consultas ejecutadas.
- Uso interno del servidor.

---

# Revisión de Conexiones Activas

Para revisar conexiones actuales:

```sql
SHOW PROCESSLIST;
```

Esta consulta permite observar:

- Usuarios conectados.
- Consultas ejecutándose.
- Tiempo de ejecución.
- Estado de las conexiones.

---

# Conceptos Básicos de Rendimiento

Algunos factores que pueden afectar el desempeño de una base de datos:

## Índices

Los índices permiten mejorar la velocidad de búsqueda en determinadas columnas.

Ejemplo:

```sql
CREATE INDEX idx_employee_email
ON employees(email);
```

Sin embargo, demasiados índices pueden aumentar el tiempo requerido para operaciones de escritura.

---

- Zabbix.
Estas herramientas permiten visualizar métricas como:

- Disponibilidad del servicio.
- Uso de recursos.
- Cantidad de conexiones.
- Alertas ante fallos.

---

# Buenas Prácticas de Monitoreo

- Revisar disponibilidad del servicio.
- Monitorear espacio disponible.
- Revisar logs ante errores.
- Identificar consumo anormal de recursos.
- Configurar alertas para eventos importantes.
- Documentar incidentes encontrados.

---

# Conclusión

El monitoreo básico de MySQL permite mantener la disponibilidad y estabilidad del servicio.

En este laboratorio se practican tareas relacionadas con:

- Validación del servicio MySQL en Linux.
- Revisión de recursos del sistema.
- Consulta de métricas básicas.
- Identificación inicial de problemas de rendimiento.
- Conceptos de integración con herramientas de monitoreo.
```- Prometheus.
- Grafana.

## Consultas Ineficientes

Consultas mal optimizadas pueden generar mayor consumo de recursos.

Ejemplo de herramienta de análisis:


---

# Monitoreo con Herramientas Externas

En ambientes reales, las bases de datos pueden integrarse con herramientas de monitoreo como:
```sql
EXPLAIN SELECT * FROM employees;
```

`EXPLAIN` permite revisar cómo MySQL ejecuta una consulta.

SELECT DATABASE();
```

# Consultas de Estado en MySQL

```sql

Desde la consola de MySQL se pueden consultar variables básicas del servidor.

## Versión del servidor

## Base de datos actual

```sql
---
SELECT VERSION();
```


Las bases de datos requieren espacio suficiente para almacenar información y archivos temporales.

- Alto consumo de memoria.
- Procesos con uso elevado de CPU.
- Falta de recursos disponibles.
