CREATE DATABASE SCOPED CREDENTIAL cred_dee
WITH
    IDENTITY = 'Managed Identity'


CREATE EXTERNAL DATA SOURCE source_silver
WITH
(
    LOCATION = 'https://awsdatalakestoragepf1.dfs.core.windows.net/silver'
    CREDENTIAL = cred_dee
)

CREATE EXTERNAL DATA SOURCE source_gold
WITH
(
    LOCATION = 'https://awsdatalakestoragepf1.dfs.core.windows.net/gold'
    CREDENTIAL = cred_dee
)

CREATE EXTERNAL FILE FORMAT format_parquet
WITH
(
    FORMAT_TYPE = PARQUET,
    DATA_COMPRESSION = 'org.apache.hadoop.io.compress.SnappyCodec'
)


-- CREATE EXTERNAL TABLE EXTSALES

CREATE EXTERNAL TABLE gold.extsales
WITH
(
    LOCATION = 'extsales', -- FILENAME
    DATA_SOURCE = source_gold, -- FOLDER LOCATION
    FILE_FORMAT = format_parquet
)AS
SELECT * FROM gold.sales


-- CREATE EXTERNAL TABLE EXTCUSTOMERS

CREATE EXTERNAL TABLE gold.extcustomers
WITH
(
    LOCATION = 'extcustomers', -- FILENAME
    DATA_SOURCE = source_gold, -- FOLDER LOCATION
    FILE_FORMAT = format_parquet
)AS
SELECT * FROM gold.customers 

-- CREATE EXTERNAL TABLE EXTPRODUCTS

CREATE EXTERNAL TABLE gold.extproducts
WITH
(
    LOCATION = 'extproducts', -- FILENAME
    DATA_SOURCE = source_gold, -- FOLDER LOCATION
    FILE_FORMAT = format_parquet
)AS
SELECT * FROM gold.products

-- CREATE EXTERNAL TABLE EXTCALENDAR

CREATE EXTERNAL TABLE gold.extcalendar
WITH
(
    LOCATION = 'extcalendar', -- FILENAME
    DATA_SOURCE = source_gold, -- FOLDER LOCATION
    FILE_FORMAT = format_parquet
)AS
SELECT * FROM gold.calendar

-- CREATE EXTERNAL TABLE EXTTERRITORIES

CREATE EXTERNAL TABLE gold.extterritories
WITH
(
    LOCATION = 'exterritories', -- FILENAME
    DATA_SOURCE = source_gold, -- FOLDER LOCATION
    FILE_FORMAT = format_parquet
)AS
SELECT * FROM gold.territories

-- CREATE EXTERNAL TABLE EXTPROD_CATx`

CREATE EXTERNAL TABLE gold.extprod_cat
WITH
(
    LOCATION = 'extprod_cat', -- FILENAME
    DATA_SOURCE = source_gold, -- FOLDER LOCATION
    FILE_FORMAT = format_parquet
)AS
SELECT * FROM gold.product_category

-- CREATE EXTERNAL TABLE EXTPROD_SUBCAT

CREATE EXTERNAL TABLE gold.extprod_subcatxw
WITH
(
    LOCATION = 'extprod_subcat', -- FILENAME
    DATA_SOURCE = source_gold, -- FOLDER LOCATION
    FILE_FORMAT = format_parquet
)AS
SELECT * FROM gold.sub_categories

