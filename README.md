# 🛒 E-Commerce Inventory Analysis — SQL

A end-to-end SQL-based e-commerce inventory analysis system built using **MySQL**. This project covers data cleaning, product-level analytics, and generating actionable business insights using advanced SQL techniques.

---

## 📁 Project Structure

```
ecommerce-inventory-analysis/
│
├── data/
│   └── seed_data.sql          # Sample data: products, orders, categories, suppliers
│
├── queries/
│   ├── 01_schema.sql          # Database & table creation
│   ├── 02_data_cleaning.sql   # Data cleaning & validation
│   ├── 03_product_analytics.sql   # Product-level analytics
│   ├── 04_inventory_insights.sql  # Inventory insights
│   └── 05_business_reports.sql    # Business KPI reports
│
├── reports/
│   └── insights_summary.md    # Key findings & insights
│
└── README.md
```

---

## 🧰 Tech Stack

- **Database:** MySQL 8.0+
- **Language:** SQL
- **Concepts Used:** JOINs, Aggregations, CASE Logic, CTEs, Window Functions, Subqueries

---

## 🚀 How to Run

1. **Clone the repository**
   ```bash
   git clone https://github.com/YOUR_USERNAME/ecommerce-inventory-analysis.git
   cd ecommerce-inventory-analysis
   ```

2. **Open MySQL** (via MySQL Workbench, DBeaver, or terminal)

3. **Run files in order:**
   ```sql
   SOURCE queries/01_schema.sql;
   SOURCE data/seed_data.sql;
   SOURCE queries/02_data_cleaning.sql;
   SOURCE queries/03_product_analytics.sql;
   SOURCE queries/04_inventory_insights.sql;
   SOURCE queries/05_business_reports.sql;
   ```

---

## 📊 Key Business Insights Generated

| Analysis | Description |
|---|---|
| 🔴 Dead Stock | Products with zero sales in last 90 days |
| 🟡 Low Stock Alert | Items below reorder threshold |
| 🟢 Top Performers | Best-selling products by revenue |
| 📦 Category Analysis | Revenue & margin by product category |
| 🔁 Reorder Efficiency | Supplier lead time vs. stockout rate |
| 💰 Profit Margins | CASE-based margin tier classification |

---

## 🧹 Data Cleaning Steps

- Removed duplicate product entries
- Standardized inconsistent category names
- Handled NULL values in price and stock columns
- Validated negative stock/price anomalies
- Trimmed whitespace from string fields

---

## 📌 Sample Insight

> **Top 3 categories contribute to 68% of total revenue**, while 22% of SKUs are classified as dead stock — representing tied-up capital that can be liquidated or discounted.

---

## 👤 Author

**Your Name**  
[LinkedIn](https://linkedin.com) • [GitHub](https://github.com/YOUR_USERNAME)
