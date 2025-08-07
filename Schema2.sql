-- TASK 1

USE ECommerceDB;


CREATE TABLE Users (
    UserID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100) UNIQUE,
    Password VARCHAR(100),
    Phone VARCHAR(15),
    Address TEXT
);

CREATE TABLE Categories (
    CategoryID INT AUTO_INCREMENT PRIMARY KEY,
    CategoryName VARCHAR(100)
);

CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100),
    Description TEXT,
    Price DECIMAL(10, 2),
    Stock INT,
    CategoryID INT,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT,
    OrderDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    TotalAmount DECIMAL(10,2),
    Status VARCHAR(50),
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

CREATE TABLE OrderItems (
    OrderItemID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    Price DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

CREATE TABLE Payments (
    PaymentID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT UNIQUE,
    PaymentDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    Amount DECIMAL(10,2),
    PaymentMethod VARCHAR(50),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- TASK 2

--  Insert users
INSERT INTO Users (name, email, phone, address)
VALUES 
('Omkar Joshi', 'omkar@example.com', '9876543210', 'Pune'),
('Amit Shah', 'amit@example.com', NULL, 'Mumbai'),
('Priya Mehta', NULL, '9998887777', 'Delhi');

--  Insert categories
INSERT INTO Categories (CategoryName)
VALUES 
('Electronics'),
('Books'),
('Clothing');

-- Insert products
INSERT INTO Products (name, description, price, CategoryID)
VALUES 
('iPhone 14', 'Apple smartphone', 75000, 1),
('Harry Potter', 'Fantasy book', 499, 2),
('T-shirt', NULL, 799, 3);

-- Insert orders
INSERT INTO Orders ( UserID, OrderDate, status)
VALUES 
(1, '2025-08-01', 'Placed'),
(2, '2025-08-02', 'Pending');


--  Insert order items
INSERT INTO OrderItems (OrderID, ProductID, quantity, price)
VALUES 
(1, 1, 1, 75000),
(1, 2, 2, 998),
(2, 3, 1, 799);

-- Insert payments
INSERT INTO Payments (OrderID, PaymentDate, Amount, PaymentMethod)
VALUES 
(1, '2025-08-01', 75998, 'Credit Card');

--  Update phone number
UPDATE Users
SET Phone = '8887776666' WHERE Name = 'Amit Shah';

-- Update order status
UPDATE Orders
SET Status = 'Shipped' WHERE ORDERID = 1;

-- Set product description to NULL
UPDATE Products
SET description = NULL WHERE ProductID = 1;

SET SQL_SAFE_UPDATES = 0;

-- Delete an order item
DELETE FROM OrderItems
WHERE ORDERID = 3;

-- Delete a user whose email is NULL 
DELETE FROM Users
WHERE email IS NULL;




