-- Question 34: Update Employee Designation and Salary
-- Change designation to Senior Software Engineer and increase salary by 12% for employees
-- whose current designation is Software Engineer and whose experience is at least 5 years.

UPDATE employees
SET designation = 'Senior Software Engineer',
    salary = salary * 1.12
WHERE designation = 'Software Engineer'
  AND experience_years >= 5;
