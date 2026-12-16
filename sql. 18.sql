-- calculate total sales revenue for each product category to identify which category generates the most money.
with rank_category as (
	select
		c.category_name,
		format(round(sum(s.line_total),1),0) total_revenue
	from sales_order_details s
	left join products p
		on s.product_id = p.product_id
	left join categories c
		on p.category_id = c.category_id
	group by
		c.category_name
)
select *,
	rank() over (
				  order by total_revenue desc
				)as rnk_category
from rank_category;


-- The HR manager wants to display every employee alongside their department's average annual salary 
-- to identify employees earning above or below the department average.

select 
	concat(first_name," ",last_name) full_name,
	job_title,
	department,
	age,
	salary_monthly,
	round(avg(salary_monthly) over(partition by department)*12,2) dep_avg_annualy_salary,
	case
		when salary_monthly > avg(salary_monthly) over(partition by department) then 'above average'
		when salary_monthly	< avg(salary_monthly) over(partition by department) then 'below average'
	else 'null'
	end salary_categorize
from employees;


-- identify the top 5 customers based on their total purchase value, showing each customer's ranking.

with rank_customer as (
	select
		concat(first_name, " ", last_name) customer_name,
		customer_segment,
		city,
		round(sum(line_total),2) as total_sales_value
	from customers c
	inner join sales_orders s
		on s.customer_id = c.customer_id
	inner join sales_order_details o
		on o.order_id = s.order_id
	group by 
		customer_segment,
		city,
		concat(first_name, " ", last_name) 
	order by sum(line_total) desc
	limit 5
)
select *,
	rank() over (order by  total_sales_value desc) rnk_customers
from rank_customer;


-- Find customers with at least 3 completed orders. Calculate total orders, quantity and revenue.

SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(s.quantity) AS total_quantity,
    ROUND(SUM(s.line_total), 2) AS total_revenue
FROM sales_orders o
INNER JOIN sales_order_details s
    ON o.order_id = s.order_id
INNER JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'Completed'
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
HAVING COUNT(DISTINCT o.order_id) >= 3
ORDER BY total_revenue DESC;