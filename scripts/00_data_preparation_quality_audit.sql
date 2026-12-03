-- ==============================================================================
-- DATA PREPARATION & QUALITY AUDIT : SOURCE TABLES PROFILING
-- Company : PT Sejahtera Bersama
-- Project : elated-yen-516303-t5
-- Dataset : sales_bi_task
-- Scope   : Baseline data profiling across source tables prior to Q1 & sales_master
-- ==============================================================================

-- 1. Customers: raw row count, exact duplicates, & missing/blank city
SELECT
  'Customers' AS table_name,
  COUNT(*) AS total_rows,
  COUNT(*) - COUNT(DISTINCT TO_JSON_STRING(t)) AS exact_duplicate_rows,
  COUNTIF(CustomerCity IS NULL OR TRIM(CAST(CustomerCity AS STRING)) = '') AS missing_customer_city
FROM `elated-yen-516303-t5.sales_bi_task.Customers` AS t;

-- 2. Products: raw row count, exact duplicates, missing product/category, & invalid price
SELECT
  'Products' AS table_name,
  COUNT(*) AS total_rows,
  COUNT(*) - COUNT(DISTINCT TO_JSON_STRING(t)) AS exact_duplicate_rows,
  COUNTIF(ProdNumber IS NULL OR TRIM(CAST(ProdNumber AS STRING)) = '') AS missing_prod_number,
  COUNTIF(Category IS NULL) AS null_category,
  COUNTIF(Price IS NULL OR Price <= 0) AS invalid_price
FROM `elated-yen-516303-t5.sales_bi_task.Products` AS t;

-- 3. ProductCategory: raw row count, exact duplicates, & missing category name
SELECT
  'ProductCategory' AS table_name,
  COUNT(*) AS total_rows,
  COUNT(*) - COUNT(DISTINCT TO_JSON_STRING(t)) AS exact_duplicate_rows,
  COUNTIF(CategoryName IS NULL OR TRIM(CAST(CategoryName AS STRING)) = '') AS missing_category_name
FROM `elated-yen-516303-t5.sales_bi_task.ProductCategory` AS t;

-- 4. Orders: raw row count, exact duplicates, null keys/dates, invalid qty, & date span
SELECT
  'Orders' AS table_name,
  COUNT(*) AS total_rows,
  COUNT(*) - COUNT(DISTINCT TO_JSON_STRING(t)) AS exact_duplicate_rows,
  COUNTIF(CustomerID IS NULL) AS null_customer_id,
  COUNTIF(ProdNumber IS NULL OR TRIM(CAST(ProdNumber AS STRING)) = '') AS missing_prod_number,
  COUNTIF(Date IS NULL OR TRIM(CAST(Date AS STRING)) = '') AS missing_date,
  COUNTIF(Quantity IS NULL OR Quantity <= 0) AS invalid_quantity,
  MIN(SAFE.PARSE_DATE('%Y-%m-%d', TRIM(CAST(Date AS STRING)))) AS min_order_date,
  MAX(SAFE.PARSE_DATE('%Y-%m-%d', TRIM(CAST(Date AS STRING)))) AS max_order_date
FROM `elated-yen-516303-t5.sales_bi_task.Orders` AS t;