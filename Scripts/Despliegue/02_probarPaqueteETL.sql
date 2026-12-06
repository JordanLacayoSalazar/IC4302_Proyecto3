-- Ejecutar este script es opcional.
-- Se encarga de ejecutar y validar el paquete SSIS de ETL de BikeStores en SQL Server.

USE SSISDB;
GO

DECLARE @ExecutionID BIGINT;

-- Crear la instancia de ejecución
EXEC catalog.create_execution
    @folder_name = N'BikeStores',
    @project_name = N'BikeStoresETL',
    @package_name = N'Orquestador.dtsx',
    @execution_id = @ExecutionID OUTPUT,
    @use32bitruntime = 0; -- Ejecutar el paquete en 64 bits.

-- Configurar ejecución síncrona
EXEC catalog.set_execution_parameter_value
    @execution_id = @ExecutionID,
    @object_type = 50, -- Indica que el parámetro que se va a configurar pertenece a la configuración de la ejecución del paquete SSIS.
    @parameter_name = N'SYNCHRONIZED', -- Ejecutar el paquete de forma síncrona. Es decir, que SQL Server espere a que el paquete termine de ejecutarse antes de continuar con la siguiente instrucción.
    @parameter_value = 1; -- Habilita la ejecución síncrona.

-- Iniciar la ejecución del ETL
EXEC catalog.start_execution
    @execution_id = @ExecutionID;

-- Consultar el resultado
SELECT
    execution_id AS ID_Ejecucion,
    folder_name AS NombreCarpeta,
    project_name AS NombreProyecto,
    package_name AS NombrePaquete,
    start_time AS HoraInicio,
    end_time AS HoraFin,
    CASE status
        WHEN 1 THEN 'Creado'
        WHEN 2 THEN 'En ejecución'
        WHEN 3 THEN 'Cancelado'
        WHEN 4 THEN 'Fallido'
        WHEN 5 THEN 'Pendiente'
        WHEN 6 THEN 'Finalizado inesperadamente'
        WHEN 7 THEN 'Exitoso' -- Resultado esperado.
        WHEN 8 THEN 'Deteniéndose'
        WHEN 9 THEN 'Completado'
        ELSE 'Desconocido'
    END AS Estado
FROM catalog.executions
ORDER BY execution_id DESC;
GO

-- Validar que las tablas del Data Warehouse se hayan llenado correctamente.
USE BikeStoresDW;
GO

SELECT 'DimProduct' AS Tabla, COUNT(*) AS Registros
FROM dbo.DimProduct
UNION ALL
SELECT 'DimCustomer', COUNT(*) FROM dbo.DimCustomer
UNION ALL
SELECT 'DimStaff', COUNT(*) FROM dbo.DimStaff
UNION ALL
SELECT 'DimStore', COUNT(*) FROM dbo.DimStore
UNION ALL
SELECT 'DimOrder', COUNT(*) FROM dbo.DimOrder
UNION ALL
SELECT 'DimDate', COUNT(*) FROM dbo.DimDate
UNION ALL
SELECT 'FactSales', COUNT(*) FROM dbo.FactSales
UNION ALL
SELECT 'FactInventory', COUNT(*) FROM dbo.FactInventory;
GO

/*
    Resultado esperado:
    Tabla          Registros
    DimProduct     321
    DimCustomer    2890
    DimStaff       10
    DimStore       6
    DimOrder       1615
    DimDate        1461
    FactSales      4722
    FactInventory  939
*/
