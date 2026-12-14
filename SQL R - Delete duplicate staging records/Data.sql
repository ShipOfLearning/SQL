/*============================================================
Ship of Learning
Topic: Delete Duplicate Staging Records Using Priority
       and Timestamp
Platform: Microsoft SQL Server 2022
============================================================
Business Rules:
1. Lower SourcePriority wins.
2. If priority is the same, latest UpdatedAt wins.
3. If both are equal, highest StagingRecordID wins.
4. Retain exactly one record per BusinessKey.
*/
------------------------------------------------------------
-- 1. CLEANUP
------------------------------------------------------------
DROP TABLE IF EXISTS dbo.CustomerStaging;

------------------------------------------------------------
-- 2. CREATE TABLE
------------------------------------------------------------
CREATE TABLE dbo.CustomerStaging
(
    StagingRecordID INT PRIMARY KEY,
    BusinessKey VARCHAR(20) NOT NULL,
    CustomerName VARCHAR(100) NOT NULL,
    SourceSystem VARCHAR(20) NOT NULL,
    SourcePriority INT NOT NULL,
    UpdatedAt DATETIME2(0) NOT NULL
);

------------------------------------------------------------
-- 3. INSERT SAMPLE DATA
------------------------------------------------------------
INSERT INTO dbo.CustomerStaging
(
    StagingRecordID,
    BusinessKey,
    CustomerName,
    SourceSystem,
    SourcePriority,
    UpdatedAt
)
VALUES
-- Customer C001: ERP has higher priority than CRM
(101, 'C001', 'Rahul Sharma', 'CRM',    2, '2026-12-01 10:00:00'),
(102, 'C001', 'Rahul Sharma', 'ERP',    1, '2026-12-01 09:00:00'),
(103, 'C001', 'Rahul Sharma', 'ERP',    1, '2026-12-01 11:00:00'),

-- Customer C002: CRM has higher priority than Manual
(104, 'C002', 'Priya Mehta',  'CRM',    2, '2026-12-02 12:00:00'),
(105, 'C002', 'Priya Mehta',  'Manual', 3, '2026-12-02 15:00:00'),
(106, 'C002', 'Priya Mehta',  'CRM',    2, '2026-12-02 13:00:00'),

-- Customer C003: Same priority and timestamp
(107, 'C003', 'Amit Patel',   'Manual', 3, '2026-12-03 10:00:00'),
(108, 'C003', 'Amit Patel',   'Manual', 3, '2026-12-03 10:00:00'),

-- Customer C004: Only one record
(109, 'C004', 'Neha Shah',    'ERP',    1, '2026-12-04 09:00:00');

------------------------------------------------------------
-- 4. VIEW ORIGINAL DATA
------------------------------------------------------------
SELECT *
FROM dbo.CustomerStaging
ORDER BY BusinessKey, StagingRecordID;

