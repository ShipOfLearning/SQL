/*=========================================================
SHIP OF LEARNING
TOPIC: Find Employees Whose Names Have the Same
       First and Last Character
PLATFORM: Microsoft SQL Server 2022
=========================================================*/
-- STEP 1: CLEANUP
DROP TABLE IF EXISTS Employees;

/*=========================================================
-- STEP 2: CREATE TABLE
=========================================================*/
CREATE TABLE Employees
(
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100) NULL
);

/*=========================================================
-- STEP 3: INSERT SAMPLE DATA
=========================================================*/
INSERT INTO Employees (EmployeeID, EmployeeName)
VALUES
(1,  'Ava'),
(2,  'Nitin'),
(3,  'Rahul'),
(4,  'Level'),
(5,  'John'),
(6,  'X'),
(7,  'Anita'),
(8,  'Robert'),
(9,  'Madam'),
(10, 'Aria'),
(11, NULL),
(12, ''),
(13, '   '),
(14, '  Bob  '),
(15, 'David');

/*=========================================================
-- STEP 4: PREVIEW DATA
=========================================================*/
SELECT *
FROM Employees
ORDER BY EmployeeID;