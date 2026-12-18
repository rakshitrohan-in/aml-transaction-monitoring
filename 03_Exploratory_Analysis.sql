USE paysim;
DESCRIBE transactions;
-- =============================================================
-- 3.1 Fraudulent Transactions by Transaction Type
-- Objective: Identify which transaction types contain fraud.
-- Includes fraud-label analysis using ground-truth isFraud — for insight, not detection.
-- =============================================================
SELECT 
	type,COUNT(isFraud)
    FROM transactions
    WHERE isFraud = 1 
    GROUP BY type;
		
	-- Insight:
	-- All fraudulent transactions occur only in TRANSFER and CASH_OUT.
	-- No frauds are present in PAYMENT, DEBIT, or CASH_IN.


-- =============================================================
-- 3.2 Fraud Rate by Transaction Type
-- Objective: Calculate the fraud rate for each transaction type.
-- =============================================================
SELECT
    type,
    COUNT(*) AS total_transactions,
    SUM(isFraud) AS fraud_transactions,
    ROUND((SUM(isFraud) * 100.0) / COUNT(*), 3) AS fraud_rate_percentage
FROM transactions
GROUP BY type
ORDER BY fraud_rate_percentage DESC;

	-- Insight:
	-- TRANSFER has the highest fraud rate (0.769%) despite having slightly fewer,
	-- fraudulent transactions than CASH_OUT. This indicates that TRANSFER
	-- transactions carry a higher fraud risk and should receive greater attention
	-- in an AML transaction monitoring system.

-- =============================================================
-- 3.3 Total Financial Loss by Transaction Type
-- Objective: Calculate the total monetary loss caused by
-- fraudulent transactions for each transaction type.
-- =============================================================
SELECT 
	type, 
    SUM(amount) AS total_fraud_amount
FROM transactions
WHERE isFraud = 1
GROUP BY type;

	-- Insight:
	-- TRANSFER transactions account for the highest financial
	-- loss despite having slightly fewer fraud cases than
	-- CASH_OUT. This suggests fraudulent TRANSFER transactions
	-- tend to involve higher transaction amounts.

-- =============================================================
-- 3.4 Largest Fraudulent Transaction
-- Objective: Identify the highest-value fraudulent transaction
-- recorded in the dataset.
-- =============================================================

SELECT
    MAX(amount) AS largest_fraud_amount
FROM transactions
WHERE isFraud = 1;

-- Insight:
-- The largest fraudulent transaction recorded in the dataset is
-- 10,000,000. Such high-value transactions should be prioritized
-- for immediate investigation.
 
 -- =============================================================
-- 3.5 Top 10 Largest Fraudulent Transactions
-- Objective: Retrieve the ten highest-value fraudulent
-- transactions along with key transaction details for
-- investigation and risk assessment.
-- =============================================================
 
 SELECT 
	step,
    type,
    amount,
    nameOrig,
    nameDest
    FROM transactions
    WHERE isFraud = 1 
    ORDER BY amount DESC 
    LIMIT 10 ;
    
	-- Insight:
	-- The top 10 highest-value fraudulent transactions represent
	-- the most financially significant fraud events in the dataset.
	-- Reviewing the originating account, destination account, and
	-- transaction type helps investigators prioritize high-risk
	-- cases and identify suspicious transaction patterns.
    
    
-- =============================================================
-- 3.6 Average Fraud Amount vs Legitimate Transaction Amount
-- Objective: Compare the average transaction amount between
-- fraudulent and legitimate transactions.
-- =============================================================


SELECT
		isFraud,
        AVG(amount) AS average_transaction_amount
        FROM transactions
        GROUP BY isFraud;
        
	-- Insight:
	-- Fraudulent transactions have a significantly higher average
	-- transaction amount (1,467,967.30) compared to legitimate
	-- transactions (178,197.04). This indicates that transaction
	-- amount is a strong indicator and can be incorporated into
	-- fraud detection rules.

-- =============================================================
-- 3.7 Fraud Trend Over Time
-- Objective: Analyze how fraudulent transactions are distributed
-- across different time steps in the dataset.
-- =============================================================

SELECT 
	step,
    COUNT(*) as fraud_transactions
    FROM transactions
    WHERE isFraud = 1 
    GROUP BY step
    ORDER BY step;

	-- Insight:
	-- This analysis shows how fraudulent transactions are distributed
	-- over time. Identifying spikes or periods of increased fraud
	-- activity can help financial institutions strengthen monitoring
	-- and allocate investigative resources more effectively.   
    
-- =============================================================
-- 3.8 Effectiveness of the isFlaggedFraud System
-- Objective: Evaluate how effectively the system flags
-- fraudulent transactions.
-- =============================================================

SELECT 
	COUNT(*) as total_transactions,
    isFraud,
	isFlaggedFraud
	from transactions
    GROUP BY isFraud,isFlaggedFraud;
    
	-- Insight:
	-- The built-in flagging system identified only 16 out of 8,213
	-- fraudulent transactions, while 8,197 fraudulent transactions
	-- remained unflagged. This demonstrates that the existing rule-
	-- based mechanism is highly ineffective and highlights the need
	-- for a more robust AML transaction monitoring system.
    
    -- =============================================================
-- 3.9 High-Value Fraudulent Transactions
-- Objective: Identify fraudulent transactions involving
-- exceptionally large amounts for priority investigation.
-- =============================================================

SELECT
	*
    FROM transactions
    WHERE amount > 1000000 AND isFraud = 1 
    ORDER BY amount DESC;

	-- Insight:
	-- High-value fraudulent transactions represent significant
	-- financial risk and should be prioritized for immediate
	-- investigation and potential recovery actions.
    
-- =========================================================
-- 3.10 Highest Fraud Loss by Transaction Type
-- Objective:
-- Identify the transaction types responsible for the
-- highest total fraudulent amount and the number of
-- fraudulent transactions for each type.
-- =========================================================
    
   SELECT 
    type,
    SUM(amount) as total_fraudulent_amount,
	COUNT(*) as fraud_transactions
    FROM transactions
    WHERE isFraud = 1
    GROUP BY type
	ORDER BY total_fraudulent_amount DESC;
    
	-- Insight:
	-- This analysis highlights which transaction types
	-- contribute the greatest financial losses due to fraud.
	-- The results help prioritize monitoring efforts toward
	-- transaction types with the highest fraud exposure.


-- =========================================================
-- 3.11 Destination Accounts Receiving Multiple Fraudulent Transactions
-- Objective: Identify destination accounts (nameDest) that receive
-- the highest number of fraudulent transactions. This
-- helps uncover potentially high-risk or mule accounts
-- that may require further investigation.
-- =========================================================

SELECT 
	nameDest,
    COUNT(*) AS fraudulent_transactions_received
    FROM transactions 
    WHERE isFraud = 1
    GROUP BY nameDest
    ORDER BY fraudulent_transactions_received DESC 
    LIMIT 10;
    
	-- Insight:
	-- Fraudulent transactions are distributed across many
	-- destination accounts, with the maximum number of
	-- fraudulent transactions received by any single account
	-- being only two. This suggests that fraudsters in the
	-- PaySim dataset do not repeatedly target the same
	-- destination account at a high frequency, making
	-- large-scale mule account activity less apparent.
    
-- =========================================================
-- 3.12 Fraudulent High-Value Transactions by Transaction Type
-- Objective: Identify transaction types involved in confirmed
-- fraudulent high-value transactions (Amount > ₹10,00,000).
-- This analysis highlights which transaction categories
-- contribute the most to high-value financial fraud and
-- require enhanced monitoring.
-- =========================================================

    SELECT
    type,
    COUNT(*) AS fraudulent_high_value_transactions,
    SUM(amount) AS total_fraudulent_amount
	FROM transactions
    WHERE amount > 1000000
    AND isFraud = 1
    GROUP BY type
    ORDER BY fraudulent_high_value_transactions DESC;
    
	-- Insight:
	-- High-value fraudulent transactions are concentrated
	-- almost entirely within TRANSFER and CASH_OUT transaction
	-- types. These categories represent the highest financial
	-- risk in the PaySim dataset and should be prioritized for
	-- fraud detection, monitoring, and investigation.
	
	