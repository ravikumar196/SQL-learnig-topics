select * from users;

-- To Rename the User_Name column to Full_Name
Alter table users
Rename column user_name To Full_Name;

select * from users;

-- To change the Age column Data type from INT to SMALLINT
ALTER TABLE users
MODIFY age smallint;

select * from users;

-- Change COLUMNS Name and Data Types(Change)

ALTER TABLE users
CHANGE City  New_City char(20);

select * from users;

-- To  Add NOT NULL Constraint to City Column
ALTER TABLE users
MODIFY New_City Varchar(100) NOT NULL;

-- To Adding CHECK Constraint to age column
ALTER TABLE users
add constraint Age CHECK(Age>21);

ALTER TABLE users
DROP CONSTRAINT age;

ALTER TABLE users
ADD CONSTRAINT age CHECK(Age>22);


select * from users;


-- How to Alter Table Name 
ALTER Table users
Rename To Customers;


select * from Customers;