
-- CREATE DATABASE
CREATE DATABASE Normalization;

USE Normalization;

-- DROP TABLES IF THEY EXIST
DROP TABLE IF EXISTS Appointment;
DROP TABLE IF EXISTS PatientPhone;
DROP TABLE IF EXISTS Patient;
DROP TABLE IF EXISTS Doctor;
DROP TABLE IF EXISTS Department;

-- STEP 1: BAD DATABASE DESIGN (UNNORMALIZED TABLE)

CREATE TABLE Hospital_BadDesign (
    AppointmentID INT,
    PatientID INT,
    PatientName VARCHAR(100),
    PhoneNumbers VARCHAR(200),
    DoctorID INT,
    DoctorName VARCHAR(100),
    DoctorPhone VARCHAR(15),
    DepartmentID INT,
    DepartmentName VARCHAR(100),
    DepartmentLocation VARCHAR(100),
    AppointmentDate DATE
);

INSERT INTO Hospital_BadDesign VALUES
(1, 101, 'Rahul', '9876543210,9123456780', 201, 'Dr Kumar', '9000011111', 301, 'Cardiology', 'Hyderabad', '2026-01-10'),
(2, 102, 'Priya', '9988776655', 201, 'Dr Kumar', '9000011111', 301, 'Cardiology', 'Hyderabad', '2026-01-11'),
(3, 103, 'Arun', '9876501234,9876505678', 202, 'Dr Smith', '9000022222', 302, 'Neurology', 'Bangalore', '2026-01-12'),
(4, 104, 'Sneha', '9123456789', 203, 'Dr Ramesh', '9000033333', 303, 'Orthopedics', 'Chennai', '2026-01-13'),
(5, 105, 'Kiran', '9988123456', 202, 'Dr Smith', '9000022222', 302, 'Neurology', 'Bangalore', '2026-01-14'),
(6, 106, 'Meena', '9876123456,9876987654', 201, 'Dr Kumar', '9000011111', 301, 'Cardiology', 'Hyderabad', '2026-01-15'),
(7, 107, 'Vijay', '9123409876', 203, 'Dr Ramesh', '9000033333', 303, 'Orthopedics', 'Chennai', '2026-01-16'),
(8, 108, 'Anita', '9876543219', 202, 'Dr Smith', '9000022222', 302, 'Neurology', 'Bangalore', '2026-01-17');

-- VIEW BAD DESIGN DATA
SELECT * FROM Hospital_BadDesign;

-- STEP 2: APPLY 1NF
-- EACH CELL MUST CONTAIN ONLY ONE VALUE
-- REMOVE THE MULTIPLE PHONE NUMBERS FROM ONE COLUMN

CREATE TABLE Patient (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(100) NOT NULL
);

CREATE TABLE PatientPhone (
    PatientID INT,
    PhoneNumber VARCHAR(15),
    PRIMARY KEY (PatientID, PhoneNumber),
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID)
);

INSERT INTO Patient VALUES
(101, 'Rahul'),
(102, 'Priya'),
(103, 'Arun'),
(104, 'Sneha'),
(105, 'Kiran'),
(106, 'Meena'),
(107, 'Vijay'),
(108, 'Anita');

INSERT INTO PatientPhone VALUES
(101, '9876543210'),
(101, '9123456780'),
(102, '9988776655'),
(103, '9876501234'),
(103, '9876505678'),
(104, '9123456789'),
(105, '9988123456'),
(106, '9876123456'),
(106, '9876987654'),
(107, '9123409876'),
(108, '9876543219');

-- VIEW 1NF TABLES
SELECT * FROM Patient;
SELECT * FROM PatientPhone;

-- STEP 3: APPLY 2NF
-- REMOVE PARTIAL DEPENDENCY
-- SEPARATE DOCTOR AND DEPARTMENT INFORMATION
-- APPOINTMENTID IS THE PRIMARY KEY IN APPOINTMENT
-- PATIENTID AND DOCTORID ARE FOREIGN KEYS

CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL,
    DepartmentLocation VARCHAR(100)
);

CREATE TABLE Doctor (
    DoctorID INT PRIMARY KEY,
    DoctorName VARCHAR(100) NOT NULL,
    DoctorPhone VARCHAR(15),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);

INSERT INTO Department VALUES
(301, 'Cardiology', 'Hyderabad'),
(302, 'Neurology', 'Bangalore'),
(303, 'Orthopedics', 'Chennai');

INSERT INTO Doctor VALUES
(201, 'Dr Kumar', '9000011111', 301),
(202, 'Dr Smith', '9000022222', 302),
(203, 'Dr Ramesh', '9000033333', 303);

-- STEP 4: CREATE APPOINTMENT TABLE

CREATE TABLE Appointment (
    AppointmentID INT PRIMARY KEY,
    PatientID INT NOT NULL,
    DoctorID INT NOT NULL,
    AppointmentDate DATE NOT NULL,
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
);

INSERT INTO Appointment VALUES
(1, 101, 201, '2026-01-10'),
(2, 102, 201, '2026-01-11'),
(3, 103, 202, '2026-01-12'),
(4, 104, 203, '2026-01-13'),
(5, 105, 202, '2026-01-14'),
(6, 106, 201, '2026-01-15'),
(7, 107, 203, '2026-01-16'),
(8, 108, 202, '2026-01-17');

-- STEP 5: FINAL NORMALIZED DATABASE
-- PATIENT, PATIENTPHONE, DOCTOR, DEPARTMENT, APPOINTMENT

-- QUERY 1: DISPLAY ALL PATIENTS
SELECT * FROM Patient;

-- QUERY 2: DISPLAY ALL PATIENT PHONE NUMBERS
SELECT * FROM PatientPhone;

-- QUERY 3: DISPLAY ALL DOCTORS
SELECT * FROM Doctor;

-- QUERY 4: DISPLAY ALL DEPARTMENTS
SELECT * FROM Department;

-- QUERY 5: DISPLAY ALL APPOINTMENTS
SELECT * FROM Appointment;

-- QUERY 6: DISPLAY PATIENTS WITH THEIR PHONE NUMBERS
SELECT
    P.PatientID,
    P.PatientName,
    PP.PhoneNumber
FROM Patient P
LEFT JOIN PatientPhone PP
ON P.PatientID = PP.PatientID;

-- QUERY 7: DISPLAY APPOINTMENTS WITH PATIENT NAMES
SELECT
    A.AppointmentID,
    P.PatientName,
    A.AppointmentDate
FROM Appointment A
INNER JOIN Patient P
ON A.PatientID = P.PatientID;

-- QUERY 8: DISPLAY DOCTOR DETAILS WITH DEPARTMENT
SELECT
    D.DoctorName,
    D.DoctorPhone,
    DP.DepartmentName
FROM Doctor D
INNER JOIN Department DP
ON D.DepartmentID = DP.DepartmentID;

-- QUERY 9: DISPLAY COMPLETE HOSPITAL APPOINTMENT DETAILS
SELECT
    A.AppointmentID,
    P.PatientName,
    D.DoctorName,
    DP.DepartmentName,
    A.AppointmentDate
FROM Appointment A
INNER JOIN Patient P
ON A.PatientID = P.PatientID
INNER JOIN Doctor D
ON A.DoctorID = D.DoctorID
INNER JOIN Department DP
ON D.DepartmentID = DP.DepartmentID;

-- QUERY 10: FIND PATIENTS WHO HAVE MORE THAN ONE PHONE NUMBER
SELECT
    PatientID,
    COUNT(*) AS TotalPhones
FROM PatientPhone
GROUP BY PatientID
HAVING COUNT(*) > 1;

-- QUERY 11: COUNT TOTAL PATIENTS
SELECT COUNT(*) AS TotalPatients
FROM Patient;

-- QUERY 12: COUNT TOTAL DOCTORS
SELECT COUNT(*) AS TotalDoctors
FROM Doctor;

-- QUERY 13: COUNT TOTAL DEPARTMENTS
SELECT COUNT(*) AS TotalDepartments
FROM Department;

-- QUERY 14: COUNT APPOINTMENTS FOR EACH DOCTOR
SELECT
    D.DoctorName,
    COUNT(A.AppointmentID) AS TotalAppointments
FROM Doctor D
LEFT JOIN Appointment A
ON D.DoctorID = A.DoctorID
GROUP BY D.DoctorID, D.DoctorName;

-- QUERY 15: COUNT PATIENTS IN EACH DEPARTMENT
SELECT
    DP.DepartmentName,
    COUNT(DISTINCT A.PatientID) AS TotalPatients
FROM Department DP
LEFT JOIN Doctor D
ON DP.DepartmentID = D.DepartmentID
LEFT JOIN Appointment A
ON D.DoctorID = A.DoctorID
GROUP BY DP.DepartmentID, DP.DepartmentName;

-- QUERY 16: FIND APPOINTMENTS AFTER 12 JANUARY 2026
SELECT *
FROM Appointment
WHERE AppointmentDate > '2026-01-12';

-- QUERY 17: FIND DOCTORS FROM CARDIOLOGY
SELECT
    D.DoctorName,
    DP.DepartmentName
FROM Doctor D
INNER JOIN Department DP
ON D.DepartmentID = DP.DepartmentID
WHERE DP.DepartmentName = 'Cardiology';

-- QUERY 18: FIND PATIENTS WHO HAVE NO APPOINTMENTS
SELECT
    P.PatientID,
    P.PatientName
FROM Patient P
LEFT JOIN Appointment A
ON P.PatientID = A.PatientID
WHERE A.AppointmentID IS NULL;

-- QUERY 19: DISPLAY APPOINTMENTS SORTED BY DATE
SELECT *
FROM Appointment
ORDER BY AppointmentDate DESC;

-- QUERY 20: DISPLAY DEPARTMENT-WISE DOCTOR DETAILS
SELECT
    DP.DepartmentName,
    D.DoctorName,
    D.DoctorPhone
FROM Department DP
INNER JOIN Doctor D
ON DP.DepartmentID = D.DepartmentID
ORDER BY DP.DepartmentName;
