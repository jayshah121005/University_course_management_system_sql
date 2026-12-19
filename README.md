# University Course Management System – SQL Project

## Project Overview

This is my SQL Final Project based on a University Course Management System. The main purpose of this project is to practice SQL queries and understand how databases are created, managed and used to retrieve information.

In this project, I created a database using MySQL with five tables: Students, Courses, Instructors, Enrollments and Departments.

I also performed different SQL operations like CRUD, Joins, Subqueries, Aggregate Functions, Date Functions and Window Functions.

## Database Name
`University_Management`

## Tables Used

### 1. Students Table
Stores student details.

- StudentID
- FirstName
- LastName
- Email
- BirthDate
- EnrollmentDate

### 2. Courses Table
Stores course information.

- CourseID
- CourseName
- DepartmentID
- Credits

### 3. Instructors Table
Stores instructor information.

- InstructorID
- FirstName
- LastName
- Email
- DepartmentID
- Salary

### 4. Enrollments Table
Stores student enrollment details.

- EnrollmentID
- StudentID
- CourseID
- EnrollmentDate

### 5. Departments Table
Stores university department information.

- DepartmentID
- DepartmentName

## SQL Concepts Used

### 1. CRUD Operations
- INSERT
- SELECT
- UPDATE
- DELETE

### 2. Joins
- INNER JOIN
- LEFT JOIN

### 3. Aggregate Functions
- COUNT()
- AVG()
- MAX()

### 4. Subqueries
- Finding students enrolled in courses with more than 10 students.
- Retrieving data using nested queries.

### 5. Date Functions
- YEAR()
- DATE_SUB()

### 6. String Functions
- CONCAT()

### 7. Window Functions
- COUNT() OVER() for calculating running totals.

### 8. Conditional Statements
- CASE WHEN for categorizing students as Senior or Junior.

### 9. Other SQL Concepts
- GROUP BY
- HAVING
- ORDER BY
- DISTINCT
- LIMIT

## Tools Used

- MySQL
- MySQL Workbench

## Assumptions

- Salary column was added to the Instructors table because the project requires finding the maximum instructor salary.
- Senior students are those whose enrollment date is more than 4 years before the current date.
- Junior students are those whose enrollment date is within the last 4 years.
- Additional sample
