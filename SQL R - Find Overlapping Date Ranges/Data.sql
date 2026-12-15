/*=========================================================
SHIP OF LEARNING
Topic: Find Overlapping Date Ranges
       for the Same Employee's Leave Requests
Platform: Microsoft SQL Server 2022
Company: General SQL Interview-Style Question
===========================================================
-- 1. CLEANUP
=========================================================*/
DROP TABLE IF EXISTS dbo.EmployeeLeaves;

/*=========================================================
-- 2. CREATE TABLE
=========================================================*/
CREATE TABLE dbo.EmployeeLeaves
(
    RequestID   INT PRIMARY KEY,
    EmployeeID  INT NOT NULL,
    StartDate   DATE NOT NULL,
    EndDate     DATE NOT NULL,

    CONSTRAINT CK_EmployeeLeaves_DateRange
        CHECK (StartDate <= EndDate)
);

/*=========================================================
-- 3. INSERT SAMPLE DATA
=========================================================*/
INSERT INTO dbo.EmployeeLeaves
    (RequestID, EmployeeID, StartDate, EndDate)
VALUES
    -- Employee 1
    (101, 1, '2026-01-01', '2026-01-05'),
    (102, 1, '2026-01-04', '2026-01-08'),
    (103, 1, '2026-01-05', '2026-01-10'),
    (104, 1, '2026-01-11', '2026-01-12'),
    (105, 1, '2026-01-08', '2026-01-11'),

    -- Employee 2: Single-day boundary overlap
    (106, 2, '2026-01-03', '2026-01-06'),
    (107, 2, '2026-01-06', '2026-01-09'),

    -- Employee 3: Consecutive but non-overlapping
    (108, 3, '2026-02-01', '2026-02-03'),
    (109, 3, '2026-02-04', '2026-02-05');

/*=========================================================
-- 4. PREVIEW SAMPLE DATA
=========================================================*/
SELECT *
FROM dbo.EmployeeLeaves
ORDER BY EmployeeID, StartDate;


