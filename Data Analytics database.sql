CREATE DATABASE sales_analytics;
USE sales_analytics;
-- Import the CSV files using MySQL Workbench Table Data Import Wizard.
CREATE TABLE customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Gender VARCHAR(10),
    City VARCHAR(50),
    Country VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(20)
);

CREATE TABLE products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT
);


CREATE TABLE employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    EmployeeName VARCHAR(100),
    Department VARCHAR(50),
    Salary DECIMAL(10,2),
    HireDate DATE
);


CREATE TABLE orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    EmployeeID INT,
    OrderDate DATE,
    PaymentMethod VARCHAR(30),

    FOREIGN KEY (CustomerID)
    REFERENCES customers(CustomerID),

    FOREIGN KEY (EmployeeID)
    REFERENCES employees(EmployeeID)
);



CREATE TABLE order_details (
    DetailID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    UnitPrice DECIMAL(10,2),

    FOREIGN KEY (OrderID)
    REFERENCES orders(OrderID),

    FOREIGN KEY (ProductID)
    REFERENCES products(ProductID)
);

select * from order_details;



select* from products where price >500;

select * from customers where city="lahore";

select count(*) as Total_customers from customers;

select category , 
count(*) as TotalProducts from Products group by category;

select avg(price) as Avg_price from products;

select * from products order by price desc limit 1;


select * from products order by price limit 1;

select sum(stock) as Total_stock from products;

select sum(quantity* unitprice) from order_details;

