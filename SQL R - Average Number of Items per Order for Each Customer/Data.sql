/*==========================================================
SHIP OF LEARNING
Topic: Average Number of Items per Order for Each Customer
Platform: Microsoft SQL Server 2022
Company: General SQL Interview-Style Question

BUSINESS REQUIREMENT:
Calculate the average number of physical items purchased
per order for every customer.

ASSUMPTION:
One item means one physical unit (Quantity).
==========================================================
-- STEP 1: CLEANUP
==========================================================*/
DROP TABLE IF EXISTS dbo.OrderItems;
DROP TABLE IF EXISTS dbo.Customers;

/*==========================================================
-- STEP 2: CREATE CUSTOMERS TABLE
==========================================================*/
CREATE TABLE dbo.Customers
(
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL
);

/*==========================================================
-- STEP 3: CREATE ORDER ITEMS TABLE
==========================================================*/
CREATE TABLE dbo.OrderItems
(
    OrderItemID INT PRIMARY KEY,
    OrderID INT NOT NULL,
    CustomerID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL CHECK (Quantity > 0),

    CONSTRAINT FK_OrderItems_Customers
        FOREIGN KEY (CustomerID)
        REFERENCES dbo.Customers(CustomerID)
);

/*==========================================================
-- STEP 4: INSERT CUSTOMERS
==========================================================*/
INSERT INTO dbo.Customers
    (CustomerID, CustomerName)
VALUES
    (1, 'Rahul'),
    (2, 'Priya'),
    (3, 'Amit'),
    (4, 'Neha');

/*==========================================================
-- STEP 5: INSERT ORDER ITEMS
==========================================================*/
INSERT INTO dbo.OrderItems
    (OrderItemID, OrderID, CustomerID, ProductID, Quantity)
VALUES
    -- Rahul: Order 101 = 5 items
    (1, 101, 1, 1, 2),
    (2, 101, 1, 2, 3),

    -- Rahul: Order 102 = 4 items
    (3, 102, 1, 1, 4),

    -- Rahul: Order 103 = 4 items
    (4, 103, 1, 3, 2),
    (5, 103, 1, 4, 2),

    -- Priya: Order 201 = 3 items
    (6, 201, 2, 1, 1),
    (7, 201, 2, 2, 2),

    -- Priya: Order 202 = 3 items
    (8, 202, 2, 3, 3),

    -- Amit: Order 301 = 6 items
    (9, 301, 3, 1, 4),
    (10, 301, 3, 2, 2);

/*==========================================================
-- STEP 6: PREVIEW SAMPLE DATA
==========================================================*/
SELECT *
FROM dbo.Customers;

SELECT *
FROM dbo.OrderItems
ORDER BY CustomerID, OrderID;

/*==========================================================
-- STEP 7: SOLUTION 1 - RECOMMENDED
==========================================================*/
WITH OrderSummary AS
(
    SELECT
        OrderID,
        CustomerID,
        SUM(Quantity) AS TotalItems
    FROM dbo.OrderItems
    GROUP BY
        OrderID,
        CustomerID
)
SELECT
    C.CustomerID,
    C.CustomerName,
    CAST(
        AVG(CAST(OS.TotalItems AS DECIMAL(10,2)))
        AS DECIMAL(10,2)
    ) AS AverageItemsPerOrder
FROM dbo.Customers AS C
LEFT JOIN OrderSummary AS OS
    ON C.CustomerID = OS.CustomerID
GROUP BY
    C.CustomerID,
    C.CustomerName
ORDER BY
    C.CustomerID;

/*==========================================================
-- STEP 8: VALIDATION - ORDER LEVEL TOTALS
==========================================================*/
SELECT
    CustomerID,
    OrderID,
    SUM(Quantity) AS TotalItems
FROM dbo.OrderItems
GROUP BY
    CustomerID,
    OrderID
ORDER BY
    CustomerID,
    OrderID;
