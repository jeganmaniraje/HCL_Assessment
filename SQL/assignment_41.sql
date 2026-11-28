-- Question 41: GROUP BY, AVG and HAVING
-- Display departments whose average salary is greater than ₹60,000 using GROUP BY, AVG() and HAVING.

SELECT department, ROUND(AVG(salary), 2) AS average_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 60000;
