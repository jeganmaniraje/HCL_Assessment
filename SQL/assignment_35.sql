-- Question 35: Update Product Stock and Status
-- Increase stock_quantity by 20 and change status to In Stock for products that:
-- belong to either the Electronics or Accessories category, and have a stock_quantity less than 10.

UPDATE inventory
SET stock_quantity = stock_quantity + 20,
    status = 'In Stock'
WHERE category IN ('Electronics', 'Accessories')
  AND stock_quantity < 10;
