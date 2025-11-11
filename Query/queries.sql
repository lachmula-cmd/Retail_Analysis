-- Business question: How many orders come from each city?
-- Logic: LEFT JOIN customers --> orders, group by city, count orders.
-- Technique: Aggregation with GROUP BY; LEFT JOIN preserves cities with zero orders.
SELECT c.city,
       count(*) AS num_of_orders
FROM  customers AS c
LEFT join orders AS o
on c.id = o.customer_id
GROUP BY  city
ORDER BY num_of_orders DESC ;


-- Business question: Which product categories generate the most revenue?
-- Logic: Join products --> order_items; sum quantity * price per category, sort descending.
-- Technique: Aggregation with computed measure (quantity * price).
SELECT p.category,
       sum(o.quantity * o.price) AS revenue
FROM products AS p
JOIN order_items AS o
on p.id = o.product_id
GROUP BY p.category
ORDER BY revenue DESC;

-- Business question: What are the top 3 products by total revenue?
-- Logic: Join products --> order_items; sum quantity*price per product; order by revenue; limit 3.
-- Technique: Aggregation + LIMIT for top-N.
SELECT p.name,
       sum(o.quantity * o.price) AS revenue
FROM products AS p
JOIN order_items AS o
on p.id = o.product_id
GROUP BY p.name
ORDER BY revenue DESC
limit 3;

-- Business question: Which customers have never placed an order?
-- Logic: LEFT JOIN customers --> orders and filter rows where orders.id IS NULL (no match).
-- Technique: Anti-join pattern (LEFT JOIN … WHERE right.id IS NULL).
SELECT c.name,
       o.customer_id
FROM customers AS c
LEFT JOIN orders AS o
on o.customer_id = c.id
WHERE o.id IS NULL;

-- Business question: Which orders contain more than 4 items in total?
-- Logic: Subquery groups order_items by order_id, computes SUM(quantity) and filters > 4; join back to orders.
-- Technique: Derived table + HAVING on aggregated quantity.
SELECT o.order_date,
       o.id,
       oi.total_items
FROM orders AS o
JOIN (
    SELECT order_id ,sum(quantity) AS total_items
    FROM order_items
    GROUP BY order_id
    HAVING sum(quantity) > 4) oi ON o.id = oi.order_id
ORDER BY oi.total_items DESC;

-- Business question: Which products have never been sold?
-- Logic: LEFT JOIN products --> order_items and keep rows where order_items.order_id IS NULL (no match).
-- Technique: Anti-join pattern to find gaps.
SELECT p.id, p.name
FROM products AS p
LEFT JOIN order_items AS oi
ON p.id = oi.product_id
WHERE oi.order_id IS NULL;

-- Business question: What is each customer's most recent order date?
-- Logic: Subquery finds MAX(order_date) per customer; join to customers.
-- Technique: Aggregation (MAX) in subquery; join for enrichment.
SELECT c.name, o.latest_order
 FROM customers AS c
LEFT JOIN (
    SELECT customer_id,
       max(order_date) as latest_order
    FROM  orders
    GROUP BY customer_id) AS o
        ON c.id = o.customer_id;

-- Business question: What is each customer's average order value?
-- Logic: Subquery computes order_total = SUM(price * quantity) per order; join to orders --> customers; average per customer.
-- Technique: Two-stage aggregation (order level then customer level) with ROUND for presentation.
SELECT c.name,
       round(avg(oi.spent), 1) as avg_spent
FROM customers AS c
JOIN orders as o on c.id = o.customer_id
JOIN (
    SELECT order_id,
           sum(quantity * price) as spent
    FROM order_items
    GROUP BY  order_id) AS oi on o.id = oi.order_id
GROUP BY  c.name;

-- Business question: For each city, which product appears in the most distinct orders?
-- Logic: Aggregate orders per (city, product) using COUNT(order_id); rank within each city and keep rank = 1
-- Technique: Window function (ROW_NUMBER/PARTITION).
WITH product_orders AS (
    SELECT c.city,
      p.name,
      count( o.id)  AS num_of_orders,
      row_number() OVER (PARTITION BY  c.city ORDER BY count(o.id) DESC) AS rank
    FROM products as p
    JOIN order_items AS oi
    on p.id = oi.product_id
    JOIN orders AS o
    on o.id = oi.order_id
    JOIN customers AS c
    on c.id = o.customer_id
    GROUP BY c.city, p.name)
SELECT city, name, num_of_orders
FROM product_orders
WHERE rank = 1
ORDER BY num_of_orders DESC;










