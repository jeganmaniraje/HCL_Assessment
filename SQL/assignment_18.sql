-- Question 18: Find Products Within a Price Range
-- Display the product_name and price of products priced between ₹1,000 and ₹5,000.

SELECT product_name, price
FROM products
WHERE price BETWEEN 1000.00 AND 5000.00;
