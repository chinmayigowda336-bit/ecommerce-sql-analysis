# E-Commerce Consumer Behavior & Transactional Analysis

**Author:** Chinmayi C Gowda  
**Institution:** PES University, Bengaluru  
**Role Target:** Data Analyst / Business Intelligence Intern  
**Tech Stack:** SQL (SQLite / MySQL / PostgreSQL Compatible), Relational Schema Design  

---

## 📌 Project Objective
Model a normalized relational retail database and write analytical SQL queries to answer practical commercial questions around **category revenue drivers, VIP customer segmentation, repeat purchase behavior, city-level sales contribution, and inactive inventory (dead stock)**.

---

## 📊 Dataset Summary
The sample retail dataset in [`ecommerce_analysis.sql`](ecommerce_analysis.sql) simulates transactions across **March 2024** (`2024-03-01` to `2024-03-28`):
* **`customers` (5 rows):** Customer profiles across Bengaluru, Mumbai, Delhi, and Hyderabad.
* **`products` (6 rows):** Catalog SKUs across Electronics, Footwear, Apparel, and Accessories (`₹2,500` – `₹6,000`).
* **`orders` (8 rows):** Transactional ledger totaling **12 units sold** and **₹44,900** in gross revenue.

---

## 🏗️ Database Schema Diagram

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    PRODUCTS ||--o{ ORDERS : included_in

    CUSTOMERS {
        INT customer_id PK
        VARCHAR customer_name
        VARCHAR city
        DATE signup_date
    }
    PRODUCTS {
        INT product_id PK
        VARCHAR product_name
        VARCHAR category
        DECIMAL price
    }
    ORDERS {
        INT order_id PK
        INT customer_id FK
        INT product_id FK
        DATE order_date
        INT quantity
    }
```

---

## 💡 SQL Queries, Verified Outputs & Business Insights

### 1. Revenue by Product Category (`JOIN` + `GROUP BY` + `SUM`)
Identifies which categories contribute the largest share of units and gross revenue.

| Category | Units Sold | Total Revenue (₹) | Share of Revenue |
| :--- | :---: | :---: | :---: |
| **Electronics** | 8 | 33,000 | **73.5%** |
| **Apparel** | 3 | 8,400 | 18.7% |
| **Footwear** | 1 | 3,500 | 7.8% |

* **Finding:** Electronics drives **73.5% (₹33,000 of ₹44,900)** of total revenue, led by Smartwatches and Mechanical Keyboards.

---

### 2. High-Value VIP Customers (`3-Table JOIN` + `HAVING`)
Segments buyers whose total cumulative spend exceeds `₹10,000` for targeted loyalty retention.

| Customer Name | City | Total Spent (₹) |
| :--- | :--- | :---: |
| **Aditi Sharma** | Bengaluru | 15,500 |
| **Sneha Patel** | Bengaluru | 11,500 |

* **Finding:** Just **2 VIP customers (40% of the customer base)** generate **₹27,000 (60.1% of total revenue)**.

---

### 3. Repeat Purchase Frequency (`GROUP BY` + `HAVING COUNT > 1`)
Measures customer retention by filtering customers who placed more than one order.

| Customer Name | Total Orders | Total Items Purchased |
| :--- | :---: | :---: |
| **Aditi Sharma** | 3 | 4 |
| **Sneha Patel** | 2 | 3 |

* **Finding:** Repeat buyers account for **5 out of 8 total orders (62.5%)**, confirming that retention drives most order volume.

---

### 4. City-Wise Geographic Revenue (`COUNT(DISTINCT)` + `GROUP BY`)
Tracks city-level revenue contribution to guide regional inventory and marketing allocation.

| City | Orders Placed | City Revenue (₹) | Share of Revenue |
| :--- | :---: | :---: | :---: |
| **Bengaluru** | 5 | 27,000 | **60.1%** |
| **Delhi** | 1 | 8,400 | 18.7% |
| **Hyderabad** | 1 | 6,000 | 13.4% |
| **Mumbai** | 1 | 3,500 | 7.8% |

* **Finding:** **Bengaluru** leads both order volume (**62.5%** of orders) and revenue (**60.1%**).

---

### 5. Dead Stock / Unordered Products (`LEFT JOIN` + `WHERE IS NULL`)
Detects catalog SKUs that have received zero orders to flag slow-moving inventory.

| Product ID | Product Name | Category | Price (₹) |
| :---: | :--- | :--- | :---: |
| 106 | **Leather Backpack** | Accessories | 3,200 |

* **Finding:** **1 of 6 SKUs (`Leather Backpack`)** has zero orders—recommendation is to run a promotional bundle with Electronics or pause restocking.

---

## 🚀 How to Execute Locally

### Option 1: Online (Zero Setup)
1. Open [SQLiteOnline.com](https://sqliteonline.com) or [DB Fiddle](https://www.db-fiddle.com/).
2. Paste the contents of [`ecommerce_analysis.sql`](ecommerce_analysis.sql) and click **Run**.

### Option 2: Python + SQLite (Local Terminal)
```bash
python -c "import sqlite3, pathlib; conn = sqlite3.connect(':memory:'); conn.executescript(pathlib.Path('ecommerce_analysis.sql').read_text())"
```
Or run directly in **MySQL Workbench** / **PostgreSQL (`psql`)**.
