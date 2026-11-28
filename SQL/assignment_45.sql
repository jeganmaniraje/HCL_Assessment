-- Question 45: FULL JOIN Equivalent in MySQL
-- Implement a FULL JOIN equivalent in MySQL to display all customers and all orders, including unmatched records.

SELECT c.customer_id, c.customer_name, o.order_id, o.amount
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
UNION
SELECT c.customer_id, c.customer_name, o.order_id, o.amount
FROM customers c
RIGHT JOIN orders o ON c.customer_id = o.customer_id;
