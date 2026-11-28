-- Question 1: College Course Catalog
-- Write a SQL statement to create the courses table with the specified columns and datatypes.

CREATE TABLE courses (
    course_id INT,
    course_name VARCHAR(100),
    duration_months INT,
    course_fee DECIMAL(10, 2)
);
