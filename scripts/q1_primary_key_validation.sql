-- ==============================================================================
-- FINAL TASK - QUESTION 1: PRIMARY KEY VALIDATION ACROSS ALL 4 TABLES
-- Project: Bank Muamalat BI Analyst (elated-yen-516303-t5)
-- Dataset: sales_bi_task
-- Purpose: Verify uniqueness (no duplicates) and non-nullability for each PK
-- ==============================================================================

WITH pk_audit AS (
  -- 1. Customers table -> Primary Key: CustomerID
  SELECT
    1 AS check_order,
    'Customers' AS table_name,
    'CustomerID' AS primary_key_column,
    COUNT(*) AS total_rows,
    COUNT(CustomerID) AS non_null_rows,
    COUNT(DISTINCT CustomerID) AS distinct_values,
    COUNT(*) - COUNT(DISTINCT CustomerID) AS duplicate_count,
    COUNTIF(CustomerID IS NULL) AS null_count
  FROM `elated-yen-516303-t5.sales_bi_task.Customers`

  UNION ALL

  -- 2. Products table -> Primary Key: ProdNumber
  SELECT
    2 AS check_order,
    'Products' AS table_name,
    'ProdNumber' AS primary_key_column,
    COUNT(*) AS total_rows,
    COUNT(ProdNumber) AS non_null_rows,
    COUNT(DISTINCT ProdNumber) AS distinct_values,
    COUNT(*) - COUNT(DISTINCT ProdNumber) AS duplicate_count,
    COUNTIF(ProdNumber IS NULL) AS null_count
  FROM `elated-yen-516303-t5.sales_bi_task.Products`

  UNION ALL

  -- 3. Orders table -> Primary Key: OrderID
  SELECT
    3 AS check_order,
    'Orders' AS table_name,
    'OrderID' AS primary_key_column,
    COUNT(*) AS total_rows,
    COUNT(OrderID) AS non_null_rows,
    COUNT(DISTINCT OrderID) AS distinct_values,
    COUNT(*) - COUNT(DISTINCT OrderID) AS duplicate_count,
    COUNTIF(OrderID IS NULL) AS null_count
  FROM `elated-yen-516303-t5.sales_bi_task.Orders`

  UNION ALL

  -- 4. ProductCategory table -> Primary Key: CategoryID
  SELECT
    4 AS check_order,
    'ProductCategory' AS table_name,
    'CategoryID' AS primary_key_column,
    COUNT(*) AS total_rows,
    COUNT(CategoryID) AS non_null_rows,
    COUNT(DISTINCT CategoryID) AS distinct_values,
    COUNT(*) - COUNT(DISTINCT CategoryID) AS duplicate_count,
    COUNTIF(CategoryID IS NULL) AS null_count
  FROM `elated-yen-516303-t5.sales_bi_task.ProductCategory`
)

SELECT
  check_order,
  table_name,
  primary_key_column,
  total_rows,
  non_null_rows,
  distinct_values,
  duplicate_count,
  null_count,
  CASE
    WHEN total_rows = distinct_values
     AND duplicate_count = 0
     AND null_count = 0
    THEN 'PASS - Valid Primary Key'
    ELSE 'FAIL - Check Uniqueness or NULLs'
  END AS pk_validation_status
FROM pk_audit
ORDER BY check_order;

-- ==============================================================================
-- SUPPLEMENTARY CHECK: CANDIDATE KEYS & CARDINALITY INSPECTION
-- Project: Bank Muamalat BI Analyst (elated-yen-516303-t5)
-- Dataset: sales_bi_task
-- Purpose: Compare distinct value counts across candidate columns to justify
--          the selected primary key for each table
-- ==============================================================================

-- A. Evaluate candidate unique columns in Customers
SELECT
  COUNT(*) AS total_rows,
  COUNT(DISTINCT CustomerID) AS uniq_customer_id,
  COUNT(DISTINCT CustomerEmail) AS uniq_customer_email,
  COUNT(DISTINCT CustomerPhone) AS uniq_customer_phone,
  COUNT(DISTINCT CustomerAddress) AS uniq_customer_address,
  COUNT(DISTINCT FirstName) AS uniq_first_name,
  COUNT(DISTINCT LastName) AS uniq_last_name,
  COUNT(DISTINCT CustomerCity) AS uniq_customer_city
FROM `elated-yen-516303-t5.sales_bi_task.Customers`;

-- B. Evaluate candidate unique columns in Products
SELECT
  COUNT(*) AS total_rows,
  COUNT(DISTINCT ProdNumber) AS uniq_prod_number,
  COUNT(DISTINCT ProdName) AS uniq_prod_name,
  COUNT(DISTINCT Category) AS uniq_category_fk,
  COUNT(DISTINCT Price) AS uniq_price
FROM `elated-yen-516303-t5.sales_bi_task.Products`;

-- C. Verify why OrderID is the sole primary key in Orders
SELECT
  COUNT(*) AS total_rows,
  COUNT(DISTINCT OrderID) AS uniq_order_id,
  COUNT(DISTINCT Date) AS uniq_order_date,
  COUNT(DISTINCT CustomerID) AS uniq_customer_id_fk,
  COUNT(DISTINCT ProdNumber) AS uniq_prod_number_fk,
  COUNT(DISTINCT Quantity) AS uniq_quantity
FROM `elated-yen-516303-t5.sales_bi_task.Orders`;

-- D. Evaluate candidate unique columns in ProductCategory
SELECT
  COUNT(*) AS total_rows,
  COUNT(DISTINCT CategoryID) AS uniq_category_id,
  COUNT(DISTINCT CategoryName) AS uniq_category_name,
  COUNT(DISTINCT CategoryAbbreviation) AS uniq_category_abbr
FROM `elated-yen-516303-t5.sales_bi_task.ProductCategory`;