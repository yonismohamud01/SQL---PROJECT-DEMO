-- identify all unique cities where its customers live. Return cities without duplicates.
-- use sales_db;

select distinct
	city
from customers;

-- identify all unique product categories available in the product database.

select
customer_name,
	substring_index(customer_name, " ",1) as first_name,
	substring(
			  customer_name,
              locate(' ', customer_name) + 1
	)as last_name
from customers;

select
	customer_name,
	substring_index(customer_name, " ", 1) as first_name,
    substring(
			   customer_name,
               locate(" ", customer_name) +1 
		) last_name
from customers;

select customer_name
from customers
where customer_name like 'Emma %';


SELECT
	  customer_name AS original_name,
	  TRIM(REGEXP_REPLACE(
						   customer_name, '[[:space:]]+[0-9]+$', '')
						) AS cleaned_name
FROM customers
WHERE customer_name LIKE 'Emma %';

SELECT
	  customer_name AS original_name,
	  TRIM(REGEXP_REPLACE(
						   customer_name, '[[:space:]]+[0-9]+$', '')
						) AS cleaned_name
FROM customers
WHERE customer_name REGEXP '[[:space:]]+[0-9]+$';


-- compare each month's revenue with the previous and next month.
select 
	monthname(o.order_date) month,
	round(sum(l.line_total),1) total_revenue,
	lag(round(sum(l.line_total),1)) over(
								order by sum(l.line_total)
								) previous_month_revenue,
	lead(round(sum(l.line_total),1)) over(
								order by sum(l.line_total)
							) next_month_revenue
from sales_line l 
left join sales_order o
   on l.order_id = o.order_id
group by monthname(o.order_date)
;

with expend as (
select 
	first_name,last_name,
	concat(first_name, " ", last_name) as full_name,
	concat(first_name, last_name,'.@gmail.com') email
from employees)
select *,
	substring_index(full_name, " ", 1) as ffull_name,
	substring_index(full_name, " ", -1) llast_name,
	substring(full_name, locate
								(' ', full_name)
							+ 1) lllast_name
from expend;


-- How much did revenue increase or decrease compared with the previous month?
with sales_change as (
select 
	monthname(o.order_date) month,
    year(o.order_date) year,
	round(sum(l.line_total),1) total_rev,
	lag(round(sum(line_total),1)) over(
							  order by year(o.order_date),monthname(o.order_date)
                              ) previous_month
from sales_line l
inner join sales_order o
   on l.order_id = o.order_id
group by 
	monthname(o.order_date),
    year(o.order_date)
)
select *,
round(total_rev - previous_month,1) as change_revenue,
round(
		(total_rev - previous_month) / (previous_month) *100,2
        )as pct_change
from sales_change;








