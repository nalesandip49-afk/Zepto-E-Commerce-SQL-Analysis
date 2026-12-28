# Zepto E-Commerce SQL Data Analysis

## Project Overview
This project explores an e-commerce product dataset inspired by Zepto using **PostgreSQL**. The analysis focuses on product pricing, discounts, stock availability, category-level revenue estimates, product weight, and inventory.

The repository contains the SQL analysis script only. The source CSV dataset is intentionally excluded.

## Tools Used
- PostgreSQL
- pgAdmin
- SQL

## Database Schema
The SQL script creates a table named `zepto_tb` with the following columns:

| Column | Description |
|---|---|
| `sku_id` | Product/SKU identifier (primary key) |
| `category` | Product category |
| `name` | Product name |
| `mrp` | Maximum retail price |
| `discountPercent` | Discount percentage |
| `availableQuantity` | Available quantity |
| `discountedSellingPrice` | Discounted selling price |
| `weightInGms` | Product weight in grams |
| `outOfStock` | Stock availability flag |
| `quantity` | Quantity field from the source dataset |

## Project Workflow
1. Create the product table.
2. Explore the number of records and inspect sample rows.
3. Check for missing values.
4. Review distinct product categories and stock status.
5. Identify duplicate product names.
6. Inspect zero-price records and standardize price values from paise to rupees.
7. Remove records with invalid zero prices.
8. Answer business questions using SQL.

## Business Questions
1. What are the top 10 products by discount percentage?
2. Which high-MRP products are out of stock?
3. What is the estimated revenue for each category?
4. Which products have an MRP greater than ₹500 and a discount below 10%?
5. Which five categories have the highest average discount?
6. What is the price per gram for products weighing more than 100 grams?
7. How can products be grouped into Low, Medium, and Bulk weight categories?
8. What is the total inventory weight by category?

## How to Run
1. Install or open PostgreSQL and pgAdmin.
2. Create a database for this project.
3. Import the source dataset into a table matching the schema in the SQL script, or adapt the table-loading step to your local file location.
4. Open `Zepto_Ecommerce_Analysis.sql` in pgAdmin's Query Tool.
5. Execute the script in sequence.

> **Dataset note:** The original CSV file is not included in this repository. Keep the dataset locally and do not commit or upload it.

## Repository Contents
- `README.md` — project overview, schema, workflow, and business questions.
- `Zepto_Ecommerce_Analysis.sql` — PostgreSQL table definition, data exploration, cleaning, and analysis queries.

## Skills Demonstrated
- SQL data exploration
- Data quality checks
- Data cleaning and standardization
- Aggregations and grouping
- Filtering and sorting
- CASE expressions
- Business-oriented data analysis
