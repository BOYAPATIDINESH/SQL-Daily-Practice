-- 1. CREATE DATABASE

CREATE DATABASE NEXORA_DB;

USE NEXORA_DB;

--  CREATE TEAMS TABLE

CREATE TABLE Teams
(
    TeamID INT PRIMARY KEY,
    TeamName VARCHAR(50) NOT NULL,
    TeamLocation VARCHAR(50),
    TeamLeader VARCHAR(50)
);

--  CREATE PROJECTS TABLE

CREATE TABLE Projects
(
    ProjectID INT PRIMARY KEY,
    ProjectName VARCHAR(100) NOT NULL,
    ProjectType VARCHAR(50),
    ProjectBudget DECIMAL(12,2),
    TeamID INT,

    FOREIGN KEY (TeamID)
    REFERENCES Teams(TeamID)
);

--  CREATE STAFF TABLE

CREATE TABLE Staff
(
    StaffID INT PRIMARY KEY,
    StaffName VARCHAR(50) NOT NULL,
    Age INT,
    Gender VARCHAR(10),
    Salary DECIMAL(10,2),
    TeamID INT,
    ProjectID INT,
    ManagerID INT,

    FOREIGN KEY (TeamID)
    REFERENCES Teams(TeamID),

    FOREIGN KEY (ProjectID)
    REFERENCES Projects(ProjectID),

    FOREIGN KEY (ManagerID)
    REFERENCES Staff(StaffID)
);

-- 5. INSERT TEAM RECORDS

INSERT INTO Teams
(
    TeamID,
    TeamName,
    TeamLocation,
    TeamLeader
)
VALUES
(1, 'Software Development', 'Hyderabad', 'Aarav'),
(2, 'Data Analytics', 'Pune', 'Ishita'),
(3, 'Cyber Security', 'Bangalore', 'Kabir'),
(4, 'Customer Support', 'Chennai', 'Meera'),
(5, 'Research and Development', 'Delhi', 'Rohan');

-- 6. INSERT PROJECT RECORDS

INSERT INTO Projects
(
    ProjectID,
    ProjectName,
    ProjectType,
    ProjectBudget,
    TeamID
)
VALUES
(301, 'Project Orion', 'Web Application', 850000, 1),
(302, 'Project Atlas', 'Data Analytics', 650000, 2),
(303, 'Project Sentinel', 'Cyber Security', 950000, 3),
(304, 'Project Connect', 'Customer Support', 450000, 4),
(305, 'Project Nova', 'Research', 1200000, 5);

-- 7. INSERT STAFF RECORDS

INSERT INTO Staff
(
    StaffID,
    StaffName,
    Age,
    Gender,
    Salary,
    TeamID,
    ProjectID,
    ManagerID
)
VALUES
(201, 'Aarav', 35, 'Male', 95000, 1, 301, NULL),
(202, 'Ishita', 32, 'Female', 85000, 2, 302, 201),
(203, 'Kabir', 34, 'Male', 90000, 3, 303, 201),
(204, 'Meera', 30, 'Female', 70000, 1, 301, 202),
(205, 'Rohan', 31, 'Male', 72000, 2, 302, 202),
(206, 'Tara', 29, 'Female', 68000, 3, 303, 203),
(207, 'Aditya', 26, 'Male', 45000, 1, 301, 204),
(208, 'Nisha', 25, 'Female', 42000, 1, 301, 204),
(209, 'Varun', 27, 'Male', 48000, 2, 302, 205),
(210, 'Sana', 24, 'Female', 40000, 2, 302, 205),
(211, 'Dev', 28, 'Male', 50000, 3, 303, 206),
(212, 'Riya', 23, 'Female', 38000, 3, 303, 206),
(213, 'Kunal', 30, 'Male', 65000, 4, 304, 203),
(214, 'Aisha', 26, 'Female', 44000, 4, 304, 203),
(215, 'Neil', 25, 'Male', 46000, 1, 301, 202),
(216, 'Pallavi', 24, 'Female', 39000, 2, 302, 202),
(217, 'Yash', 27, 'Male', 47000, 1, 301, 204),
(218, 'Diya', 26, 'Female', 43000, 2, 302, 205),
(219, 'Siddharth', 28, 'Male', 52000, 3, 303, 206),
(220, 'Ananya', 23, 'Female', 36000, NULL, NULL, 213);


-- 8. DISPLAY ALL TABLE RECORDS

SELECT * FROM Staff;
SELECT * FROM Teams;
SELECT * FROM Projects;

--  INNER JOIN
-- FIND STAFF WITH THEIR TEAM DETAILS

SELECT
    S.StaffID,
    S.StaffName,
    T.TeamName,
    T.TeamLocation
FROM Staff AS S
INNER JOIN Teams AS T
ON S.TeamID = T.TeamID;

--  LEFT JOIN
-- DISPLAY ALL STAFF WITH TEAM DETAILS

SELECT
    S.StaffID,
    S.StaffName,
    T.TeamName
FROM Staff AS S
LEFT JOIN Teams AS T
ON S.TeamID = T.TeamID;

--  RIGHT JOIN
-- DISPLAY ALL TEAMS WITH STAFF DETAILS

SELECT
    S.StaffID,
    S.StaffName,
    T.TeamName
FROM Staff AS S
RIGHT JOIN Teams AS T
ON S.TeamID = T.TeamID;

--  FULL OUTER JOIN
-- DISPLAY ALL STAFF AND ALL TEAMS

SELECT
    S.StaffID,
    S.StaffName,
    T.TeamName
FROM Staff AS S
LEFT JOIN Teams AS T
ON S.TeamID = T.TeamID

UNION

SELECT
    S.StaffID,
    S.StaffName,
    T.TeamName
FROM Staff AS S
RIGHT JOIN Teams AS T
ON S.TeamID = T.TeamID;

--  CROSS JOIN
-- COMBINE ALL STAFF WITH ALL PROJECTS

SELECT
    S.StaffName,
    P.ProjectName
FROM Staff AS S
CROSS JOIN Projects AS P;

--  SELF JOIN
-- FIND MANAGER AND STAFF RELATIONSHIPS

SELECT
    S.StaffID,
    S.StaffName AS 'Staff Name',
    M.StaffName AS 'Manager Name'
FROM Staff AS S
LEFT JOIN Staff AS M
ON S.ManagerID = M.StaffID;

--  FIND STAFF WORKING UNDER AARAV

SELECT
    S.StaffName AS 'Staff Name',
    M.StaffName AS 'Manager Name'
FROM Staff AS S
INNER JOIN Staff AS M
ON S.ManagerID = M.StaffID
WHERE M.StaffName = 'Aarav';

--  FIND STAFF WITHOUT MANAGERS

SELECT
    StaffID,
    StaffName,
    ManagerID
FROM Staff
WHERE ManagerID IS NULL;

--  COUNT STAFF UNDER EACH MANAGER

SELECT
    M.StaffName AS 'Manager Name',
    COUNT(S.StaffID) AS 'Total Staff'
FROM Staff AS M
INNER JOIN Staff AS S
ON M.StaffID = S.ManagerID
GROUP BY
    M.StaffID,
    M.StaffName;

--  FIND STAFF WITHOUT ANY TEAM

SELECT
    S.StaffID,
    S.StaffName,
    T.TeamName
FROM Staff AS S
LEFT JOIN Teams AS T
ON S.TeamID = T.TeamID
WHERE S.TeamID IS NULL;

-- FIND TEAMS WITHOUT STAFF

SELECT
    T.TeamID,
    T.TeamName
FROM Teams AS T
LEFT JOIN Staff AS S
ON T.TeamID = S.TeamID
WHERE S.StaffID IS NULL;

-- FIND STAFF WORKING ON PROJECT ORION

SELECT
    S.StaffName,
    P.ProjectName,
    P.ProjectBudget
FROM Staff AS S
INNER JOIN Projects AS P
ON S.ProjectID = P.ProjectID
WHERE P.ProjectName = 'Project Orion';

--  DISPLAY STAFF, TEAM AND PROJECT DETAILS

SELECT
    S.StaffID,
    S.StaffName,
    T.TeamName,
    P.ProjectName,
    P.ProjectBudget
FROM Staff AS S
LEFT JOIN Teams AS T
ON S.TeamID = T.TeamID
LEFT JOIN Projects AS P
ON S.ProjectID = P.ProjectID;

--  FIND STAFF EARNING MORE THAN THEIR MANAGERS

SELECT
    S.StaffName AS 'Staff Name',
    S.Salary AS 'Staff Salary',
    M.StaffName AS 'Manager Name',
    M.Salary AS 'Manager Salary'
FROM Staff AS S
INNER JOIN Staff AS M
ON S.ManagerID = M.StaffID
WHERE S.Salary > M.Salary;

--  FIND STAFF WORKING IN HYDERABAD

SELECT
    S.StaffName,
    T.TeamName,
    T.TeamLocation
FROM Staff AS S
INNER JOIN Teams AS T
ON S.TeamID = T.TeamID
WHERE T.TeamLocation = 'Hyderabad';

--  FIND STAFF SHARING THE SAME MANAGER

SELECT
    S1.StaffName AS 'Staff 1',
    S2.StaffName AS 'Staff 2',
    M.StaffName AS 'Manager'
FROM Staff AS S1
INNER JOIN Staff AS S2
ON S1.ManagerID = S2.ManagerID
INNER JOIN Staff AS M
ON S1.ManagerID = M.StaffID
WHERE S1.StaffID < S2.StaffID;

--  FIND STAFF WITH SALARY ABOVE 50000
-- AND DISPLAY THEIR MANAGERS

SELECT
    S.StaffName,
    S.Salary,
    M.StaffName AS 'Manager Name'
FROM Staff AS S
LEFT JOIN Staff AS M
ON S.ManagerID = M.StaffID
WHERE S.Salary > 50000;

--  FIND TOTAL STAFF IN EACH PROJECT

SELECT
    P.ProjectName,
    COUNT(S.StaffID) AS 'Total Staff'
FROM Projects AS P
LEFT JOIN Staff AS S
ON P.ProjectID = S.ProjectID
GROUP BY
    P.ProjectID,
    P.ProjectName;

--  DISPLAY STAFF, MANAGER, TEAM AND PROJECT

SELECT
    S.StaffID,
    S.StaffName AS 'Staff Name',
    M.StaffName AS 'Manager Name',
    T.TeamName,
    P.ProjectName
FROM Staff AS S
LEFT JOIN Staff AS M
ON S.ManagerID = M.StaffID
LEFT JOIN Teams AS T
ON S.TeamID = T.TeamID
LEFT JOIN Projects AS P
ON S.ProjectID = P.ProjectID;

--  FIND PROJECTS WITHOUT ASSIGNED STAFF

SELECT
    P.ProjectID,
    P.ProjectName,
    P.ProjectBudget
FROM Projects AS P
LEFT JOIN Staff AS S
ON P.ProjectID = S.ProjectID
WHERE S.StaffID IS NULL;

--  FIND STAFF WORKING ON PROJECTS
-- WITH BUDGET ABOVE 600000

SELECT
    S.StaffName,
    P.ProjectName,
    P.ProjectBudget
FROM Staff AS S
INNER JOIN Projects AS P
ON S.ProjectID = P.ProjectID
WHERE P.ProjectBudget > 600000;

--  FIND STAFF WORKING IN THE SAME TEAM
-- AND REPORTING TO THE SAME MANAGER

SELECT
    S1.StaffName AS 'Staff 1',
    S2.StaffName AS 'Staff 2',
    M.StaffName AS 'Manager Name',
    T.TeamName
FROM Staff AS S1
INNER JOIN Staff AS S2
ON S1.ManagerID = S2.ManagerID
AND S1.TeamID = S2.TeamID
INNER JOIN Staff AS M
ON S1.ManagerID = M.StaffID
INNER JOIN Teams AS T
ON S1.TeamID = T.TeamID
WHERE S1.StaffID < S2.StaffID;
