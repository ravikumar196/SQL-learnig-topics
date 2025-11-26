use company;

select * from Employee_data;

select * from Emp_data;

Describe Emp_data;


select * from employee_data;

-- Q1: Retrive the First_Name , Salary, and Calculate a 10 % bonus on the Salary
SELECT First_Name , Salary, (Salary*0.1) AS Bonus
FROM Employee_data;

-- Q2: Calculate the Annual Salary And Salary Increment by 5% - Show the monthly new Salary as well
select First_Name , (salary*12) AS Annual_Salary,
(Salary*0.05) AS Increment, 
(Salary + Salary*0.05) AS New_Salary
from employee_data;

