-- Question 43: LEFT JOIN, COUNT and SUM
-- Display every customer's order count and total spending using LEFT JOIN, GROUP BY, COUNT() and SUM().
-- Customers without orders must also be included.

SELECT c.customer_name,
       COUNT(o.order_id) AS order_count,
       ROUND(COALESCE(SUM(o.amount), 0), 2) AS total_spending
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
