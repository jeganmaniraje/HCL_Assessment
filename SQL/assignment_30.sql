-- Question 30: Upgrade Customer Membership
-- Upgrade customers to Gold membership and set their discount to 15.00 when their total_spent is at least 75000.00.

UPDATE customers
SET membership = 'Gold',
    discount = 15.00
WHERE total_spent >= 75000.00;
