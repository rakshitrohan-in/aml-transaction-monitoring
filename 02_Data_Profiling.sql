-- ============================================
-- 02_Data Profiling
-- Objective: Understand the PaySim dataset
-- ============================================
USE paysim;
-- Total Transactions
SELECT
	COUNT(*) AS total_transactions
FROM transactions;

-- Fraud Distribution (Legitimate vs Fradulent)
SELECT isFraud,
       COUNT(*) AS total_transactions
FROM transactions
GROUP BY isFraud;

-- Fraud Percentage
SELECT
    COUNT(*) AS total_transactions,
    SUM(isFraud) AS fraud_transactions,
    ROUND((SUM(isFraud) * 100.0) / COUNT(*),3) AS fraud_percentage
FROM transactions;

-- Transaction Type Distribution
SELECT 
	type,
	COUNT(*) AS total_transactions
	FROM transactions
	GROUP BY type
ORDER BY total_transactions DESC

-- Transaction Amount Statistics
SELECT
    MIN(amount) AS min_amount,
    MAX(amount) AS max_amount,
    ROUND(AVG(amount), 2) AS avg_amount
FROM transactions;

-- Dataset Time Range
SELECT 
	MIN(step) AS min_step ,
	MAX(step) AS max_step
    FROM transactions;
    
-- Observation:
-- The dataset spans 743 simulated hours (~31 days).

-- Unique Origin Accounts
SELECT
	COUNT(DISTINCT nameOrig) AS unique_origin_accounts 
	FROM transactions;
    
-- Unique Destination Accounts
SELECT 
	COUNT(DISTINCT nameDest) AS unique_destination_accounts
    FROM transactions;
