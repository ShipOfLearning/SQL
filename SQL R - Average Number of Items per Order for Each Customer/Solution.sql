/*==========================================================
SHIP OF LEARNING
Topic: Average Number of Items per Order for Each Customer
==========================================================*/
SELECT * FROM dbo.OrderItems;
SELECT * FROM dbo.Customers;

;WITH CTE AS 
(
	SELECT
		OrderID,CustomerID,
		SUM(Quantity) OWQ
	FROM OrderItems
	GROUP BY
		OrderID,CustomerID
)
SELECT
	C.CustomerID,C.CustomerName,
	AVG(CAST(E.OWQ AS numeric(6,2))) AOWQ
FROM Customers C
JOIN CTE E
ON C.CustomerID = E.CustomerID
GROUP BY
	C.CustomerID,C.CustomerName