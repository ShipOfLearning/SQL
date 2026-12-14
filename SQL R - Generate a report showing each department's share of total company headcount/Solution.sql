/*=========================================================
Ship of Learning
Topic: Department-wise Share of Total Company Headcount
=========================================================*/
SELECT * FROM Employees
SELECT * FROM Departments

;WITH CTE AS
(
SELECT
	D.DepartmentID,D.DepartmentName,
	COUNT(
	CASE WHEN EmploymentStatus = 'Active' THEN
		EmployeeID
	END
	) DWHC
FROM Employees E
LEFT JOIN Departments D
ON E.DepartmentID = D.DepartmentID
GROUP BY D.DepartmentID,D.DepartmentName
),
CHC AS
(
	SELECT 
		DepartmentID,DepartmentName,DWHC,
		SUM(DWHC) OVER() CHC
	FROM CTE
)
SELECT
*, CAST(DWHC * 100 / NULLIF(CHC,0) AS NUMERIC(6,2)) PERC
FROM CHC