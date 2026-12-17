/*============================================================
SHIP OF LEARNING
Topic       : Find Employees With the Same Salary
Technology  : Microsoft SQL Server 2022
Difficulty  : Intermediate
Attribution : General SQL interview-style question
============================================================
PROBLEM:
Find all employees whose salary is shared by at least
one other employee.

Expected grain:
One row per qualifying employee.
============================================================
  1. CLEANUP
==========================================================*/
DROP TABLE IF EXISTS dbo.Employees;

/*==========================================================
  2. CREATE TABLE
==========================================================*/
CREATE TABLE dbo.Employees
(
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50) NOT NULL,
    Salary DECIMAL(10,2) NOT NULL
);

/*==========================================================
  3. INSERT SAMPLE DATA
==========================================================*/
INSERT INTO dbo.Employees
(
    EmployeeID,
    EmployeeName,
    Salary
)
VALUES
(1, 'Aarav',  60000.00),
(2, 'Diya',   75000.00),
(3, 'Kabir',  60000.00),
(4, 'Meera',  90000.00),
(5, 'Rohan',  75000.00),
(6, 'Sara',   60000.00),
(7, 'Vivaan', 85000.00);

/*==========================================================
  4. PREVIEW SAMPLE DATA
==========================================================*/
SELECT
    EmployeeID,
    EmployeeName,
    Salary
FROM dbo.Employees
ORDER BY EmployeeID;



