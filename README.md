# E-Commerce Consumer Behaviour & Transactional Analysis

**Created by:** Chinmayi C Gowda  
**Institution:** PES University, Bengaluru  
**Project Area:** Data Analytics & SQL  
**Tech Used:** SQL (Tested with SQLite), Relational Database Design

---

## 📌 About the Project
I created this project to practise using **SQL** to analyse retail transactions and understand customer purchasing patterns.

Using a **simulated/sample retail dataset** (`ecommerce_analysis.sql`) with three related tables—`customers`, `products`, and `orders`—I designed the relational schema and wrote five SQL queries to answer practical business questions around category revenue, high-value buyers, repeat orders, city-level sales, and products with zero orders.

---

## 📊 Dataset Overview
The sample dataset simulates transactions across **March 2024** (`2024-03-01` to `2024-03-28`):

| Table | Records | Description |
| :--- | :---: | :--- |
| **`customers`** | 5 | Customer names, cities, and signup dates |
| **`products`** | 6 | Product names, categories, and prices (`₹2,500` – `₹6,000`) |
| **`orders`** | 8 | Order records linking customers, products, dates, and quantities |

- **Total units sold:** `12`
- **Total gross revenue:** `₹44,900` *(computed as `SUM(quantity * price)`)*
- **Cities covered:** Bengaluru, Mumbai, Delhi, and Hyderabad

---

## 🏗️ Database Structure (ER Diagram)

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

## 💡 SQL Queries & Findings

### 1. Revenue by Product Category
**SQL concepts:** `JOIN`, `GROUP BY`, `SUM(o.quantity * p.price)`

| Category | Units Sold | Revenue | Share |
| :--- | :---: | :---: | :---: |
| **Electronics** | 8 | ₹33,000 | **73.5%** |
| **Apparel** | 3 | ₹8,400 | 18.7% |
| **Footwear** | 1 | ₹3,500 | 7.8% |

**What I found:** Electronics generated **73.5%** of total revenue (`₹33,000` out of `₹44,900`), making it the strongest category in the sample dataset.

---

### 2. Identifying High-Value Customers
**SQL concepts:** 3-table `JOIN`, `GROUP BY`, `HAVING SUM(o.quantity * p.price) > 10000`

| Customer | City | Total Spend |
| :--- | :--- | :---: |
| **Aditi Sharma** | Bengaluru | ₹15,500 |
| **Sneha Patel** | Bengaluru | ₹11,500 |

**What I found:** Two customers spent more than `₹10,000`, together contributing **₹27,000 (60.1%)** of total revenue.

---

### 3. Analysing Repeat Purchases
**SQL concepts:** `JOIN`, `GROUP BY`, `HAVING COUNT(o.order_id) > 1`

| Customer | Total Orders | Items Purchased |
| :--- | :---: | :---: |
| **Aditi Sharma** | 3 | 4 |
| **Sneha Patel** | 2 | 3 |

**What I found:** Repeat customers placed **5 out of 8 orders (62.5%)** in the dataset. *(Note: `order_id` is the primary key in `orders`, so each row represents a distinct order.)*

---

### 4. City-Wise Revenue Analysis
**SQL concepts:** 3-table `JOIN`, `COUNT(DISTINCT o.order_id)`, `GROUP BY`

| City | Orders | Revenue | Share |
| :--- | :---: | :---: | :---: |
| **Bengaluru** | 5 | ₹27,000 | **60.1%** |
| **Delhi** | 1 | ₹8,400 | 18.7% |
| **Hyderabad** | 1 | ₹6,000 | 13.4% |
| **Mumbai** | 1 | ₹3,500 | 7.8% |

**What I found:** Bengaluru accounted for **60.1%** of total revenue and **5 of 8** orders.

---

### 5. Identifying Products Without Orders
**SQL concepts:** `LEFT JOIN`, `WHERE o.order_id IS NULL`

| Product ID | Product | Category | Price |
| :---: | :--- | :--- | :---: |
| `106` | **Leather Backpack** | Accessories | ₹3,200 |

**What I found:** The **Leather Backpack** (`1` of `6` products) had zero orders during March 2024, flagging it for promotional bundling or restock review.

---

## 🛠️ SQL Concepts Practised
- Relational database design with primary and foreign keys
- `INNER JOIN` (2-table and 3-table joins) and `LEFT JOIN` anti-joins (`IS NULL`)
- `GROUP BY`, `HAVING`, `ORDER BY`, `SUM`, `COUNT`, and `COUNT(DISTINCT)`

---

## 🚀 How to Run the Project

### Option 1: Online SQL Editor
1. Open [SQLite Online](https://sqliteonline.com/).
2. Copy the contents of [`ecommerce_analysis.sql`](ecommerce_analysis.sql) and run the script.

### Option 2: Python + SQLite
```bash
python -c "import sqlite3, pathlib; conn = sqlite3.connect(':memory:'); conn.executescript(pathlib.Path('ecommerce_analysis.sql').read_text()); print('SQL script executed successfully')"
```

---

## 📚 What I Learned
This project gave me practical experience connecting normalized tables with `JOIN`s, filtering grouped aggregates with `HAVING`, and catching missing-record edge cases using `LEFT JOIN ... WHERE IS NULL`.
