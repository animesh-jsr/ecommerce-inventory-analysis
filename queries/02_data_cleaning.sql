-- ============================================================
-- FILE: 02_data_cleaning.sql
-- PURPOSE: Data cleaning and validation on raw inventory data
-- ============================================================

USE ecommerce_inventory;

-- ------------------------------------------------------------
-- STEP 1: Identify & remove duplicate products (same name + supplier)
-- ------------------------------------------------------------
SELECT 
    product_name,
    supplier_id,
    COUNT(*) AS duplicate_count
FROM products
GROUP BY product_name, supplier_id
HAVING COUNT(*) > 1;

-- Remove duplicates (keep lowest product_id)
DELETE p1 FROM products p1
INNER JOIN products p2
    ON p1.product_name = p2.product_name
    AND p1.supplier_id = p2.supplier_id
    AND p1.product_id > p2.product_id;

-- ------------------------------------------------------------
-- STEP 2: Trim whitespace from string fields
-- ------------------------------------------------------------
UPDATE products
SET product_name = TRIM(product_name);

UPDATE categories
SET category_name = TRIM(category_name),
    department    = TRIM(department);

UPDATE suppliers
SET supplier_name = TRIM(supplier_name),
    country       = TRIM(country);

-- ------------------------------------------------------------
-- STEP 3: Standardize category names (fix inconsistent casing)
-- ------------------------------------------------------------
UPDATE categories
SET category_name = CONCAT(
    UPPER(SUBSTRING(LOWER(category_name), 1, 1)),
    LOWER(SUBSTRING(category_name, 2))
);

-- ------------------------------------------------------------
-- STEP 4: Handle NULL values in critical columns
-- ------------------------------------------------------------
-- Products with NULL unit_price or cost_price
SELECT product_id, product_name, unit_price, cost_price
FROM products
WHERE unit_price IS NULL OR cost_price IS NULL;

-- Set default values where price is NULL (flag for review)
UPDATE products
SET unit_price = 0.00
WHERE unit_price IS NULL;

UPDATE products
SET cost_price = 0.00
WHERE cost_price IS NULL;

-- Products with NULL stock_qty
UPDATE products
SET stock_qty = 0
WHERE stock_qty IS NULL;

-- ------------------------------------------------------------
-- STEP 5: Detect and flag negative stock or price anomalies
-- ------------------------------------------------------------
SELECT 
    product_id,
    product_name,
    stock_qty,
    unit_price,
    cost_price,
    CASE 
        WHEN stock_qty  < 0 THEN 'Negative Stock'
        WHEN unit_price < 0 THEN 'Negative Price'
        WHEN cost_price < 0 THEN 'Negative Cost'
        WHEN unit_price < cost_price THEN 'Selling Below Cost'
        ELSE 'OK'
    END AS anomaly_flag
FROM products
WHERE stock_qty < 0
   OR unit_price < 0
   OR cost_price < 0
   OR unit_price < cost_price;

-- ------------------------------------------------------------
-- STEP 6: Validate foreign key integrity (orphan check)
-- ------------------------------------------------------------
-- Products with invalid category_id
SELECT product_id, product_name, category_id
FROM products
WHERE category_id NOT IN (SELECT category_id FROM categories);

-- Products with invalid supplier_id
SELECT product_id, product_name, supplier_id
FROM products
WHERE supplier_id NOT IN (SELECT supplier_id FROM suppliers);

-- Order items with invalid product_id
SELECT item_id, order_id, product_id
FROM order_items
WHERE product_id NOT IN (SELECT product_id FROM products);

-- ------------------------------------------------------------
-- STEP 7: Check for inactive products still receiving orders
-- ------------------------------------------------------------
SELECT 
    p.product_id,
    p.product_name,
    p.is_active,
    COUNT(oi.item_id) AS order_count
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
WHERE p.is_active = 0
GROUP BY p.product_id, p.product_name, p.is_active;

-- ------------------------------------------------------------
-- STEP 8: Data quality summary report
-- ------------------------------------------------------------
SELECT
    (SELECT COUNT(*) FROM products)                        AS total_products,
    (SELECT COUNT(*) FROM products WHERE stock_qty = 0)    AS out_of_stock,
    (SELECT COUNT(*) FROM products WHERE is_active = 0)    AS inactive_products,
    (SELECT COUNT(*) FROM products WHERE unit_price = 0)   AS zero_price_products,
    (SELECT COUNT(*) FROM orders)                          AS total_orders,
    (SELECT COUNT(*) FROM order_items)                     AS total_line_items;

SELECT 'Data cleaning completed.' AS status;
