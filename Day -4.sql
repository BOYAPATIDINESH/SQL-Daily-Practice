
--  CREATE DATABASE
CREATE DATABASE STUDENT_DB;
GO

--  USE DATABASE
USE STUDENT_DB;
GO

--  CREATE TABLE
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

--  INSERT 20 RECORDS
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

--  DISPLAY ALL RECORDS
SELECT * FROM Student;
GO

--  DISPLAY ONLY NAMES
SELECT StudentName FROM Student;
GO

--  DISPLAY NAME AND MARKS
SELECT StudentName, Marks FROM Student;
GO

--  DISPLAY HYDERABAD STUDENTS
SELECT * FROM Student
WHERE City = 'Hyderabad';
GO

-- DISPLAY STUDENTS WHO SCORED ABOVE 80
SELECT * FROM Student
WHERE Marks > 80;
GO

--  SORT BY MARKS
SELECT * FROM Student
ORDER BY Marks DESC;
GO

--  COUNT TOTAL STUDENTS
SELECT COUNT(*) AS TotalStudents
FROM Student;
GO
