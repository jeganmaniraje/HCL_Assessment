-- Question 37: LEFT JOIN
-- Display every customer and their order ID using LEFT JOIN (display NULL when customer has no order).

SELECT c.customer_name, o.order_id
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;
