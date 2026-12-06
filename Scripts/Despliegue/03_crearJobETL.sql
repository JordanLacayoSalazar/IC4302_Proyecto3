-- Lea el README.md de la carpeta Despliegue antes de ejecutar este script.

USE msdb;
GO

-- Crear el Job
EXEC dbo.sp_add_job
    @job_name = N'Job_BikeStoresETL',
    @enabled = 1,
    @description = N'Ejecuta el proceso ETL de BikeStores.';
GO

-- Hacer que el Job ejecute el paquete SSIS
EXEC dbo.sp_add_jobstep
    @job_name = N'Job_BikeStoresETL',
    @step_name = N'Ejecutar ETL de BikeStores',
    @subsystem = N'SSIS',
    @command = N'/ISSERVER "\SSISDB\BikeStores\BikeStoresETL\Orquestador.dtsx" /SERVER "localhost"',
    @on_success_action = 1, -- 1 = Finalizar el Job reportando éxito.
    @on_fail_action = 2;    -- 2 = Finalizar el Job reportando error.
GO

-- Asociar el Job al servidor
EXEC dbo.sp_add_jobserver
    @job_name = N'Job_BikeStoresETL';
GO

-- Crear programación diaria a medianoche
EXEC dbo.sp_add_schedule
    @schedule_name = N'BikeStoresETL_Diario',
    @enabled = 1,
    @freq_type = 4,     -- Ejecutar por día.
    @freq_interval = 1, -- Ejecutar cada 1 día (todos los días).
    @active_start_time = 000000;
GO

-- Asociar la programación al Job
EXEC dbo.sp_attach_schedule
    @job_name = N'Job_BikeStoresETL',
    @schedule_name = N'BikeStoresETL_Diario';
GO
