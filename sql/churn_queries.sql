--------------------------------------------------
-- 1. Total Customers
--------------------------------------------------
SELECT COUNT(*) AS Total_Customers
FROM customers;

--------------------------------------------------
-- 2. Churn Count
--------------------------------------------------
SELECT [Churn Label], COUNT(*) AS Customer_Count
FROM customers
GROUP BY [Churn Label];

--------------------------------------------------
-- 3. Churn Rate Percentage
--------------------------------------------------
SELECT
    ROUND(
        (COUNT(CASE WHEN [Churn Label] = 'Yes' THEN 1 END) * 100.0)
        / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM customers;

--------------------------------------------------
-- 4. Contract Type vs Churn
--------------------------------------------------
SELECT
    Contract,
    [Churn Label],
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY Contract, [Churn Label]
ORDER BY Contract;

--------------------------------------------------
-- 5. Average Monthly Charges by Churn Status
--------------------------------------------------
SELECT
    [Churn Label],
    AVG([Monthly Charges]) AS Avg_Monthly_Charges
FROM customers
GROUP BY [Churn Label];

--------------------------------------------------
-- 6. Average Tenure by Churn Status
--------------------------------------------------
SELECT
    [Churn Label],
    AVG(Tenure) AS Avg_Tenure
FROM customers
GROUP BY [Churn Label];

--------------------------------------------------
-- 7. Payment Method Analysis
--------------------------------------------------
SELECT
    [Payment Method],
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY [Payment Method]
ORDER BY Customer_Count DESC;

--------------------------------------------------
-- 8. Payment Method vs Churn
--------------------------------------------------
SELECT
    [Payment Method],
    [Churn Label],
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY [Payment Method], [Churn Label]
ORDER BY [Payment Method];

--------------------------------------------------
-- 9. Internet Service vs Churn
--------------------------------------------------
SELECT
    [Internet Service],
    [Churn Label],
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY [Internet Service], [Churn Label];

--------------------------------------------------
-- 10. Gender-wise Churn Analysis
--------------------------------------------------
SELECT
    Gender,
    [Churn Label],
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY Gender, [Churn Label];

--------------------------------------------------
-- 11. Senior Citizen Churn Analysis
--------------------------------------------------
SELECT
    [Senior Citizen],
    [Churn Label],
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY [Senior Citizen], [Churn Label];

--------------------------------------------------
-- 12. Top 10 Highest Monthly Charges Customers
--------------------------------------------------
SELECT TOP 10
    [Customer ID],
    [Monthly Charges],
    [Churn Label]
FROM customers
ORDER BY [Monthly Charges] DESC;

--------------------------------------------------
-- 13. State-wise Customer Distribution
--------------------------------------------------
SELECT
    State,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY State
ORDER BY Customer_Count DESC;

--------------------------------------------------
-- 14. State-wise Churn Analysis
--------------------------------------------------
SELECT
    State,
    [Churn Label],
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY State, [Churn Label]
ORDER BY State;

--------------------------------------------------
-- 15. Customers with Highest Risk
--------------------------------------------------
SELECT
    [Customer ID],
    Tenure,
    [Monthly Charges],
    Contract,
    [Churn Label]
FROM customers
WHERE Contract = 'Month-to-month'
ORDER BY [Monthly Charges] DESC;
