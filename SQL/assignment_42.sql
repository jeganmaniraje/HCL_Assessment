-- Question 42: RIGHT JOIN
-- Display every department and its employees using RIGHT JOIN (display NULL when department has no employee).

SELECT e.employee_name, d.department_name
FROM employees e
RIGHT JOIN departments d ON e.department_id = d.department_id;
