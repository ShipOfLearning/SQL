/*=========================================================
SHIP OF LEARNING
SQL INTERVIEW PRACTICE
=========================================================

Topic:
Identify Orders That Contain the Same Product
More Than Once as Separate Line Items

Technology: Microsoft SQL Server 2022
Company Attribution: General SQL Interview-Style Question

=========================================================
1. CLEANUP
=========================================================*/
DROP TABLE IF EXISTS dbo.OrderLineItems;


/*=========================================================
2. CREATE TABLE
=========================================================*/
CREATE TABLE dbo.OrderLineItems
(
    LineItemID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID    INT NOT NULL,
    ProductID  INT NOT NULL,
    Quantity   INT NOT NULL,
    UnitPrice  DECIMAL(10,2) NOT NULL,

    CONSTRAINT CK_OrderLineItems_Quantity
        CHECK (Quantity > 0),

    CONSTRAINT CK_OrderLineItems_UnitPrice
        CHECK (UnitPrice >= 0)
);


/*=========================================================
3. INSERT SAMPLE DATA
=========================================================*/
INSERT INTO dbo.OrderLineItems
(
    OrderID,
    ProductID,
    Quantity,
    UnitPrice
)
VALUES
-- Order 1001: Product 501 appears twice
(1001, 501, 2, 100.00),
(1001, 502, 1, 250.00),
(1001, 501, 3, 100.00),

-- Order 1002: No repeated products
(1002, 501, 1, 100.00),
(1002, 503, 2, 150.00),

-- Order 1003: Product 504 appears three times
(1003, 504, 1, 300.00),
(1003, 504, 2, 300.00),
(1003, 504, 1, 300.00),

-- Order 1004: Product 505 appears twice
(1004, 505, 1, 450.00),
(1004, 506, 2, 200.00),
(1004, 505, 2, 450.00),

-- Order 1005: Multiple products, no repetition
(1005, 507, 1, 120.00),
(1005, 508, 1, 180.00);


/*=========================================================
4. PREVIEW SAMPLE DATA
=========================================================*/
SELECT
    LineItemID,
    OrderID,
    ProductID,
    Quantity,
    UnitPrice
FROM dbo.OrderLineItems
ORDER BY
    OrderID,
    LineItemID;

