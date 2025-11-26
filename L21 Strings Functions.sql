select * from Products;

-- F1: UPPERCASE function

-- Q1: Get all the Category in "UPPERCASE"
select UPPER(Category) as Capital_category
 from Products;
 
 
 -- F2: LOWERCASE Functions
 
 -- Q2: Get all the Catefory in "LOWERCASE",
 select lower(Category) as Lower_categroy
 from products;
 
 -- F3: CONCAT function
 
 -- Q3: Join product_name and Category text with hypen,
 select CONCAT(Product_Name, "__", Category) as ProductwithCategory 
 from products;
 
 -- F4: SUBSTRING function
 
 -- Q4: Extract the fist 5 charters from Product_name
 select Substring(Product_name, 1,5) as Short_name
 from products;
 
 select substring(product_name, 2,5)  as short_name
 from products;
 
 -- F5: LENGTH function
 
 -- Q5: Count the length of charaters
 select Product_name, length(product_name) as len_chracters
 from products;
 
 -- F6: TRIM function,
 
 -- Q6: Remove leading and trailing spaces from string,
 select trim("  Monitor " )  As proper_text;
 
 select length("  Monitor " )  As proper_text;
 
 select length(trim("  Monitor " ))  As proper_text;
 
 -- F7: REPLACE function
 
 -- Q7: Replace the word "Phone" with "Device",
 select REPLACE(Product_Name, "Phone", "Device") as update_name
 from products;
 
 select* from products;
 
SET SQL_SAFE_UPDATEs = 0;

UPDATE products
SET Category = REPLACE(Category, 'Electroics', 'Electronics');

 select * from products;
 
 -- F8: LEFT function and RIGHT function,
 
 -- Q8: Get the first 3 Characters from Category,
 Select Category, LEFT(Category, 3) as short_name from Products;
 
 Select Product_name, Right(Product_name, 4) as Back_short_Name
 From products;