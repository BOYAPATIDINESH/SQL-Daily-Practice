
USE Hospital_Views_Practice;

-- DROP TABLES IF THEY EXIST
DROP VIEW IF EXISTS V_Patient_Report;
DROP VIEW IF EXISTS V_Active_Patients;
DROP VIEW IF EXISTS V_Doctor_Report;
DROP VIEW IF EXISTS V_Appointment_Report;
DROP VIEW IF EXISTS V_Patient_Doctor_Report;
DROP VIEW IF EXISTS V_Department_Report;
DROP VIEW IF EXISTS V_Doctor_Statistics;
DROP VIEW IF EXISTS V_Paid_Bills;
DROP VIEW IF EXISTS V_Patient_Count;
DROP VIEW IF EXISTS V_Appointment_Status;

DROP TABLE IF EXISTS Appointments;
DROP TABLE IF EXISTS Patients;
DROP TABLE IF EXISTS Doctors;

-- CREATE DOCTORS TABLE
CREATE TABLE Doctors
(
    DoctorID INT PRIMARY KEY,
    DoctorName VARCHAR(100) NOT NULL,
    Specialization VARCHAR(50),
    Department VARCHAR(50),
    Experience INT,
    ConsultationFee DECIMAL(10,2)
);

-- INSERT DOCTOR DATA
INSERT INTO Doctors VALUES
(101, 'Dr. Arjun', 'Cardiology', 'Heart', 12, 800),
(102, 'Dr. Priya', 'Neurology', 'Brain', 10, 1000),
(103, 'Dr. Rahul', 'Orthopedic', 'Bone', 8, 600),
(104, 'Dr. Sneha', 'Dermatology', 'Skin', 7, 500),
(105, 'Dr. Kiran', 'Pediatrics', 'Child Care', 15, 700),
(106, 'Dr. Meera', 'General Medicine', 'General', 9, 400);

-- CREATE PATIENTS TABLE
CREATE TABLE Patients
(
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(100) NOT NULL,
    Age INT,
    Gender VARCHAR(10),
    City VARCHAR(50),
    Phone VARCHAR(15),
    BloodGroup VARCHAR(5)
);

-- INSERT PATIENT DATA
INSERT INTO Patients VALUES
(1, 'Akhil', 32, 'Male', 'Hyderabad', '9876501001', 'B+'),
(2, 'Divya', 27, 'Female', 'Chennai', '9876501002', 'O+'),
(3, 'Rohan', 45, 'Male', 'Bangalore', '9876501003', 'A+'),
(4, 'Kavya', 19, 'Female', 'Hyderabad', '9876501004', 'AB+'),
(5, 'Sanjay', 56, 'Male', 'Mumbai', '9876501005', 'O-'),
(6, 'Pooja', 38, 'Female', 'Pune', '9876501006', 'B-'),
(7, 'Manoj', 29, 'Male', 'Delhi', '9876501007', 'A-'),
(8, 'Ananya', 63, 'Female', 'Hyderabad', '9876501008', 'O+'),
(9, 'Vikram', 41, 'Male', 'Chennai', '9876501009', 'B+'),
(10, 'Neha', 34, 'Female', 'Mumbai', '9876501010', 'AB-'),
(11, 'Karthik', 51, 'Male', 'Bangalore', '9876501011', 'O+'),
(12, 'Ishita', 24, 'Female', 'Delhi', '9876501012', 'A+'),
(13, 'Varun', 47, 'Male', 'Pune', '9876501013', 'B-'),
(14, 'Snehal', 36, 'Female', 'Hyderabad', '9876501014', 'O-'),
(15, 'Aditya', 60, 'Male', 'Mumbai', '9876501015', 'AB+'),
(16, 'Nisha', 31, 'Female', 'Chennai', '9876501016', 'A-'),
(17, 'Harish', 43, 'Male', 'Delhi', '9876501017', 'B+'),
(18, 'Swathi', 22, 'Female', 'Pune', '9876501018', 'O+'),
(19, 'Pranav', 55, 'Male', 'Bangalore', '9876501019', 'A+'),
(20, 'Lavanya', 28, 'Female', 'Hyderabad', '9876501020', 'AB-');

-- CREATE APPOINTMENTS TABLE
CREATE TABLE Appointments
(
    AppointmentID INT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    AppointmentDate DATE,
    Diagnosis VARCHAR(100),
    BillAmount DECIMAL(10,2),
    PaymentStatus VARCHAR(20),
    AppointmentStatus VARCHAR(20),

    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
);

-- INSERT APPOINTMENT DATA
INSERT INTO Appointments VALUES
(1001, 1, 101, '2026-11-01', 'Heart Checkup', 1500, 'Paid', 'Completed'),
(1002, 2, 102, '2026-11-02', 'Migraine', 2000, 'Paid', 'Completed'),
(1003, 3, 103, '2026-11-03', 'Back Pain', 1200, 'Pending', 'Completed'),
(1004, 4, 104, '2026-11-04', 'Skin Allergy', 900, 'Paid', 'Completed'),
(1005, 5, 101, '2026-11-05', 'Blood Pressure', 1800, 'Pending', 'Scheduled'),
(1006, 6, 105, '2026-11-06', 'Child Health', 1100, 'Paid', 'Completed'),
(1007, 7, 106, '2026-11-07', 'Fever', 700, 'Paid', 'Completed'),
(1008, 8, 102, '2026-11-08', 'Headache', 2200, 'Pending', 'Scheduled'),
(1009, 9, 103, '2026-11-09', 'Knee Pain', 1300, 'Paid', 'Completed'),
(1010, 10, 104, '2026-11-10', 'Skin Infection', 1000, 'Paid', 'Completed'),
(1011, 11, 101, '2026-11-11', 'Heart Pain', 2500, 'Pending', 'Scheduled'),
(1012, 12, 105, '2026-11-12', 'Child Fever', 1200, 'Paid', 'Completed'),
(1013, 13, 106, '2026-11-13', 'Cold', 650, 'Paid', 'Completed'),
(1014, 14, 102, '2026-11-14', 'Nerve Pain', 2100, 'Pending', 'Scheduled'),
(1015, 15, 101, '2026-11-15', 'Heart Test', 3000, 'Paid', 'Completed'),
(1016, 16, 104, '2026-11-16', 'Rash', 950, 'Paid', 'Completed'),
(1017, 17, 103, '2026-11-17', 'Joint Pain', 1400, 'Pending', 'Scheduled'),
(1018, 18, 105, '2026-11-18', 'Child Checkup', 1000, 'Paid', 'Completed'),
(1019, 19, 106, '2026-11-19', 'Viral Fever', 800, 'Pending', 'Scheduled'),
(1020, 20, 102, '2026-11-20', 'Neurology Test', 2300, 'Paid', 'Completed');

-- VERIFY TABLE DATA
SELECT * FROM Doctors;
SELECT * FROM Patients;
SELECT * FROM Appointments;

-- VIEW PRACTICE QUERIES

-- 1. CREATE SIMPLE VIEW
CREATE VIEW V_Patient_Report AS
SELECT PatientID, PatientName, Age, Gender, City
FROM Patients;

SELECT * FROM V_Patient_Report;

-- 2. DISPLAY ONLY FEMALE PATIENTS
CREATE VIEW V_FEMALE_Patients AS
SELECT PatientName, Age, City
FROM Patients
WHERE Gender = 'Female';

SELECT * FROM V_FEMALE_Patients;

-- 3. CREATE DOCTOR VIEW
CREATE VIEW V_Doctor_Report AS
SELECT DoctorID, DoctorName, Specialization, ConsultationFee
FROM Doctors;

SELECT * FROM V_Doctor_Report;

-- 4. CREATE APPOINTMENT VIEW
CREATE VIEW V_Appointment_Report AS
SELECT AppointmentID, PatientID, DoctorID,
       AppointmentDate, Diagnosis, BillAmount
FROM Appointments;

SELECT * FROM V_Appointment_Report;

-- 5. CREATE COMPLEX VIEW USING JOIN
CREATE VIEW V_Patient_Doctor_Report AS
SELECT
    A.AppointmentID,
    P.PatientName,
    D.DoctorName,
    D.Specialization,
    A.Diagnosis,
    A.AppointmentDate,
    A.BillAmount
FROM Appointments A
INNER JOIN Patients P
ON A.PatientID = P.PatientID
INNER JOIN Doctors D
ON A.DoctorID = D.DoctorID;

SELECT * FROM V_Patient_Doctor_Report;

-- 6. DISPLAY PATIENTS FROM HYDERABAD
SELECT * FROM V_Patient_Report
WHERE City = 'Hyderabad';

-- 7. DISPLAY PATIENTS ABOVE 40 YEARS
SELECT * FROM V_Patient_Report
WHERE Age > 40;

-- 8. DISPLAY DOCTORS WITH CONSULTATION FEE ABOVE 600
SELECT * FROM V_Doctor_Report
WHERE ConsultationFee > 600;

-- 9. DISPLAY COMPLETED APPOINTMENTS
SELECT * FROM V_Patient_Doctor_Report
WHERE AppointmentID IN
(
    SELECT AppointmentID
    FROM Appointments
    WHERE AppointmentStatus = 'Completed'
);

-- 10. DISPLAY APPOINTMENTS WITH BILL ABOVE 1500
SELECT * FROM V_Patient_Doctor_Report
WHERE BillAmount > 1500;

-- 11. CREATE DEPARTMENT-WISE REPORT
CREATE VIEW V_Department_Report AS
SELECT
    Department,
    COUNT(*) AS TotalDoctors,
    AVG(ConsultationFee) AS AverageFee
FROM Doctors
GROUP BY Department;

SELECT * FROM V_Department_Report;

-- 12. CREATE DOCTOR APPOINTMENT STATISTICS
CREATE VIEW V_Doctor_Statistics AS
SELECT
    D.DoctorName,
    COUNT(A.AppointmentID) AS TotalAppointments,
    SUM(A.BillAmount) AS TotalRevenue,
    AVG(A.BillAmount) AS AverageBill
FROM Doctors D
LEFT JOIN Appointments A
ON D.DoctorID = A.DoctorID
GROUP BY D.DoctorID, D.DoctorName;

SELECT * FROM V_Doctor_Statistics;

-- 13. CREATE PAID BILL REPORT
CREATE VIEW V_Paid_Bills AS
SELECT
    AppointmentID,
    PatientID,
    BillAmount,
    PaymentStatus
FROM Appointments
WHERE PaymentStatus = 'Paid';

SELECT * FROM V_Paid_Bills;

-- 14. CREATE CITY-WISE PATIENT COUNT
CREATE VIEW V_Patient_Count AS
SELECT
    City,
    COUNT(*) AS TotalPatients
FROM Patients
GROUP BY City;

SELECT * FROM V_Patient_Count;

-- 15. CREATE APPOINTMENT STATUS REPORT
CREATE VIEW V_Appointment_Status AS
SELECT
    AppointmentStatus,
    COUNT(*) AS TotalAppointments
FROM Appointments
GROUP BY AppointmentStatus;

SELECT * FROM V_Appointment_Status;

-- 16. DISPLAY PAID BILLS ABOVE 1000
SELECT * FROM V_Paid_Bills
WHERE BillAmount > 1000;

-- 17. DISPLAY DOCTORS WITH MORE THAN 2 APPOINTMENTS
SELECT * FROM V_Doctor_Statistics
WHERE TotalAppointments > 2;

-- 18. DISPLAY CITIES HAVING MORE THAN 3 PATIENTS
SELECT * FROM V_Patient_Count
WHERE TotalPatients > 3;

-- 19. REPLACE AN EXISTING VIEW
CREATE OR REPLACE VIEW V_Patient_Report AS
SELECT PatientID, PatientName, Age, Gender, City, BloodGroup
FROM Patients;

SELECT * FROM V_Patient_Report;

-- 20. DISPLAY ALL CREATED VIEWS
SHOW FULL TABLES
WHERE Table_type = 'VIEW';

-- ADDITIONAL VIEW MANAGEMENT

-- DISPLAY VIEW DEFINITION
SHOW CREATE VIEW V_Patient_Report;

-- DROP A VIEW
DROP VIEW IF EXISTS V_FEMALE_Patients;
