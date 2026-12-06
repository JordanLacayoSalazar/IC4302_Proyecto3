# Despliegue

**Importante:** Antes de ejecutar los scripts de esta carpeta, realice lo siguiente:

`01_crearCarpetaSSIS.sql`

Hay que crear un catálogo de integración de SQL Server (SSISDB) en la instancia de SQL Server.
Para ello, en SSMS, en el Explorador de objetos, se debe hacer clic derecho en "Integration Services Catalogs" (Catálogos de integración) y seleccione "Create Catalog" (Crear catálogo).

Asegúrese de habilitar la opción "Enable CLR Integration".
Es un requisito para la creación y el correcto funcionamiento del catálogo SSISDB, debido a que este utiliza procedimientos almacenados basados en Common Language Runtime.

También debe habilitarse "Enable automatic execution of Integration Services stored procedure at SQL Server startup".
Permite que SQL Server revise si algún paquete SSIS quedó sin terminar debido a un apagado o reinicio y actualice su estado correctamente.

Se debe poner una contraseña segura para el catálogo. Luego cree el catálogo.

Hecho esto, se puede ejecutar este script para crear la carpeta "BikeStores" en el catálogo de integración de SQL Server (SSISDB).

<br>


`03_crearJobETL.sql`

Se debe compilar el proyecto ETL y desplegarlo en SQL Server.
En Visual Studio, en el Explorador de soluciones, se debe hacer clic derecho sobre el proyecto ETL (no sobre la solución).
Se debe seleccionar Build (Compilar) y se generará un archivo .ispac en la carpeta bin\Development del proyecto.

Ahora se debe hacer clic derecho nuevamente sobre el proyecto ETL y seleccionar Deploy (Implementar) y se abrirá un asistente.

En "Seleccionar destino de implementación", se selecciona SSIS en SQL Server. Luego, se elije la instancia de SQL Server utilizada para el proyecto.
En la ruta de acceso, elija la carpeta BikeStores creada anteriormente (la ruta debe ser /SSISDB/BikeStores/BikeStoresETL).

Se presiona "Next" y después "Implementar". Verifique en el Explorador de objetos de SSMS que exista BikeStoresETL en la carpeta Proyectos, dentro de la carpeta BikeStores recién creada.

Además, se debe verificar que el agente de SQL Server esté habilitado y en ejecución. Para ello, en SSMS, en el Explorador de objetos, se debe hacer clic derecho sobre "SQL Server Agent" y seleccionar "Start" (Iniciar).
