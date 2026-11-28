-- Question 4: Online Product Catalog
-- Write a SQL statement to create the products table with product_id as primary key and product_name as NOT NULL.

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10, 2)
);
