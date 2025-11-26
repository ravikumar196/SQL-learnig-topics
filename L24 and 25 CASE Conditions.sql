select * from Products;

/*Q1: CASE Function- Categorizing Based on Conditions
we will Categorize Products into price Ranges,

01: Expensive if the Price is Greater than or Equal to 50000,
02: Moderate if the price is b/w 10000 and 49999,
03 Affordable if the Price is less than 10000,
*/

SELECT Product_Name, Price,
	CASE
        WHEN Price >= 50000 THEN "Expensive"
        WHEN Price >= 10000 and Price <= 49999 THEN "Moderate"
        ELSE "Affordable"
	END as Price_Categroy
    FROM products;



 /* For Add a new column in the table with bucket*/
 
SET SQL_SAFE_UPDATES = 0;

ALTER TABLE Products
ADD column Price_Category VARCHAR(50);

UPDATE Products
SET Price_Category =
Case 
    WHEN Price >= 50000 THEN "Expensive"
    WHEN Price >= 10000 and Price <= 49999 THEN "Moderate"
    ELSE "Affordable"
END;

select * from products;


/* Q2: CASE with AND & OR Operators
- Stocks Status
We will Classify Products based on Quantity Available:

01: In Stock - if Quantity is 10 or more 
02: Liminted Stock if Quantity is between 5 and 9.
03: Out of Stock Soon If Quantity is less than 5,
*/

select Product_Name, Quantity, 
    CASE
        When Quantity >= 10 Then "In Stock"
        When Quantity between 5 and  9 then "Limited Stock"
        else "Out of Stock Soon"
	END as Stock_Status
    From products;
    
Alter table Products
Add column Stock_Status VARCHAR(100);

Alter table Products
Drop column Product_status;


select * from products;

UPDATE Products
SET Stock_Status =
  CASE
        When Quantity >= 10 Then "In Stock"
        When Quantity > 5 and quantity < 9 then "Limited Stock"
        else "Out of Stock Soon"
	END;
    
select * from products;