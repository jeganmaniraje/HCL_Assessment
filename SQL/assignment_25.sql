-- Question 25: Find Suitable Products for a Promotion
-- Display the product ID, product name, category, and price of products that:
-- belong to Electronics, Accessories, or Computer,
-- have a price between ₹2,000 and ₹50,000, and
-- have a product name starting with Smart or Pro.

SELECT product_id, product_name, category, price
FROM products
WHERE category IN ('Electronics', 'Accessories', 'Computer')
  AND price BETWEEN 2000.00 AND 50000.00
  AND (product_name LIKE 'Smart%' OR product_name LIKE 'Pro%');
