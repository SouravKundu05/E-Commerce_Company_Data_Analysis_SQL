# 🛒 E‑Commerce Company Data Analysis (SQL Project)

## 📌 Project Overview

This project analyzes an e‑commerce company dataset using SQL to extract business insights related to customers, orders, products, and revenue trends. The goal is to perform data cleaning, exploratory analysis, and business intelligence queries that help stakeholders make data‑driven decisions.

The analysis focuses on customer behavior, sales trends, product performance, and market targeting strategies.

---

## 🗂️ Database & Tables

Database Created:

```
case_study_E_Commerce_Company
```

Tables Used:

* `e-commerce-customers` → Customer details and location
* `e-commerce-orders` → Order transactions and total amount
* `e-commerce-orderdetails` → Product quantity and price per order
* `e-commerce-products` → Product category information

---

## 🧹 Data Cleaning Performed

* Removed unwanted characters from ID columns
* Standardized column names
* Converted `order_date` datatype to DATE
* Verified table structure using `DESC`

---

## 📊 Business Questions Solved

### 1️⃣ Market Analysis

* Top 3 cities with highest customers
* Identified key target markets for logistics & marketing

### 2️⃣ Customer Segmentation

Customers categorized based on number of orders:

* One‑time buyers
* Occasional shoppers
* Regular customers

Also analyzed relationship between number of customers vs number of orders.

---

### 3️⃣ Product Performance

* Products with avg quantity = 2 but high revenue (premium trend detection)
* Category‑wise unique customer count
* High demand category identified: **Electronics**

---

### 4️⃣ Sales Trend Analysis

* Month‑on‑month sales growth
* Percentage change calculation using window functions
* Largest decline detected: **February 2024**

---

## 🧠 SQL Concepts Used

* DDL & DML Commands
* JOINS (INNER JOIN)
* GROUP BY & HAVING
* CTE (Common Table Expressions)
* Window Functions (`LAG`)
* Aggregate Functions (`SUM`, `COUNT`, `AVG`)
* CASE Statements (Customer segmentation)
* Date Functions (`DATE_FORMAT`)

---

## 📈 Key Insights

* Occasional shoppers form the largest customer segment
* Electronics category has the widest customer reach
* Customer count decreases as order frequency increases
* Certain products generate high revenue despite low quantity purchases
* Sales dropped most significantly in Feb‑2024

---

## 🛠️ Tools Used

* MySQL / SQL

---

## 📁 How to Use

1. Create the database in MySQL
2. Import the tables into the database
3. Run the SQL script
4. Execute queries step‑by‑step to reproduce insights

---

## 👨‍💻 Author

**Sourav Kundu**
