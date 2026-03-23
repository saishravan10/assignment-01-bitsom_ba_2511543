-- Q1: List all customers from Mumbai along with their total order value
SELECT c.name, SUM(oi.quantity * oi.unit_price) AS total_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE c.city = 'Mumbai'
GROUP BY c.name;

-- Q2: Find the top 3 products by total quantity sold
SELECT p.name, SUM(oi.quantity) AS total_qty
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.name
ORDER BY total_qty DESC
LIMIT 3;

-- Q3: List all sales reps and the number of unique customers they handled
SELECT s.name, COUNT(DISTINCT o.customer_id) AS unique_customers
FROM sales_reps s
LEFT JOIN orders o ON s.sales_rep_id = o.sales_rep_id
GROUP BY s.name;

-- Q4: Find all orders where the total value exceeds 10,000, sorted by value DESC
SELECT o.order_id, SUM(oi.quantity * oi.unit_price) AS total_value
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id
HAVING total_value > 10000
ORDER BY total_value DESC;

-- Q5: Identify any products that have never been ordered
SELECT p.name
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;
