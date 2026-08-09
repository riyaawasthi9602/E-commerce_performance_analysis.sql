# E-Commerce Performance Analysis Using SQL

## Project Overview

This project analyzes e-commerce business performance using SQL.

The analysis focuses on sales performance, product performance, customer purchasing behavior, order cancellations, and delivery efficiency.

The goal is to transform raw e-commerce data into meaningful business insights that can support data-driven decision-making.

---

## Objectives

- Analyze overall sales performance
- Calculate total revenue and average order value
- Identify top-performing products
- Analyze product categories
- Identify high-value customers
- Analyze order cancellations and returns
- Measure delivery performance
- Identify delayed deliveries
- Generate actionable business recommendations

---

##  Dataset

The project uses three CSV datasets:

### Products

Contains product information:

- Product ID
- Product Name
- Category
- Unit Price

### Orders

Contains order information:

- Order ID
- Customer ID
- Product ID
- Order Date
- Quantity
- Order Status
- Unit Price

### Deliveries

Contains delivery information:

- Delivery ID
- Order ID
- Delivery Date
- Delivery Status
- Delivery Days

### Dataset Size

| Dataset | Records |
|---|---:|
| Products | 50 |
| Orders | 500 |
| Deliveries | 500 |

---

##  Database Schema

The project uses MySQL with three main tables:

```text
products
    |
    | product_id
    ↓
orders
    |
    | order_id
    ↓
deliveries