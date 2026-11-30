<<<<<<< HEAD
# HCL Practice Assignments

A repository for tracking and storing solutions to HCL training practice assignments and checkpoint assessments across **Core Java (OOPS)**, **Git**, and **SQL (MySQL 8.0+)**.

---

## Assessments Overview

| # | Assessment / Assignment | Topics Covered | Questions | Tech / Environment | Directory / Reference |
|---|---|---|---|---|---|
| 1 | **Core Java Checkpoint – OOPS Design** | Classes, Objects, Encapsulation, Inheritance, Abstraction, Interfaces, Overriding, Overloading, Runtime Polymorphism | 10 | Java (`javac` / `java`) | [`CORE JAVA OOPS/`](./CORE%20JAVA%20OOPS) · [Detailed Guide](./Docs/README.md) |
| 2 | **Git Scenario-Based Assessment** | Git Fundamentals, Branching, Merging, Rebasing, Conflict Resolution | 20 | Git 2.28+ (Bash CLI) | [`GIT/`](./GIT) · [Assignment 2 Doc](./Docs/Assignment_2_%20Git_Scenario_Based_Assessment.docx) |
| 3 | **SQL Practice Assignment** | `CREATE TABLE`, `INSERT INTO`, `SELECT`, `UPDATE`, Joins & Aggregations | 45 | MySQL 8.0+ | [`SQL/`](./SQL) · [Assignment 3 Doc](./Docs/Assignment%20_3%20_SQL_Practice_Assignment%20(1).docx) |

---

## Repository Structure

```text
HCL-Assignments/
├── CORE JAVA OOPS/          # Assessment 1 solutions (assignment_1 through assignment_10)
│   ├── assignment_1/        # Employee Salary Processing
│   ├── assignment_2/        # Banking Account Management
│   ├── assignment_3/        # Online Payment Processing
│   ├── assignment_4/        # Vehicle Rental System
│   ├── assignment_5/        # Employee Performance Bonus
│   ├── assignment_6/        # Food Delivery Order
│   ├── assignment_7/        # Employee Access and Permission System
│   ├── assignment_8/        # Online Course Fee Calculation
│   ├── assignment_9/        # Hospital Billing System
│   └── assignment_10/       # E-Commerce Product Pricing
├── GIT/                     # Assignment 2 command-only solutions (assignment_1.txt – assignment_20.txt)
│   ├── README.md            # Index for Git Scenario-Based Assessment
│   └── assignment_1.txt .. assignment_20.txt
├── SQL/                     # Assignment 3 MySQL solutions (assignment_1.sql – assignment_45.sql)
│   ├── README.md            # Comprehensive index for SQL Practice Assignment
│   └── assignment_1.sql .. assignment_45.sql
├── Docs/                    # Official assignment specifications & notes
│   ├── Assessment 1 – Core Java Checkpoint – OOPS Design.docx
│   ├── Assignment_2_ Git_Scenario_Based_Assessment.docx
│   ├── Assignment _3 _SQL_Practice_Assignment (1).docx
│   └── README.md            # Detailed Core Java OOPS breakdown & working guide
├── .github/issues/          # Issue templates/specs for Core Java Q1–Q10
└── .gitignore               # Ignores compiled *.class files
```

---

## 1. Assessment 1 – Core Java Checkpoint (OOPS Design)

10 object-oriented programming problems demonstrating inheritance hierarchies, abstract classes, interfaces, method overriding/overloading, and runtime polymorphism using base-type references.

| Q | Title | Core OOPS Concepts | Solution |
|---|---|---|---|
| 1 | Employee Salary Processing | Abstract Class, Encapsulation, Inheritance, Method Overriding, Runtime Polymorphism | [`assignment_1`](./CORE%20JAVA%20OOPS/assignment_1) |
| 2 | Banking Account Management | Class, Constructor, Inheritance, Method Overriding, Runtime Polymorphism | [`assignment_2`](./CORE%20JAVA%20OOPS/assignment_2) |
| 3 | Online Payment Processing | Interface, Multiple Implementations, Method Overriding, Runtime Polymorphism | [`assignment_3`](./CORE%20JAVA%20OOPS/assignment_3) |
| 4 | Vehicle Rental System | Class, Constructor, Inheritance, `super()`, Method Overriding, Runtime Polymorphism | [`assignment_4`](./CORE%20JAVA%20OOPS/assignment_4) |
| 5 | Employee Performance Bonus | Inheritance, Method Overriding, Method Overloading, Runtime Polymorphism | [`assignment_5`](./CORE%20JAVA%20OOPS/assignment_5) |
| 6 | Food Delivery Order | Class, Constructor, Inheritance, Method Overriding, Runtime Polymorphism | [`assignment_6`](./CORE%20JAVA%20OOPS/assignment_6) |
| 7 | Employee Access and Permission System | Interface, Multiple Implementations, Method Overriding, Runtime Polymorphism | [`assignment_7`](./CORE%20JAVA%20OOPS/assignment_7) |
| 8 | Online Course Fee Calculation | Abstract Class, Abstraction, Constructor, Inheritance, Method Overriding, Runtime Polymorphism | [`assignment_8`](./CORE%20JAVA%20OOPS/assignment_8) |
| 9 | Hospital Billing System | Abstract Class, Abstraction, Constructor, Inheritance, Method Overriding, Runtime Polymorphism | [`assignment_9`](./CORE%20JAVA%20OOPS/assignment_9) |
| 10 | E-Commerce Product Pricing | Class, Constructor, Inheritance, Method Overriding, Runtime Polymorphism | [`assignment_10`](./CORE%20JAVA%20OOPS/assignment_10) |

> See [Docs/README.md](./Docs/README.md) for difficulty ratings, recommended phases, and formatting guidelines (`String.format("%.2f", value)`).

### Running a Java Assignment

```bash
cd "CORE JAVA OOPS/assignment_1"
javac *.java
java Main
```

---

## 2. Assignment 2 – Git Scenario-Based Assessment

20 scenario-based Git command-line exercises assuming **Git 2.28+**, a bash-style terminal, `main` as the default branch, and `origin` as the remote. See [`GIT/README.md`](./GIT/README.md) for the full question index.

| Part | Topics Covered | Questions | Count | Solutions |
|---|---|---|---|---|
| **Part 1** | **Git Fundamentals**: `init`, `clone`, `add`, `commit`, `push`, `pull`, `.gitignore`, removing tracked secrets, SSH setup, amending commits | Q1 – Q10 | 10 | [`assignment_1.txt`](./GIT/assignment_1.txt) – [`assignment_10.txt`](./GIT/assignment_10.txt) |
| **Part 2** | **Branching and Merging**: Creating/renaming/deleting branches, fast-forward & no-fast-forward merges, conflict resolution, `merge --abort`, `rebase`, shared-branch workflows | Q11 – Q20 | 10 | [`assignment_11.txt`](./GIT/assignment_11.txt) – [`assignment_20.txt`](./GIT/assignment_20.txt) |

---

## 3. Assignment 3 – SQL Practice Assignment

45 SQL exercises using **MySQL 8.0+** syntax across five progressive parts. See [`SQL/README.md`](./SQL/README.md) for the complete question index, schemas, and details.

| Part | Topic | Questions | Count | Solutions |
|---|---|---|---|---|
| **Part 1** | `CREATE TABLE` (constraints, primary/foreign keys, defaults, checks) | Q1 – Q10 | 10 | [`assignment_1.sql`](./SQL/assignment_1.sql) – [`assignment_10.sql`](./SQL/assignment_10.sql) |
| **Part 2** | `INSERT INTO` (single & multi-row inserts, relational data) | Q11 – Q15 | 5 | [`assignment_11.sql`](./SQL/assignment_11.sql) – [`assignment_15.sql`](./SQL/assignment_15.sql) |
| **Part 3** | `SELECT` with `WHERE`, `IN`, `BETWEEN`, and `LIKE` | Q16 – Q25 | 10 | [`assignment_16.sql`](./SQL/assignment_16.sql) – [`assignment_25.sql`](./SQL/assignment_25.sql) |
| **Part 4** | `UPDATE` (conditional updates, arithmetic updates, multi-condition updates) | Q26 – Q35 | 10 | [`assignment_26.sql`](./SQL/assignment_26.sql) – [`assignment_35.sql`](./SQL/assignment_35.sql) |
| **Part 5** | Joins and Aggregations (`INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, `FULL JOIN` equivalent via `UNION`, `GROUP BY`, `COUNT`, `SUM`, `AVG`, `HAVING`) | Q36 – Q45 | 10 | [`assignment_36.sql`](./SQL/assignment_36.sql) – [`assignment_45.sql`](./SQL/assignment_45.sql) |

---

## Reference Documents

- [Assessment 1 – Core Java Checkpoint – OOPS Design](./Docs/Assessment%201%20–%20Core%20Java%20Checkpoint%20–%20OOPS%20Design.docx)
- [Assignment 2 – Git Scenario-Based Assessment](./Docs/Assignment_2_%20Git_Scenario_Based_Assessment.docx)
- [Assignment 3 – SQL Practice Assignment](./Docs/Assignment%20_3%20_SQL_Practice_Assignment%20(1).docx)
- [Core Java OOPS Study Guide](./Docs/README.md)
=======
# HCL_Assessment
>>>>>>> origin/main
