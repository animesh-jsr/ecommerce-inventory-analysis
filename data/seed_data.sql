-- ============================================================
-- FILE: seed_data.sql
-- PURPOSE: Insert realistic sample data for analysis
-- ============================================================

USE ecommerce_inventory;

-- ------------------------------------------------------------
-- Categories
-- ------------------------------------------------------------
INSERT INTO categories (category_name, department) VALUES
('Electronics',       'Technology'),
('Mobile Phones',     'Technology'),
('Laptops',           'Technology'),
('Home Appliances',   'Household'),
('Kitchen',           'Household'),
('Clothing - Men',    'Fashion'),
('Clothing - Women',  'Fashion'),
('Sports & Fitness',  'Lifestyle'),
('Books',             'Education'),
('Toys & Games',      'Kids');

-- ------------------------------------------------------------
-- Suppliers
-- ------------------------------------------------------------
INSERT INTO suppliers (supplier_name, country, lead_time_days, rating) VALUES
('TechSource India',      'India',  5,  4.50),
('GlobalParts Ltd.',      'China',  14, 3.80),
('QuickShip Wholesale',   'India',  3,  4.20),
('EuroGoods GmbH',        'Germany',21, 4.70),
('FastTrack Suppliers',   'India',  4,  4.00),
('OceanTrade Co.',        'China',  18, 3.50),
('PrimeMart Distributors','India',  6,  4.30),
('AlphaWare Inc.',        'USA',    10, 4.60);

-- ------------------------------------------------------------
-- Products (mix of active/inactive, varying stock levels)
-- ------------------------------------------------------------
INSERT INTO products (product_name, category_id, supplier_id, unit_price, cost_price, stock_qty, reorder_level, is_active, created_at) VALUES
('Samsung Galaxy M34',         2, 1, 18999.00, 15500.00, 120, 30, 1, '2023-01-10'),
('iPhone 14',                  2, 8, 72999.00, 62000.00,  45, 20, 1, '2023-02-15'),
('OnePlus Nord CE3',           2, 1, 24999.00, 20000.00,   8, 25, 1, '2023-03-01'),
('Dell Inspiron 15',           3, 8, 55000.00, 44000.00,  30, 15, 1, '2023-01-20'),
('HP Pavilion x360',           3, 8, 62000.00, 51000.00,  12, 15, 1, '2023-04-10'),
('Lenovo IdeaPad Slim 5',      3, 2, 49999.00, 39000.00,   0, 15, 1, '2023-05-05'),
('LG 32" Smart TV',            1, 6, 28000.00, 21000.00,  55, 20, 1, '2023-02-20'),
('Sony 43" Bravia TV',         1, 6, 42000.00, 33000.00,  20, 15, 1, '2023-03-15'),
('Philips Air Fryer',          5, 4, 7500.00,  5200.00,   75, 30, 1, '2023-06-01'),
('Prestige Mixer Grinder',     5, 7, 4200.00,  3000.00,  200, 50, 1, '2023-01-05'),
('Whirlpool Washing Machine',  4, 4, 32000.00, 25000.00,  18, 10, 1, '2023-07-10'),
('Godrej Refrigerator 253L',   4, 7, 27500.00, 21000.00,  22, 10, 1, '2023-04-22'),
('Nike Running Shoes',         8, 8, 5999.00,  3500.00,   90, 40, 1, '2023-05-18'),
('Adidas Track Pants',         6, 5, 2499.00,  1400.00,  150, 50, 1, '2023-02-28'),
('Levis 511 Jeans',            6, 5, 3499.00,  2100.00,   60, 30, 1, '2023-03-10'),
('Zara Floral Dress',          7, 4, 3999.00,  2500.00,   35, 20, 1, '2023-06-15'),
('Peter England Shirt',        6, 3, 1299.00,   700.00,  300, 80, 1, '2023-01-25'),
('Yoga Mat Premium',           8, 5, 1599.00,   800.00,   45, 25, 1, '2023-08-01'),
('Dumbbell Set 10kg',          8, 2, 2999.00,  1800.00,   28, 20, 1, '2023-07-20'),
('Harry Potter Box Set',       9, 3, 2499.00,  1500.00,   70, 30, 1, '2023-04-05'),
('NCERT Class 10 Pack',        9, 7, 899.00,    450.00,  180, 60, 1, '2023-02-10'),
('Lego Classic Set',          10, 8, 3999.00,  2800.00,   15, 20, 1, '2023-09-01'),
('Barbie Dream House',        10, 6, 5499.00,  4000.00,    0, 15, 0, '2022-11-01'),
('Bluetooth Headphones JBL',   1, 1, 4999.00,  3200.00,   88, 35, 1, '2023-05-12'),
('boAt Airdopes 141',          1, 7, 1499.00,   800.00,  220, 60, 1, '2023-03-22'),
('Redmi Smart Watch',          1, 1, 3999.00,  2700.00,    5, 25, 1, '2023-08-15'),
('Canon DSLR EOS 1500D',       1, 8, 39999.00, 32000.00,  10, 8,  1, '2023-06-30'),
('Tripod Professional',        1, 2, 2199.00,  1200.00,    0, 15, 1, '2023-07-05'),
('USB-C Hub 7-in-1',           1, 2,  999.00,   500.00,  310, 80, 1, '2023-04-18'),
('Wireless Mouse Logitech',    1, 8, 2999.00,  1900.00,   65, 30, 1, '2023-05-30');

-- ------------------------------------------------------------
-- Orders (last 6 months)
-- ------------------------------------------------------------
INSERT INTO orders (order_date, customer_id, status) VALUES
('2024-11-05', 101, 'completed'),
('2024-11-12', 102, 'completed'),
('2024-11-20', 103, 'completed'),
('2024-12-01', 104, 'completed'),
('2024-12-10', 105, 'completed'),
('2024-12-15', 106, 'completed'),
('2024-12-22', 107, 'completed'),
('2025-01-03', 108, 'completed'),
('2025-01-14', 109, 'completed'),
('2025-01-25', 110, 'completed'),
('2025-02-05', 111, 'completed'),
('2025-02-18', 112, 'completed'),
('2025-03-02', 113, 'completed'),
('2025-03-15', 114, 'completed'),
('2025-03-28', 115, 'completed'),
('2025-04-04', 116, 'completed'),
('2025-04-18', 117, 'completed'),
('2025-05-01', 118, 'completed'),
('2025-05-10', 119, 'completed'),
('2025-05-20', 120, 'completed');

-- ------------------------------------------------------------
-- Order Items
-- ------------------------------------------------------------
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1,  1,  2, 18999.00), (1, 24,  1,  4999.00),
(2,  2,  1, 72999.00), (2, 30,  1,  2999.00),
(3,  9,  3,  7500.00), (3, 10,  2,  4200.00),
(4,  4,  1, 55000.00), (4, 29,  2,   999.00),
(5, 13,  2,  5999.00), (5, 18,  1,  1599.00),
(6,  7,  1, 28000.00), (6, 25,  3,  1499.00),
(7, 17, 10,  1299.00), (7, 14,  4,  2499.00),
(8,  5,  1, 62000.00), (8, 24,  2,  4999.00),
(9, 20,  2,  2499.00), (9, 21,  5,   899.00),
(10, 11, 1, 32000.00), (10,12,  1, 27500.00),
(11, 1,  3, 18999.00), (11,26,  1,  3999.00),
(12, 3,  1, 24999.00), (12,19,  2,  2999.00),
(13, 15, 2,  3499.00), (13,16,  1,  3999.00),
(14, 8,  1, 42000.00), (14,27,  1, 39999.00),
(15, 25, 5,  1499.00), (15,29,  4,   999.00),
(16, 10, 3,  4200.00), (16,9,   1,  7500.00),
(17, 13, 1,  5999.00), (17,18,  2,  1599.00),
(18, 2,  1, 72999.00), (18,30,  2,  2999.00),
(19, 17, 6,  1299.00), (19,21,  3,   899.00),
(20, 22, 1,  3999.00), (20,20,  1,  2499.00);

-- ------------------------------------------------------------
-- Stock Movements
-- ------------------------------------------------------------
INSERT INTO stock_movements (product_id, movement_type, quantity, movement_date, notes) VALUES
(6,  'IN',         50, '2025-03-01', 'Restock from supplier'),
(6,  'OUT',        50, '2025-04-10', 'Sold out - no reorder'),
(3,  'OUT',        17, '2025-04-15', 'Sales depletion'),
(26, 'OUT',        20, '2025-03-20', 'Sales depletion'),
(28, 'IN',         30, '2025-02-10', 'Initial stock'),
(28, 'OUT',        30, '2025-03-01', 'Damaged in warehouse'),
(23, 'ADJUSTMENT', -1, '2025-01-15', 'Inventory audit correction'),
(29, 'IN',        200, '2025-01-01', 'Bulk import'),
(29, 'OUT',       -50, '2025-04-30', 'Returned to supplier'),
(1,  'IN',         80, '2025-02-01', 'Restock'),
(10, 'IN',        150, '2025-01-15', 'Bulk restock');

SELECT 'Seed data inserted successfully.' AS status;
