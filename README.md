<div align="center">

# 🎓 University Course Management System

### A complete SQL project: database design, CRUD, joins, subqueries & window functions

![SQL](https://img.shields.io/badge/SQL-MySQL%208%2B-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Tables](https://img.shields.io/badge/Tables-5-success?style=for-the-badge)
![Queries](https://img.shields.io/badge/Queries-16-orange?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Complete-brightgreen?style=for-the-badge)

</div>

---

## 📖 About the Project

This is the **Final Project** for my SQL course. It builds a working database for a **University Course Management System** and then answers 16 real-world questions on top of it, covering everything from basic CRUD to window functions and `CASE` expressions.

The database tracks **students, courses, instructors, enrollments and departments**, and shows how they connect to each other.

---

## 📑 Table of Contents

- [Database Design](#-database-design)
- [Table Structure](#-table-structure)
- [SQL Concepts Covered](#-sql-concepts-covered)
- [Queries Included](#-queries-included)
- [Sample Output](#-sample-output)
- [How to Run](#-how-to-run)
- [Project Structure](#-project-structure)
- [Notes](#-notes)

---

## 🗺️ Database Design

```mermaid
erDiagram
    DEPARTMENTS ||--o{ COURSES : offers
    DEPARTMENTS ||--o{ INSTRUCTORS : employs
    STUDENTS ||--o{ ENROLLMENTS : makes
    COURSES ||--o{ ENROLLMENTS : has

    DEPARTMENTS {
        int DepartmentID PK
        varchar DepartmentName
    }
    INSTRUCTORS {
        int InstructorID PK
        varchar FirstName
        varchar LastName
        varchar Email
        int DepartmentID FK
        decimal Salary
    }
    COURSES {
        int CourseID PK
        varchar CourseName
        int DepartmentID FK
        int Credits
    }
    STUDENTS {
        int StudentID PK
        varchar FirstName
        varchar LastName
        varchar Email
        date BirthDate
        date EnrollmentDate
    }
    ENROLLMENTS {
        int EnrollmentID PK
        int StudentID FK
        int CourseID FK
        date EnrollmentDate
    }
```

---

## 🧱 Table Structure

| Table | Purpose | Key Columns |
|---|---|---|
| 🏛️ **Departments** | Academic departments | `DepartmentID` (PK), `DepartmentName` |
| 👨‍🏫 **Instructors** | Teaching staff | `InstructorID` (PK), `DepartmentID` (FK), `Salary` |
| 📚 **Courses** | Courses offered | `CourseID` (PK), `DepartmentID` (FK), `Credits` |
| 🧑‍🎓 **Students** | Student records | `StudentID` (PK), `Email` (unique), `EnrollmentDate` |
| 📝 **Enrollments** | Which student takes which course | `EnrollmentID` (PK), `StudentID` (FK), `CourseID` (FK) |

---

## 💡 SQL Concepts Covered

| Category | Concepts |
|---|---|
| **DDL** | `CREATE TABLE`, primary keys, foreign keys, `UNIQUE`, `AUTO_INCREMENT` |
| **CRUD (DML)** | `INSERT`, `SELECT`, `UPDATE`, `DELETE` on all 5 tables |
| **Filtering & Sorting** | `WHERE`, `IN`, `OR`, `ORDER BY`, `LIMIT` |
| **Aggregation** | `COUNT`, `AVG`, `MAX`, `GROUP BY`, `HAVING` |
| **Joins** | `INNER JOIN`, `LEFT JOIN`, multi-table joins |
| **Subqueries** | Nested `IN (SELECT ...)` |
| **String Functions** | `CONCAT` |
| **Date Functions** | `YEAR`, `CURDATE`, `DATE_SUB` |
| **Window Functions** | `SUM() OVER (ORDER BY ...)` for running totals |
| **Conditional Logic** | `CASE WHEN ... THEN ... ELSE ... END` |

---

## 🔍 Queries Included

| # | Task | Technique |
|:-:|---|---|
| 1 | CRUD operations on all tables | `INSERT` `SELECT` `UPDATE` `DELETE` |
| 2 | Students enrolled after 2022 | `YEAR()` filter |
| 3 | Mathematics courses (max 5) | `JOIN` + `LIMIT` |
| 4 | Courses with more than 5 students | `GROUP BY` + `HAVING` |
| 5 | Students in **both** Intro to SQL and Data Structures | `HAVING COUNT(DISTINCT ...)` |
| 6 | Students in **either** course | `OR` + `DISTINCT` |
| 7 | Average credits of all courses | `AVG()` |
| 8 | Max salary in Computer Science | `MAX()` + `JOIN` |
| 9 | Students per department | `COUNT(DISTINCT ...)` |
| 10 | Students and their courses | `INNER JOIN` |
| 11 | All students, even without courses | `LEFT JOIN` |
| 12 | Students in courses with more than 10 students | Subquery |
| 13 | Extract year from enrollment date | `YEAR()` |
| 14 | Instructor full name | `CONCAT()` |
| 15 | Running total of enrollments | Window function |
| 16 | Label students Senior / Junior | `CASE` + `DATE_SUB` |

---

## 📊 Sample Output

**Query 4: Courses with more than 5 students**

| CourseID | CourseName | StudentCount |
|:-:|---|:-:|
| 101 | Introduction to SQL | 11 |
| 102 | Data Structures | 6 |

**Query 9: Students per department**

| DepartmentName | StudentCount |
|---|:-:|
| Computer Science | 11 |
| Mathematics | 5 |
| Statistics | 2 |
| Business | 1 |

**Query 15: Running total of enrollments**

| CourseID | CourseName | StudentCount | RunningTotal |
|:-:|---|:-:|:-:|
| 101 | Introduction to SQL | 11 | 11 |
| 102 | Data Structures | 6 | 17 |
| 103 | Calculus I | 3 | 20 |
| 104 | Linear Algebra | 2 | 22 |
| 105 | Probability Theory | 2 | 24 |
| 110 | Marketing Basics | 1 | 25 |

**Query 16: Senior / Junior label** *(Senior = enrolled more than 4 years ago)*

| Student | EnrollmentDate | Level |
|---|---|:-:|
| John Doe | 2022-08-01 | 🟣 Senior |
| Amit Verma | 2020-08-01 | 🟣 Senior |
| Rahul Sharma | 2023-08-01 | 🟢 Junior |
| Anjali Nair | 2025-08-01 | 🟢 Junior |

> The label depends on today's date (`CURDATE()`), so results change over time.

---

## 🚀 How to Run

**Requirements:** MySQL 8.0 or higher (window functions are not available in MySQL 5.7).

**Option 1: MySQL Workbench**

1. Open MySQL Workbench and connect to your server.
2. Go to **File → Open SQL Script** and select `University_Course_Management_System.sql`.
3. Click the ⚡ **Execute** button.

**Option 2: Command line**

```bash
mysql -u root -p < University_Course_Management_System.sql
```

The script creates the `university_db` database, builds all tables, inserts the sample data and runs every query.

---

## 📁 Project Structure

```
📦 university-course-management-system
 ┣ 📜 University_Course_Management_System.sql   # Tables + data + all 16 queries
 ┗ 📜 README.md                                 # Project documentation
```

---

## 📝 Notes

- An extra `Salary` column was added to the **Instructors** table, since Query 8 needs it.
- Sample data was extended (12 students, 10 courses, 25 enrollments) so queries with conditions like "more than 5" and "more than 10" return meaningful results.
- Student `Pooja Shah` has no enrollments on purpose, to demonstrate the `LEFT JOIN`.
- The CRUD section deletes child rows first (Enrollments → Students → Courses → Instructors → Departments) to respect foreign key constraints.

---

<div align="center">

### 👨‍💻 Author

**Laksh**

⭐ If you found this project helpful, give it a star!

</div>
