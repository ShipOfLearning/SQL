/*==========================================================
Channle : Ship of Learning
Topic : Find Customers Who Registered but Never
              Verified Their Email Addresses
Technology  : Microsoft SQL Server 2022
==========================================================
-- 1. CLEANUP
==========================================================*/
DROP TABLE IF EXISTS dbo.EmailVerificationEvents;
DROP TABLE IF EXISTS dbo.Customers;

/*==========================================================
-- 2. CREATE CUSTOMERS TABLE
==========================================================*/
CREATE TABLE dbo.Customers
(
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Email VARCHAR(150) NOT NULL UNIQUE,
    RegistrationDate DATE NOT NULL
);

/*==========================================================
-- 3. CREATE EMAIL VERIFICATION EVENTS TABLE
==========================================================*/
CREATE TABLE dbo.EmailVerificationEvents
(
    EventID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    VerificationStatus VARCHAR(20) NOT NULL,
    AttemptDate DATETIME2 NOT NULL,
    VerifiedAt DATETIME2 NULL,

    CONSTRAINT FK_EmailVerificationEvents_Customers
        FOREIGN KEY (CustomerID)
        REFERENCES dbo.Customers(CustomerID),

    CONSTRAINT CK_VerificationStatus
        CHECK
        (
            VerificationStatus IN
            ('Pending', 'Failed', 'Verified', 'Expired')
        ),

    CONSTRAINT CK_VerifiedAt
        CHECK
        (
            (VerificationStatus = 'Verified' AND VerifiedAt IS NOT NULL)
            OR
            (VerificationStatus <> 'Verified' AND VerifiedAt IS NULL)
        )
);

/*==========================================================
-- 4. INSERT CUSTOMERS
==========================================================*/
INSERT INTO dbo.Customers
(
    CustomerID,
    CustomerName,
    Email,
    RegistrationDate
)
VALUES
(1, 'Amit Sharma', 'amit@gmail.com', '2026-11-01'),
(2, 'Priya Patel', 'priya@gmail.com', '2026-11-02'),
(3, 'Neha Patel', 'neha@gmail.com', '2026-11-03'),
(4, 'Rahul Verma', 'rahul@gmail.com', '2026-11-04'),
(5, 'Priya Singh', 'priyasingh@gmail.com', '2026-11-05'),
(6, 'Arjun Mehta', 'arjun@gmail.com', '2026-11-06'),
(7, 'Karan Mehta', 'karan@gmail.com', '2026-11-07'),
(8, 'Sneha Joshi', 'sneha@gmail.com', '2026-11-08');

/*==========================================================
-- 5. INSERT VERIFICATION EVENTS
==========================================================*/
INSERT INTO dbo.EmailVerificationEvents
(
    EventID,
    CustomerID,
    VerificationStatus,
    AttemptDate,
    VerifiedAt
)
VALUES

-- Customer 1: Multiple attempts, none successful
(101, 1, 'Failed',  '2026-11-01 10:00:00', NULL),
(102, 1, 'Pending', '2026-11-01 11:00:00', NULL),
(103, 1, 'Failed',  '2026-11-02 09:00:00', NULL),

-- Customer 2: Successfully verified
(104, 2, 'Verified', '2026-11-02 12:00:00',
 '2026-11-02 12:05:00'),

-- Customer 3: Only failed attempt
(105, 3, 'Failed', '2026-11-03 10:00:00', NULL),

-- Customer 4: No verification event
-- Customer 5: Pending attempt
(106, 5, 'Pending', '2026-11-05 14:00:00', NULL),

-- Customer 6: Failed first, then verified
(107, 6, 'Failed', '2026-11-06 09:00:00', NULL),
(108, 6, 'Verified', '2026-11-06 10:00:00',
 '2026-11-06 10:05:00'),

-- Customer 7: Expired verification
(109, 7, 'Expired', '2026-11-07 15:00:00', NULL)

-- Customer 8: No verification event

/*==========================================================
-- 6. PREVIEW CUSTOMERS
==========================================================*/
SELECT *
FROM dbo.Customers
ORDER BY CustomerID;

/*==========================================================
-- 7. PREVIEW VERIFICATION EVENTS
==========================================================*/
SELECT *
FROM dbo.EmailVerificationEvents
ORDER BY CustomerID, AttemptDate;


