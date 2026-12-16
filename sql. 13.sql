use sales_db;

-- Identify the first order placed by every customer and display the customer's name, order date, and order amount.
with first_order  as (
	select 
		c.customer_name,
		o.customer_id,
		o.order_date,
		s.line_total,
		row_number () over (
							partition by customer_name 
							order by o.order_date asc) rank_order
	from sales_order o 
	left join customers c
		on o.customer_id = c.customer_id
	inner join sales_line s
		on s.order_id = o.order_id
)
select 
	customer_name,
	order_date,
	line_total
from first_order
where rank_order = 1;

-- Find each customer's latest order
with last_order as(
	select 
		c.customer_id,
		customer_name,
		o.order_date,
		s.line_total,
		row_number () over(partition by c.customer_id
							order by o.order_date desc) as rnk_date
	from sales_order o
	left join customers c
		on o.customer_id = c.customer_id
	inner join sales_line s
		on o.order_id = s.order_id
)
select  
	customer_name,
	order_date,
	line_total
from last_order
where rnk_date = 1;

-- Identify duplicate records in customers
with duplicates as (
select  
customer_id,
row_number() over (partition by customer_id) rnk_cus
from customers
)
select *
from duplicates
where rnk_cus >  1;

-- Rank order_id by date.
with order_rnk as (
	select 
	o.order_id,
	order_date,
    s.line_total,
	row_number () over (
						partition by order_id order by order_date  asc
						) as rnk_date
	from sales_order o
    inner join sales_line s
		on o.order_id = s.order_id
)
	select 
		order_id,
		order_date,
		line_total
	from order_rnk;

	-- Find the top 3 order for each customer.
	with top_order as (
	select
		o.order_id,
		c.customer_id,
		o.order_date,
		s.line_total,
	row_number () over(
						partition by customer_id order by s.line_total desc
						) top
	from sales_order o
	left join customers c
		on o.customer_id = c.customer_id
	inner join sales_line s
		on o.order_id = s.order_id
 )
 select 
		order_id,
		customer_id,
		order_date,
		line_total
from top_order
where top <= 3;

--  Select the latest employee record.
with last_emp as (
	select 
		employee_id,
		concat(first_name, " ", last_name) employee_name,
		hire_date,
		gender,job_title,
		base_salary_annual,
		row_number ()  over (
							  partition by employee_id order by hire_date desc
							  ) last_hire
	from employees
)
select 
		employee_id,
        employee_name,
		hire_date,
		gender,job_title,
		base_salary_annual
from last_emp
where job_title not like '%manager%' 
and job_title not like '%Executive%'
ORDER BY hire_date DESC
limit 1;


SELECT
    employee_id,
    CONCAT(first_name, ' ', last_name) AS employee_name,
    hire_date,
    gender,
    job_title,
    base_salary_annual
FROM employees
WHERE job_title NOT LIKE '%manager%'
  AND job_title <> 'Chief Executive Officer'
ORDER BY hire_date DESC
LIMIT 1;

delimiter $$
create procedure customer_placed_order ()
begin 
	select
	c.customer_id,
	c.customer_name,
	c.customer_type,
	o.order_date,
	s.line_total
	from customers c
	right  join sales_order o
		on c.customer_id = o.customer_id
	inner join  sales_line s
		on o.order_id = s.order_id;
end $$
delimiter ;

call customer_placed_order();

delimiter $$
create procedure customer_not_placed_ord ()
begin
	select
	c.customer_id,
	c.customer_name,
	c.customer_type,
	o.order_date,
	s.line_total
	from customers c
	right  join sales_order o
		on c.customer_id = o.customer_id
	inner join  sales_line s
		on o.order_id = s.order_id
	WHERE o.order_id IS NULL;
end $$
delimiter ;



















