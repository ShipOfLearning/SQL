/*=========================================================
SHIP OF LEARNING
Topic: Identify Orders That Contain the Same Product
		More Than Once as Separate Line Items
=========================================================*/
SELECT * FROM OrderLineItems

SELECT
OrderID,ProductID,
COUNT(*)
FROM OrderLineItems
GROUP BY
	OrderID,ProductID
HAVING 
	COUNT(*) > 1