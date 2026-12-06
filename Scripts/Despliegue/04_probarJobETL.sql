-- Ejecutar este script es opcional.
-- Se encarga de ejecutar y validar el Job de ETL de BikeStores en SQL Server.

USE msdb;
GO

-- Iniciar el Job
EXEC dbo.sp_start_job
    @job_name = N'Job_BikeStoresETL';
GO

-- Verificar si el Job se ejecutó correctamente (no indica si el ETL se ejecutó correctamente).
SELECT TOP 10
    j.name AS Job,
    dbo.agent_datetime(h.run_date, h.run_time) AS FechaHora,
    h.run_duration AS Duracion,
    CASE h.run_status
        WHEN 0 THEN 'Fallido'
        WHEN 1 THEN 'Exitoso'
        WHEN 2 THEN 'Reintento'
        WHEN 3 THEN 'Cancelado'
        WHEN 4 THEN 'En ejecución'
        ELSE 'Desconocido'
    END AS Estado,
    h.message AS Mensaje
FROM dbo.sysjobhistory h

INNER JOIN dbo.sysjobs j
    ON h.job_id = j.job_id

WHERE j.name = N'Job_BikeStoresETL' AND h.step_id = 0
-- step_id = 0 indica que se debe mostrar el resultado final del trabajo (Job) completo, no al de cada paso individual.
ORDER BY h.instance_id DESC;


-- Consultar el resultado del ETL.
USE SSISDB;
GO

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
