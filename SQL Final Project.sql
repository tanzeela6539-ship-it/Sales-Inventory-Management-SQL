
-- Create Database
CREATE DATABASE SalesInventoryDB;
-- Select Database
USE SalesInventoryDB;

-- Create Tables
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50),
    Country VARCHAR(50),
    Age INT
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    Status VARCHAR(30),

    CONSTRAINT FK_Orders_Customers
    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
);

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    UnitPrice DECIMAL(10,2),

    CONSTRAINT FK_OrderDetails_Orders
    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID),

    CONSTRAINT FK_OrderDetails_Products
    FOREIGN KEY (ProductID)
    REFERENCES Products(ProductID)
);

-- Insert values in tables
INSERT INTO Customers
(CustomerID, CustomerName, City, Country, Age)
VALUES
(1, 'Ali Khan', 'Lahore', 'Pakistan', 25),
(2, 'Sara Ahmed', 'Karachi', 'Pakistan', 30),
(3, 'Usman Malik', 'Islamabad', 'Pakistan', 28),
(4, 'Ayesha Noor', 'Lahore', 'Pakistan', 22),
(5, 'Hamza Tariq', 'Multan', 'Pakistan', 35),
(6, 'Fatima Ali', 'Faisalabad', 'Pakistan', 27),
(7, 'Bilal Hussain', 'Lahore', 'Pakistan', 32),
(8, 'Zara Sheikh', 'Peshawar', 'Pakistan', 24),
(9, 'Ahmed Raza', 'Rawalpindi', 'Pakistan', 29),
(10, 'Maham Iqbal', 'Multan', 'Pakistan', 21);

INSERT INTO Products
(ProductID, ProductName, Category, Price, Stock)
VALUES
(1, 'Laptop', 'Electronics', 85000, 15),
(2, 'Smartphone', 'Electronics', 55000, 25),
(3, 'Headphones', 'Electronics', 4500, 40),
(4, 'Office Chair', 'Furniture', 12000, 18),
(5, 'Study Table', 'Furniture', 18000, 12),
(6, 'T-Shirt', 'Clothing', 1500, 50),
(7, 'Jeans', 'Clothing', 3500, 30),
(8, 'Smart Watch', 'Accessories', 8000, 22),
(9, 'Refrigerator', 'Home Appliances', 95000, 8),
(10, 'Microwave Oven', 'Home Appliances', 22000, 14);

INSERT INTO Orders
(OrderID, CustomerID, OrderDate, Status)
VALUES
(101, 1, '2026-01-05', 'Completed'),
(102, 2, '2026-01-08', 'Pending'),
(103, 3, '2026-01-12', 'Shipped'),
(104, 4, '2026-01-15', 'Completed'),
(105, 5, '2026-01-20', 'Cancelled'),
(106, 1, '2026-02-02', 'Completed'),
(107, 6, '2026-02-05', 'Shipped'),
(108, 7, '2026-02-10', 'Pending'),
(109, 8, '2026-02-14', 'Completed'),
(110, 9, '2026-02-18', 'Shipped'),
(111, 2, '2026-03-03', 'Completed'),
(112, 3, '2026-03-08', 'Pending'),
(113, 10, '2026-03-12', 'Completed'),
(114, 4, '2026-03-17', 'Shipped'),
(115, 7, '2026-03-22', 'Completed');

INSERT INTO OrderDetails
(OrderDetailID, OrderID, ProductID, Quantity, UnitPrice)
VALUES
(1, 101, 1, 2, 85000),
(2, 101, 3, 3, 4500),
(3, 102, 2, 1, 55000),
(4, 102, 8, 2, 8000),
(5, 103, 4, 2, 12000),
(6, 103, 6, 5, 1500),
(7, 104, 5, 1, 18000),
(8, 104, 7, 2, 3500),
(9, 105, 9, 1, 95000),
(10, 106, 1, 1, 85000),
(11, 106, 10, 2, 22000),
(12, 107, 3, 4, 4500),
(13, 108, 2, 2, 55000),
(14, 109, 6, 3, 1500),
(15, 110, 8, 1, 8000),
(16, 111, 4, 1, 12000),
(17, 112, 7, 3, 3500),
(18, 113, 5, 2, 18000),
(19, 114, 10, 1, 22000),
(20, 115, 9, 1, 95000);

-- Display all customers
SELECT *
FROM Customers;

-- Display all produts
SELECT *
FROM Products;

-- Display products whose price is greater than 5000
SELECT *
FROM Products
WHERE Price > 5000;

-- Display customers who belong to Lahore
SELECT *
FROM Customers
WHERE City = 'Lahore';

-- Display products having stock less than 20
SELECT *
FROM Products
WHERE Stock < 20;

-- Display all orders sorted by date
SELECT *
FROM Orders
ORDER BY OrderDate DESC;

-- Display customers whose age is between 20 and 35
SELECT *
FROM Customers
WHERE Age BETWEEN 20 AND 35;

-- Display products that belong to the Electronics category
SELECT *
FROM Products
WHERE Category = 'Electronics';

-- Insert a new customer into the Customers table
INSERT INTO Customers
(CustomerID, CustomerName, City, Country, Age)
VALUES
    (11, 'Hassan Ali', 'Lahore', 'Pakistan', 26);

-- Insert a new product into the Products table
INSERT INTO Products
(ProductID, ProductName, Category, Price, Stock)
VALUES
(11, 'Keyboard', 'Electronics', 3500, 25);

-- Update the price of Keyboard from 3500 to 4000
UPDATE Products
SET Price = 4000
WHERE ProductID = 11;

-- Update stock for multiple products
UPDATE Products
SET Stock = CASE
    WHEN ProductID = 1 THEN 20
    WHEN ProductID = 2 THEN 30
END
WHERE ProductID IN (1, 2);

-- Change the status of order 102 from Pending to Completed
UPDATE Orders
SET Status = 'Completed'
WHERE OrderID = 102;

-- Check whether customer 11 has any related orders
SELECT *
FROM Orders
WHERE CustomerID = 11;

-- Delete Hassan Ali because he has no related orders
DELETE FROM Customers
WHERE CustomerID = 11; 

-- Verify that customer 11 has been deleted
SELECT *
FROM Customers
WHERE CustomerID = 11;

SELECT *
FROM Customers;

-- Delete Keyboard because it has no related order details
DELETE FROM Products
WHERE ProductID = 11;

-- Display customer information along with their orders
SELECT
    Customers.CustomerID,
    Customers.CustomerName,
    Customers.City,
    Orders.OrderID,
    Orders.OrderDate,
    Orders.Status
FROM Customers
INNER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID;

-- Display all customers and their related orders, if available
SELECT
    Customers.CustomerID,
    Customers.CustomerName,
    Customers.City,
    Orders.OrderID,
    Orders.OrderDate,
    Orders.Status
FROM Customers
LEFT JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID;

-- Display all orders and their matching customer information
SELECT
    Customers.CustomerID,
    Customers.CustomerName,
    Customers.City,
    Orders.OrderID,
    Orders.OrderDate,
    Orders.Status
FROM Customers
RIGHT JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID;

-- Display product names with their ordered quantities
SELECT
    Products.ProductID,
    Products.ProductName,
    OrderDetails.OrderID,
    OrderDetails.Quantity
FROM Products
INNER JOIN OrderDetails
    ON Products.ProductID = OrderDetails.ProductID;

-- Display customer names with their order dates and statuses
SELECT
    Customers.CustomerName,
    Orders.OrderID,
    Orders.OrderDate,
    Orders.Status
FROM Customers
INNER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID
ORDER BY Orders.OrderDate;

-- Display product details along with order quantities and unit prices
SELECT
    Products.ProductName,
    Products.Category,
    OrderDetails.OrderID,
    OrderDetails.Quantity,
    OrderDetails.UnitPrice
FROM Products
INNER JOIN OrderDetails
    ON Products.ProductID = OrderDetails.ProductID;

-- Display customer, order and order detail information together
SELECT
    Customers.CustomerName,
    Orders.OrderID,
    Orders.OrderDate,
    OrderDetails.ProductID,
    OrderDetails.Quantity,
    OrderDetails.UnitPrice
FROM Customers

-- Connect Customers with Orders
INNER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID

-- Connect Orders with OrderDetails
INNER JOIN OrderDetails
    ON Orders.OrderID = OrderDetails.OrderID;

-- Display complete customer and product order information
SELECT
    Customers.CustomerName,
    Orders.OrderID,
    Orders.OrderDate,
    Products.ProductName,
    Products.Category,
    OrderDetails.Quantity,
    OrderDetails.UnitPrice
FROM Customers

-- Connect Customers with Orders
INNER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID

-- Connect Orders with OrderDetails
INNER JOIN OrderDetails
    ON Orders.OrderID = OrderDetails.OrderID

-- Connect OrderDetails with Products
INNER JOIN Products
    ON OrderDetails.ProductID = Products.ProductID;

-- Calculate the total stock of all products
SELECT
    SUM(Stock) AS TotalStock
FROM Products;

-- Calculate the average price of all products
SELECT
    AVG(Price) AS AveragePrice
FROM Products;

-- Count the total number of products
SELECT
    COUNT(*) AS TotalProducts
FROM Products;

-- Find the minimum product price
SELECT
    MIN(Price) AS MinimumPrice
FROM Products;

-- Find the maximum product price
SELECT
    MAX(Price) AS MaximumPrice
FROM Products;

-- Count the number of customers in each city
SELECT
    City,
    COUNT(*) AS TotalCustomers
FROM Customers

-- Group customers according to their city
GROUP BY City;

-- Count the total orders placed by each customer
SELECT
    Customers.CustomerID,
    Customers.CustomerName,
    COUNT(Orders.OrderID) AS TotalOrders
FROM Customers

-- Connect Customers table with Orders table
INNER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID

-- Group orders customer-wise
GROUP BY
    Customers.CustomerID,
    Customers.CustomerName;

-- Calculate total sales generated by each product
SELECT
    Products.ProductID,
    Products.ProductName,
    SUM(OrderDetails.Quantity * OrderDetails.UnitPrice) AS TotalSales
FROM Products

-- Connect Products with OrderDetails
INNER JOIN OrderDetails
    ON Products.ProductID = OrderDetails.ProductID

-- Group sales according to each product
GROUP BY
    Products.ProductID,
    Products.ProductName;

-- Calculate the average product price in each category
SELECT
    Category,
    AVG(Price) AS AveragePrice
FROM Products

-- Group products according to their category
GROUP BY Category;

-- Calculate total quantity sold for each product
SELECT
    Products.ProductID,
    Products.ProductName,
    SUM(OrderDetails.Quantity) AS TotalQuantitySold
FROM Products

-- Connect Products with OrderDetails
INNER JOIN OrderDetails
    ON Products.ProductID = OrderDetails.ProductID

-- Group quantities according to each product
GROUP BY
    Products.ProductID,
    Products.ProductName;

-- Display categories having an average product price above 3000
SELECT
    Category,
    AVG(Price) AS AveragePrice
FROM Products

-- Group products by category
GROUP BY Category

-- Filter groups where average price is greater than 3000
HAVING AVG(Price) > 3000;

-- Find customers who have placed more than 2 orders
SELECT
    Customers.CustomerID,
    Customers.CustomerName,
    COUNT(Orders.OrderID) AS TotalOrders
FROM Customers
INNER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID
GROUP BY
    Customers.CustomerID,
    Customers.CustomerName
-- HAVING filters groups based on their order count
HAVING COUNT(Orders.OrderID) > 2;

-- Find products whose total sold quantity is greater than 5
SELECT
    Products.ProductID,
    Products.ProductName,
    SUM(OrderDetails.Quantity) AS TotalQuantitySold
FROM Products
INNER JOIN OrderDetails
    ON Products.ProductID = OrderDetails.ProductID
-- Group records product-wise
GROUP BY
    Products.ProductID,
    Products.ProductName
-- Show only products with more than 5 units sold
HAVING SUM(OrderDetails.Quantity) > 5;

-- Find cities having more than 2 customers
SELECT
    City,
    COUNT(CustomerID) AS TotalCustomers
FROM Customers
-- Group customers city-wise
GROUP BY City
-- Show only cities with more than 2 customers
HAVING COUNT(CustomerID) > 2;

-- Find order statuses having more than 3 orders
SELECT
    Status,
    COUNT(OrderID) AS TotalOrders
FROM Orders
-- Group orders status-wise
GROUP BY Status
-- Show only statuses with more than 3 orders
HAVING COUNT(OrderID) > 3;

-- Find products priced above the average product price
SELECT
    ProductID,
    ProductName,
    Price
FROM Products
WHERE Price > (
    -- Calculate average price of all products
    SELECT AVG(Price)
    FROM Products
);

-- Find customers who have placed at least one order
SELECT
    CustomerID,
    CustomerName,
    City
FROM Customers
WHERE CustomerID IN (
    -- Get IDs of customers who have placed orders
    SELECT CustomerID
    FROM Orders
);

-- Find products that have never been ordered
SELECT
    ProductID,
    ProductName,
    Category,
    Price
FROM Products
WHERE ProductID NOT IN (
    -- Get ProductIDs that exist in OrderDetails
    SELECT ProductID
    FROM OrderDetails
);

-- Find products more expensive than Laptop
SELECT
    ProductID,
    ProductName,
    Price
FROM Products
WHERE Price > (
    -- Find the price of Laptop
    SELECT Price
    FROM Products
    WHERE ProductName = 'Laptop'
);

-- Find the most expensive product
SELECT
    ProductID,
    ProductName,
    Category,
    Price
FROM Products
WHERE Price = (
    -- Find the highest price among all products
    SELECT MAX(Price)
    FROM Products
);

-- Find customers with above-average order counts
SELECT
    Customers.CustomerID,
    Customers.CustomerName,
    COUNT(Orders.OrderID) AS TotalOrders
FROM Customers
INNER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID
-- Group orders customer-wise
GROUP BY
    Customers.CustomerID,
    Customers.CustomerName
-- Compare each customer's orders with the average
HAVING COUNT(Orders.OrderID) > (
    -- Calculate average orders per customer
    SELECT AVG(CustomerOrderCount)
    FROM (
        SELECT
            COUNT(OrderID) AS CustomerOrderCount
        FROM Orders
        GROUP BY CustomerID
    ) AS OrderCounts
);

-- Find products that have never been ordered
SELECT
    ProductID,
    ProductName,
    Category,
    Price
FROM Products
WHERE ProductID NOT IN (
    -- Get ProductIDs that exist in OrderDetails
    SELECT ProductID
    FROM OrderDetails
);

-- Find the top 5 best-selling products by quantity
SELECT TOP 5
    Products.ProductID,
    Products.ProductName,
    SUM(OrderDetails.Quantity) AS TotalQuantitySold
FROM Products
INNER JOIN OrderDetails
    ON Products.ProductID = OrderDetails.ProductID
-- Group sales product-wise
GROUP BY
    Products.ProductID,
    Products.ProductName
-- Sort products from highest quantity sold to lowest
ORDER BY
    TotalQuantitySold DESC,
    Products.ProductName ASC;

-- Find the top 3 customers by total spending
SELECT TOP 3
    Customers.CustomerID,
    Customers.CustomerName,
    SUM(OrderDetails.Quantity * OrderDetails.UnitPrice) AS TotalSpending
FROM Customers
INNER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID
INNER JOIN OrderDetails
    ON Orders.OrderID = OrderDetails.OrderID
-- Group spending customer-wise
GROUP BY
    Customers.CustomerID,
    Customers.CustomerName
-- Display highest-spending customers first
ORDER BY TotalSpending DESC;

-- Calculate total revenue for each product category
SELECT
    Products.Category,
    SUM(OrderDetails.Quantity * OrderDetails.UnitPrice) AS TotalRevenue
FROM Products
INNER JOIN OrderDetails
    ON Products.ProductID = OrderDetails.ProductID
-- Group sales category-wise
GROUP BY Products.Category
-- Display highest revenue category first
ORDER BY TotalRevenue DESC;

-- Calculate monthly sales revenue
SELECT
    YEAR(Orders.OrderDate) AS SalesYear,
    MONTH(Orders.OrderDate) AS SalesMonth,
    SUM(OrderDetails.Quantity * OrderDetails.UnitPrice) AS MonthlyRevenue
FROM Orders
INNER JOIN OrderDetails
    ON Orders.OrderID = OrderDetails.OrderID
-- Group sales by year and month
GROUP BY
    YEAR(Orders.OrderDate),
    MONTH(Orders.OrderDate)
-- Display months in chronological order
ORDER BY
    SalesYear,
    SalesMonth;

-- Find customers who have never placed an order
SELECT
    Customers.CustomerID,
    Customers.CustomerName,
    Customers.City
FROM Customers
LEFT JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID
-- Keep only customers with no matching order
WHERE Orders.OrderID IS NULL;

-- Find products that need restocking
SELECT
    ProductID,
    ProductName,
    Category,
    Stock
FROM Products
-- Show products whose stock is below 10
WHERE Stock < 10
-- Display lowest stock first
ORDER BY Stock ASC;

-- Find the order with the highest revenue
SELECT TOP 1
    Orders.OrderID,
    Orders.OrderDate,
    Orders.Status,
    SUM(OrderDetails.Quantity * OrderDetails.UnitPrice) AS OrderRevenue
FROM Orders
INNER JOIN OrderDetails
    ON Orders.OrderID = OrderDetails.OrderID
-- Group revenue order-wise
GROUP BY
    Orders.OrderID,
    Orders.OrderDate,
    Orders.Status
-- Show the highest-revenue order first
ORDER BY OrderRevenue DESC;

-- Find the city generating the highest sales revenue
SELECT TOP 1
    Customers.City,
    SUM(OrderDetails.Quantity * OrderDetails.UnitPrice) AS TotalRevenue
FROM Customers
INNER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID
INNER JOIN OrderDetails
    ON Orders.OrderID = OrderDetails.OrderID
-- Group sales city-wise
GROUP BY Customers.City
-- Display the highest revenue city first
ORDER BY TotalRevenue DESC;

-- Question 1: What is the total revenue?
-- Calculate total revenue generated by the business
SELECT
    SUM(Quantity * UnitPrice) AS TotalRevenue
FROM OrderDetails;

-- Question 2: Which product generates the highest revenue?
-- Calculate revenue for each product
SELECT TOP 1
    Products.ProductID,
    Products.ProductName,
    SUM(OrderDetails.Quantity * OrderDetails.UnitPrice) AS TotalRevenue
FROM Products
INNER JOIN OrderDetails
    ON Products.ProductID = OrderDetails.ProductID

-- Group sales product-wise
GROUP BY
    Products.ProductID,
    Products.ProductName

-- Display the product with the highest revenue
ORDER BY TotalRevenue DESC;

-- Question 3: Which customer spends the most?
-- Calculate total spending for each customer
SELECT TOP 1
    Customers.CustomerID,
    Customers.CustomerName,
    SUM(OrderDetails.Quantity * OrderDetails.UnitPrice) AS TotalSpending
FROM Customers
INNER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID
INNER JOIN OrderDetails
    ON Orders.OrderID = OrderDetails.OrderID

-- Group spending customer-wise
GROUP BY
    Customers.CustomerID,
    Customers.CustomerName

-- Display the highest-spending customer
ORDER BY TotalSpending DESC;

-- Question 4: Which product category generates the highest sales?
-- Calculate total revenue for each product category
SELECT TOP 1
    Products.Category,
    SUM(OrderDetails.Quantity * OrderDetails.UnitPrice) AS TotalSales
FROM Products
INNER JOIN OrderDetails
    ON Products.ProductID = OrderDetails.ProductID

-- Group sales by product category
GROUP BY Products.Category

-- Display the category with the highest sales
ORDER BY TotalSales DESC;

-- Question 5: Which city has the most customers?
-- Count the customers in each city
SELECT TOP 1
    City,
    COUNT(CustomerID) AS TotalCustomers
FROM Customers

-- Group customers city-wise
GROUP BY City

-- Display the city with the highest number of customers
ORDER BY TotalCustomers DESC;

-- Question 6: How many products currently have low stock?
-- Count products whose stock is below 10
SELECT
    COUNT(ProductID) AS LowStockProducts
FROM Products

-- Apply the low-stock condition
WHERE Stock < 10;

-- Question 7: Which month has the highest revenue?
-- Calculate total revenue month-wise
SELECT TOP 1
    YEAR(Orders.OrderDate) AS SalesYear,
    MONTH(Orders.OrderDate) AS SalesMonth,
    DATENAME(MONTH, Orders.OrderDate) AS MonthName,
    SUM(OrderDetails.Quantity * OrderDetails.UnitPrice) AS TotalRevenue
FROM Orders
INNER JOIN OrderDetails
    ON Orders.OrderID = OrderDetails.OrderID

-- Group sales by year and month
GROUP BY
    YEAR(Orders.OrderDate),
    MONTH(Orders.OrderDate),
    DATENAME(MONTH, Orders.OrderDate)

-- Display the month with the highest revenue
ORDER BY TotalRevenue DESC;

SELECT
    SUM(Quantity * UnitPrice) AS TotalRevenue
FROM OrderDetails;