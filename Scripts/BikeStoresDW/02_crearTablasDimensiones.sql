-- Se utilizará el esquema estrella (Star Schema), donde la tabla de hechos se encuentra en el centro y las dimensiones a su alrededor.
-- Este esquema se visualiza en las columnas de la tabla de hechos, que contiene las claves foráneas que hacen referencia a las dimensiones.

USE BikeStoresDW;
GO

-- Fusión de las tablas stage.Products, stage.Brands y stage.Categories.
CREATE TABLE dbo.DimProduct ( /* Dimensión SCD2 */
    ProductKey INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT NOT NULL,
    ProductName VARCHAR(255) NOT NULL,
    BrandName VARCHAR(255) NOT NULL,
    CategoryName VARCHAR(255) NOT NULL,
    ModelYear SMALLINT NOT NULL,
    ListPrice DECIMAL(10,2) NOT NULL, --SCD2: Se mantiene la columna ListPrice para poder analizar la evolución de los precios a lo largo del tiempo.

    -- Control SCD2: se utiliza la fecha de inicio y fin para determinar el periodo de validez de cada registro.
    StartDate DATETIME NOT NULL,
    EndDate DATETIME NULL
);
GO

CREATE TABLE dbo.DimCustomer ( /* Dimensión SCD2 */
    CustomerKey INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    FullName VARCHAR(511) NOT NULL, -- El largo es de 511 porque se concatenan el nombre y apellido del cliente + el espacio entre ellos.
    City VARCHAR(50) NULL,  -- SCD2: Se mantienen las versiones de la columna City para ver cuánto vendió cada ciudad a lo largo del tiempo.
    State VARCHAR(25) NULL, -- SCD2: Se mantienen las versiones de la columna State para ver cuánto vendió cada estado a lo largo del tiempo.
                            -- P. ej: Si fuera SCD1 y un cliente de Nueva York se muda a California, sus compras anteriores se asociarían a California, lo cual no es correcto.

    -- Control SCD2
    StartDate DATETIME NOT NULL,
    EndDate DATETIME NULL
);
GO

CREATE TABLE dbo.DimStaff ( /* Dimensión SCD2 */
    StaffKey INT IDENTITY(1,1) PRIMARY KEY,
    StaffID INT NOT NULL,
    FullName VARCHAR(101) NOT NULL, -- El largo es de 101 porque se concatenan el nombre y apellido del empleado + el espacio entre ellos.
    StoreID INT NOT NULL,
    Active TINYINT NOT NULL,

    -- Control SCD2
    StartDate DATETIME NOT NULL,
    EndDate DATETIME NULL,
);
GO

CREATE TABLE dbo.DimStore ( /* Dimensión SCD1 */
    StoreKey INT IDENTITY(1,1) PRIMARY KEY,
    StoreID INT NOT NULL UNIQUE, -- Se usa UNIQUE para que no se repitan los StoreID. Si fuera SCD2, el StoreID podría repetirse en diferentes versiones de la misma tienda.
    StoreName VARCHAR(255) NOT NULL,
    City VARCHAR(255) NULL,
    State VARCHAR(10) NULL
);
GO

CREATE TABLE dbo.DimOrder ( /* Dimensión SCD1 */
    OrderKey INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL UNIQUE,
    OrderStatus TINYINT NOT NULL,
    OrderStatusName VARCHAR(30) NOT NULL
);
GO

-- Dimensión especial para las fechas, que se puede usar en otras dimensiones y en la tabla de hechos.

/*
NOTA TEMPORAL: ver Dimdate_-_Create.sql (archivo del profesor) para ver cómo crear la tabla DimDate correctamente.
CREATE TABLE dbo.DimDate ( /* Dimensión SCD1 */
    DateKey INT PRIMARY KEY,
    FullDate DATE NOT NULL UNIQUE,
    DayNumber TINYINT NOT NULL,
    DayName VARCHAR(15) NOT NULL,
    MonthNumber TINYINT NOT NULL,
    MonthName VARCHAR(15) NOT NULL,
    QuarterNumber TINYINT NOT NULL,
    YearNumber SMALLINT NOT NULL
);
GO
*/

CREATE TABLE [dbo].[DimDate] ( /* Dimensión SCD1 */
    [DateKey] INT primary key, 
    [Date] DATETIME,
    [FullDateUK] CHAR(10), -- Date in dd-MM-yyyy format
    [FullDateUSA] CHAR(10),-- Date in MM-dd-yyyy format
    [DayOfMonth] VARCHAR(2), -- Field will hold day number of Month
    [DaySuffix] VARCHAR(4), -- Apply suffix as 1st, 2nd ,3rd etc
    [DayName] VARCHAR(9), -- Contains name of the day, Sunday, Monday 
    [DayOfWeekUSA] CHAR(1),-- First Day Sunday=1 and Saturday=7
    [DayOfWeekUK] CHAR(1),-- First Day Monday=1 and Sunday=7
    [DayOfWeekInMonth] VARCHAR(2), --1st Monday or 2nd Monday in Month
    [DayOfWeekInYear] VARCHAR(2),
    [DayOfQuarter] VARCHAR(3),
    [DayOfYear] VARCHAR(3),
    [WeekOfMonth] VARCHAR(1),-- Week Number of Month 
    [WeekOfQuarter] VARCHAR(2), --Week Number of the Quarter
    [WeekOfYear] VARCHAR(2),--Week Number of the Year
    [Month] VARCHAR(2), --Number of the Month 1 to 12
    [MonthName] VARCHAR(9),--January, February etc
    [MonthOfQuarter] VARCHAR(2),-- Month Number belongs to Quarter
    [Quarter] CHAR(1),
    [QuarterName] VARCHAR(9),--First,Second..
    [Year] CHAR(4),-- Year value of Date stored in Row
    [YearName] CHAR(7), --CY 2012,CY 2013
    [MonthYear] CHAR(10), --Jan-2013,Feb-2013
    [MMYYYY] CHAR(6),
    [FirstDayOfMonth] DATE,
    [LastDayOfMonth] DATE,
    [FirstDayOfQuarter] DATE,
    [LastDayOfQuarter] DATE,
    [FirstDayOfYear] DATE,
    [LastDayOfYear] DATE,
    [IsHolidayUSA] BIT,-- Flag 1=National Holiday, 0-No National Holiday
    [IsWeekday] BIT,-- 0=Week End ,1=Week Day
    [HolidayUSA] VARCHAR(50),--Name of Holiday in US
    [IsHolidayUK] BIT Null,-- Flag 1=National Holiday, 0-No National Holiday
    [HolidayUK] VARCHAR(50) Null --Name of Holiday in UK
);
GO