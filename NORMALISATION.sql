
CREATE SCHEMA CUSTOMER_DBS;
USE CUSTOMER_DBS;

-- 1NF Table

CREATE TABLE CustomerOrders (
order_id VARCHAR(5),
order_date DATE,
cust_id VARCHAR(5),
cust_name VARCHAR(50),
cust_city VARCHAR(50),
product_id VARCHAR(5),
product_name VARCHAR(50),
price INT,
sales_id VARCHAR(5),
sales_name VARCHAR(50),
PRIMARY KEY (order_id, product_id)
);

INSERT INTO CustomerOrders VALUES
('O1','2024-01-10','C1','Meena','Chennai','P1','Laptop',60000,'S1','Arjun'),
('O1','2024-01-10','C1','Meena','Chennai','P2','Mouse',800,'S1','Arjun'),
('O2','2024-01-11','C2','Rahul','Mumbai','P3','Printer',15000,'S2','Kavya'),
('O3','2024-01-12','C3','Anil','Delhi','P1','Laptop',60000,'S1','Arjun'),
('O3','2024-01-12','C3','Anil','Delhi','P4','Keyboard',1500,'S3','Ramesh');

SELECT * FROM CustomerOrders;
-- =====================================
-- a) First Normal Form (1NF)
-- Ensure atomic values and remove repeating groups.
-- Each column contains a single value.
-- The composite key (order_id, product_id) uniquely identifies each row.
-- =====================================

-- Orders table 2NF
CREATE TABLE Orders (
order_id VARCHAR(5) PRIMARY KEY,
order_date DATE,
cust_id VARCHAR(5),
sales_id VARCHAR(5)
);

INSERT INTO Orders VALUES
('O1','2024-01-10','C1','S1'),
('O2','2024-01-11','C2','S2'),
('O3','2024-01-12','C3','S1');

-- Products table
CREATE TABLE Products (
product_id VARCHAR(5) PRIMARY KEY,
product_name VARCHAR(50),
price INT
);

INSERT INTO Products VALUES
('P1','Laptop',60000),
('P2','Mouse',800),
('P3','Printer',15000),
('P4','Keyboard',1500);

-- Order Items table
CREATE TABLE Order_Items (
order_id VARCHAR(5),
product_id VARCHAR(5),
PRIMARY KEY (order_id, product_id)
);

INSERT INTO Order_Items VALUES
('O1','P1'),
('O1','P2'),
('O2','P3'),
('O3','P1'),
('O3','P4');

SELECT * FROM Orders;
SELECT * FROM Products;
SELECT * FROM Order_Items;


-- =====================================
-- b) Second Normal Form (2NF)
-- Remove partial dependency from the composite key (order_id, product_id).
-- Attributes depending only on order_id and product_id are separated.
-- Tables created: Orders, Products, Order_Items.
-- =====================================

-- Customers table 3NF
CREATE TABLE Customers (
cust_id VARCHAR(5) PRIMARY KEY,
cust_name VARCHAR(50),
cust_city VARCHAR(50)
);

INSERT INTO Customers VALUES
('C1','Meena','Chennai'),
('C2','Rahul','Mumbai'),
('C3','Anil','Delhi');

-- Salespersons table
CREATE TABLE Salespersons (
sales_id VARCHAR(5) PRIMARY KEY,
sales_name VARCHAR(50)
);

INSERT INTO Salespersons VALUES
('S1','Arjun'),
('S2','Kavya'),
('S3','Ramesh');

SELECT * FROM Customers;
SELECT * FROM Salespersons;
SELECT * FROM Orders;
SELECT * FROM Products;
SELECT * FROM Order_Items;

-- =====================================
-- c) Third Normal Form (3NF)
-- Remove transitive dependency.
-- cust_id determines cust_name and cust_city.
-- sales_id determines sales_name.
-- New tables created: Customers and Salespersons.
-- =====================================

 -- BCNF
SELECT * FROM Customers;
SELECT * FROM Salespersons;
SELECT * FROM Orders;
SELECT * FROM Products;
SELECT * FROM Order_Items;
-- =====================================
-- d) Boyce-Codd Normal Form (BCNF)
-- In all relations, the determinants are candidate keys.
-- Therefore the tables already satisfy BCNF.
-- No further decomposition is required.
-- =====================================