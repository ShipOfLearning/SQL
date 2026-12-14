/*========================================================
Ship of Learning
Topic: Find All Descendants of a Specified Category
Technology: Microsoft SQL Server 2022
Approach: Recursive CTE
========================================================*/
-- 1. CLEANUP
-- ========================================================

DROP TABLE IF EXISTS dbo.Categories;

-- ========================================================
-- 2. CREATE TABLE
-- ========================================================

CREATE TABLE dbo.Categories
(
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(100) NOT NULL,
    ParentCategoryID INT NULL,

    CONSTRAINT FK_Categories_Parent
        FOREIGN KEY (ParentCategoryID)
        REFERENCES dbo.Categories(CategoryID)
);

-- ========================================================
-- 3. INSERT SAMPLE DATA
-- ========================================================

INSERT INTO dbo.Categories
(
    CategoryID,
    CategoryName,
    ParentCategoryID
)
VALUES
-- Root categories
(1,  'Electronics',       NULL),
(20, 'Home & Kitchen',    NULL),

-- Electronics: Level 1
(2,  'Phones',             1),
(7,  'Laptops',            1),
(8,  'Accessories',        1),

-- Electronics: Level 2
(3,  'Smartphones',        2),
(4,  'Feature Phones',     2),
(9,  'Gaming Laptops',     7),
(10, 'Laptop Bags',        8),

-- Electronics: Level 3
(5,  'Android Phones',     3),
(6,  'iOS Phones',         3),
(11, 'Premium Gaming',     9),

-- Home & Kitchen: Level 1
(21, 'Kitchen Appliances', 20),

-- Home & Kitchen: Level 2
(22, 'Coffee Machines',    21);

-- ========================================================
-- 4. PREVIEW SAMPLE DATA
-- ========================================================

SELECT *
FROM dbo.Categories
ORDER BY CategoryID;
