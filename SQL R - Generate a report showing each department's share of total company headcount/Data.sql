/*=========================================================
Ship of Learning
Topic: Department-wise Share of Total Company Headcount
Technology: Microsoft SQL Server 2022
=========================================================

Business Requirement:
Generate a report showing:
1. Department-wise active employee headcount.
2. Total active company headcount.
3. Each department's percentage contribution.

=========================================================
1. CLEANUP
=========================================================*/
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Departments;


/*=========================================================
2. CREATE DEPARTMENTS TABLE
=========================================================*/
CREATE TABLE Departments
(
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL
);


/*=========================================================
3. CREATE EMPLOYEES TABLE
=========================================================*/
CREATE TABLE Employees
(
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100) NOT NULL,
    DepartmentID INT NOT NULL,
    EmploymentStatus VARCHAR(20) NOT NULL,

    CONSTRAINT FK_Employees_Departments
        FOREIGN KEY (DepartmentID)
        REFERENCES Departments(DepartmentID),

    CONSTRAINT CK_Employees_Status
        CHECK (EmploymentStatus IN ('Active', 'Inactive'))
);


/*=========================================================
4. INSERT DEPARTMENTS
=========================================================*/
INSERT INTO Departments
    (DepartmentID, DepartmentName)
VALUES
    (1, 'HR'),
    (2, 'IT'),
    (3, 'Sales'),
    (4, 'Finance'),
    (5, 'Legal');

/*=========================================================
5. INSERT EMPLOYEES
=========================================================*/
INSERT INTO Employees
    (EmployeeID, EmployeeName, DepartmentID, EmploymentStatus)
VALUES
    (101, 'Amit',   1, 'Active'),
    (102, 'Neha',   1, 'Active'),
    (103, 'Rahul',  1, 'Active'),

    (104, 'Priya',  2, 'Active'),
    (105, 'Karan',  2, 'Active'),
    (106, 'Sneha',  2, 'Active'),
    (107, 'Arjun',  2, 'Active'),

    (108, 'Meera',  3, 'Active'),
    (109, 'Rohit',  3, 'Active'),

    (110, 'Anjali', 4, 'Active'),

    (111, 'Vikas',  2, 'Inactive'),
    (112, 'Pooja',  3, 'Inactive');


/*=========================================================
6. PREVIEW SAMPLE DATA
=========================================================*/
SELECT *
FROM Departments;

SELECT *
FROM Employees;