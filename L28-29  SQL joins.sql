use company;

create table Employees(
Employee_id INT PRIMARY KEY,
First_name VARCHAR(50) NOT NULL,
Last_name VARCHAR(50) NOT NULL,
Department_id int
);

INSERT INTO Employees(
Employee_id, First_name, Last_name, Department_id)
values
(1, "Rahul", "Sharma", 101),
(2,"Priya", "Mehta", 102),
(3, "Ankit", "Verma", 103),
(4, "Simran", "Kaur", null),
(5, "Aman", "Singh", 101);

select * from employees;

Create table Departments
(Department_id int primary key,
Department_name varchar(40) not null);

INSERT INTO Departments(
Department_id, Department_name)
Values
(101, "Sales"),
(102, "Marketing"),
(103, "IT"),
(104, "HR");

select * from departments;
select * from employees;

-- F1: SQL INNER JOINS

SELECT E.employee_id, E.first_name, E.Last_name, D.Department_id, D.Department_name FROM employees as E
INNER JOIN Departments AS D
ON E.Department_id  = D.Department_id;

select * from Employees as E
inner join Departments  AS D
on E.Department_id = D.Department_id;



select * from departments;


-- F:2 SQL LEFT JOIN

SELECT * FROM Employees AS E
LEFT JOIN Departments AS D
ON E.Department_id = D.Department_id;

SELECT E.employee_id, E.First_name, E.Last_name,
 D.Department_id, D.Department_name 
FROM employees AS E
LEFT JOIN 
Departments AS D
ON E.Department_id = D.Department_id;


SELECT D.Department_id, D.Department_name ,  
 E.employee_id, E.First_name, E.Last_name
FROM Departments AS D
LEFT JOIN 
Employees AS E
ON D.Department_id = E.Department_id;


-- F:3 SQL RIGHT JOIN

SELECT E.Employee_id, E.First_name, E.Last_name,
D.Department_id,  D.department_name
from Employees AS E
RIGHT JOIN 
Departments AS D
ON E.Department_id = D.Department_id;

-- F:4 MYSQL FULL JOIN

/*
LEFT JOIN 
UNION 
RIGHT JOIN 
*/

SELECT D.Department_id, E.employee_id, E.first_name, E.Last_name,
 D.Department_name
FROM Employees AS E
LEFT JOIN 
Departments AS D
ON E.Department_id = D.Department_id
UNION 
SELECT D.Department_id, E.employee_id, E.first_name, E.Last_name,
 D.Department_name
FROM Employees AS E
RIGHT JOIN 
Departments AS D
ON E.Department_id = D.Department_id;

-- F:3 SELF JOIN

SELECT A.first_name, B.first_name, A.department_name
FROM employees AS A
JOIN 
employees AS B
   ON A.Department_id = B.Department_id;
