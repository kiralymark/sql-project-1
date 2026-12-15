-- Select Database: "w3schools"
-- Connect to your target database before running the table statements below
-- (for example: \c "sql-database-01")
--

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
(4, 'Donny Boi', 'Dennis Doyle', 'Bajcsy-Zsilinszky u. 153-143', 'Siófok', '8600', 'Hungary'),
(5, 'Eel', 'Elliot Egan', 'Eichbuschallee 41', 'Berlin', '12437', 'Germany'),
(6, 'FiFi', 'Finn Fisher', 'Elfenweg 31-3', 'Hannover', '30179', 'Germany'),
(7, 'GG', 'Garry Garcia', '380 Old Kent Rd', 'London', 'SE1 5AA', 'UK'),
(8, 'Harry', 'Harry Holmes', '7 Carpenters Rd', 'Birmingham', 'B19 2BA', 'UK'),
(9, 'Irwin', 'Irwin Isaac', '251 Great Western St', 'Manchester', 'M14 4LQ', 'UK'),
(10, 'Money Bag', 'James Jenkins', '11 E 39th St', 'New York', 'NY 10016', 'USA');

-- Dumping data for table "Employees"
--

INSERT INTO "Employees" ("EmployeeID", "LastName", "FirstName", "BirthDate", "Photo", "Notes") VALUES
(1, 'Smith', 'Andrew', '1962-11-08', 'EmpID1.pic', 'A good employee.'),
(2, 'Brooks', 'Barry', '1958-04-19', 'EmpID2.pic', 'Clever.'),
(3, 'Clark', 'Charlie', '1967-01-30', 'EmpID3.pic', 'Good boy.'),
(4, 'Donovan', 'David', '1971-09-27', 'EmpID4.pic', 'Leader type.');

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

-- Dumping data for table "Orders"
--

INSERT INTO "Orders" ("OrderID", "CustomerID", "EmployeeID", "OrderDate", "ShipperID") VALUES
(10248, 1, 1, '1996-07-04', 3),
(10249, 1, 2, '1996-07-05', 1),
(10250, 2, 1, '1996-07-08', 2),
(10251, 3, 3, '1996-07-08', 1),
(10252, 4, 3, '1996-07-10', 2),
(10253, 4, 3, '1996-07-10', 1),
(10254, 7, 4, '1996-07-14', 1),
(10255, 5, 1, '1996-07-16', 2),
(10256, 6, 2, '1996-07-16', 2),
(10257, 7, 1, '1996-07-17', 1),
(10258, 7, 1, '1996-07-17', 1),
(10259, 7, 1, '1996-07-17', 1),
(10260, 7, 1, '1996-07-17', 1),
(10261, 1, 2, '1996-07-18', 3),
(10262, 8, 3, '1996-07-18', 1),
(10263, 8, 3, '1996-07-18', 1),
(10264, 8, 3, '1996-07-18', 1),
(10265, 9, 4, '1996-07-19', 2),
(10266, 9, 4, '1996-07-19', 2),
(10267, 9, 4, '1996-07-19', 2),
(10268, 10, 1, '1996-07-20', 3);

-- Dumping data for table "Products"
--

INSERT INTO "Products" ("ProductID", "ProductName", "SupplierID", "CategoryID", "Unit", "Price") VALUES
(1, 'Tofu', 1, 7, '40 - 100 g packages', 18),
(2, 'Coffee', 1, 1, '16 - 500 g tins', 19),
(3, 'Sweet Syrup', 2, 2, '12 - 550 ml bottles', 10),
(4, 'Dark Chocolate', 3, 3, '10 packages', 22),
(5, 'Tea Biscuits', 4, 3, '10 boxes x 12 pieces', 16);

-- Dumping data for table "OrderDetails"
--

INSERT INTO "OrderDetails" ("OrderDetailID", "OrderID", "ProductID", "Quantity") VALUES
(1, 10248, 1, 12),
(2, 10248, 2, 10),
(3, 10248, 3, 5),
(4, 10249, 2, 9),
(5, 10250, 1, 11),
(6, 10250, 4, 14),
(7, 10250, 5, 4),
(8, 10251, 1, 7),
(9, 10252, 2, 6),
(10, 10253, 5, 3),
(11, 10254, 2, 4),
(12, 10255, 3, 8),
(13, 10256, 4, 10),
(14, 10257, 4, 12),
(15, 10258, 5, 3),
(16, 10259, 5, 8),
(17, 10260, 5, 6),
(18, 10261, 2, 4),
(19, 10262, 3, 6),
(20, 10263, 3, 8),
(21, 10264, 4, 10),
(22, 10265, 4, 4),
(23, 10266, 5, 6),
(24, 10267, 2, 5),
(25, 10268, 1, 8);
(26, 10268, 2, 5);
