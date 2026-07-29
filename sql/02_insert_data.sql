-- Seleccionar base de datos
USE company_management;

-- INSERTAR DATOS -------------------------------------------------
INSERT INTO departments (name, location)
VALUES
('IT', 'Mexico'),
('Human Resources', 'Mexico'),
('Finance', 'Mexico');

INSERT INTO employees
(first_name, last_name, email, department_id, salary, hire_date)
VALUES
('Marco', 'Morales', 'marco@example.com', 1, 18000, '2025-01-15'),
('Ana', 'Lopez', 'ana@example.com', 2, 15000, '2024-06-10'),
('Carlos', 'Garcia', 'carlos@example.com', 3, 20000, '2023-03-20'),
('Luis', 'Hernandez', 'luis@example.com', 1, 17000, '2025-02-01');

INSERT INTO support_tickets
(employee_id, title, status)
VALUES
(1, 'VPN connection problem', 'Open'),
(1, 'Software installation request', 'Closed'),
(4, 'Email access problem', 'Open');
