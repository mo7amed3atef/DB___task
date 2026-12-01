CREATE DATABASE CompanyDB

USE CompanyDB
go

CREATE SCHEMA Sales
go

CREATE SEQUENCE Sales.EmployeeID_Seq
START WITH 1
INCREMENT BY 1


CREATE TABLE Sales.employees(
    employee_id INT PRIMARY KEY
        DEFAULT (NEXT VALUE FOR Sales.EmployeeID_Seq),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    salary DECIMAL(10,2)
)

ALTER TABLE Sales.employees
ADD hire_date DATE

insert into Sales.employees (employee_id, first_name, last_name, salary, hire_date) values (1, 'Ralina', 'Doughill', 95, '4/16/2026');
insert into Sales.employees (employee_id, first_name, last_name, salary, hire_date) values (2, 'Eward', 'McNelis', 85, '2/7/2026');
insert into Sales.employees (employee_id, first_name, last_name, salary, hire_date) values (3, 'Celine', 'Cawson', 95, '1/13/2026');
insert into Sales.employees (employee_id, first_name, last_name, salary, hire_date) values (4, 'Devondra', 'Thams', 67, '7/20/2026');
insert into Sales.employees (employee_id, first_name, last_name, salary, hire_date) values (5, 'Esmaria', 'Jacox', 81, '3/31/2026');
insert into Sales.employees (employee_id, first_name, last_name, salary, hire_date) values (6, 'Jessi', 'Pandie', 26, '4/12/2026');
insert into Sales.employees (employee_id, first_name, last_name, salary, hire_date) values (7, 'Tabor', 'Braidwood', 86, '8/7/2026');
insert into Sales.employees (employee_id, first_name, last_name, salary, hire_date) values (8, 'Marian', 'Imore', 67, '8/16/2026');
insert into Sales.employees (employee_id, first_name, last_name, salary, hire_date) values (9, 'Koo', 'Wagerfield', 82, '12/24/2025');
insert into Sales.employees (employee_id, first_name, last_name, salary, hire_date) values (10, 'Lorena', 'Mochan', 25, '3/17/2026');
insert into Sales.employees (employee_id, first_name, last_name, salary, hire_date) values (11, 'Nevsa', 'Girth', 57, '11/20/2026');
insert into Sales.employees (employee_id, first_name, last_name, salary, hire_date) values (12, 'Gypsy', 'Aksell', 33, '1/31/2026');
insert into Sales.employees (employee_id, first_name, last_name, salary, hire_date) values (13, 'Gearalt', 'Sheards', 32, '9/24/2026');
insert into Sales.employees (employee_id, first_name, last_name, salary, hire_date) values (14, 'Tessa', 'Mozzi', 91, '8/15/2026');
insert into Sales.employees (employee_id, first_name, last_name, salary, hire_date) values (15, 'Grove', 'Buttrey', 63, '3/24/2026');
insert into Sales.employees (employee_id, first_name, last_name, salary, hire_date) values (16, 'Bunni', 'Sorbie', 32, '12/11/2025');
insert into Sales.employees (employee_id, first_name, last_name, salary, hire_date) values (17, 'Yehudi', 'Hassent', 26, '4/2/2026');
insert into Sales.employees (employee_id, first_name, last_name, salary, hire_date) values (18, 'Kristien', 'Dangl', 60, '12/1/2025');
insert into Sales.employees (employee_id, first_name, last_name, salary, hire_date) values (19, 'Susie', 'Thurby', 42, '3/7/2026');
insert into Sales.employees (employee_id, first_name, last_name, salary, hire_date) values (20, 'Abbot', 'Woolacott', 31, '6/26/2026');


-- Select all columns from the "employees" table.

SELECT *
FROM Sales.employees

-- Retrieve only the "first_name" and "last_name" columns from the "employees" table.

SELECT first_name, last_name
FROM Sales.employees

-- Retrieve "full name" as a one column from "first_name" and "last_name" columns from the "employees" table.

SELECT first_name + ' ' + last_name AS full_name
FROM Sales.employees

-- Show the average salary of all employees. (Use AVG() function)

SELECT AVG(salary) AS average_salary
FROM Sales.employees

-- Select employees whose salary is greater than 50000.

SELECT *
FROM Sales.employees
WHERE salary > 50000

-- Retrieve employees hired in the year 2020.

SELECT *
FROM Sales.employees
WHERE YEAR(hire_date) = 2020

-- List employees whose last names start with 'S'.

SELECT *
FROM Sales.employees
WHERE last_name LIKE 'S%'

-- Display the top 10 highest-paid employees.

SELECT TOP 10 *
FROM Sales.employees
ORDER BY salary DESC

-- Find employees with salaries between 40000 and 60000.

SELECT *
FROM Sales.employees
WHERE salary BETWEEN 40000 AND 60000

-- Show employees with names containing the substring 'man'.

SELECT *
FROM Sales.employees
WHERE first_name LIKE '%man%' OR last_name LIKE '%man%'

-- Display employees with a NULL value in the "hire_date" column.

SELECT *
FROM Sales.employees
WHERE hire_date IS NULL

-- Select employees with a salary in the set (40000, 45000, 50000).

SELECT *
FROM Sales.employees
WHERE salary IN (40000, 45000, 50000)

-- Retrieve employees hired between '2020-01-01' and '2021-01-01'.

SELECT *
FROM Sales.employees
WHERE hire_date BETWEEN '2020-01-01' AND '2021-01-01'

-- List employees with salaries in descending order.

SELECT *
FROM Sales.employees
ORDER BY salary DESC

-- Show the first 5 employees ordered by "last_name" in ascending order.

SELECT TOP 5 *
FROM Sales.employees
ORDER BY last_name ASC

-- Display employees with a salary greater than 55000 and hired in 2020.

SELECT *
FROM Sales.employees
WHERE salary > 55000
AND YEAR(hire_date) = 2020

-- Select employees whose first name is 'John' or 'Jane'.

SELECT *
FROM Sales.employees
WHERE first_name IN ('John', 'Jane')

-- List employees with a salary ≤ 55000 and a hire date after '2022-01-01'.

SELECT *
FROM Sales.employees
WHERE salary <= 55000 AND hire_date > '2022-01-01'

-- Retrieve employees with a salary greater than the average salary.

SELECT *
FROM Sales.employees
WHERE salary > (
    SELECT AVG(salary)
    FROM Sales.employees
)

-- Display the 3rd to 7th highest-paid employees. (Use OFFSET and FETCH)

SELECT *
FROM Sales.employees
ORDER BY salary DESC
OFFSET 2 ROWS
FETCH NEXT 5 ROWS ONLY

-- List employees hired after '2021-01-01' in alphabetical order.

SELECT *
FROM Sales.employees
WHERE hire_date > '2021-01-01'
ORDER BY first_name ASC

-- Retrieve employees with a salary > 50000 and last name not starting with 'A'.

SELECT *
FROM Sales.employees
WHERE salary > 50000 AND last_name NOT LIKE 'A%'

-- Display employees with a salary that is not NULL.

SELECT *
FROM Sales.employees
WHERE salary IS NOT NULL

-- Show employees with names containing 'e' or 'i' and a salary > 45000.

SELECT *
FROM Sales.employees
WHERE (
    first_name LIKE '%e%'
    OR first_name LIKE '%i%'
    OR last_name LIKE '%e%'
    OR last_name LIKE '%i%'
)
AND salary > 45000

-- Create a new table named "departments" with columns: department_id (Primary Key, INT), department_name (VARCHAR), manager_id (INT, references "employees".employee_id).

CREATE TABLE Sales.departments
(
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    manager_id INT,

    FOREIGN KEY (manager_id)
    REFERENCES Sales.employees(employee_id)
)

-- Assign each employee to a department by creating a "department_id" column in "employees" and making it a foreign key referencing "departments".department_id.

ALTER TABLE Sales.employees
ADD department_id INT

ALTER TABLE Sales.employees
ADD CONSTRAINT FK_Employees_Departments
FOREIGN KEY (department_id)
REFERENCES Sales.departments(department_id)

-- Retrieve all employees with their department names (Use INNER JOIN).

SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    d.department_name
FROM Sales.employees e
INNER JOIN Sales.departments d
ON e.department_id = d.department_id

-- Retrieve employees who don’t belong to any department (Use LEFT JOIN and check for NULL).

SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    d.department_name
FROM Sales.employees e
LEFT JOIN Sales.departments d
ON e.department_id = d.department_id
WHERE d.department_id IS NULL

-- Show all departments and their employee count (Use JOIN and GROUP BY).

SELECT
    d.department_name,
    COUNT(e.employee_id) AS employee_count
FROM Sales.departments d
LEFT JOIN Sales.employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name

-- Retrieve the highest-paid employee in each department (Use JOIN and MAX(salary)).

SELECT
    d.department_name,
    e.employee_id,
    e.first_name,
    e.last_name,
    e.salary
FROM Sales.departments d
JOIN Sales.employees e
ON d.department_id = e.department_id
JOIN
(
    SELECT
        department_id,
        MAX(salary) AS max_salary
    FROM Sales.employees
    GROUP BY department_id
) AS m
ON e.department_id = m.department_id
AND e.salary = m.max_salary