-- Question 10: Student Course Enrollment System
-- Write SQL statements to create the students, courses, and enrollments tables.
-- students: student_id (PK), student_name (NN), email (NN, UQ), age (CHK >= 17)
-- courses: course_id (PK), course_name (NN, UQ), duration_months (CHK > 0)
-- enrollments: enrollment_id (PK), student_id (FK, NN), course_id (FK, NN),
--              enrollment_status (DF 'Active'), UNIQUE(student_id, course_id)

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    age INT CHECK (age >= 17)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL UNIQUE,
    duration_months INT CHECK (duration_months > 0)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_status VARCHAR(20) DEFAULT 'Active',
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
    UNIQUE (student_id, course_id)
);
