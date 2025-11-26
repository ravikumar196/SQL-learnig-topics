Drop table if exists Products;

Create table Products(
Prdouct_id SERIAL PRIMARY KEY,
Product_name VARCHAR(100),
Category VARCHAR(50),
Price NUMERIC (10, 2),
Quantity INT,
Added_date DATE,
Discount_rate NUMERIC(5,2)
);

INSERT INTO Products (
Product_name, Category, Price, Quantity, Added_date, Discount_rate)
values
("Laptop", "Electronics", 75000.50, 10, "2024-01-15", 10.0),
("Smart Phone", "Electronics", 45000.99, 25, "2024-02-20", 5.00),
("HeadPhones", "Accessories", 1500.75, 50, "2024-03-05", 15.00),
("Office Chair", "Furniture", 5500.00, 20, "2023-12-01", 20.00),
("Monitor", "Electronics", 12000, 8, "2024-02-01", 7.50),
("Desk", "Furniture", 8000, 15, "2023-01-10", 12.0),
("Printer", "Electronics", 9500, 5, '2024-02-01',10 ),
("Mouse", "Accessories", 750.0, 40, "2024-03-18", 10),
("Keyboard", "Accessories", 1250, 35, "2024-03-08", 10),
("Tablet","Electronics", 30000, 12, "2024-02-28" , 5.0);

select * from products;

-- USING "SUM FUNCTION"

-- Q1: Total Quantity Availabe of all Products,
Select Sum(Quantity) as Total_Quantity
from Products;

-- Q2: 
select Sum(Quantity) as Quantity_of_Electronics
from products
where Category = 'Electronics';

select * from Products
where Category = "Electronics";

select * from products;


-- USE "COUNT FUNCTION"

-- Q3: Total Numbers of Product
Select Count(*) from products;

select Count(Product_name) from Products;

select count(*) from Products
where Product_name like "%Phone%";


-- USE "AVERAGE Function"
Select Avg(price) as Average_Price
From products;

select Avg(price) from products
where Category = "Accessories" and Added_date > "2024-03-15";


select * from products;

-- USE "MAX function" and "MIN Function",
Select Max(price) from products;

select MIN(Price) from Products;

select * from products;