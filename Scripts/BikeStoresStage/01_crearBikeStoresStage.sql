USE master;
GO

IF DB_ID('BikeStoresStage') IS NULL
BEGIN
    CREATE DATABASE BikeStoresStage;
END;
GO

USE BikeStoresStage;
GO

IF SCHEMA_ID('stage') IS NULL
BEGIN
    EXEC('CREATE SCHEMA stage');
END;
GO
