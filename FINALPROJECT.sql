CREATE DATABASE finalproject;
SHOW DATABASE;
USE DATABASE finalproject;
CREATE TABLE IF NOT EXISTS Students(
  StudentID INT PRIMARY KEY,
  FirstName VARCHAR(50),
  LastName VARCHAR(50),
  EnrollmentDate DATE,
  DepartmentID INT);
INSERT INTO Students (StudentID, FirstName, LastName, EnrollmentDate, DepartmentID) VALUES
(101, 'Ali', 'Khan', '2023-01-10', 1),
(102, 'Sara', 'Ahmed', '2022-08-15', 2),
(103, 'Rahul', 'Sharma', '2024-02-20', 1),
(104, 'Ayesha', 'Malik', '2021-07-05', 3),
(105, 'John', 'Doe', '2023-09-12', 4),
(106, 'Neha', 'Patel', '2022-11-30', 2);


CREATE TABLE IF NOT EXISTS Courses(
  CourseID INT PRIMARY KEY,
  CourseName VARCHAR(100),
  Credits INT,
  DepartmentID INT);
INSERT INTO Courses (CourseID, CourseName, Credits, DepartmentID) VALUES
(201, 'Introduction to SQL', 4, 1),
(202, 'Data Structures', 5, 1),
(203, 'Calculus', 4, 2),
(204, 'Linear Algebra', 3, 2),
(205, 'Physics I', 4, 3),
(206, 'Digital Electronics', 3, 4);

CREATE TABLE IF NOT EXISTS Enrollments(
  EnrollmentID INT PRIMARY KEY,
  StudentID INT,
  CourseID INT);
INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID) VALUES
(301, 101, 201),
(302, 101, 202),
(303, 102, 203),
(304, 103, 201),
(305, 105, 206),
(306, 106, 204);

CREATE TABLE IF NOT EXISTS Departments(
  DepartmentID INT PRIMARY KEY,
  DepartmentName VARCHAR(100));
INSERT INTO Departments (DepartmentID, DepartmentName) VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Physics'),
(4, 'Electronics'),
(5, 'Mechanical'),
(6, 'Civil');


CREATE TABLE IF NOT EXISTS Instructors(
  InstructorID INT PRIMARY KEY,
  FirstName VARCHAR(50),
  LastName VARCHAR(50),
  Salary DECIMAL(10,2),
  DepartmentID INT);
INSERT INTO Instructors (InstructorID, FirstName, LastName, Salary, DepartmentID) VALUES
(401, 'Ramesh', 'Iyer', 85000, 1),
(402, 'Anita', 'Verma', 78000, 2),
(403, 'Suresh', 'Patel', 92000, 1),
(404, 'Meena', 'Joshi', 70000, 3),
(405, 'David', 'Smith', 88000, 4),
(406, 'Kavita', 'Rao', 75000, 2);

SELECT * FROM Students;

UPDATE Students
SET LastName = 'Ahmed'
WHERE StudentID = 1;

DELETE FROM Students
WHERE StudentID = 1;

SELECT * FROM Students
WHERE EnrollmentDate > '2022-12-31';

SELECT c.* FROM Courses c
JOIN Departments d ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;

SELECT CourseID, COUNT(StudentID) AS TotalStudents
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(StudentID) > 5;

SELECT s.StudentID, s.FirstName FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName
HAVING COUNT(DISTINCT c.CourseName) = 2;

SELECT DISTINCT s.StudentID, s.FirstName FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures');

SELECT AVG(Credits) AS AverageCredits
FROM Courses;

SELECT MAX(i.Salary) AS MaxSalary FROM Instructors i
JOIN Departments d ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';

SELECT d.DepartmentName, COUNT(s.StudentID) AS TotalStudents FROM Students s
JOIN Departments d ON s.DepartmentID = d.DepartmentID
GROUP BY d.DepartmentName;

SELECT s.FirstName, c.CourseName FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
INNER JOIN Courses c ON e.CourseID = c.CourseID;

SELECT s.FirstName, c.CourseName FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
LEFT JOIN Courses c ON e.CourseID = c.CourseID;

SELECT DISTINCT s.StudentID, s.FirstName FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
WHERE e.CourseID IN (
SELECT CourseID
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(StudentID) > 10);

SELECT StudentID,irstName,
YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

SELECT InstructorID,
CONCAT(FirstName, ' ', LastName) AS InstructorName
FROM Instructors;

SELECT CourseID,
COUNT(StudentID) AS StudentsInCourse,
SUM(COUNT(StudentID)) OVER (ORDER BY CourseID) AS RunningTotal
FROM Enrollments
GROUP BY CourseID;
