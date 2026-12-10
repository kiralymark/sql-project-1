-- Create databases
--

BEGIN;
CREATE DATABASE "sql-database-01" TEMPLATE template0;
COMMIT;

BEGIN;
CREATE DATABASE "sql-database-02" TEMPLATE template0;
COMMIT;

-- Select Database: "w3schools"
--

BEGIN;
USE "sql-database-01";
COMMIT;


-- Create tables
--

-- Table structure for table "Categories"
--

CREATE TABLE "Categories" (
  "CategoryID" int(11) NOT NULL,
  "CategoryName" varchar(255) DEFAULT NULL,
  "Description" varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Table structure for table "Customers"
--

CREATE TABLE "Customers" (
  "CustomerID" int(11) NOT NULL,
  "CustomerName" varchar(255) DEFAULT NULL,
  "ContactName" varchar(255) DEFAULT NULL,
  "Address" varchar(255) DEFAULT NULL,
  "City" varchar(255) DEFAULT NULL,
  "PostalCode" varchar(255) DEFAULT NULL,
  "Country" varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Table structure for table "Employees"
--

CREATE TABLE "Employees" (
  "EmployeeID" int(11) NOT NULL,
  "LastName" varchar(255) DEFAULT NULL,
  "FirstName" varchar(255) DEFAULT NULL,
  "BirthDate" date DEFAULT NULL,
  "Photo" varchar(255) DEFAULT NULL,
  "Notes" text
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Table structure for table "Orders"
--

CREATE TABLE "Orders" (
  "OrderID" int(11) NOT NULL,
  "CustomerID" int(11) DEFAULT NULL,
  "EmployeeID" int(11) DEFAULT NULL,
  "OrderDate" date DEFAULT NULL,
  "ShipperID" int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Table structure for table "OrderDetails"
--

CREATE TABLE "OrderDetails" (
  "OrderDetailID" int(11) NOT NULL,
  "OrderID" int(11) DEFAULT NULL,
  "ProductID" int(11) DEFAULT NULL,
  "Quantity" int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Table structure for table "Products"
--

CREATE TABLE "Products" (
  "ProductID" int(11) NOT NULL,
  "ProductName" varchar(255) DEFAULT NULL,
  "SupplierID" int(11) DEFAULT NULL,
  "CategoryID" int(11) DEFAULT NULL,
  "Unit" varchar(255) DEFAULT NULL,
  "Price" double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Table structure for table "Shippers"
--

CREATE TABLE "Shippers" (
  "ShipperID" int(11) NOT NULL,
  "ShipperName" varchar(255) DEFAULT NULL,
  "Phone" varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Table structure for table "Suppliers"
--

CREATE TABLE "Suppliers" (
  "SupplierID" int(11) NOT NULL,
  "SupplierName" varchar(255) DEFAULT NULL,
  "ContactName" varchar(255) DEFAULT NULL,
  "Address" varchar(255) DEFAULT NULL,
  "City" varchar(255) DEFAULT NULL,
  "PostalCode" varchar(255) DEFAULT NULL,
  "Country" varchar(255) DEFAULT NULL,
  "Phone" varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;


-- Indexes for tables
--

-- Indexes for table "Categories"
--

ALTER TABLE "Categories"
  ADD PRIMARY KEY ("CategoryID");

-- Indexes for table "Customers"
--

ALTER TABLE "Customers"
  ADD PRIMARY KEY ("CustomerID");

-- Indexes for table "Employees"
--

ALTER TABLE "Employees"
  ADD PRIMARY KEY ("EmployeeID");

-- Indexes for table "Orders"
--

ALTER TABLE "Orders"
  ADD PRIMARY KEY ("OrderID"),
  ADD KEY "CustomerID" ("CustomerID"),
  ADD KEY "EmployeeID" ("EmployeeID"),
  ADD KEY "ShipperID" ("ShipperID");

-- Indexes for table "OrderDetails"
--

ALTER TABLE "OrderDetails"
  ADD PRIMARY KEY ("OrderDetailID"),
  ADD KEY "OrderID" ("OrderID"),
  ADD KEY "ProductID" ("ProductID");

-- Indexes for table "Products"
--

ALTER TABLE "Products"
  ADD PRIMARY KEY ("ProductID"),
  ADD KEY "CategoryID" ("CategoryID"),
  ADD KEY "SupplierID" ("SupplierID");

-- Indexes for table "Shippers"
--

ALTER TABLE "Shippers"
  ADD PRIMARY KEY ("ShipperID");

-- Indexes for table "Suppliers"
--

ALTER TABLE "Suppliers"
  ADD PRIMARY KEY ("SupplierID");


-- AUTO_INCREMENT for tables
--

-- AUTO_INCREMENT for table "Categories"
--

ALTER TABLE "Categories"
  MODIFY "CategoryID" int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

-- AUTO_INCREMENT for table "Customers"
--

ALTER TABLE "Customers"
  MODIFY "CustomerID" int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=92;

-- AUTO_INCREMENT for table "Employees"
--

ALTER TABLE "Employees"
  MODIFY "EmployeeID" int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

-- AUTO_INCREMENT for table "Orders"
--

ALTER TABLE "Orders"
  MODIFY "OrderID" int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10444;

-- AUTO_INCREMENT for table "OrderDetails"
--

ALTER TABLE "OrderDetails"
  MODIFY "OrderDetailID" int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=519;

-- AUTO_INCREMENT for table "Products"
--

ALTER TABLE "Products"
  MODIFY "ProductID" int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=78;

-- AUTO_INCREMENT for table "Shippers"
--

ALTER TABLE "Shippers"
  MODIFY "ShipperID" int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

-- AUTO_INCREMENT for table "Suppliers"
--

ALTER TABLE "Suppliers"
  MODIFY "SupplierID" int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;


-- Constraints for tables
--

-- Constraints for table "Orders"
--

ALTER TABLE "Orders"
  ADD CONSTRAINT "orders_ibfk_1" FOREIGN KEY ("CustomerID") REFERENCES "Customers" ("CustomerID"),
  ADD CONSTRAINT "orders_ibfk_2" FOREIGN KEY ("EmployeeID") REFERENCES "Employees" ("EmployeeID"),
  ADD CONSTRAINT "orders_ibfk_3" FOREIGN KEY ("ShipperID") REFERENCES "Shippers" ("ShipperID");

-- Constraints for table "OrderDetails"
--

ALTER TABLE "OrderDetails"
  ADD CONSTRAINT "order_details_ibfk_1" FOREIGN KEY ("OrderID") REFERENCES "Orders" ("OrderID"),
  ADD CONSTRAINT "order_details_ibfk_2" FOREIGN KEY ("ProductID") REFERENCES "Products" ("ProductID");

-- Constraints for table "Products"
--

ALTER TABLE "Products"
  ADD CONSTRAINT "products_ibfk_1" FOREIGN KEY ("CategoryID") REFERENCES "Categories" ("CategoryID"),
  ADD CONSTRAINT "products_ibfk_2" FOREIGN KEY ("SupplierID") REFERENCES "Suppliers" ("SupplierID");
COMMIT;
