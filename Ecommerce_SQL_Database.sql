DROP DATABASE IF EXISTS EcommerceDB;
CREATE DATABASE EcommerceDB;
USE EcommerceDB;
CREATE TABLE Customers
(
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100) NOT NULL,
    Gender VARCHAR(10),
    Age INT,
    Email VARCHAR(100),
    City VARCHAR(50),
    State VARCHAR(50),
    Country VARCHAR(50),
    JoinDate DATE
);
CREATE TABLE Categories
(
    CategoryID INT PRIMARY KEY AUTO_INCREMENT,
    CategoryName VARCHAR(50)
);
CREATE TABLE Products
(
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(100),
    CategoryID INT,
    Price DECIMAL(10,2),

    FOREIGN KEY(CategoryID)
    REFERENCES Categories(CategoryID)
);
CREATE TABLE Orders
(
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    ProductID INT,
    Quantity INT,
    OrderDate DATE,
    PaymentMethod VARCHAR(30),
    OrderStatus VARCHAR(30),

    FOREIGN KEY(CustomerID)
    REFERENCES Customers(CustomerID),

    FOREIGN KEY(ProductID)
    REFERENCES Products(ProductID)
);
CREATE TABLE Payments
(
    PaymentID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    PaymentDate DATE,
    PaymentStatus VARCHAR(30),

    FOREIGN KEY(OrderID)
    REFERENCES Orders(OrderID)
);
INSERT INTO Categories(CategoryName)
VALUES
('Electronics'),
('Fashion'),
('Home & Kitchen'),
('Sports'),
('Books');

INSERT INTO Products(ProductName,CategoryID,Price)
VALUES
('Laptop',1,65000),
('Smartphone',1,30000),
('Headphones',1,2500),
('Smart Watch',1,7000),
('T-Shirt',2,700),
('Jeans',2,1500),
('Mixer Grinder',3,3500),
('Dining Table',3,12000),
('Football',4,900),
('Cricket Bat',4,1800),
('SQL Book',5,850),
('Python Book',5,950);

INSERT INTO Customers
(CustomerName,Gender,Age,Email,City,State,Country,JoinDate)
VALUES
('Rahul Sharma','Male',28,'rahul@gmail.com','Delhi','Delhi','India','2023-01-15'),
('Priya Das','Female',25,'priya@gmail.com','Kolkata','West Bengal','India','2023-02-20'),
('Ankit Singh','Male',31,'ankit@gmail.com','Lucknow','UP','India','2023-03-10'),
('Sneha Roy','Female',27,'sneha@gmail.com','Bhubaneswar','Odisha','India','2023-03-15'),
('Rohan Patel','Male',35,'rohan@gmail.com','Ahmedabad','Gujarat','India','2023-04-01'),
('Amit Kumar','Male',29,'amit@gmail.com','Patna','Bihar','India','2023-04-18'),
('Pooja Sharma','Female',26,'pooja@gmail.com','Jaipur','Rajasthan','India','2023-05-20'),
('Vikram Rao','Male',30,'vikram@gmail.com','Hyderabad','Telangana','India','2023-06-25'),
('Neha Kapoor','Female',32,'neha@gmail.com','Mumbai','Maharashtra','India','2023-07-05'),
('Arjun Verma','Male',24,'arjun@gmail.com','Pune','Maharashtra','India','2023-08-12');

INSERT INTO Orders
(CustomerID,ProductID,Quantity,OrderDate,PaymentMethod,OrderStatus)
VALUES
(1,1,1,'2024-01-10','Credit Card','Delivered'),
(2,5,2,'2024-01-11','UPI','Delivered'),
(3,2,1,'2024-01-15','Debit Card','Delivered'),
(4,7,1,'2024-01-20','Cash','Delivered'),
(5,9,3,'2024-01-22','UPI','Delivered'),
(6,11,2,'2024-02-01','Credit Card','Delivered'),
(7,3,1,'2024-02-05','UPI','Cancelled'),
(8,10,2,'2024-02-07','Debit Card','Delivered'),
(9,4,1,'2024-02-09','UPI','Pending'),
(10,8,1,'2024-02-15','Credit Card','Delivered'),
(1,12,1,'2024-03-02','UPI','Delivered'),
(2,6,2,'2024-03-08','Cash','Delivered'),
(3,1,1,'2024-03-10','Credit Card','Delivered'),
(4,9,2,'2024-03-12','Debit Card','Delivered'),
(5,5,3,'2024-03-18','UPI','Delivered');

INSERT INTO Payments
(OrderID,PaymentDate,PaymentStatus)
VALUES
(1,'2024-01-10','Paid'),
(2,'2024-01-11','Paid'),
(3,'2024-01-15','Paid'),
(4,'2024-01-20','Paid'),
(5,'2024-01-22','Paid'),
(6,'2024-02-01','Paid'),
(7,'2024-02-05','Refunded'),
(8,'2024-02-07','Paid'),
(9,'2024-02-09','Pending'),
(10,'2024-02-15','Paid'),
(11,'2024-03-02','Paid'),
(12,'2024-03-08','Paid'),
(13,'2024-03-10','Paid'),
(14,'2024-03-12','Paid'),
(15,'2024-03-18','Paid');

SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM Categories;
SELECT * FROM Payments;

SELECT *
FROM Customers
WHERE Country='India';

SELECT *
FROM Customers
WHERE Age > 30;

SELECT *
FROM Products
WHERE Price > 5000;

SELECT *
FROM Orders
WHERE OrderStatus='Delivered';

SELECT *
FROM Orders
WHERE PaymentMethod='UPI';

SELECT *
FROM Products
ORDER BY Price DESC;

SELECT *
FROM Customers
ORDER BY CustomerName ASC;

SELECT *
FROM Orders
ORDER BY OrderDate DESC;

SELECT DISTINCT City
FROM Customers;

SELECT DISTINCT PaymentMethod
FROM Orders;

SELECT *
FROM Products
LIMIT 5;

SELECT
SUM(o.Quantity*p.Price) AS TotalSales
FROM Orders o
JOIN Products p
ON o.ProductID=p.ProductID;

SELECT
AVG(Price) AS AveragePrice
FROM Products;

SELECT
MAX(Price)
FROM Products;

SELECT
MIN(Price)
FROM Products;

SELECT
COUNT(*) AS TotalCustomers
FROM Customers;

SELECT
CustomerID,
COUNT(OrderID) AS TotalOrders
FROM Orders
GROUP BY CustomerID;

SELECT
PaymentMethod,
SUM(Quantity) AS TotalItems
FROM Orders
GROUP BY PaymentMethod;

SELECT
CategoryID,
COUNT(ProductID)
FROM Products
GROUP BY CategoryID;

SELECT
CustomerID,
COUNT(OrderID) AS OrdersPlaced
FROM Orders
GROUP BY CustomerID
HAVING COUNT(OrderID)>1;

SELECT
CustomerID,
SUM(Quantity*p.Price) AS Revenue
FROM Orders o
JOIN Products p
ON o.ProductID=p.ProductID
GROUP BY CustomerID
HAVING Revenue>5000;

SELECT c.CustomerName, p.ProductName, o.Quantity, o.OrderDate
FROM Orders o INNER JOIN Customers c
ON o.CustomerID=c.CustomerID
INNER JOIN Products p
ON o.ProductID=p.ProductID;

SELECT c.CustomerName, o.OrderID
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID=o.CustomerID;

SELECT c.CustomerName, o.OrderID
FROM Customers c
RIGHT JOIN Orders o
ON c.CustomerID=o.CustomerID;

SELECT c.CustomerName, p.ProductName, cat.CategoryName, o.Quantity, p.Price,
(o.Quantity*p.Price) AS TotalAmount
FROM Orders o JOIN Customers c ON o.CustomerID=c.CustomerID
JOIN Products p ON o.ProductID=p.ProductID
JOIN Categories cat ON p.CategoryID=cat.CategoryID;

SELECT *
FROM Products
WHERE Price >
(
SELECT AVG(Price)
FROM Products
);

SELECT CustomerName FROM Customers
WHERE CustomerID IN
(
SELECT CustomerID
FROM Orders
WHERE ProductID=1
);

SELECT CustomerName
FROM Customers c
WHERE EXISTS
(
SELECT *
FROM Orders o
WHERE o.CustomerID=c.CustomerID
);

SELECT ProductName, Price,
CASE
WHEN Price>30000 THEN 'Premium'
WHEN Price>5000 THEN 'Mid Range'
ELSE 'Budget'
END AS ProductType
FROM Products;

CREATE VIEW CustomerRevenue AS
SELECT c.CustomerID, c.CustomerName,
SUM(o.Quantity*p.Price) AS Revenue
FROM Customers c
JOIN Orders o
ON c.CustomerID=o.CustomerID
JOIN Products p
ON o.ProductID=p.ProductID
GROUP BY c.CustomerID,c.CustomerName;

SELECT *
FROM CustomerRevenue;

SELECT
MONTH(OrderDate) AS Month,
SUM(o.Quantity*p.Price) AS Sales
FROM Orders o
JOIN Products p
ON o.ProductID=p.ProductID
GROUP BY MONTH(OrderDate)
ORDER BY Month;

SELECT c.CustomerName,
SUM(o.Quantity*p.Price) AS Revenue
FROM Customers c
JOIN Orders o
ON c.CustomerID=o.CustomerID
JOIN Products p
ON o.ProductID=p.ProductID
GROUP BY c.CustomerName
ORDER BY Revenue DESC
LIMIT 5;

SELECT
p.ProductName,
SUM(o.Quantity) AS QuantitySold
FROM Products p
JOIN Orders o
ON p.ProductID=o.ProductID
GROUP BY p.ProductName
ORDER BY QuantitySold DESC;

SELECT cat.CategoryName,
SUM(o.Quantity*p.Price) AS Revenue
FROM Categories cat
JOIN Products p
ON cat.CategoryID=p.CategoryID
JOIN Orders o
ON p.ProductID=o.ProductID
GROUP BY cat.CategoryName
ORDER BY Revenue DESC;

SELECT
PaymentStatus,
COUNT(*) AS TotalPayments
FROM Payments
GROUP BY PaymentStatus;

CREATE INDEX idx_customer
ON Orders(CustomerID);

CREATE INDEX idx_product
ON Orders(ProductID);

CREATE INDEX idx_orderdate
ON Orders(OrderDate);

SELECT
CustomerName,
IFNULL(Email,'Not Available') AS Email
FROM Customers;

SELECT
CustomerID,
COUNT(*) AS OrdersPlaced
FROM Orders
GROUP BY CustomerID
HAVING COUNT(*)>1;

SELECT
SUM(o.Quantity*p.Price)/
COUNT(DISTINCT CustomerID) AS ARPU
FROM Orders o
JOIN Products p
ON o.ProductID=p.ProductID;

SELECT c.CustomerName,
SUM(o.Quantity*p.Price) AS Spending
FROM Customers c JOIN Orders o ON c.CustomerID=o.CustomerID
JOIN Products p ON o.ProductID=p.ProductID
GROUP BY c.CustomerName
ORDER BY Spending DESC;

SELECT c.City,
SUM(o.Quantity*p.Price) AS Revenue
FROM Customers c
JOIN Orders o
ON c.CustomerID=o.CustomerID
JOIN Products p
ON o.ProductID=p.ProductID
GROUP BY c.City;

SELECT c.State,
SUM(o.Quantity*p.Price) AS Revenue
FROM Customers c
JOIN Orders o
ON c.CustomerID=o.CustomerID
JOIN Products p
ON o.ProductID=p.ProductID
GROUP BY c.State;

SELECT *
FROM Orders
WHERE OrderStatus='Pending';

SELECT *
FROM Orders
WHERE OrderStatus='Cancelled';

SELECT *
FROM Orders
WHERE OrderStatus='Delivered';
