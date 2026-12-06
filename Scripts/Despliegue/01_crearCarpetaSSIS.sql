-- Lea el README.md de la carpeta Despliegue antes de ejecutar este script.

USE SSISDB;
GO

DECLARE @FolderID BIGINT;

IF NOT EXISTS (
    SELECT 1
    FROM catalog.folders
    WHERE name = N'BikeStores'
)
BEGIN
    EXEC catalog.create_folder
        @folder_name = N'BikeStores',
        @folder_id = @FolderID OUTPUT;

    EXEC catalog.set_folder_description
        @folder_name = N'BikeStores',
        @folder_description = N'Publicación del proyecto BikeStoresETL de Visual Studio en SQL Server.';
END;
-- Actualice el explorador de objetos para ver la carpeta recién creada.
GO
