
-- Project: Financial Transactions Analysis
-- Database: PostgreSQL
-- Purpose: Create the financial transactions table

CREATE TABLE financial_transactions (
    transaction_id SERIAL PRIMARY KEY,
    transaction_date DATE NOT NULL,
    transaction_type VARCHAR(20) NOT NULL,
    category VARCHAR(50) NOT NULL,
    amount NUMERIC(12,2) NOT NULL,
    description VARCHAR(150)
);
