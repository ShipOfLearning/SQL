/*============================================================
  SHIP OF LEARNING
  TOPIC: Calculate Inventory Value by Warehouse
          Using the Latest Available Unit Cost
============================================================*/
SELECT * FROM dbo.WarehouseInventory
SELECT * FROM dbo.ProductCostHistory

;WITH LATEST_COST AS
(
    SELECT
        ProductID,CostDate,UnitCost,
        ROW_NUMBER() OVER
        (
            PARTITION BY ProductID
            ORDER BY CostDate DESC, COSTID DESC
        ) RN
    FROM ProductCostHistory
)

SELECT 
    WarehouseID,
    SUM(W.Quantity * L.UnitCost) TO_VALUE
FROM LATEST_COST L
JOIN WarehouseInventory W
    ON L.ProductID = W.ProductID
    AND L.RN = 1
GROUP BY WarehouseID
