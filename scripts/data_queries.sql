-- Query Group 01
--

-- 01 Show the total cost for each order
SELECT d."OrderID", SUM(p."Price" * d."Quantity") AS "total cost" 
FROM "OrderDetails" d
JOIN "Products" p ON d."ProductID" = p."ProductID"
GROUP BY d."OrderID";

-- 02 Show the customer name for the orders
SELECT o."OrderID", c."CustomerName"
FROM "Orders" o
JOIN "Customers" c ON o."CustomerID" = c."CustomerID";

-- 03 Show the total amount spent by each customer
SELECT c."CustomerName", SUM(d."Quantity" * p."Price") AS "total amount spent" 
FROM "Orders" o 
JOIN "OrderDetails" d ON o."OrderID" = d."OrderID" 
JOIN "Customers" c ON o."CustomerID" = c."CustomerID" 
JOIN "Products" p ON d."ProductID" = p."ProductID" 
GROUP BY c."CustomerID" 
ORDER BY "total amount spent" DESC; 

-- 04 Show how many customers per country
SELECT "Country", COUNT("Country") AS "customer count"
FROM "Customers"
GROUP BY "Country"
ORDER BY "customer count" DESC;

-- 05 Show the total sales by country
SELECT c."Country", SUM(d."Quantity" * p."Price") AS "total sales"    
FROM "Orders" o       
JOIN "OrderDetails" d ON o."OrderID" = d."OrderID"        
JOIN "Customers" c ON o."CustomerID" = c."CustomerID" 
JOIN "Products" p ON d."ProductID" = p."ProductID"  
GROUP BY c."Country"       
ORDER BY "total sales" DESC;          

-- 06 Show the total sales by employee
SELECT e."FirstName", e."LastName", SUM(d."Quantity" * p."Price") AS "total sales"         
FROM "Orders" o           
JOIN "OrderDetails" d ON o."OrderID" = d."OrderID" 
JOIN "Employees" e ON o."EmployeeID" = e."EmployeeID"  
JOIN "Products" p ON d."ProductID" = p."ProductID" 
GROUP BY e."EmployeeID"         
ORDER BY "total sales" ASC;    

-- 07 Show how many products were sold for each product
SELECT p."ProductName", SUM(d."Quantity") AS "number sold"      
FROM "Orders" o          
JOIN "OrderDetails" d ON o."OrderID" = d."OrderID"      
JOIN "Products" p ON d."ProductID" = p."ProductID"    
GROUP BY p."ProductID"          
ORDER BY "number sold" DESC;         

-- 08 Show the total sales by product
SELECT p."ProductName", SUM(d."Quantity" * p."Price") AS "total sales"           
FROM "Orders" o          
JOIN "OrderDetails" d ON o."OrderID" = d."OrderID"       
JOIN "Products" p ON d."ProductID" = p."ProductID"      
GROUP BY p."ProductID"         
ORDER BY "total sales" DESC;     

-- 09 Show how many products were sold for each category
SELECT c."CategoryName", SUM(d."Quantity") AS "number of products sold"            
FROM "Orders" o             
JOIN "OrderDetails" d ON o."OrderID" = d."OrderID"      
JOIN "Products" p ON d."ProductID" = p."ProductID"   
JOIN "Categories" c ON p."CategoryID" = c."CategoryID"   
GROUP BY c."CategoryID"            
ORDER BY "number of products sold" DESC;           

-- 10 Show the total sales by category
SELECT c."CategoryName", SUM(d."Quantity" * p."Price") AS "total sales"           
FROM "Orders" o            
JOIN "OrderDetails" d ON o."OrderID" = d."OrderID"           
JOIN "Products" p ON d."ProductID" = p."ProductID"          
JOIN "Categories" c ON p."CategoryID" = c."CategoryID"          
GROUP BY c."CategoryID"           
ORDER BY "total sales" DESC;         

-- Query Group 02
--

-- 01 Customers who ordered at least 2 times between 1996-07-14, and 1996-07-20. Display them.
SELECT c."ContactName", COUNT(o."CustomerID") AS "order count"            
FROM "Orders" o           
JOIN "Customers" c ON o."CustomerID" = c."CustomerID"                 
WHERE o."OrderDate" BETWEEN '1996-07-14' AND '1996-07-20'
GROUP BY c."CustomerID"         
HAVING COUNT(o."CustomerID") > 1; 
