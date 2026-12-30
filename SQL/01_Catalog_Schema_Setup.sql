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

----7. Creating catalogs as a part of the exercise

CREATE CATALOG IF NOT EXISTS water_catalog;

CREATE SCHEMA IF NOT EXISTS water_catalog.raw;

CREATE SCHEMA IF NOT EXISTS water_catalog.silver;

CREATE SCHEMA IF NOT EXISTS water_catalog.gold;

SHOW SCHEMAS IN water_catalog;

----------Create Managed Tables under Unity Catalog water_catalog.raw
CREATE TABLE water_catalog.raw.customer_info (
    customer_id INT,
    customer_name STRING
);

DESCRIBE EXTENDED water_catalog.raw.customer_info;

DROP TABLE water_catalog.raw.customer_info;

----Step 1: Check available catalogs
SHOW CATALOGS;

----------Step 2: Check available schemas
SHOW SCHEMAS IN water_catalog;

----------Step 3: Check available tables
SHOW TABLES IN water_catalog.raw;

-----Step 4: Check current catalog and schema
select current_catalog(), current_schema();

---Insert Data into water_catalog.raw.customer_info
INSERT INTO water_catalog.raw.customer_info
VALUES
(101, 'Ravi'),
(102, 'Priya'),
(103, 'Kumar'),
(104, 'Anil'),
(105, 'Sneha');

------Verify the records
select * from water_catalog.raw.customer_info;

-------------Check table properties
describe extended water_catalog.raw.customer_info;

-----------Check detail table properties
describe detail water_catalog.raw.customer_info;

------------See external locations
SHOW EXTERNAL LOCATIONS;

-------------show storage credentials
SHOW STORAGE CREDENTIALS;

----Create External Table Store in ADLS(Azure Delta lake storage)
CREATE TABLE water_catalog.raw.production
(
    production_id INT,
    plant_name STRING,
    quantity DOUBLE
)
USING DELTA
LOCATION 'abfss://data@storageaccount.dfs.core.windows.net/production/';