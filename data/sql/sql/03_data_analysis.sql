
-- Project: Financial Transactions Analysis
-- Section 3: Financial Analysis
-- Database: PostgreSQL

-- 1. Count total transactions
SELECT COUNT(*) AS total_transactions
FROM financial_transactions;

-- 2. Calculate total transaction value
SELECT SUM(amount) AS total_transaction_value
FROM financial_transactions;

-- 3. Calculate total income
SELECT SUM(amount) AS total_income
FROM financial_transactions
WHERE transaction_type = 'Income';

-- 4. Calculate total expenditure
SELECT SUM(amount) AS total_expenditure
FROM financial_transactions
WHERE transaction_type = 'Expense';

-- 5. Calculate average transaction value
SELECT AVG(amount) AS average_transaction_value
FROM financial_transactions;

-- 6. Identify the highest transaction
SELECT MAX(amount) AS highest_transaction
FROM financial_transactions;

-- 7. Identify the lowest transaction
SELECT MIN(amount) AS lowest_transaction
FROM financial_transactions;
