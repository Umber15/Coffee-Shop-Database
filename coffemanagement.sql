create database coffeemanagement;
use coffeemanagement
 CREATE TABLE customer (
    customerID INT PRIMARY KEY,
    Name VARCHAR(255),
    Email VARCHAR(255),
    Phone VARCHAR(20)
);

CREATE TABLE supplier (
    supplierID INT PRIMARY KEY,
    CustomerID INT,
    Date DATE,
    TotalAmount DECIMAL(10, 2),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

CREATE TABLE Product (
    ProductID INT PRIMARY KEY,
    Name VARCHAR(255),
    Price DECIMAL(10, 2),
    Category VARCHAR(100)
);

CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(255),
    Role VARCHAR(100),
    Shift VARCHAR(100)
);

CREATE TABLE Payment (
    PaymentID INT PRIMARY KEY,
    OrderID INT,
    Date DATE,
    Amount DECIMAL(10, 2),
    Method VARCHAR(100),
    FOREIGN KEY (orderID) REFERENCES supplier(supplierID)
);
 -- Inserting data into the Customer table
INSERT INTO customer (customerID, Name, Email, Phone) VALUES
(1, 'ali', 'ali123@gmail.com', '03344555687'),
(2, 'ahmed', 'ahmed123@gmail.com', '0334455667'),
(3, 'zia', 'zia@gmail.com', '03098656675'),

-- Inserting data into the Supplier table
INSERT INTO supplier (supplierID, CustomerID, Date, TotalAmount) VALUES
(1, 1, '2024-06-01', 50.00),
(2, 2, '2024-06-02', 75.00),
(3, 3, '2024-06-03', 100.00),


-- Inserting data into the Product table
INSERT INTO Product (ProductID, Name, Price, Category) VALUES
(1, 'cappuccino', 350, 'Coffee'),
(2, 'Latte', 550, 'Coffee'),
(3, 'Croissant', 100, 'Pastry'),


-- Inserting data into the Employee table
INSERT INTO Employee (EmployeeID, Name, Role, Shift) VALUES
(1, 'Ali ', 'senior employee', 'Morning'),
(2, 'Ahmed', 'Junior employee', 'Evening'),
(3, 'Haris', 'Manager', 'All-day'),


-- Inserting data into the Payment table
INSERT INTO Payment (PaymentID, OrderID, Date, Amount, Method) VALUES
(1, 1, '2024-06-01', 550, 'Cash'),
(2, 2, '2024-06-02', 75000, 'Credit Card'),
(3, 3, '2024-06-03', 1000, 'Debit Card'),


select * from payment
select * from customer
select * from  employee
select * from  supplier
select * from product

