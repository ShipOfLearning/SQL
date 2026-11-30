/*============================================================
SHIP OF LEARNING : SQL INTERVIEW QUESTION
TOPIC: Assign Percentile Ranks to Employees 
			Based on Performance Scores
============================================================*/
SELECT * FROM Employees

SELECT
	EmployeeName,Department,PerformanceScore,
	PERCENT_RANK() OVER
	(	
		PARTITION BY Department
		ORDER BY PerformanceScore
	) RN
FROM Employees
ORDER BY PerformanceScore