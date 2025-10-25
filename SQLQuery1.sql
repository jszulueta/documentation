-- ============================================
-- USERS TABLE (if not yet created)
-- ============================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Users')
BEGIN
    CREATE TABLE Users (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        Username NVARCHAR(50) NOT NULL UNIQUE,
        FirstName NVARCHAR(100),
        LastName NVARCHAR(100),
        Password NVARCHAR(255)
    );
END
GO

-- ============================================
-- LIST PROCEDURE
-- ============================================
CREATE OR ALTER PROCEDURE spUsers_List
AS
BEGIN
    SET NOCOUNT ON;
    SELECT Id, Username, FirstName, LastName, Password
    FROM Users;
END
GO

-- ============================================
-- INSERT (REGISTER) PROCEDURE
-- ============================================
CREATE OR ALTER PROCEDURE spUsers_Insert
    @Username NVARCHAR(50),
    @FirstName NVARCHAR(100),
    @LastName NVARCHAR(100),
    @Password NVARCHAR(255)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO Users (Username, FirstName, LastName, Password)
    VALUES (@Username, @FirstName, @LastName, @Password);
END
GO

-- ============================================
-- DELETE PROCEDURE
-- ============================================
CREATE OR ALTER PROCEDURE spUsers_Delete
    @Id INT
AS
BEGIN
    SET NOCOUNT ON;
    DELETE FROM Users WHERE Id = @Id;
END
GO
