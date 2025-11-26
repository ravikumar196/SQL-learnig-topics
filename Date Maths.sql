
select now();

-- DATEDIFF(axpr 1, expr2)

/*DATEDIFF() Returns the difference of numbers of days*/

SELECT datediff(CURDATE(), Birthdate) from people;


-- TIMESTAMPDIFF()
-- Difference in Months,MySQL does not have a direct DATEDIFF for months, so use TIMESTAMPDIFF()

select birthdate, curdate(), timestampdiff(month, Birthdate, CURDATE()) AS Months_difffrom from people;


-- DATE_ADD(Date, INTERVAL expr unit), 
select Curdate();

select DATE_ADD(Curdate(), interval 1 year);

select Date_add(Curdate(), interval 1 month);

Select birthdate, Date_add(Birthdate, interval 18 year) AS eligible_for_vote from people;

-- DATE_SUB(Date, INTERVAL expr unit)

-- Calculate the 5 year before date from birthday of people;
select Name, birthdate, Date_sub(Birthdate, interval 5 year) from people;