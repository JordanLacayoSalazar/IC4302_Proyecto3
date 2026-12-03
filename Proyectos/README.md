# Proyectos/

Contiene los proyectos de Visual Studio utilizados para implementar los procesos ETL y el cubo multidimensional de BikeStores.

| Proyecto | Descripción | Cuándo ejecutar |
|---|---|---|
| `BikeStoresETL` | Proyecto de SQL Server Integration Services (SSIS), encargado de extraer, transformar y cargar los datos desde BikeStores al Stage y seguidamente al Data Warehouse. | Después de crear las bases de datos de Stage y DW, con sus respectivas tablas. |
| `BikeStoresCubo` | Proyecto de SQL Server Analysis Services (SSAS), encargado de implementar el cubo multidimensional para el análisis de ventas e inventario. | Después de realizar la carga de datos del Data Warehouse mediante BikeStoresETL. |
