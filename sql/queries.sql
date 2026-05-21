
-- ====================================================================================
-- SUPERSTORE SALES ANALYSIS PROJECT
-- Author: Stergios Tsantalis
-- Description: SQL analysis on Telco churn data
-- ====================================================================================

--=====================================================================================
-- 1. Total customers
--=====================================================================================
SELECT COUNT(*) AS total_customers
FROM churn_data;

--=====================================================================================
-- 2. Total churned customers
--=====================================================================================
SELECT COUNT(*) AS churned_customers
FROM churn_data
WHERE Churn = 1;

--=====================================================================================
-- 3. Churn rate (%)
--=====================================================================================
SELECT 
    ROUND((COUNT(CASE WHEN Churn = 1 THEN 1 END) * 100.0) / COUNT(*), 2) AS churn_rate
FROM churn_data;

--=====================================================================================
-- 4. Average monthly charges by churn status
--=====================================================================================
SELECT Churn,
       AVG(MonthlyCharges) AS avg_monthly_charge
FROM churn_data
GROUP BY Churn;

--=====================================================================================
-- 5. Churn by contract type
--=====================================================================================
SELECT Contract,
       COUNT(*) AS total_customers,
       SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS churned_customers
FROM churn_data
GROUP BY Contract;

--=====================================================================================
-- 6. Customers with highest total charges
--=====================================================================================
SELECT customerID, TotalCharges
FROM churn_data
ORDER BY TotalCharges DESC
LIMIT 10;

--=====================================================================================
-- 7. Average tenure of churned customers
--=====================================================================================
SELECT AVG(tenure) AS avg_tenure_churned
FROM churn_data
WHERE Churn = 1;

--=====================================================================================
-- 8. Churn by gender
--=====================================================================================
SELECT gender,
       COUNT(*) AS total_customers,
       SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS churned_customers
FROM churn_data
GROUP BY gender;

--=====================================================================================
-- 9. Customers with tenure less than 12 months who churned
--=====================================================================================
SELECT customerID, tenure
FROM churn_data
WHERE tenure < 12
AND Churn = 1;

--======================================================================================
-- 10. Revenue lost from churned customers
--======================================================================================
SELECT SUM(MonthlyCharges) AS lost_revenue
FROM churn_data
WHERE Churn = 1;
