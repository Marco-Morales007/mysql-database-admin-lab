-- Crear un índice para mejorar búsquedas por correo electrónico

USE company_management;

CREATE INDEX idx_employee_email
ON employees(email);


-- Consultar índices existentes
SHOW INDEX FROM employees;