-- Question 21: Find Products by Category and Name Pattern
-- Display the product name, category, and price of products from the Laptop or Mobile category whose names contain Pro.

SELECT product_name, category, price
FROM products
WHERE category IN ('Laptop', 'Mobile')
  AND product_name LIKE '%Pro%';
