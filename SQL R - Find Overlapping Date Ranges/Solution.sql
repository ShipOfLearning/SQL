/*=========================================================
SHIP OF LEARNING
Topic: Find Overlapping Date Ranges
       for the Same Employee's Leave Requests
=========================================================*/
SELECT * FROM EmployeeLeaves

SELECT
    E1.EmployeeID,
    E1.RequestID,E2.RequestID,
    E1.StartDate, E1.EndDate,
    E2.StartDate, E2.EndDate
FROM EmployeeLeaves E1
JOIN EmployeeLeaves E2
ON E1.EmployeeID = E2.EmployeeID
    AND E1.RequestID < E2.RequestID
WHERE
    E1.StartDate <= E2.EndDate AND
        E2.StartDate <= E1.EndDate
