/*==============================================================
    SHIP OF LEARNING
    SQL SERVER INTERVIEW CHALLENGE

    TOPIC:
    Calculate Inventory Value by Warehouse
    Using the Latest Available Unit Cost

    SQL SERVER VERSION:
    SQL Server 2022

    TABLES:
    1. WarehouseInventory
    2. ProductCostHistory

    PURPOSE:
    Calculate warehouse-wise inventory value using
    the latest available unit cost for each product.
================================================================
    STEP 1: DROP TABLES IF THEY EXIST
==============================================================*/
IF OBJECT_ID('dbo.WarehouseInventory', 'U') IS NOT NULL
    DROP TABLE dbo.WarehouseInventory;

IF OBJECT_ID('dbo.ProductCostHistory', 'U') IS NOT NULL
    DROP TABLE dbo.ProductCostHistory;


/*==============================================================
    STEP 2: CREATE WAREHOUSE INVENTORY TABLE
==============================================================*/
CREATE TABLE dbo.WarehouseInventory
(
    WarehouseID INT NOT NULL,
    ProductID   INT NOT NULL,
    Quantity    INT NOT NULL,

    CONSTRAINT PK_WarehouseInventory
        PRIMARY KEY (WarehouseID, ProductID),

    CONSTRAINT CK_WarehouseInventory_Quantity
        CHECK (Quantity >= 0)
);

/*==============================================================
    STEP 3: CREATE PRODUCT COST HISTORY TABLE
==============================================================*/
CREATE TABLE dbo.ProductCostHistory
(
    CostID       INT NOT NULL PRIMARY KEY,
    ProductID    INT NOT NULL,
    CostDate     DATE NOT NULL,
    UnitCost     DECIMAL(10,2) NOT NULL,

    CONSTRAINT CK_ProductCostHistory_UnitCost
        CHECK (UnitCost >= 0)
);

/*==============================================================
    STEP 4: INSERT WAREHOUSE INVENTORY DATA
==============================================================*/
INSERT INTO dbo.WarehouseInventory
(
    WarehouseID,
    ProductID,
    Quantity
)
VALUES
    (1, 101, 50),
    (1, 102, 30),
    (1, 103, 20),

    (2, 101, 40),
    (2, 102, 25),
    (2, 104, 15),

    (3, 103, 10),
    (3, 104, 35);


/*==============================================================
    STEP 5: INSERT PRODUCT COST HISTORY DATA
==============================================================*/
INSERT INTO dbo.ProductCostHistory
(
    CostID,
    ProductID,
    CostDate,
    UnitCost
)
VALUES
    (1, 101, '20260101', 100.00),
    (2, 101, '20260201', 110.00),
    (3, 101, '20260301', 120.00),

    (4, 102, '20260105', 200.00),
    (5, 102, '20260215', 220.00),

    (6, 103, '20260110',  50.00),
    (7, 103, '20260310',  65.00),

    (8, 104, '20260201', 300.00),
    (9, 104, '20260315', 350.00);


/*==============================================================
    STEP 6: VERIFY MASTER DATA
==============================================================*/
SELECT *
FROM dbo.WarehouseInventory
ORDER BY WarehouseID, ProductID;


SELECT *
FROM dbo.ProductCostHistory
ORDER BY ProductID, CostDate, CostID;