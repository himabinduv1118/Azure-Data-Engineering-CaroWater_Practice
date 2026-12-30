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