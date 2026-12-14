/*===========================================================
Ship of Learning
Topic: Calculate the percentage of registered customers who
            completed their first purchase within seven days.

Technology: Microsoft SQL Server 2022
Attribution: Generic SQL Interview Question
===========================================================*/

-- ==========================================
-- 1. CLEANUP
-- ==========================================

DROP TABLE IF EXISTS dbo.Orders;
DROP TABLE IF EXISTS dbo.Customers;

-- ==========================================
-- 2. CREATE CUSTOMERS TABLE
-- ==========================================

CREATE TABLE dbo.Customers
(
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    RegistrationDate DATETIME2(0) NOT NULL
);

-- ==========================================
-- 3. CREATE ORDERS TABLE
-- ==========================================

CREATE TABLE dbo.Orders
(
    OrderID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATETIME2(0) NOT NULL,
    Status VARCHAR(20) NOT NULL,

    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerID)
        REFERENCES dbo.Customers(CustomerID)
);

-- ==========================================
-- 4. INSERT CUSTOMERS
-- ==========================================

INSERT INTO dbo.Customers
(
    CustomerID,
    CustomerName,
    RegistrationDate
)
VALUES
(1, 'Amit',   '2026-01-01 10:00:00'),
(2, 'Neha',   '2026-01-01 10:00:00'),
(3, 'Rahul',  '2026-01-01 10:00:00'),
(4, 'Priya',  '2026-01-01 10:00:00'),
(5, 'Karan',  '2026-01-01 10:00:00'),
(6, 'Sneha',  '2026-01-01 10:00:00'),
(7, 'Vikas',  '2026-01-01 10:00:00'),
(8, 'Pooja',  '2026-01-01 10:00:00'),
(9, 'Arjun',  '2026-01-01 10:00:00'),
(10,'Meera',  '2026-01-01 10:00:00');

-- ==========================================
-- 5. INSERT ORDERS
-- ==========================================

INSERT INTO dbo.Orders
(
    OrderID,
    CustomerID,
    OrderDate,
    Status
)
VALUES

-- Customer 1: First purchase within 7 days
(101, 1, '2026-01-03 11:00:00', 'Completed'),
(102, 1, '2026-01-05 12:00:00', 'Completed'),

-- Customer 2: First purchase exactly on day 7
(103, 2, '2026-01-08 10:00:00', 'Completed'),

-- Customer 3: First purchase after 7 days
(104, 3, '2026-01-10 10:00:00', 'Completed'),

-- Customer 4: Never purchased
-- No orders

-- Customer 5: First order cancelled,
-- but completed purchase within 7 days
(105, 5, '2026-01-02 10:00:00', 'Cancelled'),
(106, 5, '2026-01-06 10:00:00', 'Completed'),

-- Customer 6: First purchase on day 5
(107, 6, '2026-01-06 10:00:00', 'Completed'),

-- Customer 7: First purchase after 7 days
(108, 7, '2026-01-09 10:00:00', 'Completed'),

-- Customer 8: Purchase before registration
-- and a completed purchase within 7 days
(109, 8, '2025-12-30 10:00:00', 'Completed'),
(110, 8, '2026-01-07 10:00:00', 'Completed'),

-- Customer 9: First purchase within 7 days
(111, 9, '2026-01-04 10:00:00', 'Completed')

-- Customer 10: Never purchased
-- No orders


-- ==========================================
-- 6. PREVIEW SAMPLE DATA
-- ==========================================

SELECT *
FROM dbo.Customers;

SELECT *
FROM dbo.Orders;
