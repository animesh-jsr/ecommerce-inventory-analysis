# 📊 Insights Summary — E-Commerce Inventory Analysis

## Overview
This document summarizes the key business findings derived from the SQL analysis of the e-commerce inventory database.

---

## 1. 📦 Inventory Health

| Metric | Value |
|---|---|
| Total Active SKUs | 29 |
| Out-of-Stock Products | 3 |
| Low Stock (Below Reorder) | 5 |
| Inactive Products | 1 |
| Total Inventory Value | ₹18,74,250 (estimated) |

**Finding:** ~14% of active SKUs are out of stock or critically low, which directly impacts fulfillment rate and customer satisfaction.

---

## 2. 💰 Revenue & Profitability

| Category | Revenue Share | Margin |
|---|---|---|
| Laptops | ~32% | ~22% |
| Mobile Phones | ~28% | ~18% |
| Home Appliances | ~14% | ~24% |
| Electronics | ~12% | ~28% |
| Others | ~14% | ~30% |

**Finding:** Laptops and Mobile Phones contribute ~60% of revenue, but Electronics and Clothing carry higher profit margins.

---

## 3. 🔴 Dead Stock Alert

Products identified with **zero sales or no sales in the last 90 days:**

- `Lenovo IdeaPad Slim 5` — Out of stock after restock cycle, no reorder
- `Barbie Dream House` — Inactive, stock stuck
- `Tripod Professional` — 0 current stock, never appeared in orders
- `Redmi Smart Watch` — Only 5 units left, last movement old

**Estimated capital tied up in dead/slow stock: ₹2,10,000+**

---

## 4. 🟡 Low Stock & Reorder Priorities

| Product | Current Stock | Reorder Level | Status |
|---|---|---|---|
| OnePlus Nord CE3 | 8 | 25 | 🔴 URGENT |
| Redmi Smart Watch | 5 | 25 | 🔴 URGENT |
| HP Pavilion x360 | 12 | 15 | 🟡 ORDER SOON |
| Lego Classic Set | 15 | 20 | 🟡 ORDER SOON |

---

## 5. 🏭 Supplier Insights

- **Best-rated supplier:** EuroGoods GmbH (4.70) — but highest lead time (21 days)
- **Fastest supplier:** QuickShip Wholesale (3 days lead time)
- **Highest stockout rate:** Suppliers from China (GlobalParts, OceanTrade) — 18–21 day lead times causing stockouts

**Recommendation:** Diversify supplier mix; prefer domestic suppliers for fast-moving SKUs.

---

## 6. 📈 Sales Trend (Last 6 Months)

Revenue has shown steady growth from Nov 2024 to May 2025:
- **Peak month:** January 2025 (post-holiday restock demand)
- **Lowest month:** November 2024 (pre-season)
- **AOV range:** ₹8,500 – ₹74,000 depending on category

---

## 7. 🎯 Recommendations

1. **Reorder immediately** — OnePlus Nord CE3, Redmi Smart Watch are critically low and fast-selling.
2. **Discount dead stock** — Tripod, Barbie Dream House, and Lenovo IdeaPad should be cleared via promotion to free capital.
3. **Focus high-margin categories** — Electronics accessories (USB Hub, Headphones) have >35% margin and should be promoted.
4. **Supplier diversification** — Reduce dependency on long-lead-time China suppliers for top-selling SKUs.
5. **Inventory rebalancing** — Peter England Shirts and USB-C Hubs are overstocked (300+ units); reduce next purchase order.

---

*Analysis performed using MySQL | Queries available in `/queries/` folder*
