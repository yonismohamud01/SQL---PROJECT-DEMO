-- Clean customer names with unnecessary spaces.

select 
	customer_id,
    first_name,
    trim(first_name) as clean_fs_name,
    last_name,
    trim(last_name) as clean_ls_name
from customers
where first_name is not null
or last_name is not null;

update customers
set first_name = trim(first_name);
update customers
set last_name = trim(last_name);

select 
	first_name,
	substring_index(first_name, ' ', 1) new_fs_name,
	case 
		when last_name is null or last_name = '' then
        substring_index(first_name, ' ',-1) 
        else last_name 
        end new_ls_time
from customers;

UPDATE customers
SET
    last_name = CASE
        WHEN last_name IS NULL OR TRIM(last_name) = ''
        THEN SUBSTRING_INDEX(TRIM(first_name), ' ', -1)
        ELSE last_name
    END,

    first_name = CASE
        WHEN last_name IS NULL OR TRIM(last_name) = ''
        THEN SUBSTRING_INDEX(TRIM(first_name), ' ', 1)
        ELSE first_name
    END

WHERE (last_name IS NULL OR TRIM(last_name) = '')
  AND first_name LIKE '% %';


select * 
from customers;
UPDATE customers
SET first_name = SUBSTRING_INDEX(TRIM(first_name), ' ', 1)
WHERE first_name LIKE '% %';

-- Standardize customer email addresses to lowercase.

update customers
set email = lower(replace(trim(email),' ',''));
update customers
set email = concat(first_name,'.',last_name, '@gmail.com') 
where email = '' or email is null;

SELECT *
FROM customers;














