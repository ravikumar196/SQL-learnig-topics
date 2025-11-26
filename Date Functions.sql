select * from people;
SELECT birthdate FROM people;

-- 1: DAYSOFMONTH(Date)

/* Return the day of the month for date, in the range 1 to 31 */
select Birthdate, Dayofmonth(birthdate) from People;

-- 2: DAYSOFWEEK(Date)
/*Returns the weekday index for date(1 = sunday, 2 = Monday...7 = Saturday)*/
select Birthdate, Dayofweek(Birthdate) from people;

-- 3: DAYOFYEAR(Date)
/* Returns the day of year for date, in the range 1 to 366. Return NULL if Date is  Null.*/
SELECT Birthdate, Dayofyear(Birthdate) from people;

-- 4: MONTHNAME(Date)
SELECT birthdate, Monthname(birthdate) FROM people;

-- 5: DAYNAME(Date)
/*Return the days name of a week*/
SELECT birthdate, dayname(birthdate) FROM people;

-- 6: YEARA(Date)
/*Return the year form the date */

SELECT birthdate, year(birthdate) FROM people;