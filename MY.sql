DROP TABLE IF EXISTS cleaned_superstore;

CREATE TABLE cleaned_superstore (
    `Row ID`            INT PRIMARY KEY,
    `Order ID`           VARCHAR(20),
    `Order Date`         DATE,
    `Ship Date`          DATE,
    `Ship Mode`          VARCHAR(20),
    `Customer ID`        VARCHAR(15),
    `Customer Name`      VARCHAR(40),
    `Segment`            VARCHAR(20),
    `Country`            VARCHAR(20),
    `City`               VARCHAR(30),
    `State`              VARCHAR(30),
    `Postal Code`        INT,
    `Region`             VARCHAR(15),
    `Product ID`         VARCHAR(20),
    `Category`           VARCHAR(20),
    `Sub-Category`       VARCHAR(20),
    `Product Name`       VARCHAR(200),
    `Sales`              DECIMAL(10,4),
    `Quantity`           INT,
    `Discount`           DECIMAL(5,2),
    `Profit`             DECIMAL(10,4),
    `Year`               INT,
    `Month`              INT,
    `Quarter`            INT,
    `WeekDay`            VARCHAR(15),
    `shipping_days`      INT,
    `profit_margin(%)`   DECIMAL(10,4),
    `average_price`      DECIMAL(10,4)
);

SELECT *
FROM cleaned_superstore_ascii;

SELECT COUNT(*) AS TotalOrders
FROM cleaned_superstore_ascii;

SELECT(ROUND(SUM(Sales), 2)) AS TotalSales
FROM cleaned_superstore_ascii;

SELECT (ROUND(SUM(Profit), 2)) AS TotalProfit
FROM cleaned_superstore_ascii;

SELECT (ROUND(SUM(Sales), 2)) AS AverageSales
FROM cleaned_superstore_ascii;

SELECT Category, ROUND(SUM(Sales), 2) AS TotalSales
FROM cleaned_superstore_ascii
GROUP BY category
ORDER BY TotalSales DESC;

SELECT Category, ROUND(SUM(Profit), 2) AS TotalProfit
FROM cleaned_superstore_ascii
GROUP BY category
ORDER BY TotalProfit DESC;

SELECT
    `Sub-Category`,
    ROUND(SUM(Sales), 2) AS TotalSales
FROM cleaned_superstore_ascii
GROUP BY `Sub-Category`
ORDER BY TotalSales DESC;

SELECT `Product Name`, ROUND(SUM(Sales), 2) AS TotalSales
FROM cleaned_superstore_ascii
GROUP BY `Product Name`
ORDER BY TotalSales DESC
LIMIT 10;

SELECT `Product Name`, ROUND(SUM(Profit), 2) AS TotalProfit
FROM cleaned_superstore_ascii
GROUP BY `Product Name`
ORDER BY TotalProfit DESC
LIMIT 10;

SELECT Region, ROUND(SUM(Sales), 2) AS TotalSales
FROM cleaned_superstore_ascii
GROUP BY Region
ORDER BY TotalSales DESC;

SELECT Region, ROUND(SUM(Profit), 2) AS TotalProfit
FROM cleaned_superstore_ascii
GROUP BY Region
ORDER BY TotalProfit DESC;

SELECT State, ROUND(SUM(Sales), 2) AS TotalSales
FROM cleaned_superstore_ascii
GROUP BY state
ORDER BY TotalSales DESC;

SELECT State, ROUND(SUM(Profit), 2) AS TotalProfit
FROM cleaned_superstore_ascii
GROUP BY state
ORDER BY TotalProfit DESC;

SELECT `Customer Name`, ROUND(SUM(Sales), 2) AS TotalSales
FROM cleaned_superstore_ascii
GROUP BY `Customer Name`
ORDER BY TotalSales DESC
LIMIT 10;

SELECT 
	Segment,
    ROUND(SUM(Sales), 2) AS TotalSales,
    ROUND(SUM(Profit), 2) AS TotalProfit
FROM cleaned_superstore_ascii
GROUP BY Segment
ORDER BY TotalSales DESC;
    
SELECT 
	YEAR(`Order Date`) AS Year,
    MONTH(`Order Date`) AS Month,
    ROUND(SUM(Sales), 2) AS TotalSales
FROM cleaned_superstore_ascii
GROUP BY Year(`Order Date`), Month(`Order Date`)
ORDER BY Year, Month;

SELECT
	YEAR(`Order Date`) AS Year,
    QUARTER(`Order Date`) AS Quarter,
	ROUND(SUM(Sales), 2) AS TotalSales
FROM cleaned_superstore_ascii
GROUP BY Year(`Order Date`), Quarter(`Order Date`)
ORDER BY YEAR, Quarter;

SELECT ROUND(AVG(DATEDIFF(`Ship Date`, `Order Date`)), 2) AS AverageShippingDays
FROM cleaned_superstore_ascii;

SELECT
    `Ship Mode`,
    ROUND(SUM(Sales),2) AS TotalSales
FROM cleaned_superstore_ascii
GROUP BY `Ship Mode`
ORDER BY TotalSales DESC;

SELECT
    `Ship Mode`,
    ROUND(SUM(Profit),2) AS TotalProfit
FROM cleaned_superstore_ascii
GROUP BY `Ship Mode`
ORDER BY TotalProfit DESC;

SELECT `Product Name`, MAX(Discount) AS MaxDiscount
FROM cleaned_superstore_ascii
GROUP BY `Product Name` 
ORDER BY MaxDiscount DESC;

SELECT `Product Name`, ROUND(SUM(Profit), 2) AS TotalLoss
FROM cleaned_superstore_ascii
GROUP BY `Product Name`
HAVING SUM(PROFIT) < 0
ORDER BY TotalLoss;

SELECT 
	Category,
    ROUND(SUM(Sales), 2) AS Sales,
    ROUND(SUM(Profit), 2) AS Profit,
    ROUND(SUM(Profit)/(SUM(Sales))*100, 2) AS ProfitMargin
    
FROM cleaned_superstore_ascii
GROUP BY Category
ORDER BY ProfitMargin;

SELECT City, ROUND(SUM(Sales), 2) AS TotalSales
FROM cleaned_superstore_ascii
GROUP BY city
ORDER BY TotalSales DESC
LIMIT 5;

SELECT Region, ROUND(AVG(Sales), 2) AS AverageOrderValue
FROM cleaned_superstore_ascii
GROUP BY Region
ORDER BY AverageOrderValue DESC;

SELECT 
	YEAR(`Order Date`) AS Year,
    ROUND(SUM(Sales), 2) AS TotalSales
FROM cleaned_superstore_ascii
GROUP BY Year(`order date`)
ORDER BY Year;

SELECT
	COUNT(DISTINCT `Order ID`) AS TotalOrders,
    COUNT(DISTINCT `Customer ID`) AS TotalCustomers,
    ROUND(SUM(Sales), 2) AS TotalSales,
    ROUND(SUM(Profit), 2) AS TotalProfit,
    ROUND(AVG(Sales), 2) AS AverageOrderValue,
    ROUND(AVG(Discount)*100, 2) AS AverageDiscountPercent
FROM cleaned_superstore_ascii;

