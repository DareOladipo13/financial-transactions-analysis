
-- Project: Financial Transactions Analysis
-- Section 2: Data Exploration
-- Database: PostgreSQL

-- 1. Display all transactions
SELECT *
FROM financial_transactions;

-- 2. Display selected columns
SELECT
    transaction_id,
    transaction_date,
    transaction_type,
    amount
FROM financial_transactions;

-- 3. Display income transactions only
SELECT *
FROM financial_transactions
WHERE transaction_type = 'Income';

-- 4. Display transactions above 10,000
SELECT *
FROM financial_transactions
WHERE amount > 10000;
