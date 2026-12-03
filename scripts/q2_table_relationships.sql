-- ==============================================================================
-- FINAL TASK - QUESTION 2: TABLE RELATIONSHIP & REFERENTIAL INTEGRITY AUDIT
-- Project : Bank Muamalat BI Analyst (elated-yen-516303-t5)
-- Dataset : sales_bi_task
-- Purpose : Verify 1:N relationships, foreign key completeness (0 NULLs),
--           and zero orphan records across all 4 tables
-- ==============================================================================

WITH relationship_audit AS (
  -- 1. Customers (1) -> Orders (N) via CustomerID
  SELECT
    1 AS rel_order,
    'Customers (PK: CustomerID) -> Orders (FK: CustomerID)' AS relationship_pair,
    '1:N (One-to-Many)' AS cardinality,
    COUNT(o.OrderID) AS total_child_rows,
    COUNT(c.CustomerID) AS matched_parent_rows,
    COUNTIF(o.CustomerID IS NULL) AS null_fk_rows,
    COUNTIF(o.CustomerID IS NOT NULL AND c.CustomerID IS NULL) AS orphan_child_rows,
    (SELECT COUNT(*) FROM `elated-yen-516303-t5.sales_bi_task.Customers`) AS total_parent_rows,
    COUNT(DISTINCT o.CustomerID) AS active_parent_keys
  FROM `elated-yen-516303-t5.sales_bi_task.Orders` AS o
  LEFT JOIN `elated-yen-516303-t5.sales_bi_task.Customers` AS c
    ON o.CustomerID = c.CustomerID

  UNION ALL

  -- 2. Products (1) -> Orders (N) via ProdNumber
  SELECT
    2 AS rel_order,
    'Products (PK: ProdNumber) -> Orders (FK: ProdNumber)' AS relationship_pair,
    '1:N (One-to-Many)' AS cardinality,
    COUNT(o.OrderID) AS total_child_rows,
    COUNT(p.ProdNumber) AS matched_parent_rows,
    COUNTIF(o.ProdNumber IS NULL) AS null_fk_rows,
    COUNTIF(o.ProdNumber IS NOT NULL AND p.ProdNumber IS NULL) AS orphan_child_rows,
    (SELECT COUNT(*) FROM `elated-yen-516303-t5.sales_bi_task.Products`) AS total_parent_rows,
    COUNT(DISTINCT o.ProdNumber) AS active_parent_keys
  FROM `elated-yen-516303-t5.sales_bi_task.Orders` AS o
  LEFT JOIN `elated-yen-516303-t5.sales_bi_task.Products` AS p
    ON o.ProdNumber = p.ProdNumber

  UNION ALL

  -- 3. ProductCategory (1) -> Products (N) via CategoryID = Category
  SELECT
    3 AS rel_order,
    'ProductCategory (PK: CategoryID) -> Products (FK: Category)' AS relationship_pair,
    '1:N (One-to-Many)' AS cardinality,
    COUNT(p.ProdNumber) AS total_child_rows,
    COUNT(pc.CategoryID) AS matched_parent_rows,
    COUNTIF(p.Category IS NULL) AS null_fk_rows,
    COUNTIF(p.Category IS NOT NULL AND pc.CategoryID IS NULL) AS orphan_child_rows,
    (SELECT COUNT(*) FROM `elated-yen-516303-t5.sales_bi_task.ProductCategory`) AS total_parent_rows,
    COUNT(DISTINCT p.Category) AS active_parent_keys
  FROM `elated-yen-516303-t5.sales_bi_task.Products` AS p
  LEFT JOIN `elated-yen-516303-t5.sales_bi_task.ProductCategory` AS pc
    ON p.Category = pc.CategoryID
)

SELECT
  rel_order,
  relationship_pair,
  cardinality,
  total_child_rows,
  matched_parent_rows,
  null_fk_rows,
  orphan_child_rows,
  total_parent_rows,
  active_parent_keys,
  total_parent_rows - active_parent_keys AS inactive_parent_keys,
  CASE
    WHEN total_child_rows = matched_parent_rows
     AND null_fk_rows = 0
     AND orphan_child_rows = 0
    THEN 'PASS - 100% Referential Integrity'
    ELSE 'FAIL - Orphan or NULL Foreign Keys Found'
  END AS relationship_status
FROM relationship_audit
ORDER BY rel_order;