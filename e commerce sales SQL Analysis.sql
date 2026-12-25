
USE ecommerce_analysis;

SHOW DATABASES;
USE ecommerce_analysis;

SHOW TABLES;

SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM order_items;
USE ecommerce_analysis;
SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM customers;
SELECT ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct)), 2) AS total_revenue
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered';
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM orders;
SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM customers;
SELECT p.category,
ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct)), 2) AS category_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category
ORDER BY category_revenue DESC;
SELECT p.product_name,
ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct)), 2) AS product_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_name
ORDER BY product_revenue DESC
LIMIT 10;
SELECT c.region,
ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct)), 2) AS region_revenue
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY c.region
ORDER BY region_revenue DESC;

