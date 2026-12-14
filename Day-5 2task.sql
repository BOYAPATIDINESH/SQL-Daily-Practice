-- CREATE NEW DATABASE --

CREATE DATABASE STUDENT_RELATION_DB;
GO

-- USING THE CREATED DATABASE --
USE STUDENT_RELATION_DB;
GO

-- CREATE DEPARTMENT TABLE --

CREATE TABLE Department
(
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL,
    Location VARCHAR(50)
);
GO

-- CREATE COURSE TABLE --

CREATE TABLE Course
(
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50) NOT NULL,
    DepartmentID INT,

    CONSTRAINT FK_Course_Department
    FOREIGN KEY (DepartmentID)
    REFERENCES Department(DepartmentID)
);
GO

-- CREATE STUDENT TABLE --

CREATE TABLE Student
(
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50) NOT NULL,
    Age INT,
    Gender VARCHAR(10),
    Email VARCHAR(100),
    City VARCHAR(50),
    CourseID INT,

    CONSTRAINT FK_Student_Course
    FOREIGN KEY (CourseID)
    REFERENCES Course(CourseID)
);
GO

-- CREATE STUDENT MARKS TABLE --

CREATE TABLE StudentMarks
(
    StudentID INT PRIMARY KEY,
    Marks INT,

    CONSTRAINT FK_StudentMarks_Student
    FOREIGN KEY (StudentID)
    REFERENCES Student(StudentID)
);
GO

-- INSERT DEPARTMENT RECORDS --

INSERT INTO Department
(DepartmentID, DepartmentName, Location)
VALUES
(1, 'Computer Science', 'Hyderabad'),
(2, 'Information Technology', 'Chennai'),
(3, 'Data Science', 'Bangalore');
GO

-- INSERT COURSE RECORDS --

INSERT INTO Course
(CourseID, CourseName, DepartmentID)
VALUES
(101, 'CSharp', 1),
(102, 'Python', 2),
(103, 'Java', 1),
(104, 'SQL', 2),
(105, 'Data Analytics', 3);
GO

-- INSERT STUDENT RECORDS --

INSERT INTO Student
(StudentID, StudentName, Age, Gender, Email, City, CourseID)
VALUES
(201, 'Dinesh', 21, 'Male', 'dinesh@gmail.com', 'Hyderabad', 101),
(202, 'Rahul', 22, 'Male', 'rahul@gmail.com', 'Chennai', 102),
(203, 'Priya', 20, 'Female', 'priya@gmail.com', 'Bangalore', 103),
(204, 'Arjun', 23, 'Male', 'arjun@gmail.com', 'Hyderabad', 104),
(205, 'Sneha', 21, 'Female', 'sneha@gmail.com', 'Mumbai', 102),
(206, 'Kiran', 24, 'Male', 'kiran@gmail.com', 'Pune', 101),
(207, 'Anjali', 22, 'Female', 'anjali@gmail.com', 'Chennai', 103),
(208, 'Vijay', 23, 'Male', 'vijay@gmail.com', 'Bangalore', 104),
(209, 'Kavya', 20, 'Female', 'kavya@gmail.com', 'Hyderabad', 102),
(210, 'Suresh', 25, 'Male', 'suresh@gmail.com', 'Mumbai', 101),
(211, 'Meena', 21, 'Female', 'meena@gmail.com', 'Pune', 103),
(212, 'Ramesh', 22, 'Male', 'ramesh@gmail.com', 'Chennai', 104),
(213, 'Divya', 23, 'Female', 'divya@gmail.com', 'Bangalore', 102),
(214, 'Naveen', 24, 'Male', 'naveen@gmail.com', 'Hyderabad', 101),
(215, 'Pooja', 20, 'Female', 'pooja@gmail.com', 'Mumbai', 103),
(216, 'Manoj', 26, 'Male', 'manoj@gmail.com', 'Pune', 104),
(217, 'Lakshmi', 22, 'Female', 'lakshmi@gmail.com', 'Chennai', 102),
(218, 'Harish', 23, 'Male', 'harish@gmail.com', 'Bangalore', 101),
(219, 'Swathi', 21, 'Female', 'swathi@gmail.com', 'Hyderabad', 103),
(220, 'Praveen', 25, 'Male', 'praveen@gmail.com', 'Mumbai', 104);
GO

--INSERT STUDENT MARKS --

INSERT INTO StudentMarks
(StudentID, Marks)
VALUES
(201, 85),
(202, 78),
(203, 92),
(204, 75),
(205, 88),
(206, 67),
(207, 95),
(208, 81),
(209, 89),
(210, 72),
(211, 91),
(212, 64),
(213, 86),
(214, 79),
(215, 93),
(216, 70),
(217, 84),
(218, 90),
(219, 76),
(220, 82);
GO

-- DISPLAY EACH TABLE --

SELECT * FROM Department;
GO

SELECT * FROM Course;
GO

SELECT * FROM Student;
GO

SELECT * FROM StudentMarks;
GO

-- DISPLAY CONNECTED TABLES --

-- INNER JOIN --

SELECT
    s.StudentID,
    s.StudentName,
    s.Age,
    s.Gender,
    s.City,
    c.CourseName,
    d.DepartmentName,
    m.Marks
FROM Student s
INNER JOIN Course c
    ON s.CourseID = c.CourseID
INNER JOIN Department d
    ON c.DepartmentID = d.DepartmentID
INNER JOIN StudentMarks m
    ON s.StudentID = m.StudentID;
GO

-- 20 FILTERING QUERIES --

-- WHERE, AND, OR, IN, BETWEEN --

-- 1. Students who scored more than 80

SELECT s.StudentName, m.Marks
FROM Student s
INNER JOIN StudentMarks m
    ON s.StudentID = m.StudentID
WHERE m.Marks > 80;
GO

-- 2. Students whose age is less than 22

SELECT * FROM Student
WHERE Age < 22;
GO

-- 3. Students who scored exactly 90

SELECT s.StudentName, m.Marks
FROM Student s
INNER JOIN StudentMarks m
    ON s.StudentID = m.StudentID
WHERE m.Marks = 90;
GO

-- 4. Students who scored 85 or more

SELECT s.StudentName, m.Marks
FROM Student s
INNER JOIN StudentMarks m
    ON s.StudentID = m.StudentID
WHERE m.Marks >= 85;
GO

-- 5. Students who are not from Hyderabad

SELECT * FROM Student
WHERE City <> 'Hyderabad';
GO

-- 6. Age greater than 21 AND marks greater than 80

SELECT s.StudentName, s.Age, m.Marks
FROM Student s
INNER JOIN StudentMarks m
    ON s.StudentID = m.StudentID
WHERE s.Age > 21 AND m.Marks > 80;
GO

-- 7. Hyderabad students studying CSharp

SELECT s.StudentName, s.City, c.CourseName
FROM Student s
INNER JOIN Course c
    ON s.CourseID = c.CourseID
WHERE s.City = 'Hyderabad'
AND c.CourseName = 'CSharp';
GO

-- 8. Marks greater than 70 AND less than 90

SELECT s.StudentName, m.Marks
FROM Student s
INNER JOIN StudentMarks m
    ON s.StudentID = m.StudentID
WHERE m.Marks > 70 AND m.Marks < 90;
GO

-- 9. Female students younger than 23

SELECT * FROM Student
WHERE Gender = 'Female' AND Age < 23;
GO

-- 10. Chennai students who scored at least 80

SELECT s.StudentName, s.City, m.Marks
FROM Student s
INNER JOIN StudentMarks m
    ON s.StudentID = m.StudentID
WHERE s.City = 'Chennai' AND m.Marks >= 80;
GO

-- 11. Students from Hyderabad OR Chennai

SELECT * FROM Student
WHERE City = 'Hyderabad' OR City = 'Chennai';
GO

-- 12. Students studying CSharp OR Java

SELECT s.StudentName, c.CourseName
FROM Student s
INNER JOIN Course c
    ON s.CourseID = c.CourseID
WHERE c.CourseName = 'CSharp'
OR c.CourseName = 'Java';
GO

-- 13. Students whose marks are below 70 OR above 90

SELECT s.StudentName, m.Marks
FROM Student s
INNER JOIN StudentMarks m
    ON s.StudentID = m.StudentID
WHERE m.Marks < 70 OR m.Marks > 90;
GO

-- 14. Students whose age is 20 OR 25

SELECT * FROM Student
WHERE Age = 20 OR Age = 25;
GO

-- 15. Male students OR students who scored at least 90

SELECT s.StudentName, s.Gender, m.Marks
FROM Student s
INNER JOIN StudentMarks m
    ON s.StudentID = m.StudentID
WHERE s.Gender = 'Male' OR m.Marks >= 90;
GO

-- 16. Students from Hyderabad, Chennai, or Mumbai

SELECT * FROM Student
WHERE City IN ('Hyderabad', 'Chennai', 'Mumbai');
GO

-- 17. Students studying Python, Java, or SQL

SELECT s.StudentName, c.CourseName
FROM Student s
INNER JOIN Course c
    ON s.CourseID = c.CourseID
WHERE c.CourseName IN ('Python', 'Java', 'SQL');
GO

-- 18. Students who scored 85, 90, or 95

SELECT s.StudentName, m.Marks
FROM Student s
INNER JOIN StudentMarks m
    ON s.StudentID = m.StudentID
WHERE m.Marks IN (85, 90, 95);
GO

-- 19. Students whose marks are between 80 and 90

SELECT s.StudentName, m.Marks
FROM Student s
INNER JOIN StudentMarks m
    ON s.StudentID = m.StudentID
WHERE m.Marks BETWEEN 80 AND 90;
GO

-- 20. Students whose age is between 21 and 23

SELECT * FROM Student
WHERE Age BETWEEN 21 AND 23;
GO

-- COMBINATION OF AND AND OR --
SELECT
    s.StudentName,
    s.City,
    c.CourseName,
    m.Marks
FROM Student s
INNER JOIN Course c
    ON s.CourseID = c.CourseID
INNER JOIN StudentMarks m
    ON s.StudentID = m.StudentID
WHERE
    (s.City = 'Hyderabad' AND m.Marks > 80)
    OR s.City = 'Chennai';
GO
