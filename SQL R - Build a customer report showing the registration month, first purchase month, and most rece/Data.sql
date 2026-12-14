/*===============================================================
SHIP OF LEARNING
SQL INTERVIEW QUESTION

TOPIC:
Build a Customer Report Showing:
1. Registration Month
2. First Purchase Month
3. Most Recent Purchase Month

SQL SERVER: SQL Server 2022

TABLES:
1. Customers
2. Orders

BUSINESS REQUIREMENT:
Include every customer, even customers who never purchased.
===============================================================*/


/*===============================================================
1. CLEANUP - DROP TABLES IF THEY EXIST
===============================================================*/
IF OBJECT_ID('dbo.Orders', 'U') IS NOT NULL
    DROP TABLE dbo.Orders;

IF OBJECT_ID('dbo.Customers', 'U') IS NOT NULL
    DROP TABLE dbo.Customers;


/*===============================================================
2. CREATE CUSTOMERS TABLE
===============================================================*/
CREATE TABLE dbo.Customers
(
    CustomerID       INT PRIMARY KEY,
    CustomerName     VARCHAR(100) NOT NULL,
    RegistrationDate DATE NOT NULL
);


/*===============================================================
3. CREATE ORDERS TABLE
===============================================================*/
CREATE TABLE dbo.Orders
(
    OrderID     INT PRIMARY KEY,
    CustomerID  INT NOT NULL,
    OrderDate   DATE NOT NULL,
    OrderAmount DECIMAL(10,2) NOT NULL,

    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerID)
        REFERENCES dbo.Customers(CustomerID)
);

/*===============================================================
4. INSERT CUSTOMERS
===============================================================*/
INSERT INTO dbo.Customers
(
    CustomerID,
    CustomerName,
    RegistrationDate
)
VALUES
(101, 'Aarav Sharma',   '2025-01-15'),
(102, 'Priya Mehta',    '2025-02-20'),
(103, 'Rahul Verma',    '2025-03-10'),
(104, 'Sneha Patel',    '2025-04-05'),
(105, 'Kabir Shah',     '2025-05-18'),
(106, 'Ananya Gupta',   '2025-06-25');

/*===============================================================
5. INSERT ORDERS
===============================================================*/
INSERT INTO dbo.Orders
(
    OrderID,
    CustomerID,
    OrderDate,
    OrderAmount
)
VALUES
(1001, 101, '2025-02-10', 1500.00),
(1002, 101, '2025-04-15', 2200.00),
(1003, 101, '2025-10-20', 1800.00),

(1004, 102, '2025-03-05',  900.00),
(1005, 102, '2025-07-12', 1200.00),

(1006, 103, '2025-03-20', 3000.00),
(1007, 103, '2025-06-18', 2500.00),
(1008, 103, '2025-09-22', 1800.00),

(1009, 104, '2025-05-10', 1000.00),

(1010, 105, '2025-06-01',  700.00),
(1011, 105, '2025-08-15', 1500.00);

/*===============================================================
6. VERIFY MASTER DATA
===============================================================*/

SELECT *
FROM dbo.Customers
ORDER BY CustomerID;

SELECT *
FROM dbo.Orders
ORDER BY CustomerID, OrderDate;
