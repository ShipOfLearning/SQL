/*=========================================================
Ship of Learning
Topic: Find Departments Without Active Project Assignments
=========================================================*/
SELECT * FROM dbo.Departments;
SELECT * FROM dbo.Employees;
SELECT * FROM dbo.Projects;
SELECT * FROM dbo.EmployeeProjects;

SELECT
	D.DepartmentID,D.DepartmentName
FROM Departments D
WHERE NOT EXISTS
(
SELECT
	1
FROM Employees E
JOIN EmployeeProjects EP
ON E.EmployeeID = EP.EmployeeID
JOIN Projects P
ON EP.ProjectID = P.ProjectID
WHERE
	D.DepartmentID = E.DepartmentID AND
	P.IsActive = 1
	)