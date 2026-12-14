/*============================================================
Ship of Learning
Topic   : Display Full Product Hierarchy Paths
Platform: Microsoft SQL Server 2022
Concept : Recursive CTE
============================================================*/
--============================================================
-- 1. CLEANUP
--============================================================
DROP TABLE IF EXISTS dbo.Products;
GO

--============================================================
-- 2. CREATE TABLE
--============================================================
CREATE TABLE dbo.Products
(
    ProductID INT PRIMARY KEY,
    ProductName NVARCHAR(100) NOT NULL,
    ParentProductID INT NULL,

    CONSTRAINT FK_Products_Parent
        FOREIGN KEY (ParentProductID)
        REFERENCES dbo.Products(ProductID)
);
GO

--============================================================
-- 3. INSERT SAMPLE DATA
--============================================================
INSERT INTO dbo.Products
(
    ProductID,
    ProductName,
    ParentProductID
)
VALUES
-- Root categories
(1,  'Electronics', NULL),
(9,  'Home Appliances', NULL),

-- Electronics children
(2,  'Computers', 1),
(3,  'Mobiles', 1),
(4,  'Accessories', 1),

-- Computers children
(5,  'Laptops', 2),
(6,  'Desktops', 2),

-- Laptops children
(7,  'Gaming Laptops', 5),
(8,  'Business Laptops', 5),

-- Home Appliances children
(10, 'Kitchen Appliances', 9),
(11, 'Laundry Appliances', 9),

-- Kitchen Appliances children
(12, 'Refrigerators', 10),
(13, 'Microwaves', 10),
(15, 'Dishwashers', 10),

-- Laundry Appliances children
(14, 'Washing Machines', 11);
GO

--============================================================
-- 4. PREVIEW SAMPLE DATA
--============================================================
SELECT
    ProductID,
    ProductName,
    ParentProductID
FROM dbo.Products
ORDER BY ProductID;
GO

