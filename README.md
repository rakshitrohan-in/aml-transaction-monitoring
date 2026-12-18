# AML Transaction Monitoring (SQL)

Rule-based checks in MySQL over the PaySim synthetic mobile-money dataset (~6.36M transactions across 743 simulated hours, about 31 days), to find patterns a transaction-monitoring team would want to review.

The data is fully synthetic. No real customer data is used.

## What's in the repo

| File | What it does |
| --- | --- |
| `01_setup.sql` | Creates the `transactions` table (PaySim schema) and loads the CSV, with sanity checks |
| `02_Data_Profiling.sql` | Row counts, fraud share, transaction-type mix, amount range, time range, unique accounts |
| `03_Exploratory_Analysis.sql` | 12 queries on the labelled fraud cases: which types carry fraud, fraud rate by type, losses, top cases, trend over time, and how well PaySim's own `isFlaggedFraud` flag works |
| `04_fraud_detection_rules.sql` | 6 detection rules (below) |

## The 6 detection rules

| # | Rule | Logic |
| --- | --- | --- |
| 4.1 | High-value transactions | `amount > 100,000` |
| 4.2 | Repeated high-value activity | Origin accounts with more than one transaction over 1,000,000 |
| 4.3 | High-value exposure by type | Count and total value of transactions over 1,000,000, by type |
| 4.4 | Average high-value amount by type | Average size of transactions over 1,000,000, by type |
| 4.5 | Round-amount transactions | Over 1,000,000 and an exact multiple of 100,000 |
| 4.6 | Account draining | Over 1,000,000 and the sender's balance left at 0 |

The rules are written for review, not tuned: each one lists or groups what it flags, with a short note on what the result shows.

## Findings noted in the queries

- Fraud in PaySim appears only in `TRANSFER` and `CASH_OUT` transactions.
- PaySim's built-in `isFlaggedFraud` flag catches 16 of 8,213 fraud cases, which is why separate rules are worth building.
- `TRANSFER` carries most of the high-value, round-amount and account-draining activity.

## How to run

1. Download the PaySim dataset (search "PaySim synthetic financial dataset" on Kaggle).
2. In MySQL, create a database named `paysim` and enable `local_infile` (server and client).
3. Edit the CSV path in `01_setup.sql`, then run the files in order: `01` → `02` → `03` → `04`.

## Not built yet

- Velocity, layering and dormancy rules
- Measuring each rule's hit rate against the `isFraud` label
- A dashboard on top of the rule results
