Create database user;
drop Database user;
Use user;

Create table if not exists Users(
User_id SERIAL Primary key,
user_name VARCHAR(50) NOT NULL,
Email VARCHAR(100) NOT NULL,
Age INT,
City VARCHAR(50)
);

select * from users;

-- Insert 5 sample users into the users table

INSERT INTO Users(User_name, Email, Age, City)
values
("Rajesh", "rahesh@gmail.com", 25, "Mumbai"),
("Priya", "priya@yahoo.com", 30, "Delhi"),
("Ankit", "ankit@gmail.com", 28, "Bangalore"),
("Sneha", "sneha@hotmail.com", 35, "Pune"),
("Vikram", "vikram@gmail.com", 22, "Hyderabad");

select * from users;

select user_id, user_name, email from users;

select user_name , city from users;

-- for Update Query in MYSQL first open the update mode in SQL
SET SQL_SAFE_UPDATES = 0;

-- Update data of users table 
update users
set Age = 29
where user_name = "Rajesh";

select * from users;

-- Using Order by function of SQL
SELECT * FROM users
ORDER BY user_name ASC;

SELECT * FROM users
ORDER BY City DESC;


-- Update city of user

UPDATE users
set City = "Delhi"
where age >28;

select * from users;

-- Update tow values together;
UPDATE users
SET age = 31 , City = "Kolkata"
where user_name = "Priya";

select * from users;

UPDATE users
set Age = Age + 1
where email like "%@gmail.com";

select * from users;

-- Delete the data from the users
delete from users 
where user_id = 6;

select * from users;
