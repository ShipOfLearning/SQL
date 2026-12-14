/*============================================================
Ship of Learning
Topic   : Display Full Product Hierarchy Paths
============================================================*/
SELECT * FROM Products

;WITH RCTE AS 
(
	SELECT
		ProductID,ProductName,ParentProductID,
		CAST(ProductName AS NVARCHAR(MAX)) AS FULLPATH
	FROM Products WHERE
	ParentProductID IS NULL
	UNION ALL
	SELECT
		P.ProductID,P.ProductName,P.ParentProductID,
		CAST(R.FULLPATH + '>' + P.ProductName AS NVARCHAR(MAX))
	FROM Products P
	JOIN RCTE AS R
	ON R.ProductID = P.ParentProductID
)
SELECT
* FROM RCTE
