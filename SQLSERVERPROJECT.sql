-- 1)WRITE A QUERY TO GET THE PRODUCT NAMES WISE SALES
SELECT ProductName,SUM(Sales) AS SALES FROM Products INNER JOIN SalesData ON Products.ProductId=SalesData.ProductId GROUP BY ProductName

-- 2) WRITE A QUERY TO GET THE TOP 3 SUB-CATEGORY BASED ON THE SALES	
SELECT  TOP 3 SUBCATEGORY,SUM(Sales) AS SALES  FROM SubCategory INNER JOIN Products ON  SubCategory.SubCategoryID=Products.SubCategoryID INNER JOIN SalesData ON Products.ProductId=SalesData.ProductId GROUP BY SubCategory


-- 3) WRITE A QUERY TO GET THE TOP 3 PRODUCTS FOR EACH SUB-CATEGORY BASED ON THE SALES	
WITH CTE
AS
(
SELECT  SubCategory,ProductName,sales,SUM(Sales) AS SAl,ROW_NUMBER() OVER(PARTITION BY SUBCATEGORY ORDER BY SALES) AS TOP3 FROM Products
INNER JOIN SubCategory ON Products.SubCategoryID=SubCategory.SubCategoryID  INNER JOIN SalesData ON Products.ProductId=SalesData.ProductId 
GROUP BY  SubCategory,ProductName,sales)
SELECT * FROM CTE WHERE TOP3<=3


-- 4) WRITE A QUERY TO GET THE CATEGORY WISE SALES
SELECT Category,SUM(Sales) AS SALES FROM Category INNER JOIN SubCategory ON Category.CategoryID=SubCategory.CategoryID INNER JOIN Products
ON SubCategory.SubCategoryID=Products.SubCategoryID INNER JOIN SalesData ON Products.ProductId=SalesData.ProductId GROUP BY Category

-- 5 WRITE A QUERY TO GET THE TOP 2 SUB-CATEGORIES FOR EACH CATEGORY WISE
WITH CTE
AS
(SELECT ROW_NUMBER() OVER(PARTITION BY CATEGORY ORDER BY SUBCATEGORY ) AS TOP2,Category,SubCategory FROM Category INNER JOIN SubCategory ON Category.CategoryID=SubCategory.CategoryID)
SELECT * FROM CTE WHERE TOP2<3


-- 6) WRITE A QUERY TO GET THE TOP 2 SUB-CATEGORY,PRODUCTS FOR EACH CATEGORY
WITH CTE
AS(
SELECT Category,SubCategory,ProductName,ROW_NUMBER() OVER(PARTITION BY CATEGORY ORDER BY SUBCATEGORY,PRODUCTNAME ) AS TOP2 FROM Category INNER JOIN SubCategory ON Category.CategoryID=SubCategory.CategoryID INNER JOIN Products ON Products.SubCategoryID=SubCategory.SubCategoryID
)
SELECT * FROM CTE WHERE TOP2<3


-- 7) WRITE A QUERY TO GET THE TOP 2 PRODUCTS,FOR EACH CATEGORY,SUB-CATEGORIES BASED ON THE SALES	
WITH CTE
AS(
SELECT Category,SubCategory,ProductName,SALES,SUM(SALES) AS SAL,ROW_NUMBER() OVER(PARTITION BY CATEGORY,SUBCATEGORY ORDER BY SALES) AS TOP2 FROM Category
INNER JOIN SubCategory ON Category.CategoryID=SubCategory.CategoryID INNER JOIN Products ON Products.SubCategoryID=SubCategory.SubCategoryID  INNER JOIN 
SalesData ON Products.ProductId=SalesData.ProductId GROUP BY Category,SubCategory,ProductName,Sales
)
SELECT * FROM CTE WHERE TOP2<3
SELECT * FROM Category
SELECT * FROM SubCategory


-- 8) write a query to get the region wise top 2 categories
WITH CTE 
AS
(
SELECT REGION,CATEGORY,ROW_NUMBER() OVER(PARTITION BY REGION ORDER BY SALES DESC) AS TOP2 FROM Regions INNER JOIN SalesData ON Regions.RegionId=SalesData.RegionId INNER JOIN Products 
ON SalesData.ProductId=Products.ProductId INNER JOIN SubCategory ON SubCategory.SubCategoryID=Products.SubCategoryID 
INNER JOIN Category ON Category.CategoryID=SubCategory.CategoryID
)
SELECT * FROM CTE WHERE TOP2<3
SELECT * FROM Regions
SELECT * FROM Category

-- 9) write a query to get the Region wise top 2 Products
	/*join the salesdata table to Region Table,products table
	then partition the data based on the region column and give the ranks
	for each region wise and then create one temp table,insert the data into the #temp Table and 
	then fetch region wise top 2 products from the #Temp table */

-- 10) write a query to get the customersName wise sales
SELECT CustomerName,SUM(Sales) AS SALES FROM Customers INNER JOIN SalesData ON Customers.CustomerId=SalesData.CustomerId GROUP BY CustomerName

-- 11) write a query to get the region wise top 2 customers based on the sales
WITH CTE
AS(
SELECT  REGION,CUSTOMERNAME,SALES,SUM(SALES) AS SAL, ROW_NUMBER() OVER(PARTITION BY REGION ORDER BY SALES DESC) AS TOP2 FROM Regions INNER JOIN SalesData ON 
Regions.RegionId=SalesData.RegionId INNER JOIN Customers ON Customers.CustomerId=SalesData.CustomerId  GROUP BY REGION,CUSTOMERNAME,SALES
)
SELECT * FROM CTE WHERE TOP2<3

-- 12) write a query to get the region wise last 2 customers based on the sales
WITH CTE
AS(
SELECT REGION,CustomerName,Sales,SUM(Sales) AS SAL,ROW_NUMBER() OVER(PARTITION BY REGION ORDER BY SALES ) AS TOP2 FROM Regions INNER JOIN SalesData ON Regions.RegionId=SalesData.RegionId 
INNER JOIN Customers ON SalesData.CustomerId=Customers.CustomerId GROUP BY REGION,CustomerName,Sales
)
SELECT * FROM CTE WHERE TOP2 <3

-- 13) write a query to get the Region wise top 2 customers and bottom 2 customers
-- and keep the resultant output in a separate Temp_table and then retrive the data from the Temp_table
WITH CTE
AS(
SELECT REGION,CUSTOMERNAME,SALES, SUM(Sales) AS SAL,ROW_NUMBER() OVER(PARTITION BY REGION ORDER BY SALES DESC ) AS TOP2,
ROW_NUMBER() OVER(PARTITION BY REGION ORDER BY SALES) AS BOTTOM2 FROM Regions INNER JOIN SalesData
ON Regions.RegionId=SalesData.RegionId INNER JOIN Customers ON SalesData.CustomerId=Customers.CustomerId
GROUP BY REGION,CustomerNAME,Sales
)
SELECT  * FROM CTE WHERE TOP2<3 OR BOTTOM2<3


SELECT * FROM Regions
SELECT * FROM Customers

-- 16) write a query to get the top 2 and bottom 2 customers based on the sales
WITH CTE
AS(
SELECT CUSTOMERNAME,SALES, SUM(Sales) AS SAL,ROW_NUMBER() OVER(ORDER BY SALES DESC) AS TOP2,
ROW_NUMBER() OVER(ORDER BY SALES) AS BOTTOM2 FROM SalesData INNER JOIN Customers ON SalesData.CustomerId
=Customers.CustomerId GROUP BY CustomerName,Sales)
SELECT * FROM CTE WHERE TOP2 <3 OR BOTTOM2<3

-- 17) WRITE A QUERY TO GET THE LAST 6 MONTHS SALES FROM THE ORDERS TABLE 
-- SELECT MAX DATE FROM THE DATETABLE, FROM THE MAX DATE FIND THE LAST 6 MONTHS SALES
-- ROUND THE SALES TO 2 DECIMAL VALUES

-- 18) CREATE A APROCEDURE TO GET THE LAST 6 MONTHS SALES,PROFITS,COUNT OF ORDERS FROM THE ORDERS TABLE BASED ON THE DATE PASSED BY THE USERS
-- WHEN EVER THE THE USER PASS ANY DATE FROM THAT DATE FIND THE LAST 6 MONTHS SALES,PROFITS

-- 19) CREATE TRIGGER FOR INSERT ROWS INTO A ADDRESS TABLE

-- 20)CREATE A TRIGGER FOR DELETE THE ROWS IN A TABLE

-- 21) FOR UPDATE TRIGGER WE NEED TO HAVE BOTH INSERTED AND DELETED TABLES
