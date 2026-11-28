-- Question 5: Library Member Registration
-- Write a SQL statement to create the library_members table with:
-- member_id as primary key, member_name as NOT NULL, email as NOT NULL and UNIQUE, phone as optional.

CREATE TABLE library_members (
    member_id INT PRIMARY KEY,
    member_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(15)
);
