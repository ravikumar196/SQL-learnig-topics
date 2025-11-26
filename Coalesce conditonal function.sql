/* Adding Discount_price Columns with null values in it.*/
select * from products;

Alter table products
ADD column Discount_price numeric(10,2);

SET SQL_SAFE_UPDATES = 0;

update products
set Discount_price = null
WHERE Product_name IN("Laptop", "Desk");

update products
set Discount_price = price * 0.9
WHERE Product_name NOT IN("Laptop", "Desk");

SELECT * FROM PRODUCTS;

SELECT product_name,price, Discount_price
from products;

select product_name,
       coalesce(discount_price, price) as final_price
from products;

alter table products
drop column discount_price;

