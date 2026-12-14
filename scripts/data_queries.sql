-- Query Group 01
--

-- Show the total cost for each order
SELECT d."OrderID", SUM(p."Price" * d."Quantity") AS "total cost" 
FROM "OrderDetails" d
JOIN "Products" p ON d."ProductID" = p."ProductID"
GROUP BY d."OrderID";

-- Show the customer name for the orders


-- Show the total amount spent by each customer


-- Show how many customers per country


-- Show the total sales by country


-- Show the total sales by employee


-- Show how many products were sold for each product


-- Show the total sales by product


-- Show how many products were sold for each category


-- Show the total sales by category


-- Query Group 02
--
