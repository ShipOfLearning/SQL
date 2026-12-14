/*============================================================
SHIP OF LEARNING
Topic: Calculate Completed Orders Ratio
Technology: Microsoft SQL Server 2022
Company: General SQL Interview-Style Question

Business Requirement:
Calculate completed orders / total orders
for every sales representative.

Business Rule:
All orders count toward total orders.
Only Completed orders count as completed orders.
============================================================
  STEP 1: CLEANUP
============================================================*/
DROP TABLE IF EXISTS dbo.Orders;
DROP TABLE IF EXISTS dbo.SalesReps;

/*============================================================
  STEP 2: CREATE SALES REPRESENTATIVES TABLE
============================================================*/
CREATE TABLE dbo.SalesReps
(
    SalesRepID INT PRIMARY KEY,
    SalesRepName VARCHAR(100) NOT NULL
);

/*============================================================
  STEP 3: CREATE ORDERS TABLE
============================================================*/
CREATE TABLE dbo.Orders
(
    OrderID INT PRIMARY KEY,
    SalesRepID INT NOT NULL,
    OrderDate DATE NOT NULL,
    Status VARCHAR(20) NOT NULL,

    CONSTRAINT FK_Orders_SalesReps
        FOREIGN KEY (SalesRepID)
        REFERENCES dbo.SalesReps(SalesRepID),

    CONSTRAINT CK_Orders_Status
        CHECK (Status IN ('Completed', 'Pending', 'Cancelled'))
);

/*============================================================
  STEP 4: INSERT SALES REPRESENTATIVES
============================================================*/
INSERT INTO dbo.SalesReps
    (SalesRepID, SalesRepName)
VALUES
    (101, 'Alice'),
    (102, 'Bob'),
    (103, 'Carol'),
    (104, 'David');

/*============================================================
  STEP 5: INSERT SAMPLE ORDERS

  Alice: 5 orders, 3 completed
  Bob:   3 orders, 1 completed
  Carol: 2 orders, 0 completed
  David: 0 orders
============================================================*/
INSERT INTO dbo.Orders
    (OrderID, SalesRepID, OrderDate, Status)
VALUES
    -- Alice
    (1, 101, '2026-01-01', 'Completed'),
    (2, 101, '2026-01-02', 'Completed'),
    (3, 101, '2026-01-03', 'Completed'),
    (4, 101, '2026-01-04', 'Pending'),
    (5, 101, '2026-01-05', 'Cancelled'),

    -- Bob
    (6, 102, '2026-01-06', 'Completed'),
    (7, 102, '2026-01-07', 'Pending'),
    (8, 102, '2026-01-08', 'Cancelled'),

    -- Carol
    (9, 103, '2026-01-09', 'Pending'),
    (10, 103, '2026-01-10', 'Cancelled');

/*============================================================
  STEP 6: PREVIEW SAMPLE DATA
============================================================*/
SELECT *
FROM dbo.SalesReps;

SELECT *
FROM dbo.Orders
ORDER BY OrderID;


