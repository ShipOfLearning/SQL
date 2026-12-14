/*========================================================
Ship of Learning
Topic: Find All Descendants of a Specified Category
========================================================*/
SELECT * FROM dbo.Categories ORDER BY CategoryID;

;WITH RCTE AS
(
	SELECT
		CategoryID,CategoryName,ParentCategoryID,
		CAST('/' + CONVERT(varchar(20),CategoryID) + '/'
			AS VARCHAR(MAX))
		AS CP
	FROM Categories
	WHERE ParentCategoryID IS NULL
	UNION ALL
	SELECT 
		C.CategoryID,C.CategoryName,C.ParentCategoryID,
		CAST(CP + CONVERT(varchar(20),C.CategoryID)
			AS VARCHAR(MAX))
	FROM Categories C
	JOIN RCTE R
	ON C.ParentCategoryID = R.CategoryID
)
SELECT
	*
FROM RCTE