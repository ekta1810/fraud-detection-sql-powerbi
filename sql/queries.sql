USE fraud_db;

-- High Value Transactions
SELECT * 
FROM Transactions
WHERE amount > 50000;

-- Multiple Transactions in Short Time
SELECT customer_id, COUNT(*) AS txn_count
FROM Transactions
WHERE transaction_date >= '2026-05-02 09:00:00'
GROUP BY customer_id
HAVING COUNT(*) > 4;

-- Location Change Detection
SELECT t1.customer_id, t1.location, t2.location
FROM Transactions t1
JOIN Transactions t2 
ON t1.customer_id = t2.customer_id
AND t1.location <> t2.location
AND ABS(TIMESTAMPDIFF(MINUTE, t1.transaction_date, t2.transaction_date)) < 30;

-- New Account Suspicious Activity
SELECT t.*
FROM Transactions t
JOIN Customers c ON t.customer_id = c.customer_id
WHERE DATEDIFF(t.transaction_date, c.account_created) < 30
AND t.amount > 20000;

-- Fraud Flag Classification
SELECT *,
CASE 
    WHEN amount > 50000 THEN 'High Risk'
    WHEN amount > 20000 THEN 'Medium Risk'
    ELSE 'Low Risk'
END AS fraud_flag
FROM Transactions;

-- View for Fraud Transactions
CREATE VIEW fraud_transactions AS
SELECT *
FROM Transactions
WHERE amount > 20000;

-- Ranking Transactions
SELECT customer_id, amount,
RANK() OVER (PARTITION BY customer_id ORDER BY amount DESC) AS rank_amt
FROM Transactions;

-- Fraud Count per Customer
SELECT customer_id, COUNT(*) AS fraud_count
FROM Transactions
WHERE amount > 20000
GROUP BY customer_id;

-- Fraud by Location
SELECT location, COUNT(*) AS fraud_cases
FROM Transactions
WHERE amount > 20000
GROUP BY location;

-- Fraud Trend Over Time
SELECT DATE(transaction_date) AS day, COUNT(*) AS fraud_count
FROM Transactions
WHERE amount > 20000
GROUP BY day;