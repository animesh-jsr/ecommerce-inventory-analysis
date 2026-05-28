-- ============================================================
-- FILE: 05_business_reports.sql
-- PURPOSE: Executive-level KPI reports and business summaries
-- ============================================================

USE ecommerce_inventory;

-- ------------------------------------------------------------
-- REPORT 1: Executive KPI Dashboard Summary
-- ------------------------------------------------------------
SELECT 
    ROUND(SUM(oi.quantity * oi.unit_price), 2)             AS total_revenue,
    ROUND(SUM(oi.quantity * (oi.unit_price - p.cost_price)), 2) AS total_gross_profit,
    ROUND(
        SUM(oi.quantity * (oi.unit_price - p.cost_price)) * 100.0 
        / SUM(oi.quantity * oi.unit_price), 2
    )                                                       AS overall_margin_pct,
    COUNT(DISTINCT o.order_id)                              AS total_orders,
    SUM(oi.quantity)                                        AS total_units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price) / COUNT(DISTINCT o.order_id), 2) AS avg_order_value
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products    p  ON oi.product_id = p.product_id;

-- ------------------------------------------------------------
-- REPORT 2: Inventory Health Overview
-- ------------------------------------------------------------
SELECT
    COUNT(*)                                                   AS total_skus,
    SUM(CASE WHEN stock_qty = 0               THEN 1 ELSE 0 END) AS out_of_stock_skus,
    SUM(CASE WHEN stock_qty < reorder_level 
              AND stock_qty > 0               THEN 1 ELSE 0 END) AS low_stock_skus,
    SUM(CASE WHEN stock_qty >= reorder_level  THEN 1 ELSE 0 END) AS healthy_stock_skus,
    SUM(CASE WHEN is_active = 0               THEN 1 ELSE 0 END) AS inactive_skus,
    ROUND(SUM(stock_qty * cost_price), 2)                        AS total_inventory_value
FROM products;

-- ------------------------------------------------------------
-- REPORT 3: Top 5 Categories by Gross Profit
-- ------------------------------------------------------------
SELECT 
    c.category_name,
    COUNT(DISTINCT p.product_id)                              AS product_count,
    SUM(oi.quantity)                                          AS total_units,
    ROUND(SUM(oi.quantity * oi.unit_price), 2)                AS revenue,
    ROUND(SUM(oi.quantity * (oi.unit_price - p.cost_price)),2) AS gross_profit,
    ROUND(
        SUM(oi.quantity * (oi.unit_price - p.cost_price)) * 100.0
        / SUM(oi.quantity * oi.unit_price), 2
    )                                                          AS margin_pct
FROM categories c
JOIN products    p  ON c.category_id = p.category_id
JOIN order_items oi ON p.product_id  = oi.product_id
GROUP BY c.category_id, c.category_name
ORDER BY gross_profit DESC
LIMIT 5;

-- ------------------------------------------------------------
-- REPORT 4: Reorder Priority List (Actionable Procurement Report)
-- ------------------------------------------------------------
SELECT 
    p.product_id,
    p.product_name,
    c.category_name,
    s.supplier_name,
    s.country                                   AS supplier_country,
    s.lead_time_days,
    p.stock_qty                                 AS current_stock,
    p.reorder_level                             AS reorder_threshold,
    (p.reorder_level * 2 - p.stock_qty)         AS suggested_reorder_qty,
    ROUND((p.reorder_level * 2 - p.stock_qty) * p.cost_price, 2) AS estimated_reorder_cost,
    CASE
        WHEN p.stock_qty = 0               THEN '🔴 URGENT'
        WHEN p.stock_qty < p.reorder_level THEN '🟡 ORDER SOON'
        ELSE '🟢 MONITOR'
    END AS priority
FROM products p
JOIN categories c ON p.category_id = c.category_id
JOIN suppliers  s ON p.supplier_id  = s.supplier_id
WHERE p.is_active = 1
  AND p.stock_qty < p.reorder_level
ORDER BY 
    FIELD(priority, '🔴 URGENT', '🟡 ORDER SOON', '🟢 MONITOR'),
    estimated_reorder_cost DESC;

-- ------------------------------------------------------------
-- REPORT 5: Product Performance Scorecard (Window Functions)
-- ------------------------------------------------------------
WITH product_sales AS (
    SELECT 
        p.product_id,
        p.product_name,
        c.category_name,
        SUM(oi.quantity)                            AS units_sold,
        ROUND(SUM(oi.quantity * oi.unit_price), 2)  AS revenue,
        ROUND(SUM(oi.quantity * (oi.unit_price - p.cost_price)), 2) AS profit
    FROM products p
    JOIN categories  c  ON p.category_id  = c.category_id
    JOIN order_items oi ON p.product_id   = oi.product_id
    GROUP BY p.product_id, p.product_name, c.category_name
)
SELECT 
    product_id,
    product_name,
    category_name,
    units_sold,
    revenue,
    profit,
    RANK()       OVER (ORDER BY revenue DESC)                       AS revenue_rank,
    RANK()       OVER (PARTITION BY category_name ORDER BY revenue DESC) AS rank_in_category,
    ROUND(revenue * 100.0 / SUM(revenue) OVER(), 2)                AS revenue_share_pct,
    NTILE(4)     OVER (ORDER BY revenue DESC)                       AS performance_quartile
FROM product_sales
ORDER BY revenue_rank;

-- ------------------------------------------------------------
-- REPORT 6: Capital-at-Risk from Dead & Overstock Inventory
-- ------------------------------------------------------------
SELECT
    'Dead Stock (Never Sold)'                          AS inventory_risk_type,
    COUNT(*)                                           AS sku_count,
    ROUND(SUM(p.stock_qty * p.cost_price), 2)          AS capital_at_risk
FROM products p
WHERE p.is_active = 1 
  AND p.stock_qty > 0
  AND p.product_id NOT IN (SELECT DISTINCT product_id FROM order_items)

UNION ALL

SELECT
    'Overstock (>3x Reorder Level, Low Sales)'        AS inventory_risk_type,
    COUNT(*)                                           AS sku_count,
    ROUND(SUM(p.stock_qty * p.cost_price), 2)          AS capital_at_risk
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE p.is_active = 1
  AND p.stock_qty > (p.reorder_level * 3)
GROUP BY p.product_id
HAVING COALESCE(SUM(oi.quantity), 0) < 20;

SELECT 'Business reports completed. Analysis ready.' AS status;
