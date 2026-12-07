# Scripts/

Esta carpeta contiene los archivos SQL necesarios para preparar el entorno de base de datos utilizado por los proyectos de Visual Studio.

**Importante:** Ejecute primero todos los scripts SQL de la carpeta Scripts en la instancia de SQL Server y luego abra los proyectos en Visual Studio, respetando el siguiente orden:

### 1. Carpeta BikeStores
Contiene los scripts para crear la base de datos original y cargarla de datos. Ejecute primero BikeStores Sample Database - create objects.sql y luego BikeStores Sample Database - load data.sql.

### 2. Carpeta BikeStoresStage
Contiene los scripts para crear la base de datos intermedia (Staging Area), utilizada para almacenar temporalmente los datos extraídos de BikeStores durante el proceso ETL.

### 3. Carpeta BikeStoresDW
Contiene los scripts para crear el Data Warehouse de BikeStores, destinado al análisis de ventas e inventario.

<br>

Seguidamente, la carpeta **Despliegue** contiene los scripts para desplegar el paquete `BikeStoresETL` en el catálogo de Integration Services (SSISDB), configurar un Job de SQL Server Agent que ejecute el proceso ETL y desplegar el cubo en SQL Server Analysis Services (SSAS). Ejecútelos después de crear las bases de datos y siguiendo las instrucciones del archivo README.md de la carpeta Despliegue.
