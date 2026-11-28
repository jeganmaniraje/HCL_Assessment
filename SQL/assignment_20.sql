-- Question 20: Find Employees Within Salary Range and Department
-- Display the employee name, department, and salary of employees who belong to the IT or Finance department
-- and have a salary between ₹50,000 and ₹80,000.

SELECT employee_name, department, salary
FROM employees
WHERE department IN ('IT', 'Finance')
  AND salary BETWEEN 50000.00 AND 80000.00;
