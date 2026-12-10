-- Select Database: "w3schools"
--

BEGIN;
USE "sql-database-01";
COMMIT;


-- Dumping data for table "Categories"
--

INSERT INTO "Categories" ("CategoryID", "CategoryName", "Description") VALUES
(1, 'Beverages', 'Soft drinks, coffees, teas, beers, and ales'),
(2, 'Confections', 'Desserts, candies, and sweet breads'),
(3, 'Dairy Products', 'Cheeses'),
(4, 'Grains/Cereals', 'Breads, crackers, pasta, and cereal'),
(5, 'Meat/Poultry', 'Prepared meats'),
(6, 'Produce', 'Dried fruit and bean curd'),
(7, 'Seafood', 'Seaweed and fish');

-- Dumping data for table "Customers"
--

INSERT INTO "Customers" ("CustomerID", "CustomerName", "ContactName", "Address", "City", "PostalCode", "Country") VALUES
(1, 'Acer', 'Adam Ace', 'József u. 9', 'Budapest', '1084', 'Hungary'),
(2, 'The big B', 'Bob Baker', 'Bottyán János u. 8', 'Miskolc', '3529', 'Hungary'),
(3, 'CC', 'Cecile Moreno', 'Kassai út 60-52', 'Szikszó', '3800', 'Hungary'),
(4, 'Donny Boi', 'Dennis Doyle', 'Bajcsy-Zsilinszky u. 153-143', 'Siófok', '8600', 'Hungary');

-- Dumping data for table "Employees"
--

INSERT INTO "Employees" ("EmployeeID", "LastName", "FirstName", "BirthDate", "Photo", "Notes") VALUES
(1, 'Smith', 'Andrew', '1962-11-08', 'EmpID1.pic', 'A good employee.'),
(2, 'Brooks', 'Barry', '1958-04-19', 'EmpID2.pic', 'Clever.'),
(3, 'Clark', 'Charlie', '1967-01-30', 'EmpID3.pic', 'Good boy.'),
(4, 'Donovan', 'David', '1971-09-27', 'EmpID4.pic', 'Leader type.');

-- Dumping data for table "Orders"
--

INSERT INTO "Orders" ("OrderID", "CustomerID", "EmployeeID", "OrderDate", "ShipperID") VALUES
--(10248, 90, 5, '1996-07-04', 3),
--(10249, 81, 6, '1996-07-05', 1),
--(10250, 34, 4, '1996-07-08', 2),
--(10251, 84, 3, '1996-07-08', 1);

-- Dumping data for table "OrderDetails"
--

INSERT INTO "OrderDetails" ("OrderDetailID", "OrderID", "ProductID", "Quantity") VALUES
--(1, 10248, 11, 12),
--(2, 10248, 42, 10),
--(3, 10248, 72, 5),
--(4, 10249, 14, 9);

-- Dumping data for table "Products"
--

INSERT INTO "Products" ("ProductID", "ProductName", "SupplierID", "CategoryID", "Unit", "Price") VALUES
--(1, 'Chais', 1, 1, '10 boxes x 20 bags', 18),
--(2, 'Chang', 1, 1, '24 - 12 oz bottles', 19),
--(3, 'Aniseed Syrup', 1, 2, '12 - 550 ml bottles', 10),
--(4, 'Cajun Seasoning', 2, 2, '48 - 6 oz jars', 22);

-- Dumping data for table "Shippers"
--

INSERT INTO "Shippers" ("ShipperID", "ShipperName", "Phone") VALUES
(1, 'Cheeky Express', '(30) 555-9831'),
(2, 'Union Package', '(20) 555-3199'),
(3, 'Careful Shipping', '(30) 555-9932');

-- Dumping data for table "Suppliers"
--

INSERT INTO "Suppliers" ("SupplierID", "SupplierName", "ContactName", "Address", "City", "PostalCode", "Country", "Phone") VALUES
(1, 'Rare Liquid', 'Alice Anderson', 'Kolozsvári u. 5', 'Gyöngyös', '3200', 'HU', '(70) 555-2332'),
(2, 'New Delights', 'Barry Barks', 'Hét vezér u. 1-9', 'Szolnok', '5000', 'HU', '(30) 555-4288'),
(3, 'Granny Homestead', 'Cooper Cole', 'Sánc u. 1-7', 'Szigetvár', '7900', 'HU', '(20) 555-3753'),
(4, 'Cheeky Traders', 'Danny Dunn', 'Ungvár u. 22', 'Sárvár', '9600', 'HU', '(1) 3555-5033');
