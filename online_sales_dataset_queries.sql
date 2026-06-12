SELECT
YEAR(InvoiceDate) AS Year,
MONTH(InvoiceDate) AS Month,
SUM(Quantity * UnitPrice) AS Revenue,
COUNT(DISTINCT InvoiceNo) AS Order_Volume
FROM online_sales_dataset
GROUP BY Year, Month
ORDER BY Year, Month;

SELECT
YEAR(InvoiceDate) AS Year,
MONTH(InvoiceDate) AS Month,
SUM(Quantity * UnitPrice) AS Revenue
FROM online_sales_dataset
GROUP BY Year, Month
ORDER BY Revenue DESC
LIMIT 3;

SELECT *
FROM online_sales_dataset
WHERE InvoiceDate BETWEEN '2024-01-01'
AND '2024-06-30';
