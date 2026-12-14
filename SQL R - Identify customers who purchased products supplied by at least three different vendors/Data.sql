/*=========================================================
SHIP OF LEARNING
Topic: Customers Who Purchased From At Least 3 Vendors
Platform: Microsoft SQL Server 2022
Company Attribution: General SQL Interview-Style Question
=========================================================*/
-- STEP 1: CLEANUP
---------------------------------------------------------
DROP TABLE IF EXISTS dbo.PurchaseLines;
DROP TABLE IF EXISTS dbo.Customers;

---------------------------------------------------------
-- STEP 2: CREATE CUSTOMERS TABLE
---------------------------------------------------------
CREATE TABLE dbo.Customers
(
    CustomerID   INT           NOT NULL PRIMARY KEY,
    CustomerName VARCHAR(100)  NOT NULL
);

---------------------------------------------------------
-- STEP 3: CREATE PURCHASE LINES TABLE
---------------------------------------------------------
CREATE TABLE dbo.PurchaseLines
(
    PurchaseLineID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID     INT NOT NULL,
    VendorID       INT NULL,
    ProductName    VARCHAR(100) NOT NULL,

    CONSTRAINT FK_PurchaseLines_Customers
        FOREIGN KEY (CustomerID)
        REFERENCES dbo.Customers(CustomerID)
);

---------------------------------------------------------
-- STEP 4: INSERT CUSTOMERS
---------------------------------------------------------
INSERT INTO dbo.Customers
(
    CustomerID,
    CustomerName
)
VALUES
    (1, 'Rahul'),
    (2, 'Priya'),
    (3, 'Amit'),
    (4, 'Neha'),
    (5, 'Sana'),
    (6, 'Vikram');

---------------------------------------------------------
-- STEP 5: INSERT PURCHASE DATA
---------------------------------------------------------
INSERT INTO dbo.PurchaseLines
(
    CustomerID,
    VendorID,
    ProductName
)
VALUES
    -- Rahul: 3 distinct vendors
    (1, 101, 'Laptop'),
    (1, 101, 'Mouse'),
    (1, 102, 'Keyboard'),
    (1, 103, 'Monitor'),

    -- Priya: Only 2 distinct vendors
    (2, 101, 'Smartphone'),
    (2, 102, 'Charger'),
    (2, 102, 'Earphones'),

    -- Amit: 4 distinct vendors
    (3, 101, 'Tablet'),
    (3, 102, 'Mobile Cover'),
    (3, 103, 'Headphones'),
    (3, 104, 'Speaker'),

    -- Neha: Multiple purchases, but 1 vendor
    (4, 101, 'Keyboard'),
    (4, 101, 'Mouse'),
    (4, 101, 'USB Hub'),

    -- Sana: 2 known vendors and 1 unknown vendor
    (5, 101, 'Smartwatch'),
    (5, 102, 'Fitness Band'),
    (5, NULL, 'Unknown Vendor Product');

---------------------------------------------------------
-- STEP 6: PREVIEW SAMPLE DATA
---------------------------------------------------------
SELECT * FROM Customers
SELECT * FROM PurchaseLines
