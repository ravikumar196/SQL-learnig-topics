Drop table if exists students_2023;

Create table Student_2023(
Student_Id Int Primary key,
Student_Name Varchar(100), 
Course Varchar(50)
);

select*from student_2023;

insert into student_2023(
Student_Id, Student_Name, Course)
values
(1, "Aarav Sharma", "Computer Science"),
(2, "Ishita Verma", "Mechanical Engineering"),
(4, "Ananya Desai", "Civil Engineering" ),
(5, "Rahul Gupta", "Computer Science");

insert into student_2023 values(3, "Kabir Patel", "Electronics");

select * from student_2023;

Create table Student_2024(
Student_Id Int Primary key,
Student_Name Varchar(100), 
Course Varchar(50)
);

Insert into Student_2024(
Student_id, Student_Name, Course)
values
(3, "Kabir Patel", "Electronics"),
(4, "Ananya Desai", "Civil Engineering"),
(6, "Meera Rao", "Computer Science"),
(7, "Vikram singh", "Mathematics"),
(8, "Sanya Kapoor", "Physiscs");

select * from student_2024;


-- Q1: UNION -- Combine Results, removes Duplicates
select Student_id , course  from Student_2023
UNION 
Select Student_id, course from Student_2024;


select * from student_2023
UNION 
select * from Student_2024;

-- Q2: UNION ALL -- Combines Results, keeps Duplicates

select student_id, student_name, course from  student_2023
UNION ALL
select student_id ,student_name, course from student_2024;