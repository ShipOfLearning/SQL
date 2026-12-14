/*============================================================
SHIP OF LEARNING
Topic: Calculate the ratio of completed orders to total 
        orders for each sales representative
============================================================*/
SELECT * FROM dbo.SalesReps;
SELECT * FROM dbo.Orders;

;WITH CTE AS
(
SELECT
    S.SalesRepID,S.SalesRepName,
    COUNT(*) TOTAL_ORDER,
    SUM(CASE WHEN O.Status = 'Completed' THEN 
        1
    ELSE
        0
    END) COMPLE_ORDER
FROM SalesReps S
LEFT JOIN Orders O
ON S.SalesRepID = O.SalesRepID
GROUP BY 
     S.SalesRepID,S.SalesRepName
)
SELECT
    *,
    CAST(COMPLE_ORDER AS numeric(6,2)) / NULLIF(TOTAL_ORDER,0)
        AS RAT
FROM CTE