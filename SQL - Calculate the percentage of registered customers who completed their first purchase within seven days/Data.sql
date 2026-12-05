/*==========================================================
  SHIP OF LEARNING
  Topic: Calculate the Percentage of Registered Customers
         Who Completed Their First Purchase Within 7 Days
  Technology: Microsoft SQL Server 2022
==========================================================*/
-- 1. CLEANUP
--==========================================================
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Customers;

--==========================================================
-- 2. CREATE CUSTOMERS TABLE
--==========================================================
CREATE TABLE Customers
(
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    RegistrationDate DATETIME2(0) NOT NULL
);

--==========================================================
-- 3. CREATE ORDERS TABLE
--==========================================================
CREATE TABLE Orders
(
    OrderID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATETIME2(0) NOT NULL,
    OrderAmount DECIMAL(10,2),

    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID)
);

--==========================================================
-- 4. INSERT CUSTOMER DATA
--==========================================================
INSERT INTO Customers
    (CustomerID, CustomerName, RegistrationDate)
VALUES
    (1, 'Amit',   '2026-01-01 10:00:00'),
    (2, 'Priya',  '2026-01-01 10:00:00'),
    (3, 'Rahul',  '2026-01-01 10:00:00'),
    (4, 'Neha',   '2026-01-01 10:00:00'),
    (5, 'Vikram', '2026-01-01 10:00:00'),
    (6, 'Sneha',  '2026-01-01 10:00:00'),
    (7, 'Karan',  '2026-01-01 10:00:00'),
    (8, 'Anjali', '2026-01-01 10:00:00'),
    (9, 'Rohit',  '2026-01-01 10:00:00'),
    (10,'Pooja',  '2026-01-01 10:00:00');

--==========================================================
-- 5. INSERT ORDER DATA
--==========================================================
INSERT INTO Orders
    (OrderID, CustomerID, OrderDate, OrderAmount)
VALUES
    -- Customer 1: First purchase within 7 days
    (101, 1, '2026-01-02 11:00:00', 1500.00),

    -- Customer 2: Exactly 7 days after registration
    (102, 2, '2026-01-08 10:00:00', 2000.00),

    -- Customer 3: First purchase after 7 days
    (103, 3, '2026-01-09 10:00:00', 2500.00),

    -- Customer 5: First purchase within 7 days
    (104, 5, '2026-01-04 12:00:00', 1800.00),

    -- Customer 6: Multiple orders
    -- Only the earliest purchase should be considered
    (105, 6, '2026-01-03 09:00:00', 1200.00),
    (106, 6, '2026-01-06 15:00:00', 3000.00),

    -- Customer 8: Purchase on registration date
    (107, 8, '2026-01-01 10:00:00', 1000.00),

    -- Customer 9: First purchase within 7 days
    (108, 9, '2026-01-07 10:00:00', 2200.00),

    -- Customer 10: First purchase after 7 days
    (109, 10, '2026-01-10 10:00:00', 3500.00);

--==========================================================
-- 6. PREVIEW SAMPLE DATA
--==========================================================
SELECT * FROM Customers ORDER BY CustomerID;
SELECT * FROM Orders ORDER BY CustomerID, OrderDate;

