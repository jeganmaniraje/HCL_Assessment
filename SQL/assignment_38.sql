-- Question 38: GROUP BY and COUNT
-- Find the number of employees in each department using GROUP BY and COUNT().

SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department;
