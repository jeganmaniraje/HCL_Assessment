-- Question 3: Employee Management
-- Write a SQL statement to create the employees table with employee_id as the primary key.

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10, 2)
);
