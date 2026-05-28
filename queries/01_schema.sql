-- ============================================================
-- FILE: 01_schema.sql
-- PURPOSE: Create the e-commerce inventory database schema
-- ============================================================

CREATE DATABASE IF NOT EXISTS ecommerce_inventory;
USE ecommerce_inventory;

-- ------------------------------------------------------------
-- TABLE: categories
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS categories (
    category_id   INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL,
    department    VARCHAR(100)
);

-- ------------------------------------------------------------
-- TABLE: suppliers
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS suppliers (
    supplier_id   INT PRIMARY KEY AUTO_INCREMENT,
    supplier_name VARCHAR(150) NOT NULL,
    country       VARCHAR(100),
    lead_time_days INT DEFAULT 7,
    rating        DECIMAL(3,2)   -- 1.00 to 5.00
);

-- ------------------------------------------------------------
-- TABLE: products
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS products (
    product_id    INT PRIMARY KEY AUTO_INCREMENT,
    product_name  VARCHAR(200) NOT NULL,
    category_id   INT,
    supplier_id   INT,
    unit_price    DECIMAL(10,2),
    cost_price    DECIMAL(10,2),
    stock_qty     INT DEFAULT 0,
    reorder_level INT DEFAULT 20,
    is_active     TINYINT(1) DEFAULT 1,
    created_at    DATE,
    FOREIGN KEY (category_id) REFERENCES categories(category_id),
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);

-- ------------------------------------------------------------
-- TABLE: orders
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS orders (
    order_id      INT PRIMARY KEY AUTO_INCREMENT,
    order_date    DATE NOT NULL,
    customer_id   INT,
    status        VARCHAR(50) DEFAULT 'completed'
);

-- ------------------------------------------------------------
-- TABLE: order_items
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS order_items (
    item_id       INT PRIMARY KEY AUTO_INCREMENT,
    order_id      INT,
    product_id    INT,
    quantity      INT,
    unit_price    DECIMAL(10,2),
    FOREIGN KEY (order_id)   REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- ------------------------------------------------------------
-- TABLE: stock_movements
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS stock_movements (
    movement_id   INT PRIMARY KEY AUTO_INCREMENT,
    product_id    INT,
    movement_type ENUM('IN','OUT','ADJUSTMENT'),
    quantity      INT,
    movement_date DATE,
    notes         VARCHAR(255),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

SELECT 'Schema created successfully.' AS status;
