CREATE TABLE IF NOT EXISTS Customers(
    ID int PRIMARY KEY,
    Name varchar(50),
    Email varchar(50),
    Phone varchar(20),
    City varchar(50),
    Country varchar(50),
    Age int
);

CREATE TABLE IF NOT EXISTS Products(
    Product_ID int PRIMARY KEY,
    Product_Name varchar(50),
    Category varchar(50),
    Price int,
    Stock int
);

CREATE TABLE IF NOT EXISTS Exports(
    Export_ID int PRIMARY KEY,
    Customer_ID int,
    Product_ID int,
    Country_Exported_To varchar(50),
    Quantity int,
    Export_Date varchar(20)
);

INSERT INTO Customers (ID, Name, Email, Phone, City, Country, Age)
VALUES
(1,  'Alice',    'alice@mail.com',    '9812345670', 'New York',    'USA',        29),
(2,  'Aaron',    'aaron@mail.com',    '9823456781', 'London',      'UK',         34),
(3,  'Amara',    'amara@mail.com',    '9834567892', 'Dubai',       'UAE',        27),
(4,  'George',   'george@mail.com',   '9845678903', 'Paris',       'France',     41),
(5,  'Jordan',   'jordan@mail.com',   '9856789014', 'Toronto',     'Canada',     31),
(6,  'Flora',    'flora@mail.com',    '9867890125', 'Sydney',      'Australia',  36),
(7,  'Anchor',   'anchor@mail.com',   '9878901236', 'Mumbai',      'India',      28),
(8,  'Dorian',   'dorian@mail.com',   '9889012347', 'Berlin',      'Germany',    45),
(9,  'Aurora',   'aurora@mail.com',   '9890123458', 'Tokyo',       'Japan',      30),
(10, 'Morgan',   'morgan@mail.com',   '9801234569', 'Cape Town',   'S. Africa',  38);

INSERT INTO Products (Product_ID, Product_Name, Category, Price, Stock)
VALUES
(1, 'Laptop',      'Electronics',  85000, 50),
(2, 'Smartphone',  'Electronics',  45000, 120),
(3, 'Desk Chair',  'Furniture',    12000, 80),
(4, 'Headphones',  'Electronics',  8000,  200),
(5, 'Notebook',    'Stationery',   500,   500),
(6, 'Coffee Maker','Appliances',   6000,  60),
(7, 'Backpack',    'Accessories',  3000,  150),
(8, 'Monitor',     'Electronics',  30000, 40);

INSERT INTO Exports (Export_ID, Customer_ID, Product_ID, Country_Exported_To, Quantity, Export_Date)
VALUES
(1,  1,  1, 'USA',        3,  '2024-01-10'),
(2,  2,  2, 'UK',         5,  '2024-01-15'),
(3,  3,  4, 'UAE',        10, '2024-01-18'),
(4,  7,  1, 'India',      2,  '2024-02-01'),
(5,  9,  8, 'Japan',      4,  '2024-02-05'),
(6,  1,  5, 'USA',        20, '2024-02-10'),
(7,  2,  3, 'UK',         6,  '2024-02-14'),
(8,  3,  7, 'UAE',        8,  '2024-03-01'),
(9,  9,  2, 'Japan',      7,  '2024-03-10'),
(10, 7,  4, 'India',      15, '2024-03-20');

SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Exports;

SELECT * FROM Customers
WHERE Name LIKE 'A%';

SELECT * FROM Customers
WHERE Name LIKE '%or%';

SELECT * FROM Customers
WHERE Name LIKE 'A%' OR Name LIKE '%or%';

SELECT
    c.Name,
    c.Country,
    p.Product_Name,
    p.Category,
    p.Price,
    e.Quantity,
    e.Country_Exported_To,
    e.Export_Date
FROM Customers c
JOIN Exports e ON c.ID = e.Customer_ID
JOIN Products p ON e.Product_ID = p.Product_ID
WHERE c.Name LIKE 'A%' OR c.Name LIKE '%or%'
ORDER BY c.Name ASC;

SELECT
    c.Name,
    COUNT(e.Export_ID) AS Total_Orders,
    SUM(p.Price * e.Quantity) AS Total_Value
FROM Customers c
JOIN Exports e ON c.ID = e.Customer_ID
JOIN Products p ON e.Product_ID = p.Product_ID
WHERE c.Name LIKE 'A%' OR c.Name LIKE '%or%'
GROUP BY c.Name
ORDER BY Total_Value DESC;

SELECT
    e.Country_Exported_To,
    COUNT(e.Export_ID) AS Total_Exports,
    SUM(p.Price * e.Quantity) AS Total_Export_Value
FROM Exports e
JOIN Customers c ON e.Customer_ID = c.ID
JOIN Products p ON e.Product_ID = p.Product_ID
WHERE c.Name LIKE 'A%' OR c.Name LIKE '%or%'
GROUP BY e.Country_Exported_To
ORDER BY Total_Export_Value DESC;