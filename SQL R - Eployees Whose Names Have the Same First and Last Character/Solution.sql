/*=========================================================
-- SHIP OF LEARNING
-- TOPIC: Find Employees Whose Names Have the Same
--        First and Last Character
=========================================================*/
SELECT * FROM Employees

SELECT
	*
FROM Employees
WHERE
	RIGHT(EmployeeName,1) = LEFT(EmployeeName,1)
	AND LEN(EmployeeName) > 0