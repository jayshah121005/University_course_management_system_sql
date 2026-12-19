
-- ==========================================
-- UNIVERSITY COURSE MANAGEMENT SYSTEM
-- FINAL PROJECT
-- ==========================================

CREATE DATABASE University_Management;
USE University_Management;


-- ==========================================
-- 1. CREATE TABLES
-- ==========================================

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100)
);


CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);


CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);


CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);


CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);


-- ==========================================
-- 2. INSERT SAMPLE DATA
-- ==========================================

INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Mathematics');


INSERT INTO Students VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01');


INSERT INTO Courses VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4);


INSERT INTO Instructors VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 60000),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2, 55000);


INSERT INTO Enrollments VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01');


-- ADD MORE STUDENTS

INSERT INTO Students VALUES

(4, 'Rahul', 'Shah', 'rahul@email.com', '2000-05-15', '2023-01-10'),
(5, 'Amit', 'Mehta', 'amit@email.com', '2001-07-20', '2022-09-01'),
(6, 'Karan', 'Desai', 'karan@email.com', '2000-11-12', '2023-03-01'),
(7, 'Priya', 'Sharma', 'priya@email.com', '2001-04-18', '2023-05-01'),
(8, 'Neha', 'Joshi', 'neha@email.com', '2002-06-25', '2022-08-01'),
(9, 'Rohan', 'Verma', 'rohan@email.com', '2000-09-14', '2023-06-01'),
(10, 'Sneha', 'Patel', 'sneha@email.com', '2001-12-05', '2023-07-01'),
(11, 'Arjun', 'Singh', 'arjun@email.com', '2000-03-22', '2023-08-01'),
(12, 'Meera', 'Rao', 'meera@email.com', '2001-08-16', '2023-09-01');

SELECT * FROM Students;
-- ADD MORE ENROLLMENTS

INSERT INTO Enrollments VALUES
(3, 3, 101, '2023-08-01'),
(4, 4, 101, '2023-08-02'),
(5, 5, 101, '2023-08-03'),
(6, 6, 101, '2023-08-04'),
(7, 7, 101, '2023-08-05'),
(8, 8, 101, '2023-08-06'),
(9, 9, 101, '2023-08-07'),
(10, 10, 101, '2023-08-08'),
(11, 11, 101, '2023-08-09'),
(12, 12, 101, '2023-08-10'),

(13, 3, 102, '2023-09-01'),
(14, 4, 102, '2023-09-02'),
(15, 5, 102, '2023-09-03');



-- ==========================================
-- 3. CRUD OPERATIONS ON ALL TABLES
-- ==========================================

-- CREATE / INSERT

INSERT INTO Students VALUES
(3, 'David', 'Shah', 'david@email.com', '2001-05-10', '2023-08-01');

INSERT INTO Courses VALUES
(103, 'Python Programming', 1, 4);

INSERT INTO Instructors VALUES
(3, 'Rahul', 'Patel', 'rahul@univ.com', 1, 65000);

INSERT INTO Departments VALUES
(3, 'Physics');

INSERT INTO Enrollments VALUES
(3, 3, 103, '2023-08-01');


-- READ / SELECT

SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Instructors;
SELECT * FROM Departments;
SELECT * FROM Enrollments;


-- UPDATE

UPDATE Students
SET Email = 'johnnew@email.com'
WHERE StudentID = 1;

UPDATE Courses
SET Credits = 5
WHERE CourseID = 101;

UPDATE Instructors
SET Salary = 62000
WHERE InstructorID = 1;

UPDATE Departments
SET DepartmentName = 'Computer Science and IT'
WHERE DepartmentID = 1;

UPDATE Enrollments
SET EnrollmentDate = '2022-09-01'
WHERE EnrollmentID = 1;


-- DELETE examples
-- Run these only when you want to remove records.

   DELETE FROM Enrollments WHERE EnrollmentID = 3;

-- DELETE FROM Instructors WHERE InstructorID = 3;
-- DELETE FROM Courses WHERE CourseID = 103;
-- DELETE FROM Students WHERE StudentID = 3;
-- DELETE FROM Departments WHERE DepartmentID = 3;


-- ==========================================
-- 4. RETRIEVE STUDENTS WHO ENROLLED AFTER 2022
-- ==========================================

SELECT *
FROM Students
WHERE EnrollmentDate >= '2023-01-01';


-- ==========================================
-- 5. COURSES OFFERED BY MATHEMATICS DEPARTMENT
-- LIMIT 5 COURSES
-- ==========================================

SELECT
    Courses.CourseID,
    Courses.CourseName,
    Departments.DepartmentName
FROM Courses
INNER JOIN Departments
ON Courses.DepartmentID = Departments.DepartmentID
WHERE Departments.DepartmentName = 'Mathematics'
LIMIT 5;


-- ==========================================
-- 6. COUNT STUDENTS ENROLLED IN EACH COURSE
-- SHOW COURSES HAVING MORE THAN 5 STUDENTS
-- ==========================================

SELECT
    Courses.CourseName,
    COUNT(Enrollments.StudentID) AS TotalStudents
FROM Courses
INNER JOIN Enrollments
ON Courses.CourseID = Enrollments.CourseID
GROUP BY Courses.CourseID, Courses.CourseName
HAVING COUNT(Enrollments.StudentID) > 5;


-- ==========================================
-- 7. STUDENTS ENROLLED IN BOTH COURSES
-- INTRODUCTION TO SQL AND DATA STRUCTURES
-- ==========================================

SELECT
    Students.StudentID,
    Students.FirstName,
    Students.LastName
FROM Students
INNER JOIN Enrollments
ON Students.StudentID = Enrollments.StudentID
INNER JOIN Courses
ON Enrollments.CourseID = Courses.CourseID
WHERE Courses.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY Students.StudentID, Students.FirstName, Students.LastName
HAVING COUNT(DISTINCT Courses.CourseName) = 2;


-- ==========================================
-- 8. STUDENTS ENROLLED IN EITHER COURSE
-- ==========================================

SELECT DISTINCT
    Students.StudentID,
    Students.FirstName,
    Students.LastName
FROM Students
INNER JOIN Enrollments
ON Students.StudentID = Enrollments.StudentID
INNER JOIN Courses
ON Enrollments.CourseID = Courses.CourseID
WHERE Courses.CourseName = 'Introduction to SQL'
   OR Courses.CourseName = 'Data Structures';


-- ==========================================
-- 9. AVERAGE NUMBER OF CREDITS
-- ==========================================

SELECT AVG(Credits) AS AverageCredits
FROM Courses;


-- ==========================================
-- 10. MAXIMUM INSTRUCTOR SALARY
-- IN COMPUTER SCIENCE DEPARTMENT
-- ==========================================

SELECT MAX(Instructors.Salary) AS MaximumSalary
FROM Instructors
INNER JOIN Departments
ON Instructors.DepartmentID = Departments.DepartmentID
WHERE Departments.DepartmentName = 'Computer Science';


-- ==========================================
-- 11. COUNT STUDENTS ENROLLED IN EACH DEPARTMENT
-- ==========================================

SELECT
    Departments.DepartmentName,
    COUNT(DISTINCT Enrollments.StudentID) AS TotalStudents
FROM Departments
LEFT JOIN Courses
ON Departments.DepartmentID = Courses.DepartmentID
LEFT JOIN Enrollments
ON Courses.CourseID = Enrollments.CourseID
GROUP BY Departments.DepartmentID, Departments.DepartmentName;


-- ==========================================
-- 12. INNER JOIN
-- RETRIEVE STUDENTS AND THEIR COURSES
-- ==========================================

SELECT
    Students.StudentID,
    Students.FirstName,
    Students.LastName,
    Courses.CourseName
FROM Students
INNER JOIN Enrollments
ON Students.StudentID = Enrollments.StudentID
INNER JOIN Courses
ON Enrollments.CourseID = Courses.CourseID;


-- ==========================================
-- 13. LEFT JOIN
-- RETRIEVE ALL STUDENTS AND THEIR COURSES
-- ==========================================

SELECT
    Students.StudentID,
    Students.FirstName,
    Students.LastName,
    Courses.CourseName
FROM Students
LEFT JOIN Enrollments
ON Students.StudentID = Enrollments.StudentID
LEFT JOIN Courses
ON Enrollments.CourseID = Courses.CourseID;


-- ==========================================
-- 14. SUBQUERY
-- STUDENTS ENROLLED IN COURSES HAVING
-- MORE THAN 10 STUDENTS
-- ==========================================

SELECT *
FROM Students
WHERE StudentID IN (
    SELECT StudentID
    FROM Enrollments
    WHERE CourseID IN (
        SELECT CourseID
        FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(StudentID) > 10
    )
);


-- ==========================================
-- 15. EXTRACT YEAR FROM ENROLLMENT DATE
-- ==========================================

SELECT
    EnrollmentID,
    StudentID,
    CourseID,
    EnrollmentDate,
    YEAR(EnrollmentDate) AS EnrollmentYear
FROM Enrollments;


-- ==========================================
-- 16. CONCATENATE FIRST NAME AND LAST NAME
-- ==========================================

SELECT
    StudentID,
    CONCAT(FirstName, ' ', LastName) AS FullName
FROM Students;


-- ==========================================
-- 17. CALCULATE RUNNING TOTAL OF STUDENTS
-- ENROLLED IN COURSES
-- ==========================================

SELECT
    EnrollmentID,
    StudentID,
    CourseID,
    EnrollmentDate,
    COUNT(*) OVER (
        ORDER BY EnrollmentDate, EnrollmentID
    ) AS RunningTotal
FROM Enrollments;


-- ==========================================
-- 18. LABEL STUDENTS AS SENIOR OR JUNIOR
-- BASED ON ENROLLMENT DATE
-- ==========================================

SELECT
    StudentID,
    FirstName,
    LastName,
    EnrollmentDate,
    CASE
        WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
        THEN 'Senior'
        ELSE 'Junior'
    END AS StudentCategory
FROM Students;


