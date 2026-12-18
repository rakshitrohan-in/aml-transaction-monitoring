USE paysim;
-- =============================================================
-- 4.1 High-Value Transaction Detection
-- Objective: Identify transactions exceeding a predefined
-- monetary threshold for further investigation.
-- =============================================================	


SELECT 
	*
    FROM transactions
    WHERE amount > 100000
    ORDER BY amount DESC;
   
	
-- =============================================================
-- 4.2 Repeated High-Value Transactions
-- Objective: Identify accounts that have performed multiple
-- high-value transactions, indicating potentially suspicious
-- behavior.
-- =============================================================    


SELECT 
	nameOrig,
	COUNT(*) as high_value_transactions
    FROM transactions
    WHERE amount > 1000000
    GROUP BY nameOrig
	HAVING COUNT(*) > 1;
    
-- Insight:
-- The analysis identified one account that performed multiple
-- high-value transactions exceeding 1,000,000. Such accounts
-- warrant further investigation for potential money laundering
-- or fraudulent activity.
    
    
-- =========================================================
-- 4.3 High-Value Transactions by Transaction Type
-- Objective: Identify the transaction types responsible for the
-- highest number and total value of high-value
-- transactions (Amount > ₹10,00,000). This helps
-- determine which transaction types contribute the
-- greatest financial exposure.
-- =========================================================


SELECT
    type,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_transaction_value
	FROM transactions
	WHERE amount > 1000000
	GROUP BY type
	ORDER BY total_transaction_value DESC;
    
	-- Insight:
	-- TRANSFER transactions account for the overwhelming
	-- majority of high-value transactions and their total
	-- monetary value, indicating that large-value fund
	-- movements are primarily concentrated in this
	-- transaction type.


-- =========================================================
-- 4.4 Average High-Value Transaction Amount by Transaction Type

-- Objective: Identify which transaction types have the highest
-- average transaction amount among transactions
-- exceeding ₹10,00,000. This helps understand which
-- transaction categories involve the largest individual
-- financial movements.
-- =========================================================

SELECT 
	type,
    COUNT(*) AS high_value_transactions,
    AVG(amount) AS average_transaction_amount
    FROM transactions
    WHERE amount > 1000000
    GROUP BY type
    ORDER BY average_transaction_amount DESC;

	-- Insight:
	-- While TRANSFER transactions dominate the volume of
	-- high-value transactions, the average transaction
	-- amount provides additional context by highlighting
	-- which transaction types typically involve larger
	-- individual financial movements. This metric helps
	-- prioritize transaction types that may warrant
	-- enhanced monitoring for unusually large transfers.
    
    

-- =========================================================
-- 4.5 Round-Value High-Value Transactions by Transaction Type
-- Objective: Identify transaction types with the highest number
-- and total value of round-value high-value transactions
-- (Amount > ₹10,00,000 and divisible by ₹1,00,000).
-- Round-value transactions may warrant additional
-- scrutiny as they can indicate structured or deliberate
-- fund movements.
-- =========================================================

SELECT
    type,
    COUNT(*) AS round_high_value_transactions,
    SUM(amount) AS total_transaction_value
	FROM transactions
    WHERE amount > 1000000
    AND MOD(amount, 100000) = 0
    GROUP BY type
    ORDER BY round_high_value_transactions DESC;
    
	-- Insight:
	-- The analysis shows that TRANSFER transactions account
	-- for the majority of round-value high-value transactions,
	-- while CASH_OUT transactions occur far less frequently.
	-- Monitoring round-value transactions can help identify
	-- unusual fund movement patterns that may require
	-- further investigation.


-- =========================================================
-- 4.6 High-Value Transactions Resulting in Zero Source Balance
-- Objective:  Identify transaction types where high-value transactions
-- (Amount > ₹10,00,000) completely deplete the source
-- account balance (newbalanceOrig = 0). Such transactions
-- may indicate account draining and warrant further
-- investigation.
-- =========================================================

SELECT
    type,
    COUNT(*) AS balance_depletion_transaction,
    SUM(amount) AS total_transaction_value
	FROM transactions
    WHERE amount > 1000000
    AND newbalanceOrig = 0
    GROUP BY type
    ORDER BY balance_depletion_transaction DESC;
    
	-- Insight:
	-- High-value transactions that completely deplete the
	-- source account balance are predominantly observed in
	-- TRANSFER transactions, followed by CASH_OUT. Monitoring
	-- such balance depletion patterns can help identify
	-- potentially suspicious account-draining behavior.
    
    
    
