
-- CREATE A NEW DATABASE --
CREATE DATABASE String2;

-- STEP 2: SELECT THE DATABASE
USE String2;

--  CREATE EMPLOYEE TABLE --
CREATE TABLE Employee
(
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100) NOT NULL,
    Email VARCHAR(100),
    City VARCHAR(50),
    DepartmentName VARCHAR(50),
    Gender VARCHAR(15),
    Phone VARCHAR(15)
);

-- INSERT 20 NEW EMPLOYEE RECORDS --

INSERT INTO Employee
(EmployeeID, EmployeeName, Email, City, DepartmentName, Gender, Phone)
VALUES

(201, 'Karthik  Reddy', 'karthik.reddy@novatech.com','Vijayawada', 'Development', 'Male', '9876543210'),
(202, ' Sneha Sharma', 'sneha.sharma@novatech.com','Pune', 'Human Resources', 'Female', '9876543211'),
(203, 'Varun Kumar ', 'varun.kumar@novatech.com', 'Mumbai', 'Testing', 'Male', '9876543212'),
(204, 'Ananya  Rao', 'ananya.rao@novatech.com', 'Warangal', 'Finance', 'Female', '9876543213'),
(205, ' Manoj Patel', 'manoj.patel@novatech.com','Delhi', 'Marketing', 'Male', '9876543214'),
(206, 'Kavya Nair ', 'kavya.nair@novatech.com','Kochi', 'Development', 'Female', '9876543215'),
(207, 'Rohit  Verma', 'rohit.verma@novatech.com','Jaipur', 'Testing', 'Male', '9876543216'),
(208, ' Meera Iyer', 'meera.iyer@novatech.com', 'Coimbatore', 'Finance', 'Female', '9876543217'),
(209, 'Sandeep Joshi ', 'sandeep.joshi@novatech.com', 'Nagpur', 'Sales', 'Male', '9876543218'),
(210, 'Pooja  Desai', 'pooja.desai@novatech.com', 'Surat', 'Human Resources', 'Female', '9876543219'),
(211, 'Nikhil Bose ', 'nikhil.bose@novatech.com', 'Kolkata', 'Development', 'Male', '9876543220'),
(212, ' Divya Menon', 'divya.menon@novatech.com', 'Thrissur', 'Marketing', 'Female', '9876543221'),
(213, 'Aditya Singh ', 'aditya.singh@novatech.com', 'Lucknow', 'Testing', 'Male', '9876543222'),
(214, ' Ishita Gupta', 'ishita.gupta@novatech.com', 'Bhopal', 'Finance', 'Female', '9876543223'),
(215, 'Pranav  Shah', 'pranav.shah@novatech.com', 'Ahmedabad', 'Sales', 'Male', '9876543224'),
(216, 'Ritika Das ', 'ritika.das@novatech.com', 'Bhubaneswar', 'Development', 'Female', '9876543225'),
(217, 'Harish  Babu', 'harish.babu@novatech.com', 'Tirupati', 'Marketing', 'Male', '9876543226'),
(218, ' Nandini Paul', 'nandini.paul@novatech.com', 'Guwahati', 'Human Resources', 'Female', '9876543227'),
(219, 'Akash  Mishra', 'akash.mishra@novatech.com', 'Kanpur', 'Testing', 'Male', '9876543228'),
(220, 'Tanvi Kulkarni ', 'tanvi.kulkarni@novatech.com', 'Nashik', 'Finance', 'Female', '9876543229');

-- DISPLAY ALL 20 EMPLOYEE RECORDS --
SELECT * FROM Employee;

-- 25 DIFFERENT STRING FUNCTION QUERIES --

-- QUERY 1: UPPER()

SELECT
    EmployeeName,
    UPPER(EmployeeName) AS UppercaseName
FROM Employee;

-- QUERY 2: LOWER()

SELECT
    Email,
    LOWER(Email) AS LowercaseEmail
FROM Employee;

-- QUERY 3: CONCAT()

SELECT
    EmployeeName,
    DepartmentName,
    CONCAT(EmployeeName, ' works in ', DepartmentName)
    AS EmployeeDetails
FROM Employee;

-- QUERY 4: CONCAT_WS()

SELECT
    CONCAT_WS(' - ', EmployeeName, City, Gender)
    AS EmployeeInformation
FROM Employee;

-- QUERY 5: TRIM()

SELECT
    EmployeeName,
    TRIM(CONCAT('   ', EmployeeName, '   '))
    AS TrimmedName
FROM Employee;

-- QUERY 6: LTRIM()

SELECT
    EmployeeName,
    LTRIM(CONCAT('     ', EmployeeName))
    AS LeftTrimmedName
FROM Employee;

-- QUERY 7: RTRIM()

SELECT
    EmployeeName,
    RTRIM(CONCAT(EmployeeName, '     '))
    AS RightTrimmedName
FROM Employee;

-- QUERY 8: LENGTH()

SELECT
    EmployeeName,
    LENGTH(EmployeeName) AS NameLength
FROM Employee;

-- QUERY 9: CHAR_LENGTH()

SELECT
    EmployeeName,
    CHAR_LENGTH(EmployeeName) AS TotalCharacters
FROM Employee;

-- QUERY 10: LEFT()

SELECT
    EmployeeName,
    LEFT(EmployeeName, 7) AS FirstFiveCharacters
FROM Employee;

-- QUERY 11: RIGHT()

SELECT
    EmployeeName,
    RIGHT(EmployeeName, 5) AS LastFourCharacters
FROM Employee;

-- QUERY 12: SUBSTRING()

SELECT
    EmployeeName,
    SUBSTRING(EmployeeName, 3, 4) AS ExtractedCharacters
FROM Employee;

-- QUERY 13: REPLACE()

SELECT
    EmployeeName,
    DepartmentName,
    REPLACE(DepartmentName, 'Development', 'Software')
    AS UpdatedDepartment
FROM Employee;

-- QUERY 14: LOCATE()

SELECT
    EmployeeName,
    LOCATE('a', EmployeeName) AS LetterPosition
FROM Employee;

-- QUERY 15: INSTR()

SELECT
    EmployeeName,
    INSTR(EmployeeName, 'e') AS LetterPosition
FROM Employee;

-- QUERY 16: REVERSE()

SELECT
    EmployeeName,
    REVERSE(EmployeeName) AS ReversedName
FROM Employee;

-- QUERY 17: REPEAT()

SELECT
    EmployeeName,
	REPEAT(LEFT(EmployeeName, 3), 3) AS RepeatedName
FROM Employee;

-- QUERY 18: LPAD()

SELECT
    EmployeeID,
    LPAD(EmployeeID, 6, '0') AS FormattedEmployeeID
FROM Employee;

-- QUERY 19: RPAD()

SELECT
    DepartmentName,
    RPAD(DepartmentName, 20, '*') AS FormattedDepartment
FROM Employee;

-- QUERY 20: SUBSTRING_INDEX()

SELECT
    EmployeeName,
    SUBSTRING_INDEX(EmployeeName, ' ', 1) AS FirstName
FROM Employee;

-- QUERY 21: SUBSTRING_INDEX()

SELECT
    Email,
    SUBSTRING_INDEX(Email, '@', -1) AS EmailDomain
FROM Employee;

-- QUERY 22: CONCAT() + UPPER()

SELECT
    CONCAT(UPPER(EmployeeName), ' - ', City)
    AS EmployeeLocation
FROM Employee;

-- QUERY 23: LEFT() + LOCATE()

SELECT
    EmployeeName,
    LEFT(EmployeeName, LOCATE(' ', EmployeeName) - 1)
    AS FirstName
FROM Employee;

-- QUERY 24: REPLACE() + LOWER()

SELECT
    Email,
    REPLACE(LOWER(Email), 'novatech.com', 'company.com')
    AS UpdatedEmail
FROM Employee;

-- QUERY 25: CONCAT_WS() + UPPER() + TRIM()

SELECT
    EmployeeID,
    CONCAT_WS(' | ',
        UPPER(TRIM(EmployeeName)),
        UPPER(TRIM(City)),
        UPPER(TRIM(DepartmentName))
    ) AS CompleteEmployeeInformation
FROM Employee;

