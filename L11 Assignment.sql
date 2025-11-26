-- DROP TABEL if already exists Employee;
DROP TABLE IF EXISTS Employees;

-- Create the Employee Table
CREATE TABLE Employees(
Employee_id SERIAL Primary key,
First_Name Varchar(50) NOT NULL, 
Last_Name Varchar(50) NOT NULL,
Department Varchar(50),
Salary decimal(10, 2) CHECK (Salary > 0),
Joining_Date DATE NOT NULL,
Age INT Check(Age >= 18)
);

select * from employees;

-- Insert Some Sample Data into the "Employees" Table

INSERT INTO Employees(
First_Name, Last_Name, Department, Salary, Joining_date, Age)
Values
("Amit", "Sharma", "IT", 60000.00,"2022-05-01",29),
("Neha", "Patel", "HR", 55000.00, "2021-08-15",32),
("Ravi", "Kumar", "Finance", 70000.00, "2020-03-10", 23),
("Anjali", "Verma", "IT", 65000.00, "2019-11-22", 28),
("Rajesh", "Sharma", "Finance", 40000, "2022-02-04", 35),
("Suresh", "Readdy", "Operations", 50000, "2023-01-10",26);

select * from employees;


-- Practice Assignement Questions with Answwers(Solution has given on next page)

-- Q1: Retrive all Employees's First Names and Their Departments.
select First_Name, Dept_name from Employees;


SET SQL_SAFE_UPDATES = 0;

-- Q2: Update the Salary of all Employees in the "IT" Department by increasing it by 10%
Update Employees
SET Salary = Salary + salary*0.1
Where Department = "IT";

select * from employees;

-- Q3: Delete all Employees who are older than 34 years
Delete from employees
where age > 34;

select * from employees;

-- Q4: Add a New column "Email" to the "Employees" table
ALTER table employees
Add column Email VARCHAR(100);

select * from employees;


-- Q5: Rename the "department" Column to "dept_name"
Alter table employees
Rename column Department to Dept_Name;

select * from employees;

-- Q6: Retrive the Names of employees who joined after january 1, 2021
select First_Name, Last_Name from employees
where joining_date > "2021-01-01";


-- Q7: Change the data types of the "Salary" column to "INEGER"
Alter table Employees
Modify Salary int;

-- Q8: List all Employees with their age and Salary in descending Order of Salary
SELECT First_Name, Last_name, Age, Salary FROM Employees
ORDER BY age DESC;


SELECT * FROM Employees
ORDER BY age and Salary DESC;

select * from employees;

-- Q9: Insert a new employee with the following details: "Raj", "Singh", "Marketing", 60000, "2023-09-15", 30.
Insert into Employees (First_name, Last_name, Dept_Name, Salary, Joining_date, Age)
values
("Raj", "Singh", "Marketing", 60000, "2023-09-15", 30);

select * from employees;

-- Q10: Update age of Employee + 1 to every Employee
Update Employees
Set Age = Age+1;

select * from employees;

-- Assignment Complete


