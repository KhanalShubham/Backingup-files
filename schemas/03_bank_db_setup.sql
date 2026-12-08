-- ============================================================================
-- ST4004CMD: Working with Data
-- Schema 3: Banking & Transactions Database (bank_db)
-- Designed for MySQL 8.0 / 8.4 Server & MySQL Workbench
-- Demonstrates ACID transactions, COMMIT, ROLLBACK & SAVEPOINTs
-- ============================================================================

CREATE DATABASE IF NOT EXISTS bank_db;
USE bank_db;

-- ----------------------------------------------------------------------------
-- 1. Table: accounts
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS transaction_log;
DROP TABLE IF EXISTS accounts;

CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(100) NOT NULL,
    balance DECIMAL(10, 2) NOT NULL CHECK (balance >= 0.00)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------------------------------------------------------
-- 2. Table: transaction_log
-- ----------------------------------------------------------------------------
CREATE TABLE transaction_log (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    action_type VARCHAR(50) NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    action_timestamp DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------------------------------------------------------
-- 3. Seed Data
-- ----------------------------------------------------------------------------
INSERT INTO accounts (account_id, account_holder, balance) VALUES
(101, 'Bikash Tamang', 50000.00),
(102, 'Pooja Shrestha', 25000.00),
(103, 'Kiran KC', 1000.00);
