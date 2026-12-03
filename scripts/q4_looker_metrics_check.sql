-- ==============================================================================
-- FINAL TASK - QUESTION 4: LOOKER STUDIO METRICS VERIFICATION QUERIES
-- Company : PT Sejahtera Bersama
-- Project : Bank Muamalat BI Analyst (elated-yen-516303-t5)
-- Dataset : sales_bi_task
-- Source  : sales_master (3,339 rows, 2020-01-01 to 2021-12-31)
-- ==============================================================================

-- 1. Overall total sales
SELECT
  ROUND(SUM(total_sales), 2) AS overall_total_sales
FROM `elated-yen-516303-t5.sales_bi_task.sales_master`;

-- 2. Overall total sales by product category
SELECT
  category_name,
  ROUND(SUM(total_sales), 2) AS total_sales
FROM `elated-yen-516303-t5.sales_bi_task.sales_master`
GROUP BY category_name
ORDER BY total_sales DESC;

-- 3. Overall total quantity by product category
SELECT
  category_name,
  SUM(order_qty) AS total_qty
FROM `elated-yen-516303-t5.sales_bi_task.sales_master`
GROUP BY category_name
ORDER BY total_qty DESC;

-- 4. Total sales by city
SELECT
  cust_city,
  ROUND(SUM(total_sales), 2) AS total_sales
FROM `elated-yen-516303-t5.sales_bi_task.sales_master`
GROUP BY cust_city
ORDER BY total_sales DESC;

-- 5. Total quantity by city
SELECT
  cust_city,
  SUM(order_qty) AS total_qty
FROM `elated-yen-516303-t5.sales_bi_task.sales_master`
GROUP BY cust_city
ORDER BY total_qty DESC;

-- 6. Top 5 product categories with the highest sales
SELECT
  category_name,
  ROUND(SUM(total_sales), 2) AS total_sales
FROM `elated-yen-516303-t5.sales_bi_task.sales_master`
GROUP BY category_name
ORDER BY total_sales DESC, category_name ASC
LIMIT 5;

-- 7. Top 5 product categories with the highest quantity
SELECT
  category_name,
  SUM(order_qty) AS total_qty
FROM `elated-yen-516303-t5.sales_bi_task.sales_master`
GROUP BY category_name
ORDER BY total_qty DESC, category_name ASC
LIMIT 5;