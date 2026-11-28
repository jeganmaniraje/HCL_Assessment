-- Question 6: Bank Account Management
-- Write a SQL statement to create the bank_accounts table with:
-- account_id as primary key, customer_name as NOT NULL, account_number as NOT NULL and UNIQUE,
-- balance as optional, and status with default value 'Active'.

CREATE TABLE bank_accounts (
    account_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    account_number VARCHAR(20) NOT NULL UNIQUE,
    balance DECIMAL(12, 2),
    status VARCHAR(20) DEFAULT 'Active'
);
