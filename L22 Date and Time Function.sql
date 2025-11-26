select * from Products;

-- F1: NOW() function

-- Q1: Get the Current Date and time
SELECT Now() AS Current_datetime;

-- F2: CURRENT_DATE() function

-- Q3: Get Current Date
select CURRENT_DATE() as Today_date;

select 
added_date, current_date() As Todays_date,
datediff(current_date(), added_date) as Days_diffrence
from products;


-- F3: EXTRACT() functions

-- Q3: Extract the year, month and day from the added_date column,
SELECt Product_Name,
EXTRACT( Year from Added_date) as year_order,
EXTRACT(Month from Added_date) as Month_Order,
EXTRACT(Day from Added_date) as Day_Order from products;

SET SQL_safe_updates= 0;

ALTER TABLE products
ADD COLUMN year_order INT GENERATED ALWAYS AS (EXTRACT(YEAR FROM added_date));

select* from products;

-- F4: DATEDIFF() function

-- Q4:AGE _ Calculate Age b/w Dates
-- Calculate time diffrence b/w added_date and today's date.
select added_date, Current_date() as Todays_date,
DATEDIFF( CURRENT_DATE(), Added_date) as Days_diffrence
from products;

