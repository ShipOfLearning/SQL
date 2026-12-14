/*========================================================
  Ship of Learning
  Topic: Calculate the percentage of monthly sales
         completed by the 15th day of each month
========================================================*/
SELECT * FROM Sales

SELECT
    MONTH(SaleDate) SM,
    YEAR(SaleDate) SY,
    SUM(CASE WHEN DAY(SaleDate) <= 15 THEN
        Amount
    ELSE    
        0
    END) SU15,
    SUM(Amount) TS,

    (SUM(CASE WHEN DAY(SaleDate) <= 15 THEN
        Amount
    ELSE    
        0
    END) * 100) /  NULLIF(SUM(Amount),0) PERC

FROM Sales
GROUP BY
    MONTH(SaleDate),
    YEAR(SaleDate)