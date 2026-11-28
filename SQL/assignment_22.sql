-- Question 22: Find Orders Within Amount Range
-- Display the order_id, customer_name, and total_amount of orders placed in 2025 with an amount between ₹2,000 and ₹10,000.

SELECT order_id, customer_name, total_amount
FROM orders
WHERE order_year = 2025
  AND total_amount BETWEEN 2000.00 AND 10000.00;
