-- "YYYY-MM-DD" format
-- "HH:MM:SS" format

drop table people;

CREATE TABLE People(
Name Varchar(100),
Birthdate DATE,
Birthtime TIME,
Birthdt DATETIME);

DESC people;

INSERT INTO People(
Name, Birthdate, Birthtime, Birthdt)
VALUES
("Elton", "20-12-25", "11:00:00", "20-12-25 11:00:00" );

INSERT INTO People(
Name, Birthdate, Birthtime, Birthdt)
 VALUES
 ("Luna", "1985-12-25", "9:45:10", "1985-12-25 9:45:10");
 
INSERT INTO People(
Name, Birthdate, Birthtime, Birthdt)
VALUES
 ("Juan", "2020-08-15", "23:59:00", "2020-08-15 23:59:00");
 


select * from people;