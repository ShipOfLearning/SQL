/*==========================================================
  SHIP OF LEARNING
  Topic: Calculate the Percentage of Registered Customers
         Who Completed Their First Purchase Within 7 Days
==========================================================*/
SELECT * FROM Orders;
SELECT * FROM Customers;

;WITH CUST_FIRST_PURCH AS
(
SELECT
    CustomerID,MIN(OrderDate) CUST_FIRST_PUR
FROM Orders
GROUP BY CustomerID
), CTE AS
(
SELECT
    --C.CustomerID,C1.CUST_FIRST_PUR,
    COUNT(C.CustomerID) TCC,
    SUM(CASE WHEN C1.CUST_FIRST_PUR >= C.RegistrationDate AND C1.CUST_FIRST_PUR <= DATEADD(DAY,7,C.RegistrationDate) THEN
        1
    ELSE    
        0
    END) AS CUST_PUCH_WITH_7_DAYS
FROM Customers C
LEFT JOIN CUST_FIRST_PURCH C1
ON C.CustomerID = C1.CustomerID
)
SELECT
    *, CAST(CUST_PUCH_WITH_7_DAYS * 100 / NULLIF(TCC,0) AS numeric(6,2)) AS PERC
FROM CTE