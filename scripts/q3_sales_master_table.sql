-- ==============================================================================
-- FINAL TASK - QUESTION 3: SALES MASTER TABLE CREATION & VERIFICATION
-- Company : PT Sejahtera Bersama
-- Project : Bank Muamalat BI Analyst (elated-yen-516303-t5)
-- Dataset : sales_bi_task
-- Purpose : Build a denormalized sales master table in snake_case ordered
--           from earliest to latest transaction date, then audit output quality
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- 1. CREATE MASTER TABLE: sales_master
-- ------------------------------------------------------------------------------
CREATE OR REPLACE TABLE `elated-yen-516303-t5.sales_bi_task.sales_master` AS
WITH joined_sales AS (
  SELECT
    o.OrderID AS order_id,
    o.Date AS order_date,
    pc.CategoryName AS category_name,
    p.ProdName AS product_name,
    p.Price AS product_price,
    o.Quantity AS order_qty,
    ROUND(CAST(p.Price AS FLOAT64) * CAST(o.Quantity AS FLOAT64), 2) AS total_sales,
    c.CustomerEmail AS cust_email,
    c.CustomerCity AS cust_city
  FROM `elated-yen-516303-t5.sales_bi_task.Orders` AS o
  INNER JOIN `elated-yen-516303-t5.sales_bi_task.Products` AS p
    ON o.ProdNumber = p.ProdNumber
  INNER JOIN `elated-yen-516303-t5.sales_bi_task.ProductCategory` AS pc
    ON p.Category = pc.CategoryID
  INNER JOIN `elated-yen-516303-t5.sales_bi_task.Customers` AS c
    ON o.CustomerID = c.CustomerID
)
SELECT
  ROW_NUMBER() OVER (ORDER BY order_date ASC, order_id ASC) AS row,
  order_date,
  category_name,
  product_name,
  product_price,
  order_qty,
  total_sales,
  cust_email,
  cust_city
FROM joined_sales
ORDER BY order_date ASC, order_id ASC;

-- ------------------------------------------------------------------------------
-- 2. TABLE MASTER
-- ------------------------------------------------------------------------------
SELECT
  row,
  order_date,
  category_name,
  product_name,
  product_price,
  order_qty,
  total_sales,
  cust_email,
  cust_city
FROM `elated-yen-516303-t5.sales_bi_task.sales_master`
ORDER BY row ASC
LIMIT 20;

-- ------------------------------------------------------------------------------
-- 3. POST-BUILD QUALITY & RECONCILIATION AUDIT
-- ------------------------------------------------------------------------------
SELECT
  COUNT(*) AS total_rows,
  MIN(row) AS min_row_num,
  MAX(row) AS max_row_num,
  MIN(order_date) AS earliest_order_date,
  MAX(order_date) AS latest_order_date,
  COUNTIF(order_date IS NULL) AS null_order_date,
  COUNTIF(category_name IS NULL) AS null_category_name,
  COUNTIF(product_name IS NULL) AS null_product_name,
  COUNTIF(product_price IS NULL) AS null_product_price,
  COUNTIF(order_qty IS NULL) AS null_order_qty,
  COUNTIF(total_sales IS NULL) AS null_total_sales,
  COUNTIF(cust_email IS NULL) AS null_cust_email,
  COUNTIF(cust_city IS NULL) AS null_cust_city,
  ROUND(SUM(total_sales), 2) AS grand_total_sales
FROM `elated-yen-516303-t5.sales_bi_task.sales_master`;