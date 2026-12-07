# Dashboards/

Esta carpeta contiene el archivo de los 2 dashboards (una página cada uno) de la solución de Inteligencia de Negocios de BikeStores.
Ambos dashboards consultan directamente el Data Warehouse de BikeStores (BikeStoresDW), alojado en SQL Server.

**Dashboard de Ventas:** Se enfoca en:
- Total de ventas.
- Cantidad de unidades vendidas.
- Total de descuentos.
- Cantidad de facturas emitidas.
- Venta y cantidad de unidades vendidas por producto, cliente, tienda, empleado y categoría.
- Filtros por cliente, marca y rango de fechas.

<br>

**Dashboard de Inventario:** Se enfoca en:
- Total general de unidades en inventario.
- Total de productos con existencias.
- Total de productos sin existencias.
- Total de tiendas.
- Total de unidades disponibles en inventario por categoría de producto, marca y tienda.
- Filtros por sucursal y categoría, y adicionalmente por producto.

<br>

### Decisiones de diseño
- Se tomó la decisión de utilizar Microsoft Power BI Desktop.

- Se decidió utilizar el modo Import (Importar) de Power BI porque permite visualizar e interactuar con ambos dashboards sin necesidad de tener una conexión activa al servidor SQL Server original. Este modo logra almacenar una copia de los datos del Data Warehouse dentro del propio archivo .pbix.  
Para actualizar los datos, se debe establecer una conexión con el Data Warehouse y ejecutar la opción Actualizar de Power BI. De esta manera, se puede mantener la información actualizada sin necesidad de modificar los dashboards.


