/*===============================================================
SHIP OF LEARNING
SQL INTERVIEW QUESTION

TOPIC:
Assign Percentile Ranks to Employees Based on Performance Scores

DATABASE:
Microsoft SQL Server 2022

FUNCTION:
PERCENT_RANK()

PURPOSE:
Calculate relative rankings of employees based on performance scores.
===============================================================
STEP 1: DROP TABLE IF IT EXISTS
===============================================================*/

IF OBJECT_ID('dbo.Employees', 'U') IS NOT NULL
    DROP TABLE dbo.Employees;
GO


/*===============================================================
STEP 2: CREATE TABLE
===============================================================*/
CREATE TABLE dbo.Employees
(
    EmployeeID      INT           PRIMARY KEY,
    EmployeeName    VARCHAR(100)  NOT NULL,
    Department      VARCHAR(50)   NOT NULL,
    PerformanceScore DECIMAL(5,2) NOT NULL
);
GO


/*===============================================================
STEP 3: INSERT SAMPLE DATA

We have:
- Multiple departments
- Different performance scores
- Tied performance scores
===============================================================*/

INSERT INTO dbo.Employees
(
    EmployeeID,
    EmployeeName,
    Department,
    PerformanceScore
)
VALUES
(1,  'Aarav',  'IT',       95.00),
(2,  'Meera',  'IT',       90.00),
(3,  'Rahul',  'IT',       85.00),
(4,  'Neha',   'IT',       85.00),
(5,  'Karan',  'IT',       70.00),

(6,  'Priya',  'HR',       92.00),
(7,  'Arjun',  'HR',       88.00),
(8,  'Riya',   'HR',       88.00),
(9,  'Dev',    'HR',       75.00),
(10, 'Ananya', 'HR',       60.00),

(11, 'Kabir',  'Finance',  98.00),
(12, 'Isha',   'Finance',  90.00),
(13, 'Vikram', 'Finance',  90.00),
(14, 'Simran', 'Finance',  80.00),
(15, 'Om',     'Finance',  65.00);
GO


/*===============================================================
STEP 4: VIEW MASTER DATA
===============================================================*/
SELECT *
FROM dbo.Employees
ORDER BY Department, PerformanceScore DESC;
GO

