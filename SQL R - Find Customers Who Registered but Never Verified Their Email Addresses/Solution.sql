/*==========================================================
Channle : Ship of Learning
Topic : Find Customers Who Registered but Never
              Verified Their Email Addresses
==========================================================*/
SELECT * FROM dbo.Customers;
SELECT * FROM dbo.EmailVerificationEvents;

SELECT
    *
FROM Customers C
WHERE NOT EXISTS
(
    SELECT 1
    FROM EmailVerificationEvents E
    WHERE
        E.CustomerID = C.CustomerID AND
            E.VerificationStatus = 'Verified'
)