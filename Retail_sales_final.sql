SELECT *
FROM Retail_Sales_Final
---------------------------------اجمالي المبيعات شهريا---------------------------------
SELECT MONTH ,
ROUND(SUM(totalsales),0) as revenue 
FROM Retail_Sales_Final 
GROUP BY Month
ORDER BY Month 
----------------------------------------------افضل الفءات والمنتجات مبيعا ---------------------------------------------
SELECT  
    Category,
    SubCategory,
   ROUND( SUM(TotalSales),0) AS Revenue,
    SUM(Quantity) AS UnitsSold
FROM Retail_Sales_Final
GROUP BY Category, SubCategory
ORDER BY Revenue DESC;
---------------------------------------------------------افضل 10 عملاء انفاق---------------------------------------
SELECT TOP 10
    CustomerID, FirstName, LastName,
    COUNT(*) AS Orders,
    ROUND (SUM(TotalSales),0) AS TotalSpent
FROM Retail_Sales_Final
GROUP BY CustomerID, FirstName, LastName
ORDER BY TotalSpent DESC;
-----------------------------------------------أعلى منتجات ربحًا----------------------------------------------------------------
SELECT TOP 10
    ProductID, ProductName,
    SUM(Quantity) AS UnitsSold,
    ROUND(SUM((UnitPrice - CostPrice) * Quantity),0) AS TotalProfit,
	ROUND(AVG((UnitPrice-CostPrice)/UnitPrice)*100,1) AS ProfitMargin_percentage
FROM Retail_Sales_Final
GROUP BY ProductID, ProductName
ORDER BY TotalProfit DESC;
----------------------------------------------------كل الفروع مبيعا عن كل شهر ------------------------------------------------------
SELECT STORENAME , CITY_Y , REGION ,
ROUND(sum(totalsales),0) AS TOTAL_SALES ,month
FROM Retail_Sales_Final 
group by StoreName , City_y , Region ,Month
order by TOTAL_SALES desc
------------------------------------------أداء المنتج داخل كل فرع------------------------------------------------------------------------
SELECT 
    StoreName, Category,
    SUM(TotalSales) AS Revenue,
    RANK() OVER (PARTITION BY StoreName ORDER BY SUM(TotalSales) DESC) AS RankInStore
FROM Retail_Sales_Final
GROUP BY StoreName, Category
ORDER BY StoreName, RankInStore;
-------------------------------------------انهي منطقه جغرافيه اقوي مبيعا --------------------------------------------------------------
SELECT 
    Region,
    COUNT(*) AS Transactions,
    COUNT(DISTINCT StoreName) AS NumStores,
    COUNT(DISTINCT CustomerID) AS UniqueCustomers,
    ROUND(SUM(TotalSales),0) AS TotalRevenue,
    ROUND(AVG(TotalSales),2) AS AvgOrderValue,
    ROUND(SUM((UnitPrice - CostPrice) * Quantity),0) AS TotalProfit
FROM Retail_Sales_Final
GROUP BY Region
ORDER BY TotalRevenue DESC;
---------------------------------------- طرق الدفع------------------------------------------------------------------------
SELECT 
    PaymentMethod,
    COUNT(*) AS Transactions,
    ROUND(SUM(TotalSales),0) AS TotalRevenue,
    ROUND(AVG(TotalSales),2) AS AvgOrderValue,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 1) AS PctOfTransactions
FROM Retail_Sales_Final
GROUP BY PaymentMethod
ORDER BY TotalRevenue DESC;
---------------------------------------الفئة العمرية للعملاء-------------------------------------------------------
SELECT 
    CASE 
        WHEN DATEDIFF(YEAR, BirthDate, '2024-12-31') < 25 THEN 'Under 25'
        WHEN DATEDIFF(YEAR, BirthDate, '2024-12-31') BETWEEN 25 AND 40 THEN '25-40'
        WHEN DATEDIFF(YEAR, BirthDate, '2024-12-31') BETWEEN 41 AND 55 THEN '41-55'
        ELSE 'Over 55'
    END AS AgeGroup,
    COUNT(*) AS Orders,
    ROUND(AVG(TotalSales),2) AS AvgBasketValue,
    ROUND(SUM(TotalSales),0) AS Revenue
FROM Retail_Sales_Final
GROUP BY CASE 
        WHEN DATEDIFF(YEAR, BirthDate, '2024-12-31') < 25 THEN 'Under 25'
        WHEN DATEDIFF(YEAR, BirthDate, '2024-12-31') BETWEEN 25 AND 40 THEN '25-40'
        WHEN DATEDIFF(YEAR, BirthDate, '2024-12-31') BETWEEN 41 AND 55 THEN '41-55'
        ELSE 'Over 55'
    END
ORDER BY Revenue DESC;
--------------------------------------------الرجال والستات بيشترو حاجات مختلفه---------------------------------------------
SELECT 
    Gender, Category,
    COUNT(*) AS Orders,
    ROUND(SUM(TotalSales),0) AS Revenue
FROM Retail_Sales_Final
GROUP BY Gender, Category
ORDER BY Gender, orders DESC;
-------------------------------------------------------------------------------