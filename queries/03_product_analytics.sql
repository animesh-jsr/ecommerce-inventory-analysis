-- ============================================================
-- FILE: 03_product_analytics.sql
-- PURPOSE: Product-level sales and performance analytics
-- ============================================================

USE ecommerce_inventory;

-- ------------------------------------------------------------
-- QUERY 1: Top 10 Best-Selling Products by Revenue
-- ------------------------------------------------------------
SELECT 
    p.product_id,
    p.product_name,
    c.category_name,
    SUM(oi.quantity)              AS total_units_sold,
    SUM(oi.quantity * oi.unit_price) AS total_revenue,
    ROUND(SUM(oi.quantity * (oi.unit_price - p.cost_price)), 2) AS gross_profit
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
GROUP BY p.product_id, p.product_name, c.category_name
ORDER BY total_revenue DESC
LIMIT 10;

-- ------------------------------------------------------------
-- QUERY 2: Profit Margin Classification using CASE
-- ------------------------------------------------------------
SELECT 
    p.product_id,
    p.product_name,
    p.unit_price,
    p.cost_price,
    ROUND(((p.unit_price - p.cost_price) / p.unit_price) * 100, 2) AS margin_pct,
    CASE
        WHEN ((p.unit_price - p.cost_price) / p.unit_price) * 100 >= 35 THEN 'High Margin'
        WHEN ((p.unit_price - p.cost_price) / p.unit_price) * 100 >= 20 THEN 'Medium Margin'
        WHEN ((p.unit_price - p.cost_price) / p.unit_price) * 100 >  0  THEN 'Low Margin'
        ELSE 'Loss-Making'
    END AS margin_tier
FROM products
WHERE is_active = 1
ORDER BY margin_pct DESC;

-- ------------------------------------------------------------
-- QUERY 3: Revenue Contribution by Category (with % share)
-- ------------------------------------------------------------
WITH category_revenue AS (
    SELECT 
        c.category_name,
        SUM(oi.quantity * oi.unit_price) AS category_total_revenue
    FROM order_items oi
    JOIN products p  ON oi.product_id  = p.product_id
    JOIN categories c ON p.category_id = c.category_id
    GROUP BY c.category_name
)
SELECT 
    category_name,
    category_total_revenue,
    ROUND(
        category_total_revenue * 100.0 / SUM(category_total_revenue) OVER(), 
        2
    ) AS revenue_share_pct,
    RANK() OVER (ORDER BY category_total_revenue DESC) AS revenue_rank
FROM category_revenue
ORDER BY revenue_rank;

-- ------------------------------------------------------------
-- QUERY 4: Products Never Sold (Dead Stock candidates)
-- ------------------------------------------------------------
SELECT 
    p.product_id,
    p.product_name,
    c.category_name,
    p.stock_qty,
    p.unit_price,
    ROUND(p.stock_qty * p.cost_price, 2) AS tied_up_capital
FROM products p
JOIN categories c ON p.category_id = c.category_id
WHERE p.product_id NOT IN (
    SELECT DISTINCT product_id FROM order_items
)
AND p.is_active = 1
ORDER BY tied_up_capital DESC;

-- ------------------------------------------------------------
-- QUERY 5: Monthly Sales Trend (last 6 months)
-- ------------------------------------------------------------
SELECT 
    DATE_FORMAT(o.order_date, '%Y-%m')    AS sales_month,
    COUNT(DISTINCT o.order_id)            AS total_orders,
    SUM(oi.quantity)                      AS units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS monthly_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
GROUP BY sales_month
ORDER BY sales_month;

-- ------------------------------------------------------------
-- QUERY 6: Average Order Value (AOV) per Customer Segment
-- ------------------------------------------------------------
WITH order_totals AS (
    SELECT 
        o.customer_id,
        o.order_id,
        SUM(oi.quantity * oi.unit_price) AS order_value
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY o.customer_id, o.order_id
)
SELECT 
    customer_id,
    COUNT(order_id)           AS total_orders,
    ROUND(SUM(order_value),2) AS lifetime_value,
    ROUND(AVG(order_value),2) AS avg_order_value,
    CASE
        WHEN AVG(order_value) >= 50000 THEN 'Premium'
        WHEN AVG(order_value) >= 15000 THEN 'Regular'
        ELSE 'Budget'
    END AS customer_segment
FROM order_totals
GROUP BY customer_id
ORDER BY lifetime_value DESC;

SELECT 'Product analytics completed.' AS status;
