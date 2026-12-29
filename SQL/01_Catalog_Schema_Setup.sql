-- 1. View available catalogs
SHOW CATALOGS;

-- 2. Create development catalog
CREATE CATALOG IF NOT EXISTS carowater_dev;

-- 3. Create business schemas
CREATE SCHEMA IF NOT EXISTS carowater_dev.customer;

CREATE SCHEMA IF NOT EXISTS carowater_dev.sales;

CREATE SCHEMA IF NOT EXISTS carowater_dev.inventory;

CREATE SCHEMA IF NOT EXISTS carowater_dev.delivery;

-- 4. View schemas
SHOW SCHEMAS IN carowater_dev;

-- 5. Create customer table
CREATE TABLE IF NOT EXISTS
carowater_dev.customer.customers
(
    customer_id INT,
    customer_name STRING,
    city STRING
);

-- 6. View customer table
SELECT *
FROM carowater_dev.customer.customers;

