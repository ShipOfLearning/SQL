/*============================================================
SHIP OF LEARNING
Topic       : Find Employees With the Same Salary
==========================================================*/
SELECT * FROM dbo.Employees;

/*==========================================================
  SOLUTION 1 - RECOMMENDED
  Using EXISTS with a correlated subquery
==========================================================*/
SELECT
    E.EmployeeID,
    E.EmployeeName,
    E.Salary
FROM dbo.Employees E
WHERE EXISTS
(
    SELECT 1
    FROM dbo.Employees E2
    WHERE E2.Salary = E.Salary
      AND E2.EmployeeID <> E.EmployeeID
)
ORDER BY
    E.Salary,
    E.EmployeeID;


/*==========================================================
  SOLUTION 2 - ALTERNATIVE
  Using GROUP BY, HAVING and JOIN
==========================================================*/
WITH DuplicateSalaries AS
(
    SELECT
        Salary
    FROM dbo.Employees
    GROUP BY Salary
    HAVING COUNT(*) > 1
)
SELECT
    E.EmployeeID,
    E.EmployeeName,
    E.Salary
FROM dbo.Employees E
INNER JOIN DuplicateSalaries D
    ON E.Salary = D.Salary
ORDER BY
    E.Salary,
    E.EmployeeID;


/*==========================================================
  SOLUTION 3 - ALTERNATIVE
  Using COUNT() OVER()
==========================================================*/
WITH SalaryCounts AS
(
    SELECT
        EmployeeID,
        EmployeeName,
        Salary,
        COUNT(*) OVER
        (
            PARTITION BY Salary
        ) AS SalaryCount
    FROM dbo.Employees
)
SELECT
    EmployeeID,
    EmployeeName,
    Salary
FROM SalaryCounts
WHERE SalaryCount > 1
ORDER BY
    Salary,
    EmployeeID;

