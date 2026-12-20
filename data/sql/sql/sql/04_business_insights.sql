
-- Project: Financial Transactions Analysis
-- Section 4: Business Insights
-- Database: PostgreSQL

-- 1. Total transactions by transaction type
SELECT
    transaction_type,
    COUNT(*) AS total_transactions
FROM financial_transactions
GROUP BY transaction_type;

-- 2. Total amount by transaction type
SELECT
    transaction_type,
    SUM(amount) AS total_amount
FROM financial_transactions
GROUP BY transaction_type;

-- 3. Total expenditure by category
SELECT
    category,
    SUM(amount) AS total_expenditure
FROM financial_transactions
WHERE transaction_type = 'Expense'
GROUP BY category
ORDER BY total_expenditure DESC;

-- 4. Total income by category
SELECT
    category,
    SUM(amount) AS total_income
FROM financial_transactions
WHERE transaction_type = 'Income'
GROUP BY category
ORDER BY total_income DESC;

-- 5. Monthly transaction totals
SELECT
    EXTRACT(MONTH FROM transaction_date) AS transaction_month,
    SUM(amount) AS total_amount
FROM financial_transactions
GROUP BY EXTRACT(MONTH FROM transaction_date)
ORDER BY transaction_month;

-- 6. Monthly transaction analysis

SELECT
    EXTRACT(MONTH FROM transaction_date) AS transaction_month,
    SUM(amount) AS total_amount
FROM financial_transactions
GROUP BY EXTRACT(MONTH FROM transaction_date)
ORDER BY transaction_month;

-- 7. Monthly income analysis

SELECT
    EXTRACT(MONTH FROM transaction_date) AS transaction_month,
    SUM(amount) AS total_income
FROM financial_transactions
WHERE transaction_type = 'Income'
GROUP BY EXTRACT(MONTH FROM transaction_date)
ORDER BY transaction_month;

-- 8. Monthly expense analysis

SELECT
    EXTRACT(MONTH FROM transaction_date) AS transaction_month,
    SUM(amount) AS total_expenses
FROM financial_transactions
WHERE transaction_type = 'Expense'
GROUP BY EXTRACT(MONTH FROM transaction_date)
ORDER BY transaction_month;
