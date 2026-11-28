-- Question 14: Bank Account Registration
-- Write SQL statements to insert three account records into the bank_accounts table.
-- The status column should not be explicitly specified so that its default value ('Active') is applied.

INSERT INTO bank_accounts (account_id, customer_name, account_number, balance) VALUES
(401, 'Suresh Kumar', 'ACC10001', 25000.00),
(402, 'Anitha Devi', 'ACC10002', 45000.00),
(403, 'Mohan Raj', 'ACC10003', 18000.00);
