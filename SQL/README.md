# Assignment 3 – SQL Practice Assignment

Production-grade SQL solutions (`.sql`) for all **45 practice exercises** from [Assignment _3 _SQL_Practice_Assignment (1).docx](../Docs/Assignment%20_3%20_SQL_Practice_Assignment%20(1).docx).

- **Target Engine**: MySQL 8.0+
- **Total Exercises**: 45 Questions across 5 Progressive Parts
- **Coverage**: Data Definition (`CREATE TABLE`), Data Manipulation (`INSERT`, `UPDATE`), Data Querying (`SELECT`), Pattern Matching (`LIKE`, `IN`, `BETWEEN`), Multi-table Joins (`INNER`, `LEFT`, `RIGHT`, `FULL` emulation), and Aggregations (`GROUP BY`, `HAVING`, `SUM`, `AVG`, `COUNT`).

---

## Question Index

### Part 1 – CREATE TABLE (Q1 – Q10)

| Q | Title | Key Constraints / Datatypes | Solution |
|---|---|---|---|
| Q1 | College Course Catalog | `INT`, `VARCHAR(100)`, `DECIMAL(10,2)` | [assignment_1.sql](./assignment_1.sql) |
| Q2 | Hospital Patient Records | `INT`, `VARCHAR(100)`, `VARCHAR(20)`, `VARCHAR(50)` | [assignment_2.sql](./assignment_2.sql) |
| Q3 | Employee Management | `PRIMARY KEY` on `employee_id` | [assignment_3.sql](./assignment_3.sql) |
| Q4 | Online Product Catalog | `PRIMARY KEY`, `NOT NULL` on `product_name` | [assignment_4.sql](./assignment_4.sql) |
| Q5 | Library Member Registration | `PRIMARY KEY`, `NOT NULL`, `UNIQUE` on `email` | [assignment_5.sql](./assignment_5.sql) |
| Q6 | Bank Account Management | `PRIMARY KEY`, `UNIQUE`, `DEFAULT 'Active'` | [assignment_6.sql](./assignment_6.sql) |
| Q7 | Employee Attendance System | `PRIMARY KEY`, `CHECK (attendance_percentage BETWEEN 0 AND 100)`, `DEFAULT 'Present'` | [assignment_7.sql](./assignment_7.sql) |
| Q8 | Customer and Order Management | Relational Schema: `PRIMARY KEY`, `FOREIGN KEY`, `CHECK (order_amount >= 0)`, `DEFAULT 'Pending'` | [assignment_8.sql](./assignment_8.sql) |
| Q9 | Department and Employee Management | Relational Schema: `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE` email & dept, `CHECK (salary >= 0)`, `DEFAULT 'Active'` | [assignment_9.sql](./assignment_9.sql) |
| Q10 | Student Course Enrollment System | M:N Relationship: `PRIMARY KEY`, `FOREIGN KEY`s, `UNIQUE(student_id, course_id)`, `CHECK (age >= 17)`, `CHECK (duration_months > 0)` | [assignment_10.sql](./assignment_10.sql) |

---

### Part 2 – INSERT INTO (Q11 – Q15)

| Q | Title | Operations Covered | Solution |
|---|---|---|---|
| Q11 | College Course Registration | Multi-row batch insertion into `courses` | [assignment_11.sql](./assignment_11.sql) |
| Q12 | Hospital Patient Registration | Multi-row batch insertion into `patients` | [assignment_12.sql](./assignment_12.sql) |
| Q13 | Employee Salary Records | Multi-row batch insertion into `employees` | [assignment_13.sql](./assignment_13.sql) |
| Q14 | Bank Account Registration | Multi-row insertion testing default column value (`status = 'Active'`) | [assignment_14.sql](./assignment_14.sql) |
| Q15 | Student Course Enrollment | Multi-table relational inserts into `students`, `courses`, and `enrollments` with default status | [assignment_15.sql](./assignment_15.sql) |

---

### Part 3 – SELECT with WHERE, IN, BETWEEN and LIKE (Q16 – Q25)

| Q | Title | Level | Clauses & Operators | Solution |
|---|---|---|---|---|
| Q16 | Find Active Employees | Easy | `WHERE status = 'Active'` | [assignment_16.sql](./assignment_16.sql) |
| Q17 | Find Employees from Selected Departments | Easy | `WHERE department IN ('IT', 'Finance')` | [assignment_17.sql](./assignment_17.sql) |
| Q18 | Find Products Within a Price Range | Easy | `WHERE price BETWEEN 1000.00 AND 5000.00` | [assignment_18.sql](./assignment_18.sql) |
| Q19 | Find Customers by Name Pattern | Easy | `WHERE customer_name LIKE 'A%'` | [assignment_19.sql](./assignment_19.sql) |
| Q20 | Find Employees Within Salary Range and Department | Medium | `IN`, `BETWEEN ... AND ...`, `AND` | [assignment_20.sql](./assignment_20.sql) |
| Q21 | Find Products by Category and Name Pattern | Medium | `IN`, `LIKE '%Pro%'`, `AND` | [assignment_21.sql](./assignment_21.sql) |
| Q22 | Find Orders Within Amount Range | Medium | `order_year = 2025 AND total_amount BETWEEN ...` | [assignment_22.sql](./assignment_22.sql) |
| Q23 | Find Customers by City and Name Pattern | Hard | `city IN (...) AND customer_name LIKE '%a'` | [assignment_23.sql](./assignment_23.sql) |
| Q24 | Find Employees Using Multiple Conditions | Hard | `IN`, `BETWEEN`, `LIKE '%a%'` | [assignment_24.sql](./assignment_24.sql) |
| Q25 | Find Suitable Products for a Promotion | Hard | `IN`, `BETWEEN`, `LIKE 'Smart%' OR LIKE 'Pro%'` | [assignment_25.sql](./assignment_25.sql) |

---

### Part 4 – UPDATE (Q26 – Q35)

| Q | Title | Level | Update Operations | Solution |
|---|---|---|---|---|
| Q26 | Correct Patient Contact Number | Easy | Single-row exact key update | [assignment_26.sql](./assignment_26.sql) |
| Q27 | Update Employee Department | Easy | Category reassignment (`Support` to `Customer Success`) | [assignment_27.sql](./assignment_27.sql) |
| Q28 | Increase Product Price | Medium | Arithmetic percentage update (`price = price * 1.08`) | [assignment_28.sql](./assignment_28.sql) |
| Q29 | Update Delivery Charges | Medium | Numeric range filter (`BETWEEN 1000.00 AND 5000.00`) | [assignment_29.sql](./assignment_29.sql) |
| Q30 | Upgrade Customer Membership | Medium | Multi-column update (`membership`, `discount`) on threshold condition | [assignment_30.sql](./assignment_30.sql) |
| Q31 | Update Library Book Availability | Medium | Multi-value condition (`category IN ('Programming', 'Database')`) | [assignment_31.sql](./assignment_31.sql) |
| Q32 | Update Employee Bonus | Medium | Calculated bonus (`salary * 0.10`) on experience range | [assignment_32.sql](./assignment_32.sql) |
| Q33 | Update Flight Status | Hard | Multi-city origin match with current status filter | [assignment_33.sql](./assignment_33.sql) |
| Q34 | Update Employee Designation and Salary | Hard | Dual column update (designation + 12% salary raise) with compound condition | [assignment_34.sql](./assignment_34.sql) |
| Q35 | Update Product Stock and Status | Hard | Restock increment (`+ 20`) and status change on low inventory | [assignment_35.sql](./assignment_35.sql) |

---

### Part 5 – Joins and Aggregations (Q36 – Q45)

| Q | Title | Level | Concepts Covered | Solution |
|---|---|---|---|---|
| Q36 | INNER JOIN | Easy | `INNER JOIN` matching employees to departments | [assignment_36.sql](./assignment_36.sql) |
| Q37 | LEFT JOIN | Easy | `LEFT JOIN` including customers with `NULL` orders | [assignment_37.sql](./assignment_37.sql) |
| Q38 | GROUP BY and COUNT | Easy | Grouping by department with `COUNT(*)` | [assignment_38.sql](./assignment_38.sql) |
| Q39 | GROUP BY, COUNT and HAVING | Medium | Group filtering with `HAVING COUNT(*) > 2` | [assignment_39.sql](./assignment_39.sql) |
| Q40 | GROUP BY and SUM | Medium | Aggregate product sales with `ROUND(SUM(amount), 2)` | [assignment_40.sql](./assignment_40.sql) |
| Q41 | GROUP BY, AVG and HAVING | Medium | Average department salary with `HAVING AVG(salary) > 60000` | [assignment_41.sql](./assignment_41.sql) |
| Q42 | RIGHT JOIN | Medium | `RIGHT JOIN` showing all departments including those with `NULL` employees | [assignment_42.sql](./assignment_42.sql) |
| Q43 | LEFT JOIN, COUNT and SUM | Hard | Multi-aggregate outer join with `COALESCE(SUM(amount), 0)` | [assignment_43.sql](./assignment_43.sql) |
| Q44 | INNER JOIN, GROUP BY, SUM and HAVING | Hard | Three-table join (`departments`, `employees`, `sales`) with `HAVING SUM() > 50000` | [assignment_44.sql](./assignment_44.sql) |
| Q45 | FULL JOIN Equivalent in MySQL | Hard | Emulating `FULL OUTER JOIN` in MySQL using `LEFT JOIN ... UNION ... RIGHT JOIN` | [assignment_45.sql](./assignment_45.sql) |

---

## How to Execute

To run any script against your local MySQL instance:

```bash
# Connect and execute a specific question script
mysql -u root -p <database_name> < SQL/assignment_1.sql

# Or execute inside the MySQL interactive shell
USE <database_name>;
SOURCE SQL/assignment_1.sql;
```
