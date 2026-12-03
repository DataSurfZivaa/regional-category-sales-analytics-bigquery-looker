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
ORDER BY row ASC;