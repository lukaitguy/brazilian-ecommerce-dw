/*

This is SQL DDL script for creating database and staging tables based
on CSV files.

*/

use master;

GO

IF EXISTS (SELECT * FROM sys.databases WHERE name = 'BrazilianEcommerceDW')
BEGIN
	DROP DATABASE BrazilianEcommerceDW
END

GO

CREATE DATABASE BrazilianEcommerceDW

GO

CREATE TABLE stg_orders(
	order_id VARCHAR(50),
	customer_id VARCHAR(50),
	order_status VARCHAR(50),
	order_purchase_timestamp DATETIME,
	order_approved_at DATETIME,
	order_delivered_carrier_date DATETIME,
	order_delivered_customer_date DATETIME,
	order_estimated_delivery_date DATETIME
)

GO

CREATE TABLE stg_customers(
	customer_id VARCHAR(50),
	customer_unique_id VARCHAR(50),
	customer_zip_code_prefix INT,
	customer_city VARCHAR(50),
	customer_state VARCHAR(50)
)

GO

CREATE TABLE stg_geolocation(
	geolocation_zip_code_prefix INT,
	geolocation_lat FLOAT,
	geolocation_lng FLOAT,
	geolocation_city VARCHAR(50),
	geolocation_state VARCHAR(50)
)

GO

CREATE TABLE stg_order_items(
	order_id VARCHAR(50),
	order_item_id INT,
	product_id VARCHAR(50),
	seller_id VARCHAR(50),
	shipping_limit_date DATETIME,
	price FLOAT,
	freight_value FLOAT
)

GO

CREATE TABLE stg_order_payments(
	order_id VARCHAR(50),
	payment_sequential INT,
	payment_type VARCHAR(50),
	payment_installments INT,
	payment_value FLOAT
)

GO

CREATE TABLE stg_order_reviews(
	review_id VARCHAR(50),
	order_id VARCHAR(50),
	review_score INT,
	review_comment_title VARCHAR(50),
	review_comment_message VARCHAR(150),
	review_creation_date DATETIME,
	review_answer_timestamp DATETIME
)

GO

CREATE TABLE stg_products(
	product_id VARCHAR(50),
	product_category_name VARCHAR(50),
	product_name_length INT,
	product_description_length INT,
	product_photos_qty INT,
	product_weight_g FLOAT,
	product_length_cm FLOAT,
	product_height_cm FLOAT,
	product_width_cm FLOAT
)

GO

CREATE TABLE stg_sellers(
	seller_id VARCHAR(50),
	seller_zip_code_prefix INT,
	seller_city VARCHAR(50),
	seller_state VARCHAR(50)
)

GO

CREATE TABLE stg_product_category_name_translation(
	product_category_name VARCHAR(50),
	product_category_name_english VARCHAR(50)
)


