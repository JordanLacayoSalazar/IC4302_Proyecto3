USE master;
GO

IF NOT EXISTS (SELECT 1 FROM sys.server_principals WHERE name = N'NT Service\MSSQLServerOLAPService')
BEGIN
    CREATE LOGIN [NT Service\MSSQLServerOLAPService] FROM WINDOWS;
END
GO

USE BikeStoresDW;
GO

IF NOT EXISTS (SELECT 1 FROM sys.database_principals WHERE name = N'NT Service\MSSQLServerOLAPService')
BEGIN
    CREATE USER [NT Service\MSSQLServerOLAPService] FOR LOGIN [NT Service\MSSQLServerOLAPService];
END
GO

ALTER ROLE db_datareader ADD MEMBER [NT Service\MSSQLServerOLAPService];
GO