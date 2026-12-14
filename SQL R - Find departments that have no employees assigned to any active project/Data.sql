/*=========================================================
Ship of Learning
Topic: Find Departments Without Active Project Assignments
Technology: Microsoft SQL Server 2022
=========================================================

Business Requirement:
Find departments where NONE of their employees
are assigned to ANY active project.

Departments without employees must also be included.*/
---------------------------------------------------------
-- 1. CLEANUP
---------------------------------------------------------
DROP TABLE IF EXISTS dbo.EmployeeProjects;
DROP TABLE IF EXISTS dbo.Projects;
DROP TABLE IF EXISTS dbo.Employees;
DROP TABLE IF EXISTS dbo.Departments;

---------------------------------------------------------
-- 2. CREATE DEPARTMENTS
---------------------------------------------------------
CREATE TABLE dbo.Departments
(
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL
);

---------------------------------------------------------
-- 3. CREATE EMPLOYEES
---------------------------------------------------------
CREATE TABLE dbo.Employees
(
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100) NOT NULL,
    DepartmentID INT NOT NULL,

    CONSTRAINT FK_Employees_Departments
        FOREIGN KEY (DepartmentID)
        REFERENCES dbo.Departments(DepartmentID)
);

---------------------------------------------------------
-- 4. CREATE PROJECTS
---------------------------------------------------------
CREATE TABLE dbo.Projects
(
    ProjectID INT PRIMARY KEY,
    ProjectName VARCHAR(100) NOT NULL,
    IsActive BIT NOT NULL
);

---------------------------------------------------------
-- 5. CREATE EMPLOYEE PROJECT ASSIGNMENTS
---------------------------------------------------------
CREATE TABLE dbo.EmployeeProjects
(
    EmployeeID INT NOT NULL,
    ProjectID INT NOT NULL,

    CONSTRAINT PK_EmployeeProjects
        PRIMARY KEY (EmployeeID, ProjectID),

    CONSTRAINT FK_EmployeeProjects_Employees
        FOREIGN KEY (EmployeeID)
        REFERENCES dbo.Employees(EmployeeID),

    CONSTRAINT FK_EmployeeProjects_Projects
        FOREIGN KEY (ProjectID)
        REFERENCES dbo.Projects(ProjectID)
);

---------------------------------------------------------
-- 6. INSERT DEPARTMENTS
---------------------------------------------------------
INSERT INTO dbo.Departments
(
    DepartmentID,
    DepartmentName
)
VALUES
(10, 'IT'),
(20, 'Sales'),
(30, 'Finance'),
(40, 'HR'),
(50, 'Legal'),
(60, 'Administration');

---------------------------------------------------------
-- 7. INSERT EMPLOYEES
---------------------------------------------------------
INSERT INTO dbo.Employees
(
    EmployeeID,
    EmployeeName,
    DepartmentID
)
VALUES
(101, 'Amit', 10),
(102, 'Neha', 10),
(103, 'Rahul', 20),
(104, 'Priya', 20),
(105, 'Karan', 30),
(106, 'Sneha', 40),
(107, 'Vikas', 50);

---------------------------------------------------------
-- 8. INSERT PROJECTS
---------------------------------------------------------
INSERT INTO dbo.Projects
(
    ProjectID,
    ProjectName,
    IsActive
)
VALUES
(1, 'ERP Implementation', 1),
(2, 'Website Migration', 1),
(3, 'Legacy System Support', 0),
(4, 'CRM Upgrade', 0);

---------------------------------------------------------
-- 9. INSERT EMPLOYEE PROJECT ASSIGNMENTS
---------------------------------------------------------
INSERT INTO dbo.EmployeeProjects
(
    EmployeeID,
    ProjectID
)
VALUES
-- IT employees: Active project assignments
(101, 1),
(102, 2),

-- Sales employees: Inactive project assignments only
(103, 3),
(104, 4),

-- Finance employee: Inactive project assignment
(105, 3),

-- HR employee: No project assignment

-- Legal employee: No project assignment

-- Administration: No employees

-- Additional assignment:
-- One employee can be assigned to multiple projects
(101, 3);

---------------------------------------------------------
-- 10. PREVIEW SAMPLE DATA
---------------------------------------------------------
SELECT * FROM dbo.Departments;
SELECT * FROM dbo.Employees;
SELECT * FROM dbo.Projects;
SELECT * FROM dbo.EmployeeProjects;
