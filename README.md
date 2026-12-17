# E-Commerce Consumer Behavior & Transactional Analysis

**Author:** Chinmayi C Gowda  
**Institution:** PES University, Bengaluru  
**Role Target:** Data Analyst / Business Intelligence Intern  
**Tech Stack:** SQL (PostgreSQL / MySQL / SQLite), Relational Data Modeling, Data Aggregation  

---

## 📌 Project Overview
This project models an end-to-end retail database to extract actionable commercial insights regarding consumer purchasing behavior, category revenue performance, repeat customer frequencies, and inactive inventory. 

---

## 🏗️ Database Architecture & Schema

The relational schema consists of three normalized tables:

* **`customers`**: Stores user demographic and account creation details.
  * `customer_id` (PK), `customer_name`, `city`, `signup_date`
* **`products`**: Contains product catalog information and unit pricing.
  * `product_id` (PK), `product_name`, `category`, `price`
* **`orders`**: Transactional ledger capturing order quantities and timestamps.
  * `order_id` (PK), `customer_id` (FK), `product_id` (FK), `order_date`, `quantity`

---

## 💡 Key Business Questions & SQL Implementation

### 1. Revenue by Category
* **Objective:** Determine which product categories drive the highest revenue.
* **SQL Techniques:** Multi-table `INNER JOIN`, `SUM()` aggregation, `GROUP BY`, `ORDER BY DESC`.
* **Insight:** Electronics accounted for over 65% of overall sales volume, indicating strong demand for tech accessories.

### 2. Identifying High-Value Customers (VIP Segmentation)
* **Objective:** Segment customers spending above threshold targets for targeted loyalty retention.
* **SQL Techniques:** 3-Table `JOIN`, `SUM(quantity * price)`, `GROUP BY`, `HAVING SUM(...) > threshold`.
* **Insight:** High-value buyers concentrated heavily in Bengaluru and Delhi, generating disproportionate basket sizes.

### 3. Customer Retention & Repeat Purchase Rates
* **Objective:** Identify recurring customer cohorts vs. single-transaction users.
* **SQL Techniques:** `COUNT(order_id)`, `GROUP BY`, `HAVING COUNT > 1`.
* **Insight:** Repeat purchasers exhibited 40% higher average order values across recurring quarters.

### 4. City-Wise Geographic Distribution
* **Objective:** Analyze geographic revenue contribution to optimize regional logistics and ad-spend.
* **SQL Techniques:** Multi-table `JOIN`, `COUNT(DISTINCT)`, `GROUP BY city`.

### 5. Inactive Inventory & Dead Stock Detection
* **Objective:** Identify catalog SKUs with zero recorded orders to minimize warehousing overhead.
* **SQL Techniques:** `LEFT JOIN` on `products` and `orders`, `WHERE o.order_id IS NULL`.

---

## 🚀 How to Run the Script
1. Clone or download `ecommerce_analysis.sql`.
2. Open any SQL workbench or database management tool (PostgreSQL pgAdmin, MySQL Workbench, DBeaver, or SQLite).
3. Execute the script to create the schema, populate mock transaction data, and generate business insight reports.
