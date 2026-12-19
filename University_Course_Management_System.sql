-- =====================================================================
-- FINAL PROJECT: University Course Management System  
-- =====================================================================

DROP DATABASE IF EXISTS university_db;
CREATE DATABASE university_db;
USE university_db;

-- =====================================================================
-- PART 1: TABLE CREATION
-- =====================================================================

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY AUTO_INCREMENT,
    DepartmentName VARCHAR(100) NOT NULL
);

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50)  NOT NULL,
    LastName VARCHAR(50)  NOT NULL,
    Email VARCHAR(100) UNIQUE,
    DepartmentID INT,
    Salary DECIMAL(10,2),   -- needed for Query 8
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY AUTO_INCREMENT,
    CourseName VARCHAR(100) NOT NULL,
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Students (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50)  NOT NULL,
    LastName VARCHAR(50)  NOT NULL,
    Email VARCHAR(100) UNIQUE,
    BirthDate DATE,
    EnrollmentDate DATE
);


CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID)  REFERENCES Courses(CourseID)
);


-- =====================================================================
-- PART 2: SAMPLE DATA  (CREATE operations)
-- =====================================================================

INSERT INTO Departments (DepartmentID, DepartmentName) VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Statistics'),
(4, 'Business');

INSERT INTO Instructors (InstructorID, FirstName, LastName, Email, DepartmentID, Salary) VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 85000.00),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2, 78000.00),
(3, 'Carol', 'White', 'carol.white@univ.com',  1, 92000.00),
(4, 'David', 'Brown', 'david.brown@univ.com', 3, 70000.00),
(5, 'Emma',  'Davis', 'emma.davis@univ.com', 2, 81000.00);

INSERT INTO Courses (CourseID, CourseName, DepartmentID, Credits) VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 1, 4),
(103, 'Calculus I', 2, 4),
(104, 'Linear Algebra', 2, 3),
(105, 'Probability Theory', 3, 3),
(106, 'Discrete Mathematics',2, 3),
(107, 'Number Theory', 2, 2),
(108, 'Differential Equations', 2, 4),
(109, 'Real Analysis', 2, 4),
(110, 'Marketing Basics', 4, 2);


INSERT INTO Students (StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate) VALUES
(1,  'John',   'Doe',     'john.doe@email.com',     '2000-01-15', '2022-08-01'),
(2,  'Jane',   'Smith',   'jane.smith@email.com',   '1999-05-25', '2021-08-01'),
(3,  'Rahul',  'Sharma',  'rahul.sharma@email.com', '2001-03-10', '2023-08-01'),
(4,  'Priya',  'Patel',   'priya.patel@email.com',  '2002-07-19', '2024-08-01'),
(5,  'Amit',   'Verma',   'amit.verma@email.com',   '2000-11-02', '2020-08-01'),
(6,  'Sneha',  'Mehta',   'sneha.mehta@email.com',  '2001-09-14', '2022-08-01'),
(7,  'Karan',  'Singh',   'karan.singh@email.com',  '2003-02-28', '2024-08-01'),
(8,  'Neha',   'Gupta',   'neha.gupta@email.com',   '2000-12-05', '2021-08-01'),
(9,  'Vikas',  'Joshi',   'vikas.joshi@email.com',  '2002-04-17', '2023-08-01'),
(10, 'Anjali', 'Nair',    'anjali.nair@email.com',  '2001-06-30', '2025-08-01'),
(11, 'Rohan',  'Desai',   'rohan.desai@email.com',  '1999-10-21', '2020-08-01'),
(12, 'Pooja',  'Shah',    'pooja.shah@email.com',   '2002-01-08', '2025-08-01');  -- no enrollments (for LEFT JOIN)

-- Course 101: 11 students (>10)  | Course 102: 6 students (>5)
INSERT INTO Enrollments (StudentID, CourseID, EnrollmentDate) VALUES
(1, 101, '2022-08-01'), (2, 101, '2021-08-01'), (3, 101, '2023-08-01'),
(4, 101, '2024-08-01'), (5, 101, '2020-08-01'), (6, 101, '2022-08-01'),
(7, 101, '2024-08-01'), (8, 101, '2021-08-01'), (9, 101, '2023-08-01'),
(10,101, '2025-08-01'), (11,101, '2020-08-01'),
(1, 102, '2022-08-01'), (2, 102, '2021-08-01'), (3, 102, '2023-08-01'),
(5, 102, '2020-08-01'), (6, 102, '2022-08-01'), (11,102, '2020-08-01'),
(7, 103, '2024-08-01'), (8, 103, '2021-08-01'), (9, 103, '2023-08-01'),
(4, 104, '2024-08-01'), (10,104, '2025-08-01'),
(2, 105, '2021-08-01'), (3, 105, '2023-08-01'),
(9, 110, '2023-08-01');


-- =====================================================================
-- QUERY 1: CRUD OPERATIONS ON ALL TABLES
-- =====================================================================

-- ---------- DEPARTMENTS ----------
INSERT INTO Departments (DepartmentID, DepartmentName) VALUES (5, 'Physics');   -- Create
SELECT * FROM Departments;                                                      -- Read
UPDATE Departments SET DepartmentName = 'Applied Physics' WHERE DepartmentID = 5; -- Update
-- (Delete is done at the end, after child rows are removed)

-- ---------- INSTRUCTORS ----------
INSERT INTO Instructors (InstructorID, FirstName, LastName, Email, DepartmentID, Salary)
VALUES (6, 'Frank', 'Miller', 'frank.miller@univ.com', 5, 75000.00);            -- Create
SELECT * FROM Instructors WHERE InstructorID = 6;                               -- Read
UPDATE Instructors SET Salary = 80000.00 WHERE InstructorID = 6;                -- Update

-- ---------- COURSES ----------
INSERT INTO Courses (CourseID, CourseName, DepartmentID, Credits)
VALUES (111, 'Quantum Mechanics', 5, 4);                                        -- Create
SELECT * FROM Courses WHERE CourseID = 111;                                     -- Read
UPDATE Courses SET Credits = 5 WHERE CourseID = 111;                            -- Update


-- ---------- STUDENTS ----------
INSERT INTO Students (StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES (13, 'Test', 'Student', 'test.student@email.com', '2001-01-01', '2024-08-01'); -- Create
SELECT * FROM Students WHERE StudentID = 13;                                    -- Read
UPDATE Students SET Email = 'test.updated@email.com' WHERE StudentID = 13;      -- Update

-- ---------- ENROLLMENTS ----------
INSERT INTO Enrollments (StudentID, CourseID, EnrollmentDate)
VALUES (13, 111, '2024-08-01');                                                 -- Create
SELECT * FROM Enrollments WHERE StudentID = 13;                                 -- Read
UPDATE Enrollments SET EnrollmentDate = '2024-09-01' WHERE StudentID = 13 AND CourseID = 111; -- Update

-- ---------- DELETE (child tables first to respect foreign keys) ----------
DELETE FROM Enrollments WHERE StudentID = 13 AND CourseID = 111;
DELETE FROM Students    WHERE StudentID = 13;
DELETE FROM Courses     WHERE CourseID = 111;
DELETE FROM Instructors WHERE InstructorID = 6;
DELETE FROM Departments WHERE DepartmentID = 5;

-- =====================================================================
-- QUERY 2: Students who enrolled after 2022
-- =====================================================================
SELECT StudentID, FirstName, LastName, EnrollmentDate FROM Students
WHERE YEAR(EnrollmentDate) > 2022;

-- =====================================================================
-- QUERY 3: Courses offered by Mathematics department (limit 5)
-- =====================================================================
SELECT c.CourseID, c.CourseName, c.Credits FROM Courses c
JOIN Departments d ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;


-- =====================================================================
-- QUERY 4: Number of students per course, only courses with > 5 students
-- =====================================================================
SELECT c.CourseID, c.CourseName, COUNT(e.StudentID) AS StudentCount FROM Courses c
JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(e.StudentID) > 5;

-- =====================================================================
-- QUERY 5: Students enrolled in BOTH Introduction to SQL AND Data Structures
-- =====================================================================
SELECT s.StudentID, s.FirstName, s.LastName FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c     ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2;


-- =====================================================================
-- QUERY 6: Students enrolled in EITHER Introduction to SQL OR Data Structures
-- =====================================================================
SELECT DISTINCT s.StudentID, s.FirstName, s.LastName FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName = 'Introduction to SQL' OR c.CourseName = 'Data Structures';

-- =====================================================================
-- QUERY 7: Average number of credits for all courses
-- =====================================================================
SELECT AVG(Credits) AS AvgCredits FROM Courses;

-- =====================================================================
-- QUERY 8: Maximum salary of instructors in Computer Science
-- =====================================================================
SELECT MAX(i.Salary) AS MaxSalary_CS FROM Instructors i
JOIN Departments d ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';

-- =====================================================================
-- QUERY 9: Number of students enrolled in each department
-- (via Enrollments -> Courses -> Departments; DISTINCT so a student
--  taking 2 courses of the same dept is counted once)
-- =====================================================================
SELECT d.DepartmentName, COUNT(DISTINCT e.StudentID) AS StudentCount FROM Departments d
LEFT JOIN Courses c ON d.DepartmentID = c.DepartmentID
LEFT JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;

-- =====================================================================
-- QUERY 10: INNER JOIN - students and their courses
-- =====================================================================
SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
INNER JOIN Courses c ON e.CourseID = c.CourseID
ORDER BY s.StudentID;


-- =====================================================================
-- QUERY 11: LEFT JOIN - all students and their courses, if any
-- =====================================================================
SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
LEFT JOIN Courses c ON e.CourseID = c.CourseID
ORDER BY s.StudentID;


-- =====================================================================
-- QUERY 12: Subquery - students enrolled in courses with > 10 students
-- =====================================================================
SELECT DISTINCT s.StudentID, s.FirstName, s.LastName FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
WHERE e.CourseID IN ( SELECT CourseID FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(StudentID) > 10
);


-- =====================================================================
-- QUERY 13: Extract the year from EnrollmentDate of students
-- =====================================================================
SELECT StudentID, FirstName, LastName, EnrollmentDate, 
YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

-- =====================================================================
-- QUERY 14: Concatenate instructor's first and last name
-- =====================================================================
SELECT InstructorID, CONCAT(FirstName, ' ', LastName) AS InstructorFullName FROM Instructors;


-- =====================================================================
-- QUERY 15: Running total of students enrolled in courses (window fn)
-- =====================================================================
SELECT c.CourseID, c.CourseName,
    COUNT(e.StudentID) AS StudentCount,
    SUM(COUNT(e.StudentID)) OVER (ORDER BY c.CourseID) AS RunningTotal FROM Courses c
LEFT JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName;


-- =====================================================================
-- QUERY 16: Label students 'Senior' / 'Junior' using CASE
-- (EnrollmentDate more than 4 years before current date => Senior)
-- =====================================================================
SELECT StudentID, FirstName, LastName, EnrollmentDate,
    CASE
        WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR) THEN 'Senior'
        ELSE 'Junior'
    END AS StudentLevel
FROM Students;



-- ============================ END OF PROJECT =========================

