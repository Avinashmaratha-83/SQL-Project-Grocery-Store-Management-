# 🛒 Grocery Store Management — SQL Project

A complete relational database project simulating a grocery store's backend operations — suppliers, products, customers, employees, and orders — built to practice real-world SQL skills: schema design, data modeling, and business analytics.

## 📌 Overview

This project models a mini grocery store where products are supplied by vendors, organized into categories, sold to customers, and processed by employees. The goal is to go from raw relational data to actionable business insights using pure SQL — no ORMs, no frameworks.

## 🗂️ Database Schema

7 interrelated tables, fully normalized with primary keys, foreign keys, and `ON UPDATE CASCADE ON DELETE CASCADE` constraints:

| Table | Description |
|---|---|
| `supplier` | Vendors who supply products |
| `categories` | Product categories (Dairy, Snacks, etc.) |
| `employees` | Staff who process customer orders |
| `customers` | Buyers who place orders |
| `products` | Items for sale, linked to supplier & category |
| `orders` | Order header — customer, employee, date |
| `order_details` | Line items per order — quantity, unit price, total |

### Entity Relationships
- `supplier` → `products` (1:M)
- `categories` → `products` (1:M)
- `products` → `order_details` (1:M)
- `orders` → `order_details` (1:M)
- `customers` → `orders` (1:M)
- `employees` → `orders` (1:M)

## 📊 Sample Data

The script seeds the database with realistic sample records:
- 6 suppliers
- 6 product categories
- 5 employees
- 10 customers
- 15 products
- 20 orders
- 40 order line items

## 🔍 Analysis Covered

The project answers 25+ business questions across six categories:

1. **Customer Insights** — unique customers, top spenders, order frequency, average purchase value
2. **Product Performance** — best-sellers by quantity & revenue, category/supplier breakdowns
3. **Sales & Order Trends** — monthly revenue trends, weekday vs. weekend patterns, average order value
4. **Supplier Contribution** — top suppliers by product count and revenue
5. **Employee Performance** — orders handled, total sales processed, average order value per employee
6. **Order Details Deep Dive** — quantity-to-price relationships, unit price variation

Plus 5 bonus advanced queries covering window functions (`RANK()`, running totals), gap analysis (products never ordered), and top-product-per-category logic.

## 🛠️ SQL Techniques Used

- Multi-table `JOIN`s (INNER and LEFT)
- Aggregate functions (`SUM`, `AVG`, `COUNT`, `MIN`, `MAX`) with `GROUP BY`
- Subqueries and derived tables
- Window functions — `RANK() OVER (...)`, `SUM() OVER (...)`
- `HAVING` for post-aggregation filtering
- `STR_TO_DATE()` and `DATE_FORMAT()` for handling date stored as `VARCHAR`
- `CASE` expressions for conditional categorization (weekday/weekend)

## 🚀 Getting Started

### Prerequisites
- MySQL 8.0+ (or any MySQL-compatible engine that supports window functions)

### Run it

```bash
mysql -u root -p < grocery_store_complete_project.sql
```

This single script will:
1. Create the `grocery_store` database
2. Create all 7 tables with constraints
3. Insert all sample data
4. Run every analysis query in sequence

You can also open the file in MySQL Workbench / DBeaver and run sections individually — the file is organized into clearly labeled sections (`SETUP`, `TABLE CREATION`, `SAMPLE DATA`, `ANALYSIS QUERIES`, `BONUS QUERIES`).

## 📁 Project Structure

```
.
├── grocery_store_complete_project.sql   # Full schema + data + queries
└── README.md
```

## 💡 Key Insight Example

> Despite having only 2 products listed, the **Meat & Seafood** category generates the highest revenue of all categories — proof that premium pricing can outweigh product count in driving revenue.

## 📄 License

This project is open for educational use. Feel free to fork, adapt, and build on it.
