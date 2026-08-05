CREATE DATABASE Olist_Ecommerce;
GO
USE Olist_Ecommerce;
GO
--CREAR TABLA DE CLIENTES
CREATE TABLE customer (
	customer_id VARCHAR(50) PRIMARY KEY,
	customer_unique_id VARCHAR(50),
	customer_zip_code_prefix INT,
	customer_city VARCHAR(100),
	customer_state VARCHAR(10)
	);
--CREAR TABLA DE GEOLOCALIZACION
CREATE TABLE geolocation(
	geolocation_zip_code_prefix INT,
	geolocation_lat FLOAT,
	geolocation_lng FLOAT,
	geolocation_city VARCHAR (50),
	geolocation_state VARCHAR (10)
);
--CREAR TABLA DE ITEMS
CREATE TABLE items(
	order_id VARCHAR (50),
	order_item_id INT,
	product_id VARCHAR (50),
	seller_id VARCHAR (50),
	shipping_limit_date DATETIME,
	price DECIMAL(10,2),
	freight_value DECIMAL(10,2)
	PRIMARY KEY (order_id, order_item_id)
);
--CREAR TABLA DE PAGOS
CREATE TABLE payments(
	order_id VARCHAR(50),
	payment_sequential INT,
	payment_type VARCHAR(20),
	payment_installments INT,
	payment_value DECIMAL(10,2)
	PRIMARY KEY (order_id, payment_sequential)
);
--CREAR TABLA DE RESEÑAS
CREATE TABLE reviews(
	review_id VARCHAR(50),
	order_id VARCHAR(50),
	review_score INT,
	review_comment_title VARCHAR (50),
	review_comment_message VARCHAR(1000),
	review_creation_date DATETIME,
	review_answer_timestamp DATETIME
	PRIMARY KEY (review_id, order_id)
);
--CREAR TABLA DE ORDENES
CREATE TABLE orders(
	order_id VARCHAR(50) PRIMARY KEY,
	customer_id VARCHAR(50),
	order_status VARCHAR(20),
	order_purchase_timestamp DATETIME,
	order_approved_at DATETIME,
	order_delivered_carrier_date DATETIME,
	order_delivered_customer_date DATETIME,
	order_estimated_delivery_date DATETIME
);
--CREAR TABLA DE PRODUCTOS
CREATE TABLE products(
	product_id VARCHAR(50) PRIMARY KEY,
	product_category_name VARCHAR(100),
	product_name_lenght INT,
	product_description_lenght INT,
	product_photos_qty INT,
	product_weight_g INT,
	product_length_cm INT,
	product_height_cm INT,
	product_width_cm INT
);
--CREAR TABLA DE VENDEDORES
CREATE TABLE sellers(
	seller_id VARCHAR(50) PRIMARY KEY,
	seller_zip_code_prefix INT,
	seller_city VARCHAR(50),
	seller_state VARCHAR(20)
);
--CREAR TABLA DE TRADUCCION DE PRODUCTOS
CREATE TABLE translations(
	product_category_name VARCHAR(100) PRIMARY KEY,
	product_category_name_english VARCHAR(100)
);
--INSERTAR EN TABLAS
USE Olist_Ecommerce
GO
BULK INSERT customer
FROM 'D:\TOMAS\PROYECTOS\archive\olist_customers_dataset.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001'
);
BULK INSERT geolocation
FROM 'D:\TOMAS\PROYECTOS\archive\olist_geolocation_dataset.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001'
);
BULK INSERT items
FROM 'D:\TOMAS\PROYECTOS\archive\olist_order_items_dataset.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001'
);
BULK INSERT payments
FROM 'D:\TOMAS\PROYECTOS\archive\olist_order_payments_dataset.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001'
);
BULK INSERT reviews
FROM 'D:\TOMAS\PROYECTOS\archive\olist_order_reviews_dataset.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    CODEPAGE = '65001'
);
BULK INSERT orders
FROM 'D:\TOMAS\PROYECTOS\archive\olist_orders_dataset.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001'
);
BULK INSERT products
FROM 'D:\TOMAS\PROYECTOS\archive\olist_products_dataset.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001'
);
BULK INSERT sellers
FROM 'D:\TOMAS\PROYECTOS\archive\olist_sellers_dataset.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001'
);
BULK INSERT translations
FROM 'D:\TOMAS\PROYECTOS\archive\product_category_name_translation.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001'
);
--CREAR EL DIAGRAMA
USE Olist_Ecommerce
GO
--PARA CREAR EL DIAGRAMA DE LAS TABLAS
--ASI PUEDE VERSE COMO SE RELACIONAN
-- CONECTAR LA TABLA DE ORDENES CON CLIENTES
ALTER TABLE orders
ADD CONSTRAINT FK_orders_customer
FOREIGN KEY (customer_id) REFERENCES customer(customer_id);
-- CONECTAR LA TABLA DE ITEMS CON ORDENES
ALTER TABLE items
ADD CONSTRAINT FK_items_orders
FOREIGN KEY (order_id) REFERENCES orders(order_id);
-- CONECTAR LA TABLA DE ITEMS CON PRODUCTOS
ALTER TABLE items
ADD CONSTRAINT FK_items_products
FOREIGN KEY (product_id) REFERENCES products(product_id);
-- CONECTAR LA TABLA DE ITEMS CON VENDEDORES
ALTER TABLE items
ADD CONSTRAINT FK_items_sellers
FOREIGN KEY (seller_id) REFERENCES sellers(seller_id);
-- CONECTAR LA TABLA DE PAGOS CON ORDENES
ALTER TABLE payments
ADD CONSTRAINT FK_payments_orders
FOREIGN KEY (order_id) REFERENCES orders(order_id);
-- CONECTAR LA TABLA DE RESEÑAS CON ORDENES
ALTER TABLE reviews
ADD CONSTRAINT FK_review_orders
FOREIGN KEY (order_id) REFERENCES orders(order_id);