-- Solo se ejecuta una vez.

USE BikeStoresStage;
GO

-- No se eliminó ninguna columna de la tabla original.
CREATE TABLE stage.Brands (
    brand_id INT NOT NULL,
    brand_name VARCHAR(255) NOT NULL
);
GO

-- No se eliminó ninguna columna de la tabla original.
CREATE TABLE stage.Categories (
    category_id INT NOT NULL,
    category_name VARCHAR(255) NOT NULL
);
GO

-- No se eliminó ninguna columna de la tabla original.
CREATE TABLE stage.Products (
    product_id INT NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    brand_id INT NOT NULL,
    category_id INT NOT NULL,
    model_year SMALLINT NOT NULL,
    list_price DECIMAL(10,2) NOT NULL
);
GO

-- No se eliminó ninguna columna de la tabla original.
CREATE TABLE stage.Stocks (
    store_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NULL
);
GO

-- Se eliminaron las columnas: phone, email, street, zip_code
CREATE TABLE stage.Customers (
    customer_id INT NOT NULL,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    city VARCHAR(50) NULL,
    state VARCHAR(25) NULL,
);
GO

-- No se eliminó ninguna columna de la tabla original.
CREATE TABLE stage.Order_Items (
    order_id INT NOT NULL,
    item_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    list_price DECIMAL(10,2) NOT NULL,
    discount DECIMAL(4,2) NOT NULL
);
GO

-- No se eliminó ninguna columna de la tabla original.
CREATE TABLE stage.Orders (
    order_id INT NOT NULL,
    customer_id INT NULL,
    order_status TINYINT NOT NULL,
    order_date DATE NOT NULL,
    required_date DATE NOT NULL,
    shipped_date DATE NULL,
    store_id INT NOT NULL,
    staff_id INT NOT NULL
);
GO

-- Se eliminaron las columnas: email, phone, manager_id
CREATE TABLE stage.Staffs (
    staff_id INT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    active TINYINT NOT NULL,
    store_id INT NOT NULL
);
GO

-- Se eliminaron las columnas: phone, email, street, zip_code
CREATE TABLE stage.Stores (
    store_id INT NOT NULL,
    store_name VARCHAR(255) NOT NULL,
    city VARCHAR(255) NULL,
    state VARCHAR(10) NULL,
);
GO
