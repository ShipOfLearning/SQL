/*===============================================================
SHIP OF LEARNING : SQL INTERVIEW QUESTION
TOPIC:
Build a Customer Report Showing:
	1. Registration Month
	2. First Purchase Month
	3. Most Recent Purchase Month
===============================================================*/
SELECT * FROM Customers
SELECT * FROM Orders

;WITH CTE AS
(
SELECT
CustomerID, MIN(OrderDate) MIN_DATE,
MAX(OrderDate) MAX_DATE
FROM Orders
GROUP BY CustomerID
)
SELECT 
	C.CustomerID,C.CustomerName,
	CONVERT(CHAR(7),C.RegistrationDate,126) RM,
	CONVERT(CHAR(7),C1.MIN_DATE,126) AS FPD,
	CONVERT(CHAR(7),C1.MAX_DATE,126) AS RPD
FROM Customers C
LEFT JOIN CTE C1
ON C.CustomerID = C1.CustomerID
