-- Question 23: Find Customers by City and Name Pattern
-- Display the customer ID, customer name, and city of customers who are from Chennai or Coimbatore and whose names end with a.

SELECT customer_id, customer_name, city
FROM customers
WHERE city IN ('Chennai', 'Coimbatore')
  AND customer_name LIKE '%a';
