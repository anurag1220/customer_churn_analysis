-- Churn count
SELECT [Churn Label], COUNT(*) FROM customers GROUP BY [Churn Label];

-- Contract vs Churn
SELECT Contract,[Churn Label],COUNT(*)
FROM customers
GROUP BY Contract,[Churn Label];

-- Avg Monthly Charges
SELECT [Churn Label],AVG([Monthly Charges])
FROM customers
GROUP BY [Churn Label];
