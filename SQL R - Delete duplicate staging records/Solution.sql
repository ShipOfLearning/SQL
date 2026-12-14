/*============================================================
Ship of Learning
Topic: Delete Duplicate Staging Records Using Priority
       and Timestamp
============================================================*/
SELECT * FROM CustomerStaging

BEGIN TRAN
;WITH CTE AS
(
SELECT
    StagingRecordID,BusinessKey,SourceSystem,
    SourcePriority,UpdatedAt,
    ROW_NUMBER() OVER
    (
       PARTITION BY  BusinessKey
       ORDER BY SourcePriority, UpdatedAt DESC,
       StagingRecordID  DESC
    ) RN
FROM CustomerStaging
)
DELETE FROM CTE WHERE RN > 1
COMMIT TRAN
SELECT * FROM CustomerStaging