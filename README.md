#  Retail Sales Analytics (SQL, PostgreSQL, Power BI)

##  Project Overview
This project explores a simulated retail sales database to uncover insights about customers, products, orders, and revenue.  
It was designed to strengthen intermediate to advanced SQL skills, including joins, subqueries, aggregations, and window functions.  
The analysis answers key business questions such as “Which cities generate the most orders?” and “What are the top performing products and categories?”

## Tools Used:
- PostgreSQL (Data storage & querying)
- SQL (Analysis & logic building)
- Power BI (Visualization & storytelling)

---

##  Database Schema
The database consists of five tables:

| Table | Description |
|-------|--------------|
| customers | Contains customer details (ID, name, city). |
| orders | Tracks customer orders, each linked to a customer. |
| order_items | Line items per order, linking orders and products. |
| products | Product catalog with names, categories, and prices. |
| suppliers | Supplier details for each product. |

Relationships:
- customers.id --> orders.customer_id
- orders.id --> order_items.order_id
- order_items.product_id --> products.id
- products.supplier_id --> suppliers.id


| # | Query name                         | Business question                                                 | Technique(s) used                                                                                                                        |
| - | ---------------------------------- | ----------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| 1 | Orders per City                    | How many orders come from each city?                              | LEFT JOIN customers --> orders; GROUP BY city; COUNT(order_id); sort desc                                                              |
| 2 | Revenue by Category                | Which categories generate the most revenue?                       | Join products --> order_items; SUM(quantity * price) per category; order desc                                                              |
| 3 | Top 3 Products by Revenue          | What are the top 3 products by total revenue?                     | Join products --> order_items; SUM(quantity * price) per product; LIMIT 3                                                               |
| 4 | Customers with No Orders           | Which customers have never placed an order?                       | Antijoin: LEFT JOIN + WHERE orders.id IS NULL                                                                                       |
| 5 | Orders with > 4 Items              | Which orders contain more than 4 total items?                     | Derived table/CTE: SUM(quantity) per order; HAVING > 4; join back to orders                                                          |
| 6 | Products Never Ordered             | Which products have never been sold?                              | Anti-join: LEFT JOIN products --> order_items + WHERE order_items.order_id IS NULL                                                       |
| 7 | Latest Order per Customer          | What is each customer’s most recent order date?                   | Subquery with MAX(order_date) per customer; (optionally) LEFT JOIN to include zero-order customers                                   |
| 8 | Average Order Value per Customer   | What is each customer’s average order value (AOV)?                | Orderlevel totals: SUM(price * quantity) per order → avg per customer; two-stage aggregation; ROUND()                              |
| 9 | Top Product per City (Most Orders) | For each city, which product appears in the most distinct orders? | Aggregate COUNT(DISTINCT order_id) by (city, product); window rank (ROW_NUMBER / PARTITION BY) winners 



##  Power BI Dashboard
  Executive Summary page with:
- KPIs: Total Revenue and Average Customer Basket
- Charts: Orders per City (Column), Revenue by Category (Bar), Top 3 Products (Bar)
- Table: Top Product per City (by orders)

[Dashboard Preview](screenshots/dashboard.png)

--- 

##  Key Learnings
- Translating business questions to SQL logic
- Building complex aggregations and subqueries
- Using window functions for ranking
- Creating clean, effective Power BI visuals
- Combining SQL + BI to tell a cohesive analytical story

---

##  Author
Maysarah Aljamal
[LinkedIn](https://www.linkedin.com/in/maysarah-aljamal-97a842323/) • [GitHub](https://github.com/lachmula-cmd)




