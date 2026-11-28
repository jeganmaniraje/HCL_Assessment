-- Question 29: Update Delivery Charges
-- Update the delivery_charge to 75.00 for orders whose total_amount is between 1000.00 and 5000.00, including both boundary values.

UPDATE orders
SET delivery_charge = 75.00
WHERE total_amount BETWEEN 1000.00 AND 5000.00;
