-- A retail company wants to identify all unique cities where its customers live. 
--Return a list of cities without duplicates

select 
  DISTINCT city
from customers;

-- The HR department wants to standardize employee names in the company directory. Convert all employee names to uppercase.

select  
   upper(firstname) firstname,
   upper(lastname) lastname
from employees;

-- A company has customer email addresses with inconsistent capitalization. Convert all email addresses to lowercase
with email as (
select 
 upper(email) as email
from customers)
select 
  lower(email) as email
from email;

-- the marketing department wants to identify product categories using the first three characters of product codes. Extract the first three characters.

select 
productid,
left(productname,3) as productname
from products;


