-- 1. CREATE DATABASE
CREATE DATABASE StringFunctionsPraticeDB;

-- 2. SELECT DATABASE
USE StringFunctionsPraticeDB;

-- CREATE DEPARTMENT TABLE --

CREATE TABLE Department
(
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL,
    DepartmentLocation VARCHAR(50)
);

-- CREATE EMPLOYEE TABLE --

CREATE TABLE Employee
(
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100) NOT NULL,
    DepartmentID INT,
    JobTitle VARCHAR(50),
    Email VARCHAR(100),
    City VARCHAR(50),

    FOREIGN KEY (DepartmentID)
        REFERENCES Department(DepartmentID)
);

-- CREATE EMPLOYEE CONTACT TABLE -- 

CREATE TABLE EmployeeContact
(
    ContactID INT PRIMARY KEY,
    EmployeeID INT,
    Phone VARCHAR(20),
    Address VARCHAR(150),

    FOREIGN KEY (EmployeeID)
        REFERENCES Employee(EmployeeID)
);

-- INSERT DEPARTMENT RECORDS --
INSERT INTO Department
(DepartmentID, DepartmentName, DepartmentLocation)
VALUES
(1, 'Software Development', 'Hyderabad'),
(2, 'Human Resources', 'Bangalore'),
(3, 'Quality Testing', 'Chennai'),
(4, 'Data Analytics', 'Pune'),
(5, 'Technical Support', 'Mumbai');

-- INSERT 20 EMPLOYEE RECORDS --
INSERT INTO Employee
(EmployeeID, EmployeeName, DepartmentID, JobTitle, Email, City)
VALUES
(301, 'Aarav  Mehta', 1, 'Software Developer', 'Aarav@brighttech.com', 'Hyderabad'),
(302, ' Ishita Kapoor', 2, 'HR Executive', 'ishita@brighttech.com', 'Bangalore'),
(303, 'Rohan  Malhotra ', 3, 'Test Engineer', 'ROhan@brighttech.com', 'Chennai'),
(304, 'Meera Nair  ', 4, 'Data Analyst', 'mEEra@brighttech.com', 'Pune'),
(305, 'Kabir   Sinha', 5, 'Support Engineer', 'kabIR@brighttech.com', 'Mumbai'),
(306, '  Tanya Bose', 1, 'Backend Developer', 'tanya@brighttech.com', 'Hyderabad'),
(307, 'Aditya   Verma', 2, 'HR Manager', 'aditya@brighttech.com', 'Bangalore'),
(308, 'Diya Iyer  ', 3, 'QA Analyst', 'Diya@brighttech.com', 'Chennai'),
(309, '  Nikhil Das', 4, 'Business Analyst', 'nikhil@brighttech.com', 'Pune'),
(310, 'Pooja   Menon', 5, 'Support Executive', 'pOOja@brighttech.com', 'Mumbai'),
(311, '  Samar Khanna', 1, 'Frontend Developer', 'samar@brighttech.com', 'Hyderabad'),
(312, 'Riya Chawla  ', 2, 'Recruiter', 'Riya@brighttech.com', 'Bangalore'),
(313, 'Dev   Patel', 3, 'Automation Tester', 'dev@brighttech.com', 'Chennai'),
(314, 'Anika Roy  ', 4, 'Data Engineer', 'anika@brighttech.com', 'Pune'),
(315, '  Manav Joshi', 5, 'Support Analyst', 'manav@brighttech.com', 'Mumbai'),
(316, 'Sara Thomas  ', 1, 'Full Stack Developer', 'sARa@brighttech.com', 'Hyderabad'),
(317, '  Yash Bhat', 2, 'HR Coordinator', 'yash@brighttech.com', 'Bangalore'),
(318, 'Kavya   Reddy', 3, 'Test Lead', 'kavya@brighttech.com', 'Chennai'),
(319, '  Neil Fernandes', 4, 'Data Scientist', 'NEil@brighttech.com', 'Pune'),
(320, 'Aisha   Khan', 5, 'Technical Specialist', 'aisha@brighttech.com', 'Mumbai');

-- INSERT EMPLOYEE CONTACT RECORDS --
INSERT INTO EmployeeContact
(ContactID, EmployeeID, Phone, Address)
VALUES
(1, 301, '9876500001', 'Madhapur, Hyderabad'),
(2, 302, '9876500002', 'Whitefield, Bangalore'),
(3, 303, '9876500003', 'Adyar, Chennai'),
(4, 304, '9876500004', 'Hinjewadi, Pune'),
(5, 305, '9876500005', 'Andheri, Mumbai'),
(6, 306, '9876500006', 'Kondapur, Hyderabad'),
(7, 307, '9876500007', 'Electronic City, Bangalore'),
(8, 308, '9876500008', 'Velachery, Chennai'),
(9, 309, '9876500009', 'Wakad, Pune'),
(10, 310, '9876500010', 'Powai, Mumbai'),
(11, 311, '9876500011', 'Gachibowli, Hyderabad'),
(12, 312, '9876500012', 'Marathahalli, Bangalore'),
(13, 313, '9876500013', 'Tambaram, Chennai'),
(14, 314, '9876500014', 'Baner, Pune'),
(15, 315, '9876500015', 'Borivali, Mumbai'),
(16, 316, '9876500016', 'Kukatpally, Hyderabad'),
(17, 317, '9876500017', 'Jayanagar, Bangalore'),
(18, 318, '9876500018', 'Anna Nagar, Chennai'),
(19, 319, '9876500019', 'Kothrud, Pune'),
(20, 320, '9876500020', 'Dadar, Mumbai');

-- DISPLAY ALL TABLES --
SELECT * FROM Department;
SELECT * FROM Employee;
SELECT * FROM EmployeeContact;

-- JOIN THREE TABLES --
SELECT
    E.EmployeeID,
    E.EmployeeName,
    D.DepartmentName,
    E.JobTitle,
    E.Email,
    E.City,
    C.Phone,
    C.Address
FROM Employee AS E
INNER JOIN Department AS D
    ON E.DepartmentID = D.DepartmentID
INNER JOIN EmployeeContact AS C
    ON E.EmployeeID = C.EmployeeID;

-- STRING FUNCTION 1: UPPER() --
SELECT
    EmployeeName,
    UPPER(EmployeeName) AS UppercaseName
FROM Employee;

-- STRING FUNCTION 2: LOWER() --
SELECT
    Email,
    LOWER(Email) AS LowercaseEmail
FROM Employee;

-- STRING FUNCTION 3: CONCAT() --
SELECT
    CONCAT(EmployeeName, ' works as ', JobTitle) AS EmployeeDetails
FROM Employee;

-- STRING FUNCTION 4: CONCAT_WS() --
SELECT
    CONCAT_WS(' | ', E.EmployeeName, D.DepartmentName, E.City) AS EmployeeInformation
FROM Employee AS E
INNER JOIN Department AS D
    ON E.DepartmentID = D.DepartmentID;

-- STRING FUNCTION 5: TRIM() --
SELECT
    EmployeeName,
    TRIM(CONCAT('   ', EmployeeName, '   ')) AS TrimmedName
FROM Employee;

-- STRING FUNCTION 6: LTRIM() --
SELECT
    EmployeeName,
    LTRIM(CONCAT('     ', EmployeeName)) AS LeftTrimmedName
FROM Employee;

-- STRING FUNCTION 7: RTRIM() --
SELECT
    EmployeeName,
    RTRIM(CONCAT(EmployeeName, '     ')) AS RightTrimmedName
FROM Employee;

-- STRING FUNCTION 8: LENGTH() --
SELECT
    EmployeeName,
    LENGTH(EmployeeName) AS NameLengthInBytes
FROM Employee;

-- STRING FUNCTION 9: CHAR_LENGTH() --
SELECT
    EmployeeName,
    CHAR_LENGTH(EmployeeName) AS NumberOfCharacters
FROM Employee;

-- STRING FUNCTION 10: LEFT() --
SELECT
    EmployeeName,
    LEFT(EmployeeName, 5) AS FirstFiveCharacters
FROM Employee;

-- STRING FUNCTION 11: RIGHT() --
SELECT
    EmployeeName,
    RIGHT(EmployeeName, 4) AS LastFourCharacters
FROM Employee;

-- STRING FUNCTION 12: SUBSTRING() --
SELECT
    EmployeeName,
    SUBSTRING(EmployeeName, 2, 4) AS ExtractedText
FROM Employee;

-- STRING FUNCTION 13: REPLACE() --
SELECT
    Email,
    REPLACE(Email, 'brighttech.com', 'newcompany.com') AS UpdatedEmailDisplay
FROM Employee;

-- STRING FUNCTION 14: LOCATE() --
SELECT
    EmployeeName,
    LOCATE('a', EmployeeName) AS PositionOfA
FROM Employee;

-- STRING FUNCTION 15: INSTR() --
SELECT
    EmployeeName,
    INSTR(EmployeeName, 'e') AS PositionOfE
FROM Employee;

-- STRING FUNCTION 16: REVERSE() --
SELECT
    EmployeeName,
    REVERSE(EmployeeName) AS ReversedName
FROM Employee;

-- STRING FUNCTION 17: REPEAT() --
SELECT
    EmployeeName,
    REPEAT(LEFT(EmployeeName, 3), 3) AS RepeatedText
FROM Employee;

-- STRING FUNCTION 18: LPAD() --
SELECT
    EmployeeID,
    LPAD(CAST(EmployeeID AS CHAR), 6, '0') AS FormattedEmployeeID
FROM Employee;

-- STRING FUNCTION 19: RPAD() --
SELECT
    DepartmentName,
    RPAD(DepartmentName, 25, '*') AS FormattedDepartmentName
FROM Department;

-- STRING FUNCTION 20: SUBSTRING_INDEX() --
SELECT
    EmployeeName,
    SUBSTRING_INDEX(EmployeeName, ' ', 1) AS FirstName
FROM Employee;


