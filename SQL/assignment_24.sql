-- Question 24: Find Employees Using Multiple Conditions
-- Display the employee name, department, experience_years, and salary of employees who:
-- belong to IT, Data Science, or Engineering,
-- have between 3 and 8 years of experience, and
-- have the letter a in their name.

SELECT employee_name, department, experience_years, salary
FROM employees
WHERE department IN ('IT', 'Data Science', 'Engineering')
  AND experience_years BETWEEN 3 AND 8
  AND employee_name LIKE '%a%';
