-- Import CSV file data into MYSQL

SELECT * FROM Books;
select * FROM Orders;
SELECT * FROM Customers;

-- 1) Retrive all books in the "Fiction" genre:
select * from books
where genre = "Fiction"; 

-- 2) Find books Publish after the year 1950:
select * from books
where Published_year > 1950;

-- 3) List all customers from the Canada;
Select * from Customers
where country = "Canada";

-- 4) Show orders placed in November 2023:
SELECT * FROM Orders
Where Order_date between "2023-11-01" and "2023-11-30"; 

-- 5) Retrieve the total stock of books availabe:

SELECT sum(stock) as total_Stock 
FROM books;

-- 6) Find the details of the most expensive books:
SELECT * FROM Books
ORDER BY Price DESC LIMIT 1;

-- 7) Show all customers who ordered more than 1 Quantity of a book:
SELECT * FROM Orders
where Quantity > 1;


-- 8) Retrive all orders where the total amount exceeds $20
select * from orders
where total_amount > 20;

-- 9) List of all geners available in the Books table:
select distinct genre from Books;

-- 10) Find the books with the lowest stock:
Select * from books
Order by stock ASC limit 5;

-- 11) Calculate the total Revenue generated from all orders:
SELECT sum(Total_Amount) 
FROM orders;

-- ADVANCE QUESTIONS;

-- 1) Retrive the total numbers of books sold for each genre:

SELECT  
    B.Genre, 
    sum(O.Quantity) AS total_books
FROM Orders AS O
JOIN Books AS B
    ON O.Book_id = B.Book_id
GROUP BY B.Genre;

-- 2) Find the Average Price of books in the "Fantasy" genre:
SELECT Avg(price) As Average_price
from books
where genre = "Fantasy";

-- 3) List of Customers who have placed at least two orders;
SELECT 
    O.customer_id,
    C.name,
    COUNT(O.order_id) AS order_count
FROM orders AS O
JOIN customers AS C
    ON O.customer_id = C.customer_id
GROUP BY 
    O.customer_id, 
    C.name
HAVING 
    COUNT(O.order_id) >= 2;

-- 4) Find the most Frequently ordered book:
Select O.Book_id, B.title, count(O.book_id) AS order_count 
FROM orders AS O
JOIN 
Books AS B ON O.book_id = B.Book_id
Group by O.Book_id, B.title
order by order_count desc limit 1;

-- 5) Show the top 3 most expensive books of "Fantasy" Genre:
Select title , price from books
where genre = "Fantasy"
order by Price DESC LIMIT 3;

-- 6) Retrive the total Quantity of books sold by each author;
select B.Author, sum(O.Quantity) As Total_Quantity 
from books AS B
JOIN Orders AS O ON B.Book_id = O.Book_id
Group by B.Author;

-- 7) List the Cities Where Customers who spent over $ 30 are located:

select distinct(C.City), O.total_amount 
from Orders AS O
JOIN 
Customers AS C ON O.Customer_id = C.Customer_id
where Total_amount > 30;

-- 8) Find the Customer who spent the most on Orders;

select O.Customer_id, C.Name, sum(O.total_amount) As Total_spent 
from orders AS O
JOIN Customers AS C ON O.Customer_id = C.Customer_id
Group By C.Customer_id, C.name
order by Total_spent Desc limit 1;

-- 9) Calculate the stock remaining after fulfilling all orders:
SELECT 
    b.book_id,
    b.title,
    b.stock AS initial_stock,
    COALESCE(SUM(o.quantity), 0) AS ordered_quantity,
    b.stock - COALESCE(SUM(o.quantity), 0) AS remaining_stock
FROM books AS b
LEFT JOIN orders AS o 
    ON b.book_id = o.book_id
GROUP BY 
    b.book_id,
    b.title,
    b.stock;


select * from orders;
select * from Customers;
select * from books;