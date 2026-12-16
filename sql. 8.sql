use sales_db;
-- What is the total revenue generated from all sales?
select  
  round(sum(line_total),1) as total_reveneu
from sales_line;

-- How many orders has the company received?

select 
  count(*) as total_order_received
from sales_line;

-- What is the average salary of all employees?

select 
  avg (base_salary_annual) as avg_emp_salary
from employees;

-- What is the highest sales amount recorded?
select 
 max(line_total) as max_sales_amount
from sales_line;

-- Rank products based on their total revenue.
with  rnk as(
	select
		p.product_name,
		sum(s.line_total) as tl_revenue,
		rank() over ( order by sum(s.line_total) desc) rnk
	from sales_line s
	left join products p
	  on p.product_id = s.product_id
	group by 
        p.product_name
)
select *
from rnk;

-- Identify the three highest-revenue products in each category.
with top_pro_revenue as (
	select
		p.product_id,
		p.product_name,
		p.category_id,
		round(sum(s.line_total),1)  tl_revenue
	from sales_line s
	left  join products p
	   on p.product_id = s.product_id
	group by 
		p.product_name,
    	p.product_id,
        p.category_id
), 
category as (
	select 
		category_id,
		category_name
	from categories
), 
ranked_product as (
	select  
		tp.product_name,
		c.category_name,
		tp.tl_revenue,
		rank () over (
                      partition by c.category_name order by tl_revenue desc
                      ) as rnk,
		sum(tl_revenue) over (partition by c.category_name) revenue_bycategory
	from top_pro_revenue tp
	left join category c
	  on tp.category_id = c.category_id
)
	select 
		  product_name,
		  category_name,
		  tl_revenue,
          revenue_bycategory
	from ranked_product
	where rnk <= 3;



-- sales department wants to calculate total revenue for each order. Display orders generating more than $10,000.
select 
	order_id,
	round(sum(line_total),1) as total_rev
from sales_line
where  line_total >= 10000
group by order_id
order by sum(line_total) desc;

-- identify customers whose total purchases exceed $10,000.
select 
	sl.order_id,
	so.customer_id,
	so.order_date,
	round(sum(sl.line_total),1) total_rev
from sales_line sl
left join sales_order so
  on sl.order_id   = so.order_id
group by 
	sl.order_id,
    so.customer_id,
    so.order_date
having round(sum(sl.line_total),1) >= 10000 
;

-- identify employees earning above the company's average salary.

select
	first_name,
	last_name,
	job_title,
	base_salary_annual
from employees
where base_salary_annual > (
							select 
							avg(base_salary_annual)
							from employees)
order by base_salary_annual desc;

-- identify customers who have placed at least one order

select 
	c.customer_id,
	c.customer_name
from customers c
where exists(select 1
				from sales_order o
				where c.customer_id = o.customer_id
)
;

select
count(*)
from customers
;


























