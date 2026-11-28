-- Question 32: Update Employee Bonus
-- Calculate and update the bonus as 10% of the salary for employees whose experience is between 3 and 6 years, including both boundary values.

UPDATE employees
SET bonus = salary * 0.10
WHERE experience_years BETWEEN 3 AND 6;
