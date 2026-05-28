-- ============================================================
-- FILE: 04_inventory_insights.sql
-- PURPOSE: Inventory health, stock alerts, and reorder analysis
-- ============================================================

USE ecommerce_inventory;

-- ------------------------------------------------------------
-- QUERY 1: Low Stock Alert — Products Below Reorder Level
-- ------------------------------------------------------------
SELECT 
    p.product_id,
    p.product_name,
    c.category_name,
    s.supplier_name,
    s.lead_time_days,
    p.stock_qty          AS current_stock,
    p.reorder_level,
    (p.reorder_level - p.stock_qty) AS units_to_reorder,
    CASE
        WHEN p.stock_qty = 0              THEN 'OUT OF STOCK'
        WHEN p.stock_qty < p.reorder_level THEN 'LOW STOCK'
        ELSE 'ADEQUATE'
    END AS stock_status
FROM products p
JOIN categories c ON p.category_id = c.category_id
JOIN suppliers  s ON p.supplier_id  = s.supplier_id
WHERE p.is_active = 1
  AND p.stock_qty <= p.reorder_level
ORDER BY stock_qty ASC;

-- ------------------------------------------------------------
-- QUERY 2: Dead Stock Detection (no sales in last 90 days)
-- ------------------------------------------------------------
SELECT 
    p.product_id,
    p.product_name,
    c.category_name,
    p.stock_qty,
    MAX(o.order_date)                        AS last_sale_date,
    DATEDIFF(CURDATE(), MAX(o.order_date))   AS days_since_last_sale,
    ROUND(p.stock_qty * p.cost_price, 2)     AS capital_tied_up
FROM products p
JOIN categories  c  ON p.category_id  = c.category_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
LEFT JOIN orders      o  ON oi.order_id  = o.order_id
WHERE p.is_active = 1 AND p.stock_qty > 0
GROUP BY p.product_id, p.product_name, c.category_name, p.stock_qty, p.cost_price
HAVING last_sale_date IS NULL 
    OR DATEDIFF(CURDATE(), MAX(o.order_date)) > 90
ORDER BY capital_tied_up DESC;

-- ------------------------------------------------------------
-- QUERY 3: Inventory Turnover Rate per Product
-- (Units Sold / Average Stock — higher = faster moving)
-- ------------------------------------------------------------
SELECT 
    p.product_id,
    p.product_name,
    c.category_name,
    COALESCE(SUM(oi.quantity), 0)    AS total_units_sold,
    p.stock_qty                      AS current_stock,
    CASE
        WHEN p.stock_qty > 0 
        THEN ROUND(COALESCE(SUM(oi.quantity), 0) * 1.0 / p.stock_qty, 2)
        ELSE NULL
    END AS turnover_ratio,
    CASE
        WHEN p.stock_qty = 0 THEN 'Out of Stock'
        WHEN COALESCE(SUM(oi.quantity), 0) * 1.0 / p.stock_qty >= 2 THEN 'Fast Moving'
        WHEN COALESCE(SUM(oi.quantity), 0) * 1.0 / p.stock_qty >= 0.5 THEN 'Moderate'
        ELSE 'Slow Moving'
    END AS movement_category
FROM products p
JOIN categories c ON p.category_id = c.category_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE p.is_active = 1
GROUP BY p.product_id, p.product_name, c.category_name, p.stock_qty
ORDER BY turnover_ratio DESC NULLS LAST;

-- ------------------------------------------------------------
-- QUERY 4: Supplier Performance — Lead Time vs. Stockout Rate
-- ------------------------------------------------------------
SELECT 
    s.supplier_id,
    s.supplier_name,
    s.country,
    s.lead_time_days,
    s.rating,
    COUNT(p.product_id)                           AS products_supplied,
    SUM(CASE WHEN p.stock_qty = 0 THEN 1 ELSE 0 END) AS stockout_count,
    ROUND(
        SUM(CASE WHEN p.stock_qty = 0 THEN 1 ELSE 0 END) * 100.0 
        / COUNT(p.product_id), 1
    )                                              AS stockout_rate_pct
FROM suppliers s
JOIN products p ON s.supplier_id = p.supplier_id
WHERE p.is_active = 1
GROUP BY s.supplier_id, s.supplier_name, s.country, s.lead_time_days, s.rating
ORDER BY stockout_rate_pct DESC, s.lead_time_days DESC;

-- ------------------------------------------------------------
-- QUERY 5: Stock Movement Summary (IN vs OUT by Product)
-- ------------------------------------------------------------
SELECT 
    p.product_name,
    SUM(CASE WHEN sm.movement_type = 'IN'         THEN sm.quantity ELSE 0 END) AS total_in,
    SUM(CASE WHEN sm.movement_type = 'OUT'        THEN ABS(sm.quantity) ELSE 0 END) AS total_out,
    SUM(CASE WHEN sm.movement_type = 'ADJUSTMENT' THEN sm.quantity ELSE 0 END) AS total_adjustments,
    p.stock_qty AS current_stock
FROM stock_movements sm
JOIN products p ON sm.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.stock_qty
ORDER BY total_out DESC;

-- ------------------------------------------------------------
-- QUERY 6: Overstock Detection (stock > 3x reorder level with low sales)
-- ------------------------------------------------------------
SELECT 
    p.product_id,
    p.product_name,
    c.category_name,
    p.stock_qty,
    p.reorder_level,
    ROUND(p.stock_qty / p.reorder_level, 1)  AS stock_to_reorder_ratio,
    COALESCE(SUM(oi.quantity), 0)             AS total_units_sold,
    ROUND(p.stock_qty * p.cost_price, 2)      AS overstock_value
FROM products p
JOIN categories c ON p.category_id = c.category_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE p.is_active = 1
  AND p.stock_qty > (p.reorder_level * 3)
GROUP BY p.product_id, p.product_name, c.category_name, p.stock_qty, p.reorder_level, p.cost_price
HAVING total_units_sold < 20
ORDER BY overstock_value DESC;

SELECT 'Inventory insights completed.' AS status;
