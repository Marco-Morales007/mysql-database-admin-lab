-- Consultas básicas utilizando la base de datos
USE company_management;

-- Mostrar todos los empleados (lo mas basico)
SELECT * FROM employees;

-- Filtrar empleados del departamento IT
SELECT * FROM employees WHERE department_id = 1;

-- Ordenar empleados por salario
SELECT first_name, last_name, salary
FROM employees
ORDER BY salary DESC;

-- Mostrar empleados junto con su departamento
SELECT
employees.first_name,
employees.last_name,
departments.name AS department
FROM employees
INNER JOIN departments
ON employees.department_id = departments.id;

-- Cantidad de empleados por departamento
SELECT
departments.name,
COUNT(employees.id) AS total_employees
FROM departments
LEFT JOIN employees
ON departments.id = employees.department_id
GROUP BY departments.name;

-- Mostrar tickets abiertos
SELECT *
FROM support_tickets
WHERE status = 'Open';