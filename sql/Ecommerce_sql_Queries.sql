select * from Transactions;
select * from Customers;
select * from products;


--Sales Performance Tracking

--Total revenue over time (daily, monthly)

--Daily
SELECT CAST(TransactionDate AS DATE) As Daily, CAST(sum(TotalValue) As DECIMAL(10,2)) As TotalRevenue	
	FROM Transactions
GROUP BY CAST(TransactionDate AS DATE)
ORDER BY Daily DESC;

-- Monthly 

SELECT 
	FORMAT(TransactionDate, 'yyyy-MM') As YearMonth, CAST(sum(TotalValue) as DECIMAL(10,2)) As TotalRevenue	
FROM Transactions
GROUP BY FORMAT(TransactionDate, 'yyyy-MM')
ORDER BY YearMonth;

--Total number of orders

SELECT COUNT(DISTINCT TransactionID) As TotalOrders
	FROM Transactions;

--Average order value

WITH OrderTotals AS (
    SELECT 
        TransactionID,
        SUM(TotalValue) AS OrderTotal
    FROM Transactions
    GROUP BY TransactionID
)
SELECT 
    CAST(AVG(OrderTotal) AS DECIMAL(10,2)) AS AverageOrderValue
FROM OrderTotals;
 
 --Alternative way:

 SELECT CAST(AVG(ordertotal) AS DECIMAL(10,2))As AverageOrderValue
FROM ( 
		SELECT TransactionID, sum(TotalValue) AS ordertotal
			FROM Transactions
		GROUP BY TransactionID
	) T

--Sales trend to identify growth or decline periods

WITH MonthlySales AS (
    SELECT 
        DATEFROMPARTS(YEAR(TransactionDate), MONTH(TransactionDate),1) As YearMonth,
        SUM(TotalValue) AS TotalSales
    FROM Transactions
    GROUP BY DATEFROMPARTS(YEAR(TransactionDate), MONTH(TransactionDate),1)
)
SELECT 
    YearMonth,
    CAST(TotalSales AS DECIMAL(10,2)) AS TotalSales,
    CAST((TotalSales 
        - LAG(TotalSales) OVER (ORDER BY YearMonth))/LAG(TotalSales) OVER (ORDER BY YearMonth)*100 AS DECIMAL(10,2))
    AS SalesGrowthperct
FROM MonthlySales;



--2. PRODUCT PERFORMANCE ANALYSIS

--Top-selling products by revenue and quantity

SELECT TOP 5
    CONCAT(p.ProductID, ' - ', p.ProductName) AS Product,
    SUM(t.TotalValue) AS TotalRevenue,
    SUM(t.Quantity) AS TotalQuantity
FROM Transactions t
JOIN Products p
    ON t.ProductID = p.ProductID
GROUP BY
    p.ProductID,
    p.ProductName
ORDER BY
    TotalRevenue DESC;

--Low-performing products

SELECT TOP 5
    CONCAT(p.ProductID, ' - ', p.ProductName) AS Product,
    SUM(t.TotalValue) AS TotalRevenue,
    SUM(t.Quantity) AS TotalQuantity
FROM Transactions t
JOIN Products p
    ON t.ProductID = p.ProductID
GROUP BY
    p.ProductID,
    p.ProductName
ORDER BY
    TotalRevenue ASC;

--Product contribution to total sales

SELECT 
         ProductID, 
         CAST(SUM(TotalValue) AS DECIMAL(10,2)) As TotalSales,
         CAST(
             SUM(TotalValue)*100/SUM(SUM(TotalValue)) OVER ()
             AS DECIMAL(10,2)
             ) AS ContributionPercent
 FROM Transactions
 GROUP BY ProductID;

 --Product sales trend over time

 
WITH MonthlySales AS (
SELECT 
    ProductID,
    DATEFROMPARTS(YEAR(TransactionDate), MONTH(TransactionDate),1) As YearMonth,
    SUM(TotalValue) AS TotalSales
    FROM Transactions
    GROUP BY ProductID,
             DATEFROMPARTS(YEAR(TransactionDate), MONTH(TransactionDate),1)
)
SELECT 
       ProductID,
       YearMonth,
        CAST(TotalSales AS DECIMAL(10,2)) AS TotalSales,
        CAST(
              TotalSales 
              - LAG(TotalSales) OVER (
                                        PARTITION BY ProductID
                                        ORDER BY YearMonth
                                        )
        AS DECIMAL(10,2)
    ) AS SalesChange
FROM MonthlySales
ORDER BY ProductID, YearMonth;


--3. CUSTOMER BEHAVIOUR & VALUE

--Number of unique customers

SELECT COUNT(DISTINCT CustomerID)  As UniqueCustomers
FROM Customers;

--New vs repeat customers

SELECT c.CustomerID,
       c.CustomerName,
       CASE WHEN COUNT(TransactionID) =1 THEN 'NEW'
       ELSE 'Repeat'
       END AS CustomerType
FROM Transactions t
JOIN Customers c 
    ON t.CustomerID=c.CustomerID
GROUP BY c.CustomerID, c.CustomerName
ORDER BY c.CustomerID;

--Top customers by total spend

SELECT  TOP 10
	c.CustomerID, 
    c.CustomerName, 
    CAST(SUM(t.TotalValue) As DECIMAL(10,2)) As Spent
FROM customers c
JOIN Transactions t
	ON c.CustomerID = t.CustomerID
GROUP BY c.CustomerID, c.CustomerName
ORDER BY Spent DESC;

--Average revenue per customer

--with CTE  
with revenue as (
                   select customerID, 
				   sum(totalvalue) as total_revenue from Transactions
                   group by CustomerID
				)
select cast(AVG(total_revenue) as decimal(10,2)) as Avg_revenue from revenue;

--general normal query

select 
		cast(AVG(total_revenue) as decimal(10,2)) as Avg_revenue 
		from (
				select CustomerID, 
				sum(TotalValue) as total_revenue 
				from Transactions
				group by CustomerID) as revenue;

--Do repeat customers spend more than new ones?

with sales as (
 SELECT c.CustomerID,
       c.CustomerName,
       CASE WHEN COUNT(TransactionID) =1 THEN 'NEW'
       ELSE 'Repeat'
       END AS CustomerType,
       sum(t.TotalValue) as Revenue
FROM Transactions t
JOIN Customers c 
    ON t.CustomerID=c.CustomerID
GROUP BY c.CustomerID, c.CustomerName) 
select  CustomerType, sum(Revenue) as TotalSales from sales
group by CustomerType
order by TotalSales desc;

--4. ORDER & TRANSACTION ANALYSIS

--Number of transactions over time

select  format(TransactionDate, 'yyyy-MM') as month,
		count(TransactionID) as num_of_transactions
from Transactions
group by format(TransactionDate, 'yyyy-MM');


--Average items per transaction 

select cast(cast(sum(Quantity) as decimal(10,2))/count(distinct TransactionID) as decimal(10,2)) as avg_items from transactions;

-- Transaction frequency per customer

SELECT c.CustomerName,
    t.CustomerID,
    COUNT(DISTINCT TransactionID) AS TransactionFrequency
FROM Transactions t
join Customers c on t.CustomerID = c.CustomerID
GROUP BY t.CustomerID, c.CustomerName
ORDER BY TransactionFrequency DESC, c.CustomerName;