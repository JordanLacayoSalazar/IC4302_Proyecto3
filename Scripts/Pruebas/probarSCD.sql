-- Pruebas finales del proceso ETL de BikeStores. Se deben ejecutar después de haber desplegado el paquete `BikeStoresETL` y haber creado el Job `Job_BikeStoresETL` en SQL Server Agent.

-- Prueba SCD1: DimCustomer. Los cambios de nombre deben actualizar el registro existente.
-- Ver datos iniciales:
SELECT *
FROM BikeStores.sales.customers
WHERE customer_id = 1;

SELECT *
FROM BikeStoresDW.dbo.DimCustomer
WHERE CustomerID = 1;

-- Modificar nombre:
UPDATE BikeStores.sales.customers
SET first_name = 'Pedro',
    last_name = 'Pérez Palacios'
WHERE customer_id = 1;

-- Ejecutar el ETL:
EXEC msdb.dbo.sp_start_job
    @job_name = N'Job_BikeStoresETL';

-- Verificar que el registro en DimCustomer se haya actualizado:
SELECT *
FROM BikeStoresDW.dbo.DimCustomer
WHERE CustomerID = 1
ORDER BY CustomerKey;


-- Prueba SCD2: DimProduct. Los cambios de precio deben generar un nuevo registro histórico.
-- Ver datos iniciales:
SELECT *
FROM BikeStores.production.products
WHERE product_id = 1;

SELECT *
FROM BikeStoresDW.dbo.DimProduct
WHERE ProductID = 1;

-- Modificar precio:
UPDATE BikeStores.production.products
SET list_price = list_price + 100
WHERE product_id = 1;

-- Ejecutar el ETL:
EXEC msdb.dbo.sp_start_job
    @job_name = N'Job_BikeStoresETL';

-- Verificar nuevo registro histórico en DimProduct:
SELECT *
FROM BikeStoresDW.dbo.DimProduct
WHERE ProductID = 1
ORDER BY ProductKey;
