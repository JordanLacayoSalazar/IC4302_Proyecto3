USE msdb;
GO

-- Crear el Job
EXEC dbo.sp_add_job
    @job_name = N'BikeStoresETL',
    @enabled = 1,
    @description = N'Ejecuta el proceso ETL de BikeStores';
GO

-- Hacer que el Jobb¿ ejecute el paquete SSIS
EXEC dbo.sp_add_jobstep
    @job_name = N'BikeStoresETL',
    @step_name = N'Ejecutar ETL',
    @subsystem = N'SSIS',
    @command = N'/ISSERVER "\SSISDB\BikeStores\BikeStoresETL\Orquestador.dtsx" /SERVER "localhost"', --NOTA TEMPORAL: esa sera la ubicacion del paquete en el futuro
    @on_success_action = 1,
    @on_fail_action = 2;
GO

-- Asociar el Job al servidor
EXEC dbo.sp_add_jobserver
    @job_name = N'BikeStoresETL';
GO
