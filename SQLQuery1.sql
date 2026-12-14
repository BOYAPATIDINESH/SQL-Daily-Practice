--Creating DataBase--
CREATE DATABASE DEMO2;
GO


--SELECTING DATABASE--
USE DEMO2;
GO

CREATE TABLE Students
(
  studentID INT PRIMARY KEY,
  StudentName VARCHAR(50),
  Age INT,
  Course VARCHAR(50),
  City VARCHAR(50)
);
GO

--INSERTING MULTIPLE VALUES--

INSERT INTO Students
(StudentID, StudentName, Age, Course, City)
VALUES
(1,'Dinesh', 23, 'Python', 'Hyderabad'),
(2, 'Sai', 22, 'Java', 'Nellore'),
(3, 'Vishnu', 24, 'C', 'Chennai'),
(4, 'Mahi', 21, 'C#', 'Banglore');
GO

--DISP[LAYING THE MSTUDENTS RECORD--
SELECT* FROM Students;