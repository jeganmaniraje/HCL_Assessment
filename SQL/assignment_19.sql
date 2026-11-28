-- Question 19: Find Customers by Name Pattern
-- Display the customer_id and customer_name of customers whose names start with the letter A.

SELECT customer_id, customer_name
FROM customers
WHERE customer_name LIKE 'A%';
