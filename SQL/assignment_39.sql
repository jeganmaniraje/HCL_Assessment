-- Question 39: GROUP BY, COUNT and HAVING
-- Display departments having more than two employees using GROUP BY, COUNT() and HAVING.

SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department
HAVING COUNT(*) > 2;
