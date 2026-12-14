--  CREATE A NEW DATABASE -- 

CREATE DATABASE STUDENT_PRACTICE_DB;
GO

-- USE THE CREATED DATABASE --

USE STUDENT_PRACTICE_DB;
GO

-- CREATE STUDENT TABLE --

CREATE TABLE Student
(
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50) NOT NULL,
    Age INT,
    Gender VARCHAR(10),
    Email VARCHAR(100),
    Course VARCHAR(50),
    Marks INT,
    City VARCHAR(50)
);
GO

-- INSERT 20 STUDENT RECORDS --

INSERT INTO Student
(StudentID, StudentName, Age, Gender, Email, Course, Marks, City)
VALUES
(101, 'Dinesh', 21, 'Male', 'dinesh@gmail.com', 'CSharp', 85, 'Hyderabad'),
(102, 'Rahul', 22, 'Male', 'rahul@gmail.com', 'Python', 78, 'Chennai'),
(103, 'Priya', 20, 'Female', 'priya@gmail.com', 'Java', 92, 'Bangalore'),
(104, 'Arjun', 23, 'Male', 'arjun@gmail.com', 'SQL', 75, 'Hyderabad'),
(105, 'Sneha', 21, 'Female', 'sneha@gmail.com', 'Python', 88, 'Mumbai'),
(106, 'Kiran', 24, 'Male', 'kiran@gmail.com', 'CSharp', 67, 'Pune'),
(107, 'Anjali', 22, 'Female', 'anjali@gmail.com', 'Java', 95, 'Chennai'),
(108, 'Vijay', 23, 'Male', 'vijay@gmail.com', 'SQL', 81, 'Bangalore'),
(109, 'Kavya', 20, 'Female', 'kavya@gmail.com', 'Python', 89, 'Hyderabad'),
(110, 'Suresh', 25, 'Male', 'suresh@gmail.com', 'CSharp', 72, 'Mumbai'),
(111, 'Meena', 21, 'Female', 'meena@gmail.com', 'Java', 91, 'Pune'),
(112, 'Ramesh', 22, 'Male', 'ramesh@gmail.com', 'SQL', 64, 'Chennai'),
(113, 'Divya', 23, 'Female', 'divya@gmail.com', 'Python', 86, 'Bangalore'),
(114, 'Naveen', 24, 'Male', 'naveen@gmail.com', 'CSharp', 79, 'Hyderabad'),
(115, 'Pooja', 20, 'Female', 'pooja@gmail.com', 'Java', 93, 'Mumbai'),
(116, 'Manoj', 26, 'Male', 'manoj@gmail.com', 'SQL', 70, 'Pune'),
(117, 'Lakshmi', 22, 'Female', 'lakshmi@gmail.com', 'Python', 84, 'Chennai'),
(118, 'Harish', 23, 'Male', 'harish@gmail.com', 'CSharp', 90, 'Bangalore'),
(119, 'Swathi', 21, 'Female', 'swathi@gmail.com', 'Java', 76, 'Hyderabad'),
(120, 'Praveen', 25, 'Male', 'praveen@gmail.com', 'SQL', 82, 'Mumbai');
GO

-- DISPLAY ALL STUDENT RECORDS --
SELECT * FROM Student;
GO

-- WHERE CLAUSE - BASIC FILTERING --

-- 1. Students whose marks are greater than 80
SELECT * FROM Student
WHERE Marks > 80;
GO

-- 2. Students whose age is less than 22
SELECT * FROM Student
WHERE Age < 22;
GO

-- 3. Students who scored exactly 90 marks
SELECT * FROM Student
WHERE Marks = 90;
GO

-- 4. Students whose marks are greater than or equal to 85
SELECT * FROM Student
WHERE Marks >= 85;
GO

-- 5. Students who are not from Hyderabad
SELECT * FROM Student
WHERE City <> 'Hyderabad';
GO

-- AND OPERATOR --

-- 6. Age greater than 21 AND marks greater than 80
SELECT * FROM Student
WHERE Age > 21 AND Marks > 80;
GO

-- 7. Students from Hyderabad AND studying CSharp
SELECT * FROM Student
WHERE City = 'Hyderabad' AND Course = 'CSharp';
GO

-- 8. Students whose marks are between 70 and 90,
-- excluding 70 and 90
SELECT * FROM Student
WHERE Marks > 70 AND Marks < 90;
GO

-- 9. Female students whose age is less than 23
SELECT * FROM Student
WHERE Gender = 'Female' AND Age < 23;
GO

-- 10. Students from Chennai whose marks are at least 80
SELECT * FROM Student
WHERE City = 'Chennai' AND Marks >= 80;
GO

-- OR OPERATOR --

-- 11. Students from Hyderabad OR Chennai
SELECT * FROM Student
WHERE City = 'Hyderabad' OR City = 'Chennai';
GO

-- 12. Students studying CSharp OR Java
SELECT * FROM Student
WHERE Course = 'CSharp' OR Course = 'Java';
GO

-- 13. Students whose marks are below 70 OR above 90
SELECT * FROM Student
WHERE Marks < 70 OR Marks > 90;
GO

-- 14. Students whose age is 20 OR 25
SELECT * FROM Student
WHERE Age = 20 OR Age = 25;
GO

-- 15. Male students OR students who scored at least 90
SELECT * FROM Student
WHERE Gender = 'Male' OR Marks >= 90;
GO


-- IN OPERATOR


-- 16. Students from Hyderabad, Chennai, or Mumbai
SELECT * FROM Student
WHERE City IN ('Hyderabad', 'Chennai', 'Mumbai');
GO

-- 17. Students studying Python, Java, or SQL
SELECT * FROM Student
WHERE Course IN ('Python', 'Java', 'SQL');
GO

-- 18. Students who scored 85, 90, or 95
SELECT * FROM Student
WHERE Marks IN (85, 90, 95);
GO


--  BETWEEN OPERATOR


-- 19. Students whose marks are between 80 and 90
SELECT * FROM Student
WHERE Marks BETWEEN 80 AND 90;
GO

-- 20. Students whose age is between 21 and 23
SELECT * FROM Student
WHERE Age BETWEEN 21 AND 23;
GO


--  COMBINATION OF AND AND OR


SELECT * FROM Student
WHERE (City = 'Hyderabad' AND Marks > 80)
OR City = 'Chennai';
GO