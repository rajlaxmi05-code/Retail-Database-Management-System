create database RetailDatabase;
use RetailDatabase;
-- --create customer table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15),
    City VARCHAR(50)
);

-- create table product
CREATE TABLE Products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT
);

-- create table employee
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Role VARCHAR(50),
    Salary DECIMAL(10,2)
);

-- create table orders
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    EmployeeID INT,
    OrderDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

-- create table order detail
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- Customers
INSERT INTO Customers (Name, Email, Phone, City) VALUES ('Isaac Davis', 'user0@example.com', '5820654557', 'Caldwellside');
INSERT INTO Customers (Name, Email, Phone, City) VALUES ('Richard Cardenas', 'user1@example.com', '2801319298', 'West Tinastad');
INSERT INTO Customers (Name, Email, Phone, City) VALUES ('Richard Smith', 'user2@example.com', '1753894647', 'Marshton');
INSERT INTO Customers (Name, Email, Phone, City) VALUES ('Marcus Villanueva', 'user3@example.com', '7242895893', 'East Miguel');
INSERT INTO Customers (Name, Email, Phone, City) VALUES ('Alec Mathis', 'user4@example.com', '5730362539', 'Trevinobury');
INSERT INTO Customers (Name, Email, Phone, City) VALUES ('Gregory Roberts', 'user5@example.com', '2633082766', 'Port Mariechester');
INSERT INTO Customers (Name, Email, Phone, City) VALUES ('Alexander Johnson', 'user6@example.com', '9174350244', 'East Seanfurt');
INSERT INTO Customers (Name, Email, Phone, City) VALUES ('Jacob Odom', 'user7@example.com', '8471726145', 'Morganville');
INSERT INTO Customers (Name, Email, Phone, City) VALUES ('David Fernandez', 'user8@example.com', '1821768370', 'South Kathryn');
INSERT INTO Customers (Name, Email, Phone, City) VALUES ('Anthony Phillips', 'user9@example.com', '1859438439', 'Lake Carlostown');
INSERT INTO Customers (Name, Email, Phone, City) VALUES ('Gregory Peters', 'user10@example.com', '1745576520', 'Mcmillanberg');
INSERT INTO Customers (Name, Email, Phone, City) VALUES ('Donna Saunders', 'user11@example.com', '8671425408', 'Jacksonland');
INSERT INTO Customers (Name, Email, Phone, City) VALUES ('Kevin Miller', 'user12@example.com', '4488813667', 'South Stephen');
INSERT INTO Customers (Name, Email, Phone, City) VALUES ('Lee Thomas', 'user13@example.com', '8748166556', 'Amyhaven');
INSERT INTO Customers (Name, Email, Phone, City) VALUES ('Wendy Robinson', 'user14@example.com', '5593760277', 'Kempfurt');
INSERT INTO Customers (Name, Email, Phone, City) VALUES ('Brian Mccoy', 'user15@example.com', '3720190040', 'West Jenniferton');
INSERT INTO Customers (Name, Email, Phone, City) VALUES ('Natalie Gonzalez', 'user16@example.com', '9609763922', 'Haleshire');
INSERT INTO Customers (Name, Email, Phone, City) VALUES ('Ryan Simon', 'user17@example.com', '5664330384', 'Dylanberg');
INSERT INTO Customers (Name, Email, Phone, City) VALUES ('Alexandra Dyer', 'user18@example.com', '4414728599', 'Port Kevinchester');
INSERT INTO Customers (Name, Email, Phone, City) VALUES ('Charles Gray', 'user19@example.com', '0177435614', 'Thomaston');
INSERT INTO Customers (Name, Email, Phone, City) VALUES ('Dana Cordova', 'user20@example.com', '5609645006', 'Rowlandshire');
INSERT INTO Customers (Name, Email, Phone, City) VALUES ('David Castillo', 'user21@example.com', '5612308898', 'Staffordshire');
INSERT INTO Customers (Name, Email, Phone, City) VALUES ('Elizabeth Griffin', 'user22@example.com', '2185148105', 'Elizabethville');
INSERT INTO Customers (Name, Email, Phone, City) VALUES ('Rachel Nguyen', 'user23@example.com', '3234147915', 'Rodriguezside');
INSERT INTO Customers (Name, Email, Phone, City) VALUES ('Erica Walker', 'user24@example.com', '2956298038', 'Kellyland');

-- Products
INSERT INTO Products (ProductName, Category, Price, Stock) VALUES ('Laptop', 'Electronics', 55000, 20);
INSERT INTO Products (ProductName, Category, Price, Stock) VALUES ('Mobile', 'Electronics', 25000, 40);
INSERT INTO Products (ProductName, Category, Price, Stock) VALUES ('Shirt', 'Clothing', 1500, 100);
INSERT INTO Products (ProductName, Category, Price, Stock) VALUES ('Shoes', 'Footwear', 3000, 50);
INSERT INTO Products (ProductName, Category, Price, Stock) VALUES ('Headphones', 'Electronics', 2000, 60);
INSERT INTO Products (ProductName, Category, Price, Stock) VALUES ('Tablet', 'Electronics', 30000, 15);
INSERT INTO Products (ProductName, Category, Price, Stock) VALUES ('Smartwatch', 'Electronics', 12000, 25);
INSERT INTO Products (ProductName, Category, Price, Stock) VALUES ('Jeans', 'Clothing', 2000, 70);
INSERT INTO Products (ProductName, Category, Price, Stock) VALUES ('Jacket', 'Clothing', 4000, 30);
INSERT INTO Products (ProductName, Category, Price, Stock) VALUES ('Fan', 'Appliances', 2500, 20);
INSERT INTO Products (ProductName, Category, Price, Stock) VALUES ('Mixer', 'Appliances', 3500, 15);
INSERT INTO Products (ProductName, Category, Price, Stock) VALUES ('Television', 'Electronics', 45000, 10);

-- Employees
INSERT INTO Employees (Name, Role, Salary) VALUES ('Suresh Mehta', 'Salesman', 30000);
INSERT INTO Employees (Name, Role, Salary) VALUES ('Pooja Desai', 'Manager', 50000);
INSERT INTO Employees (Name, Role, Salary) VALUES ('Arjun Rao', 'Salesman', 32000);
INSERT INTO Employees (Name, Role, Salary) VALUES ('Meena Iyer', 'Cashier', 25000);
INSERT INTO Employees (Name, Role, Salary) VALUES ('Ravi Sharma', 'Salesman', 28000);
INSERT INTO Employees (Name, Role, Salary) VALUES ('Anita Kapoor', 'Manager', 52000);

-- Orders
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (14, 5, '2025-08-17');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (9, 1, '2025-06-26');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (15, 2, '2025-07-12');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (9, 3, '2025-07-18');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (15, 2, '2025-07-13');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (14, 3, '2025-07-06');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (13, 1, '2025-07-04');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (25, 4, '2025-07-18');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (16, 4, '2025-08-05');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (3, 4, '2025-07-03');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (11, 1, '2025-08-18');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (23, 2, '2025-07-06');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (10, 6, '2025-06-15');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (15, 1, '2025-08-08');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (5, 2, '2025-07-23');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (16, 6, '2025-07-24');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (20, 5, '2025-07-10');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (21, 6, '2025-08-01');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (23, 5, '2025-06-25');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (21, 2, '2025-07-24');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (21, 3, '2025-06-19');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (6, 4, '2025-08-25');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (20, 3, '2025-06-19');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (8, 6, '2025-06-13');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (10, 2, '2025-08-27');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (21, 3, '2025-07-20');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (16, 1, '2025-06-29');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (4, 4, '2025-06-25');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (20, 3, '2025-07-10');
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate) VALUES (3, 2, '2025-08-08');

-- OrderDetails
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (15, 1, 4);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (9, 2, 4);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (25, 10, 3);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (24, 3, 5);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (4, 6, 5);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (16, 7, 5);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (2, 10, 1);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (28, 10, 1);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (27, 8, 3);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (13, 10, 5);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (28, 11, 4);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (29, 6, 5);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (16, 5, 5);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (29, 1, 5);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (30, 11, 3);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (3, 10, 1);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (2, 3, 1);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (15, 2, 5);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (24, 7, 2);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (25, 5, 1);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (19, 6, 5);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (7, 3, 1);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (6, 7, 3);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (24, 4, 2);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (26, 10, 5);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (6, 12, 4);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (24, 8, 3);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (15, 1, 2);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (27, 2, 1);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (23, 5, 4);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (13, 4, 1);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (22, 3, 3);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (14, 4, 2);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (30, 9, 3);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (2, 11, 2);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (28, 10, 5);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (12, 9, 2);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (21, 7, 3);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (28, 4, 1);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (29, 8, 1);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (8, 11, 1);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (11, 8, 5);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (10, 5, 3);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (14, 4, 3);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (9, 6, 3);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (6, 10, 1);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (21, 10, 4);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (25, 12, 1);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (5, 9, 4);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (19, 1, 4);

desc customers;
SELECT * FROM Customers;
SELECT * FROM orders;
SELECT * FROM employees;
SELECT * FROM products;
SELECT * FROM orderdetail;
-- Find all products with price above 500
SELECT ProductName, Price FROM Products
WHERE Price > 500;

-- List employees with role = 'Salesman'
SELECT Name, Role FROM Employees
WHERE Role = 'Salesman';

-- Orders placed after 2024-01-01
SELECT * FROM Orders
WHERE OrderDate > '2024-01-01';

-- Show products in 'Electronics' category
SELECT ProductName, Price FROM Products
WHERE Category = 'Electronics';

-- Count total number of customers
SELECT COUNT(*) AS TotalCustomers FROM Customers;


-- Get highest priced product
SELECT ProductName, Price FROM Products
ORDER BY Price DESC
LIMIT 1;

-- Show orders with customer names
SELECT o.OrderID, c.Name, o.OrderDate
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID;


-- Sales by Customer
SELECT c.Name, COUNT(o.OrderID) AS TotalOrders, 
       SUM(od.Quantity * p.Price) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY c.Name
ORDER BY TotalSpent DESC;



-- Monthly Revenue Trend
SELECT strftime('%Y-%m', o.OrderDate) AS Month, 
       SUM(od.Quantity * p.Price) AS Revenue
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY strftime('%Y-%m', o.OrderDate)
ORDER BY Month;

-- Employee Performance
SELECT e.Name AS Employee, COUNT(o.OrderID) AS OrdersHandled, 
       SUM(od.Quantity * p.Price) AS SalesGenerated
FROM Employees e
JOIN Orders o ON e.EmployeeID = o.EmployeeID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY e.Name
ORDER BY SalesGenerated DESC;


-- Most Demanded Category
SELECT p.Category, SUM(od.Quantity) AS TotalUnitsSold
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY p.Category
ORDER BY TotalUnitsSold DESC;



-- Top 5 Customers by Spending
SELECT c.Name, SUM(od.Quantity * p.Price) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY c.Name
ORDER BY TotalSpent DESC
LIMIT 5;
