-- AML Transaction Monitoring System
-- Setup script: schema creation + data load
-- Author: Rakshit Rohan

USE paysim;

-- Create the transactions table matching PaySim's schema
CREATE TABLE transactions (
    step INT,
    type VARCHAR(20),
    amount DOUBLE,
    nameOrig VARCHAR(20),
    oldbalanceOrg DOUBLE,
    newbalanceOrig DOUBLE,
    nameDest VARCHAR(20),
    oldbalanceDest DOUBLE,
    newbalanceDest DOUBLE,
    isFraud INT,
    isFlaggedFraud INT
);

-- Note: local_infile must be enabled both server-side and client-side.
-- Server-side: SET GLOBAL local_infile = 1;
-- Client-side: launch mysql CLI with --local-infile=1 flag

-- Load PaySim CSV (~6.36M rows)
LOAD DATA LOCAL INFILE 'C:/amldata/paysim.csv/paysim.csv'
INTO TABLE transactions
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Sanity checks
SELECT COUNT(*) FROM transactions;
SELECT type, COUNT(*) FROM transactions GROUP BY type ORDER BY COUNT(*) DESC;
SELECT MIN(step), MAX(step) FROM transactions;
SELECT isFraud, COUNT(*) FROM transactions GROUP BY isFraud;