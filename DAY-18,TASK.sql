

USE HOSPITAL_MANAGEMENT;

-- DROP TABLE IF EXISTS
DROP TABLE IF EXISTS Cardiology_Patients;
DROP TABLE IF EXISTS Neurology_Patients;

-- CREATE CARDIOLOGY PATIENTS TABLE
CREATE TABLE Cardiology_Patients
(
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(50) NOT NULL,
    Age INT,
    Gender VARCHAR(10),
    City VARCHAR(50),
    BloodGroup VARCHAR(5),
    VisitDate DATE
);

-- CREATE NEUROLOGY PATIENTS TABLE
CREATE TABLE Neurology_Patients
(
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(50) NOT NULL,
    Age INT,
    Gender VARCHAR(10),
    City VARCHAR(50),
    BloodGroup VARCHAR(5),
    VisitDate DATE
);

-- INSERT 20 RECORDS INTO CARDIOLOGY TABLE
INSERT INTO Cardiology_Patients VALUES
(101, 'Arjun', 32, 'Male', 'Hyderabad', 'O+', '2026-01-05'),
(102, 'Priya', 27, 'Female', 'Chennai', 'A+', '2026-01-06'),
(103, 'Rahul', 45, 'Male', 'Bangalore', 'B+', '2026-01-07'),
(104, 'Sneha', 30, 'Female', 'Mumbai', 'AB+', '2026-01-08'),
(105, 'Kiran', 52, 'Male', 'Hyderabad', 'O-', '2026-01-09'),
(106, 'Meena', 38, 'Female', 'Delhi', 'A-', '2026-01-10'),
(107, 'Vikram', 41, 'Male', 'Pune', 'B-', '2026-01-11'),
(108, 'Anjali', 25, 'Female', 'Chennai', 'O+', '2026-01-12'),
(109, 'Rohit', 36, 'Male', 'Mumbai', 'AB-', '2026-01-13'),
(110, 'Divya', 29, 'Female', 'Bangalore', 'A+', '2026-01-14'),
(111, 'Suresh', 55, 'Male', 'Hyderabad', 'B+', '2026-01-15'),
(112, 'Kavya', 33, 'Female', 'Delhi', 'O+', '2026-01-16'),
(113, 'Manoj', 48, 'Male', 'Pune', 'A+', '2026-01-17'),
(114, 'Pooja', 26, 'Female', 'Mumbai', 'B-', '2026-01-18'),
(115, 'Ramesh', 60, 'Male', 'Chennai', 'O-', '2026-01-19'),
(116, 'Swathi', 31, 'Female', 'Bangalore', 'AB+', '2026-01-20'),
(117, 'Ajay', 43, 'Male', 'Hyderabad', 'A-', '2026-01-21'),
(118, 'Nisha', 28, 'Female', 'Delhi', 'O+', '2026-01-22'),
(119, 'Karthik', 39, 'Male', 'Pune', 'B+', '2026-01-23'),
(120, 'Lakshmi', 35, 'Female', 'Mumbai', 'A+', '2026-01-24');

-- INSERT 20 RECORDS INTO NEUROLOGY TABLE
INSERT INTO Neurology_Patients VALUES
(111, 'Suresh', 55, 'Male', 'Hyderabad', 'B+', '2026-02-01'),
(112, 'Kavya', 33, 'Female', 'Delhi', 'O+', '2026-02-02'),
(113, 'Manoj', 48, 'Male', 'Pune', 'A+', '2026-02-03'),
(114, 'Pooja', 26, 'Female', 'Mumbai', 'B-', '2026-02-04'),
(115, 'Ramesh', 60, 'Male', 'Chennai', 'O-', '2026-02-05'),
(116, 'Swathi', 31, 'Female', 'Bangalore', 'AB+', '2026-02-06'),
(117, 'Ajay', 43, 'Male', 'Hyderabad', 'A-', '2026-02-07'),
(118, 'Nisha', 28, 'Female', 'Delhi', 'O+', '2026-02-08'),
(119, 'Karthik', 39, 'Male', 'Pune', 'B+', '2026-02-09'),
(120, 'Lakshmi', 35, 'Female', 'Mumbai', 'A+', '2026-02-10'),
(121, 'Harish', 46, 'Male', 'Kochi', 'O+', '2026-02-11'),
(122, 'Geetha', 34, 'Female', 'Hyderabad', 'A+', '2026-02-12'),
(123, 'Naveen', 50, 'Male', 'Chennai', 'B+', '2026-02-13'),
(124, 'Deepa', 29, 'Female', 'Pune', 'AB-', '2026-02-14'),
(125, 'Sanjay', 42, 'Male', 'Delhi', 'O-', '2026-02-15'),
(126, 'Madhavi', 37, 'Female', 'Mumbai', 'B-', '2026-02-16'),
(127, 'Prakash', 58, 'Male', 'Kochi', 'A-', '2026-02-17'),
(128, 'Rekha', 31, 'Female', 'Bangalore', 'AB+', '2026-02-18'),
(129, 'Gopal', 44, 'Male', 'Hyderabad', 'O+', '2026-02-19'),
(130, 'Asha', 27, 'Female', 'Chennai', 'A+', '2026-02-20');

-- DISPLAY BOTH TABLES
SELECT * FROM Cardiology_Patients;
SELECT * FROM Neurology_Patients;


-- QUERY 1: UNION
-- Combine patients from both departments and remove duplicates
SELECT PatientID, PatientName
FROM Cardiology_Patients
UNION
SELECT PatientID, PatientName
FROM Neurology_Patients;


-- QUERY 2: UNION ALL
-- Combine patients and keep duplicate records
SELECT PatientID, PatientName
FROM Cardiology_Patients
UNION ALL
SELECT PatientID, PatientName
FROM Neurology_Patients;


-- QUERY 3: UNION WITH ALL COLUMNS
-- Combine complete patient details from both departments
SELECT PatientID, PatientName, Age, Gender, City, BloodGroup, VisitDate
FROM Cardiology_Patients
UNION
SELECT PatientID, PatientName, Age, Gender, City, BloodGroup, VisitDate
FROM Neurology_Patients;


-- QUERY 4: UNION WITH DEPARTMENT NAME
-- Display patients together with their department
SELECT PatientID, PatientName, 'Cardiology' AS Department
FROM Cardiology_Patients
UNION
SELECT PatientID, PatientName, 'Neurology' AS Department
FROM Neurology_Patients;


-- QUERY 5: UNION TO FIND UNIQUE CITIES
-- Display all unique cities from both departments
SELECT City FROM Cardiology_Patients
UNION
SELECT City FROM Neurology_Patients;


-- QUERY 6: UNION TO FIND UNIQUE BLOOD GROUPS
-- Display all unique blood groups
SELECT BloodGroup FROM Cardiology_Patients
UNION
SELECT BloodGroup FROM Neurology_Patients;


-- QUERY 7: INTERSECT USING INNER JOIN
-- Find patients who are present in both departments
SELECT C.PatientID, C.PatientName
FROM Cardiology_Patients C
INNER JOIN Neurology_Patients N
ON C.PatientID = N.PatientID;


-- QUERY 8: INTERSECT USING EXISTS
-- Find common patients using EXISTS
SELECT C.PatientID, C.PatientName
FROM Cardiology_Patients C
WHERE EXISTS
(
    SELECT 1
    FROM Neurology_Patients N
    WHERE N.PatientID = C.PatientID
);


-- QUERY 9: INTERSECT WITH COMPLETE DETAILS
-- Display common patients with their department visit dates
SELECT
    C.PatientID,
    C.PatientName,
    C.Age,
    C.City,
    C.VisitDate AS CardiologyDate,
    N.VisitDate AS NeurologyDate
FROM Cardiology_Patients C
INNER JOIN Neurology_Patients N
ON C.PatientID = N.PatientID;


-- QUERY 10: INTERSECT USING PATIENT NAME
-- Find patient names that appear in both departments
SELECT C.PatientName
FROM Cardiology_Patients C
INNER JOIN Neurology_Patients N
ON C.PatientName = N.PatientName;


-- QUERY 11: EXCEPT USING NOT EXISTS
-- Find patients who are only in Cardiology
SELECT C.PatientID, C.PatientName
FROM Cardiology_Patients C
WHERE NOT EXISTS
(
    SELECT 1
    FROM Neurology_Patients N
    WHERE N.PatientID = C.PatientID
);


-- QUERY 12: EXCEPT USING NOT EXISTS
-- Find patients who are only in Neurology
SELECT N.PatientID, N.PatientName
FROM Neurology_Patients N
WHERE NOT EXISTS
(
    SELECT 1
    FROM Cardiology_Patients C
    WHERE C.PatientID = N.PatientID
);


-- QUERY 13: EXCEPT USING LEFT JOIN
-- Find Cardiology patients who are not in Neurology
SELECT C.PatientID, C.PatientName
FROM Cardiology_Patients C
LEFT JOIN Neurology_Patients N
ON C.PatientID = N.PatientID
WHERE N.PatientID IS NULL;


-- QUERY 14: EXCEPT USING LEFT JOIN
-- Find Neurology patients who are not in Cardiology
SELECT N.PatientID, N.PatientName
FROM Neurology_Patients N
LEFT JOIN Cardiology_Patients C
ON N.PatientID = C.PatientID
WHERE C.PatientID IS NULL;


-- QUERY 15: FIND COMMON CITIES
-- Find cities that have patients in both departments
SELECT DISTINCT C.City
FROM Cardiology_Patients C
INNER JOIN Neurology_Patients N
ON C.City = N.City;


-- QUERY 16: FIND COMMON BLOOD GROUPS
-- Find blood groups available in both departments
SELECT DISTINCT C.BloodGroup
FROM Cardiology_Patients C
INNER JOIN Neurology_Patients N
ON C.BloodGroup = N.BloodGroup;


-- QUERY 17: COUNT UNIQUE PATIENTS
-- Count unique patients across both departments
SELECT COUNT(*) AS TotalUniquePatients
FROM
(
    SELECT PatientID FROM Cardiology_Patients
    UNION
    SELECT PatientID FROM Neurology_Patients
) AS AllPatients;


-- QUERY 18: DISPLAY ALL PATIENTS WITH DEPARTMENT
-- Combine patient details and sort by patient name
SELECT PatientID, PatientName, City, 'Cardiology' AS Department
FROM Cardiology_Patients
UNION ALL
SELECT PatientID, PatientName, City, 'Neurology' AS Department
FROM Neurology_Patients
ORDER BY PatientName;


-- QUERY 19: FIND PATIENTS VISITING BOTH DEPARTMENTS
-- Count how many department records each patient has
SELECT PatientID, PatientName, COUNT(*) AS DepartmentCount
FROM
(
    SELECT PatientID, PatientName FROM Cardiology_Patients
    UNION ALL
    SELECT PatientID, PatientName FROM Neurology_Patients
) AS CombinedPatients
GROUP BY PatientID, PatientName
HAVING COUNT(*) > 1;


-- QUERY 20: FIND PATIENTS VISITING ONLY ONE DEPARTMENT
-- Combine patients who are not common to both departments
SELECT C.PatientID, C.PatientName, 'Cardiology Only' AS Department
FROM Cardiology_Patients C
WHERE NOT EXISTS
(
    SELECT 1
    FROM Neurology_Patients N
    WHERE N.PatientID = C.PatientID
)

UNION ALL

SELECT N.PatientID, N.PatientName, 'Neurology Only' AS Department
FROM Neurology_Patients N
WHERE NOT EXISTS
(
    SELECT 1
    FROM Cardiology_Patients C
    WHERE C.PatientID = N.PatientID
);
