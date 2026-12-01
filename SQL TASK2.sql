-- part 1 :

-- create a table Employees with columns: Id, FirstName, LastName, Salary.

CREATE TABLE Employees
(
    Id INT PRIMARY KEY IDENTITY(1,1),
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Salary DECIMAL(10,2)
)

-- 1- Create a stored procedure named GetAllEmployees that selects all rows from Employees.

GO
CREATE PROCEDURE GetAllEmployees
AS
BEGIN
    SELECT *
    FROM Employees
END

EXEC GetAllEmployees

-- 2- Create a stored procedure GetHighSalaryEmployees with one input parameter @MinSalary which Select all employees with Salary > @MinSalary

GO
CREATE PROCEDURE GetHighSalaryEmployees
    @MinSalary DECIMAL(10,2)
AS
BEGIN
    SELECT *
    FROM Employees
    WHERE Salary > @MinSalary
END

EXEC GetHighSalaryEmployees @MinSalary = 50000

-- 3- Create AddEmployee SP with @FirstName, @LastName, @Salary which Insert a new row into Employees. 

GO

CREATE PROCEDURE AddEmployee
    @FirstName VARCHAR(50),
    @LastName VARCHAR(50),
    @Salary DECIMAL(10,2)
AS
BEGIN
    INSERT INTO Employees
        (FirstName, LastName, Salary)
    VALUES
        (@FirstName, @LastName, @Salary)
END

EXEC AddEmployee
    @FirstName = 'Ahmed',
    @LastName = 'Ali',
    @Salary = 60000



-- part 2 :

-- Create a table EmployeeLog(Id, EmployeeId, Action, ActionDate).

CREATE TABLE EmployeeLog
(
    Id INT PRIMARY KEY IDENTITY(1,1),
    EmployeeId INT,
    Action VARCHAR(50),
    ActionDate DATETIME DEFAULT GETDATE()
)

-- create AFTER INSERT Trigger which Automatically log when a new employee is added.

GO

CREATE TRIGGER Employee_Insert_Trigger
ON Employees
AFTER INSERT
AS
BEGIN
    INSERT INTO EmployeeLog
        (EmployeeId, Action, ActionDate)
    SELECT
        Id,
        'INSERT',
        GETDATE()
    FROM inserted
END
