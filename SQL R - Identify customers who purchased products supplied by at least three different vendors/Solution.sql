/*=========================================================
SHIP OF LEARNING
Topic: Customers Who Purchased From At Least 3 Vendors
=========================================================*/
SELECT * FROM Customers
SELECT * FROM PurchaseLines

SELECT 
	C.CustomerID,C.CustomerName,
	COUNT(DISTINCT P.VendorID) CNT
FROM Customers C
JOIN PurchaseLines P
ON C.CustomerID = P.CustomerID
GROUP BY
	C.CustomerID,C.CustomerName
HAVING 
	COUNT(DISTINCT P.VendorID) >= 3


