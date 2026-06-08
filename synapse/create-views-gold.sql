-------------------------
--CREATE CALENDAR VIEW---
-------------------------
CREATE VIEW gold.calendar 
AS 
SELECT 
    *
FROM 
    OPENROWSET
    (
        BULK 'https://awsdatalakestoragepf1.dfs.core.windows.net/silver/Calendar/',
        FORMAT = 'PARQUET'
    )AS query1



-------------------------
--CREATE CUSTOMERS VIEW---
-------------------------
CREATE VIEW gold.customers 
AS 
SELECT 
    *
FROM 
    OPENROWSET
    (
        BULK 'https://awsdatalakestoragepf1.dfs.core.windows.net/silver/Customers/',
        FORMAT = 'PARQUET'
    )AS query1

-------------------------
--CREATE PRODUCT CATEGORY VIEW
-------------------------
CREATE VIEW gold.product_category 
AS 
SELECT 
    *
FROM 
    OPENROWSET
    (
        BULK 'https://awsdatalakestoragepf1.dfs.core.windows.net/silver/ProductCategory/',
        FORMAT = 'PARQUET'
    )AS query1

-------------------------
--CREATE PRODUCTS VIEW---
-------------------------
CREATE VIEW gold.products 
AS 
SELECT 
    *
FROM 
    OPENROWSET
    (
        BULK 'https://awsdatalakestoragepf1.dfs.core.windows.net/silver/Products/',
        FORMAT = 'PARQUET'
    )AS query1

-------------------------
--CREATE RETURNS VIEW---
-------------------------
CREATE VIEW gold.returns 
AS 
SELECT 
    *
FROM 
    OPENROWSET
    (
        BULK 'https://awsdatalakestoragepf1.dfs.core.windows.net/silver/Returns/',
        FORMAT = 'PARQUET'
    )AS query1

-------------------------
--CREATE SALES VIEW---
-------------------------
CREATE VIEW gold.sales 
AS 
SELECT 
    *
FROM 
    OPENROWSET
    (
        BULK 'https://awsdatalakestoragepf1.dfs.core.windows.net/silver/Sales/',
        FORMAT = 'PARQUET'
    )AS query1

-------------------------
--CREATE SUB CATEGORIES VIEW---
-------------------------
CREATE VIEW gold.sub_categories 
AS 
SELECT 
    *
FROM 
    OPENROWSET
    (
        BULK 'https://awsdatalakestoragepf1.dfs.core.windows.net/silver/Sub_Categories/',
        FORMAT = 'PARQUET'
    )AS query1

-------------------------
--CREATE TERRITORIES VIEW---
-------------------------
CREATE VIEW gold.territories 
AS 
SELECT 
    *
FROM 
    OPENROWSET
    (
        BULK 'https://awsdatalakestoragepf1.dfs.core.windows.net/silver/Territories/',
        FORMAT = 'PARQUET'
    )AS query1

