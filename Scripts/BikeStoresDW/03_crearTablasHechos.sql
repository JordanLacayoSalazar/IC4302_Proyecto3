USE BikeStoresDW;
GO

-- Tabla de hechos de ventas (órdenes).
CREATE TABLE dbo.FactSales (
    SalesKey INT IDENTITY(1,1) PRIMARY KEY,

    -- Llaves foráneas a dimensiones
    OrderKey INT NOT NULL,
    ProductKey INT NOT NULL,
    CustomerKey INT NOT NULL, -- En la tabla original Orders, customer_id permite valores nulos. Sin embargo, en el stage no existen registros con customer_id nulo.
    StaffKey INT NOT NULL,
    StoreKey INT NOT NULL,

    -- Identificador del detalle de la orden
    ItemID INT NOT NULL, -- No es una FK. Proviene directamente de la tabla stage.OrderItems.
    -- Se usa para identificar cada línea de detalle de la orden.

    -- Fechas (llaves foráneas a DimDate)
    OrderDateKey INT NOT NULL,
    RequiredDateKey INT NOT NULL,
    ShippedDateKey INT NULL, -- Puede ser NULL si la orden aún no ha sido enviada.

    -- Datos de la venta
    Quantity INT NOT NULL,                 -- quantity en la tabla stage.OrderItems.
    UnitPrice DECIMAL(10,2) NOT NULL,      -- list_price en la tabla stage.OrderItems.
    DiscountRate DECIMAL(4,2) NOT NULL,    -- discount en la tabla stage.OrderItems.
    GrossAmount DECIMAL(18,2) NOT NULL,    -- Calculado como: Quantity * UnitPrice
    DiscountAmount DECIMAL(18,2) NOT NULL, -- Calculado como: GrossAmount * DiscountRate
    NetAmount DECIMAL(18,2) NOT NULL,      -- Calculado como: GrossAmount - DiscountAmount

    CONSTRAINT FK_FactSales_DimOrder
        FOREIGN KEY (OrderKey)
        REFERENCES dbo.DimOrder(OrderKey),

    CONSTRAINT FK_FactSales_DimProduct
        FOREIGN KEY (ProductKey)
        REFERENCES dbo.DimProduct(ProductKey),

    CONSTRAINT FK_FactSales_DimCustomer
        FOREIGN KEY (CustomerKey)
        REFERENCES dbo.DimCustomer(CustomerKey),

    CONSTRAINT FK_FactSales_DimStaff
        FOREIGN KEY (StaffKey)
        REFERENCES dbo.DimStaff(StaffKey),

    CONSTRAINT FK_FactSales_DimStore
        FOREIGN KEY (StoreKey)
        REFERENCES dbo.DimStore(StoreKey),

    CONSTRAINT FK_FactSales_OrderDate
        FOREIGN KEY (OrderDateKey)
        REFERENCES dbo.DimDate(DateKey),

    CONSTRAINT FK_FactSales_RequiredDate
        FOREIGN KEY (RequiredDateKey)
        REFERENCES dbo.DimDate(DateKey),

    CONSTRAINT FK_FactSales_ShippedDate
        FOREIGN KEY (ShippedDateKey)
        REFERENCES dbo.DimDate(DateKey),

    -- Evitar detalles de órdenes duplicados
    CONSTRAINT UQ_FactSales_OrderItem
        UNIQUE (OrderKey, ItemID)
);
GO

-- Tabla de hechos de inventario (stocks).
-- NOTA TEMPORAL: falta crear esta tabla

CREATE TABLE dbo.FactInventory ( -- creacion de la tabla, att: TonyBitArt
    InventoryKey INT IDENTITY(1,1) PRIMARY KEY,
    StoreKey INT NOT NULL,
    ProductKey INT NOT NULL,
    Quantity INT NOT NULL,

    CONSTRAINT FK_FactInventory_DimStore
        FOREIGN KEY (StoreKey)
        REFERENCES dbo.DimStore(StoreKey),

    CONSTRAINT FK_FactInventory_DimProduct
        FOREIGN KEY (ProductKey)
        REFERENCES dbo.DimProduct(ProductKey),

    CONSTRAINT UQ_FactInventory_StoreProduct
        UNIQUE (StoreKey, ProductKey)
);
GO