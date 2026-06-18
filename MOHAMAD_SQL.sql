CREATE DATABASE EcommerceDB;

USE EcommerceDB;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(20),
    RegistrationDate DATE
);

CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY AUTO_INCREMENT,
    CategoryName VARCHAR(50) NOT NULL,
    Description VARCHAR(255)
);

CREATE TABLE Suppliers (
    SupplierID INT PRIMARY KEY AUTO_INCREMENT,
    SupplierName VARCHAR(100) NOT NULL,
    ContactName VARCHAR(100),
    Phone VARCHAR(20),
    Email VARCHAR(100)
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(100) NOT NULL,
    Description VARCHAR(255),
    Price DECIMAL(10,2) NOT NULL,
    CategoryID INT,
    SupplierID INT,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID),
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    OrderStatus VARCHAR(30),
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE OrderItems (
    OrderItemID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT NOT NULL,
    PaymentDate DATE NOT NULL,
    PaymentMethod VARCHAR(50),
    PaymentAmount DECIMAL(10,2),
    PaymentStatus VARCHAR(30),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

CREATE TABLE Inventory (
    InventoryID INT PRIMARY KEY AUTO_INCREMENT,
    ProductID INT NOT NULL,
    StockQuantity INT NOT NULL,
    ReorderLevel INT,
    LastUpdated DATE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

SHOW TABLES;

DESCRIBE Customers;
DESCRIBE Categories;
DESCRIBE Suppliers;
DESCRIBE Products;
DESCRIBE Orders;
DESCRIBE OrderItems;
DESCRIBE Payments;
DESCRIBE Inventory;


CREATE TABLE ProductSupplier_Unnormalised (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2),
    SupplierName VARCHAR(100),
    SupplierPhone VARCHAR(20),
    SupplierEmail VARCHAR(100)
);

INSERT INTO ProductSupplier_Unnormalised
(ProductID, ProductName, Price, SupplierName, SupplierPhone, SupplierEmail)
VALUES
(1, 'Wireless Mouse', 15.99, 'TechSupply Ltd', '02011112222', 'contact@techsupply.com'),
(2, 'USB Keyboard', 22.50, 'TechSupply Ltd', '02011112222', 'contact@techsupply.com'),
(3, 'Office Chair', 89.99, 'OfficeWorld Ltd', '02033334444', 'sales@officeworld.com');

SELECT * FROM ProductSupplier_Unnormalised;

USE EcommerceDB;

SHOW TABLES;

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM
    INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE
    TABLE_SCHEMA = 'EcommerceDB'
    AND REFERENCED_TABLE_NAME IS NOT NULL;
    
    SHOW CREATE TABLE Customers;
SHOW CREATE TABLE Categories;
SHOW CREATE TABLE Suppliers;
SHOW CREATE TABLE Products;
SHOW CREATE TABLE Orders;
SHOW CREATE TABLE OrderItems;
SHOW CREATE TABLE Payments;
SHOW CREATE TABLE Inventory;


INSERT INTO Customers
(FirstName, LastName, Email, Phone, RegistrationDate)
VALUES
('John', 'Smith', 'john.smith@email.com', '07111111111', '2025-01-10'),
('Sarah', 'Johnson', 'sarah.johnson@email.com', '07222222222', '2025-02-15'),
('Michael', 'Brown', 'michael.brown@email.com', '07333333333', '2025-03-20'),
('Emma', 'Wilson', 'emma.wilson@email.com', '07444444444', '2025-04-05'),
('David', 'Taylor', 'david.taylor@email.com', '07555555555', '2025-05-01');

INSERT INTO Categories
(CategoryName, Description)
VALUES
('Electronics', 'Electronic devices and accessories'),
('Furniture', 'Home and office furniture'),
('Clothing', 'Men and women clothing'),
('Books', 'Printed and digital books'),
('Beauty', 'Beauty and personal care products');

INSERT INTO Suppliers
(SupplierName, ContactName, Phone, Email)
VALUES
('TechSupply Ltd', 'James Carter', '02011112222', 'contact@techsupply.com'),
('OfficeWorld Ltd', 'Linda Green', '02033334444', 'sales@officeworld.com'),
('FashionHub Ltd', 'Robert White', '02055556666', 'info@fashionhub.com'),
('BookPoint Ltd', 'Helen Adams', '02077778888', 'support@bookpoint.com'),
('BeautyPlus Ltd', 'Mark Evans', '02099990000', 'hello@beautyplus.com');

INSERT INTO Products
(ProductName, Description, Price, CategoryID, SupplierID)
VALUES
('Wireless Mouse', 'Bluetooth wireless mouse', 15.99, 1, 1),
('USB Keyboard', 'Standard USB keyboard', 22.50, 1, 1),
('Office Chair', 'Ergonomic office chair', 89.99, 2, 2),
('Data Analytics Book', 'Introductory data analytics textbook', 35.00, 4, 4),
('Face Cream', 'Daily moisturising face cream', 12.75, 5, 5);

INSERT INTO Orders
(CustomerID, OrderDate, OrderStatus, TotalAmount)
VALUES
(1, '2025-06-01', 'Completed', 38.49),
(2, '2025-06-03', 'Completed', 89.99),
(3, '2025-06-05', 'Completed', 70.00),
(4, '2025-07-01', 'Pending', 28.74),
(5, '2025-07-05', 'Completed', 102.74);

INSERT INTO OrderItems
(OrderID, ProductID, Quantity, UnitPrice)
VALUES
(1, 1, 1, 15.99),
(1, 2, 1, 22.50),
(2, 3, 1, 89.99),
(3, 4, 2, 35.00),
(4, 5, 2, 12.75),
(5, 3, 1, 89.99),
(5, 5, 1, 12.75);

INSERT INTO Payments
(OrderID, PaymentDate, PaymentMethod, PaymentAmount, PaymentStatus)
VALUES
(1, '2025-06-01', 'Debit Card', 38.49, 'Paid'),
(2, '2025-06-03', 'Credit Card', 89.99, 'Paid'),
(3, '2025-06-05', 'PayPal', 70.00, 'Paid'),
(4, '2025-07-01', 'Debit Card', 28.74, 'Pending'),
(5, '2025-07-05', 'Credit Card', 102.74, 'Paid');

INSERT INTO Inventory
(ProductID, StockQuantity, ReorderLevel, LastUpdated)
VALUES
(1, 120, 20, '2025-07-01'),
(2, 80, 15, '2025-07-01'),
(3, 25, 10, '2025-07-01'),
(4, 60, 10, '2025-07-01'),
(5, 100, 20, '2025-07-01');

SELECT * FROM Customers;
SELECT * FROM Categories;
SELECT * FROM Suppliers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM OrderItems;
SELECT * FROM Payments;
SELECT * FROM Inventory;

CREATE VIEW CustomerOrderSummary AS
SELECT
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    COUNT(o.OrderID) AS TotalOrders,
    SUM(o.TotalAmount) AS TotalSpent
FROM Customers c
JOIN Orders o
    ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, CustomerName;

SELECT * FROM CustomerOrderSummary;

CREATE VIEW MonthlySalesTrend AS
SELECT
    YEAR(OrderDate) AS SalesYear,
    MONTH(OrderDate) AS SalesMonth,
    SUM(TotalAmount) AS MonthlyRevenue
FROM Orders
GROUP BY YEAR(OrderDate), MONTH(OrderDate);

SELECT * FROM MonthlySalesTrend;

SHOW FULL TABLES
WHERE Table_type = 'VIEW';

SELECT
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    COUNT(o.OrderID) AS TotalOrders,
    SUM(o.TotalAmount) AS TotalSpent
FROM Customers c
JOIN Orders o
    ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, CustomerName
ORDER BY TotalSpent DESC;

SELECT
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    SUM(o.TotalAmount) AS TotalSpent,
    CASE
        WHEN SUM(o.TotalAmount) >= 100 THEN 'Gold'
        WHEN SUM(o.TotalAmount) >= 50 THEN 'Silver'
        ELSE 'Bronze'
    END AS CustomerCategory
FROM Customers c
JOIN Orders o
    ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, CustomerName
ORDER BY TotalSpent DESC;

SELECT
    p.ProductID,
    p.ProductName,
    SUM(oi.Quantity) AS TotalQuantitySold,
    SUM(oi.Quantity * oi.UnitPrice) AS TotalRevenue,
    RANK() OVER (
        ORDER BY SUM(oi.Quantity * oi.UnitPrice) DESC
    ) AS SalesRank
FROM Products p
JOIN OrderItems oi
    ON p.ProductID = oi.ProductID
GROUP BY p.ProductID, p.ProductName;

SELECT
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    COUNT(o.OrderID) AS TotalOrders,
    SUM(o.TotalAmount) AS TotalSpent
FROM Customers c
JOIN Orders o
    ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, CustomerName
ORDER BY TotalSpent DESC;

EXPLAIN
SELECT
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    COUNT(o.OrderID) AS TotalOrders,
    SUM(o.TotalAmount) AS TotalSpent
FROM Customers c
JOIN Orders o
    ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, CustomerName
ORDER BY TotalSpent DESC;

CREATE INDEX idx_orders_customerid
ON Orders(CustomerID);

EXPLAIN
SELECT
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    COUNT(o.OrderID) AS TotalOrders,
    SUM(o.TotalAmount) AS TotalSpent
FROM Customers c
JOIN Orders o
    ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, CustomerName
ORDER BY TotalSpent DESC;

SHOW INDEX FROM Orders;
