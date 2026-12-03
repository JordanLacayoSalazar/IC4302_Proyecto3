USE master;
GO

IF DB_ID('BikeStoresDW') IS NULL
BEGIN
    CREATE DATABASE BikeStoresDW;
END;
GO

USE BikeStoresDW;
GO
