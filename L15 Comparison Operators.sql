Select * from employee_data;

-- Q1: Retrive data where age is 30
SELECT * FROM Employee_data
WHERE Age = 30;

-- Q2: Retrive All data from Employees table Except age = 30
SELECT * FROM Employee_data
WHERE age != 30;

-- Salary Greater than 50000
SELECT First_Name, Salary from employee_data
WHERE Salary > 50000;

Select First_Name, Salary From Employee_data
Where Salary < 50000;


-- Using Logical Operators


-- Retrive Employees Data Where Age is 40 and Salary Greater than 50000,
Select * From Employee_data
Where Age = 40 And Salary > 50000;

-- Retrive Employees data Where Deoartment is Finance and Age is 50,
Select * from Employee_data
Where Department = "Finance" and Age >=60;

select First_name, Department, age, Salary from Employee_data
Where Department = "it" Or age = 40;

-- Using NOT 
Select * From Employee_data
Where Not (Department = "IT");

select count(*) from employee_data;


-- Between , Like and In Operator

-- Q1: Retrive Employees Whose Salary is between 40000 and 60000
select * from Employee_data
Where Salary between 40000 and 60000;

-- Q2: Find Employees Whose Email Addresses end With gmail.com.
select * from Employee_data
Where Email Like "%gmail.com";


select * from Employee_data
Where First_name like "_a%";

-- Q3: Retrive Employees who belong to either the "finannce" or "Marketing" Department-- Use In Operator
select First_name, Last_Name, Department, Salary from employee_data
Where Department in ("Finance" , "Marketing");


-- USE Operators IS NULL, ORDER BY Operator, LIMIT Operator, DISTINCT Operator

-- Q1: Find Employees where the email column IS NULL (if applicable).
SELECT * FROM Employee_data
WHERE Email IS NULL;

-- Q2: List Employees sorted by salary in DESENDING Order
SELECT * FROM Employee_data
ORDER BY Salary DESC;

-- Q3: Retrive the top 5 Highest Paid Employees,
SELECT First_Name, Last_name, salary FROM Employee_data
ORDER BY Salary DESC LIMIT 5;

Select Distinct Age, First_name, Last_name From Employee_data
Order by Age asc LIMIT 6;



-- Q4: Retrive a list of UNIQUE Departments

Select Distinct Department from employee_data;
select Distinct age , first_name, Last_name from employee_data;


