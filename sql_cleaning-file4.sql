with monthly_sales as (
	select
		year(order_date) as years,
		month(order_date) month_num,
		monthname(order_date) months,
		round(sum(line_total),2) month_sales
	from sales_order o
	inner join sales_line s
		on o.order_id = s.order_id
	group by 
		year(order_date),
        month(order_date),
        monthname(order_date)
), 
running_sales as (
	select
		years,
        month_num,
		months,
		month_sales,
		round(sum(month_sales) over (
			order by years, month_num 
			rows between 1 preceding and current row 
            ),2
		) running_sales
	from monthly_sales
)
select 
	years,
    months,
    month_sales,
    running_sales
from running_sales;


with monthly_sales as (
	select
		year(order_date) as years,
		month(order_date) month_num,
		monthname(order_date) months,
		round(sum(line_total),2) month_sales
	from sales_order o
	inner join sales_line s
		on o.order_id = s.order_id
	group by 
		year(order_date),
        month(order_date),
        monthname(order_date)
), 
running_sales as (
	select
		years,
        month_num,
		months,
		month_sales,
		round(sum(month_sales) over (
			order by years, month_num 
			rows between unbounded preceding and current row
            ),2
		) running_sales
	from monthly_sales
)
select 
	years,
    months,
    month_sales,
    running_sales
from running_sales;


select 
o.order_id,
month(order_date) month_num,
monthname(order_date),
round(sum(line_total),2) total_sales,
row_number () over (
	partition by month(order_date) order by
    month(order_date) asc) row_num
from sales_order o
inner join sales_line s
 on o.order_id = s.order_id
 group by
	month(order_date),
    monthname(order_date),
    o.order_id;
    
-- window function - row_number
select 
o.order_id,
month(order_date) month_num,
monthname(order_date),
round(sum(line_total),2) total_sales,
row_number () over (
	partition by month(order_date) order by
    month(order_date) asc) row_num
from sales_order o
inner join sales_line s
 on o.order_id = s.order_id
 group by
	month(order_date),
    monthname(order_date),
    o.order_id;
    
select 
month(order_date) month_num,
monthname(order_date),
round(sum(line_total),2) total_sales,
row_number () over (
	partition by month(order_date) order by
    month(order_date) asc) row_num
from sales_order o
inner join sales_line s
 on o.order_id = s.order_id
 group by
	month(order_date),
    monthname(order_date);
    
-- window function - rank

select 
month(order_date) month_num,
monthname(order_date),
round(sum(line_total),2) total_sales,
rank () over( order by
    round(sum(line_total),2) desc) ranks
from sales_order o
inner join sales_line s
 on o.order_id = s.order_id
 group by
	month(order_date),
    monthname(order_date);

-- window function - dense_rank
with employee_sort as (
	select 
	employee_id,
	concat(first_name, " ", last_name) full_name,
	timestampdiff(year, date_of_birth, curdate()) as age,
	job_title,
	base_salary_annual, 
	commission_rate
	from employees
	where employment_status = 'active'
)
select 
	employee_id,
	full_name,
	age,
	job_title,
	base_salary_annual,
	commission_rate,
	case
        WHEN age >= 50
		AND job_title NOT LIKE '%manager%'
		AND job_title NOT LIKE '%officer%'
		AND job_title NOT LIKE '%executive%'
		THEN 'Old stuff'
		when job_title like '%manager%' and age >= 50 then job_title
		when job_title = 'Chief Executive Officer' then job_title
		when age between 30 and 49 then 'middle stuff'
		else 'young stuff'
	end Employee_category
from employee_sort;


SELECT
    employee_id,
    base_salary_annual,
    ntile(4) over ( 
		order by base_salary_annual desc
	) salary_group
FROM employees;



WITH employee_groups AS (
    SELECT
        employee_id,
        base_salary_annual,
        NTILE(4) OVER (
            ORDER BY base_salary_annual DESC
        ) AS salary_group
    FROM employees
)
SELECT *,
    CASE
        WHEN salary_group = 1 THEN 'Top salary'
        WHEN salary_group = 2 THEN 'High salary'
        WHEN salary_group = 3 THEN 'Medium salary'
        WHEN salary_group = 4 THEN 'Low salary'
    END AS salary_category
FROM employee_groups;

-- show each customer's orders alongside their first purchase date

select
	o.order_id,
	customer_id,
	order_date,
	round(sum(line_total),2) total_sales,
	first_value(
				round(sum(line_total),2)) 
				over (partition by customer_id order by order_date asc
	) first_purchase
from sales_order o
inner join sales_line s
	on o.order_id = s.order_id
group by 
	o.order_id,
	customer_id,
    order_date;
    
-- display each product's sales alongside the first sales amount recorded for that product.

select 
o.order_id,
p.product_id,
order_date,
round(sum(s.line_total),2) total_sales,
first_value(round(sum(s.line_total),2)) 
	over( partition by product_id order by order_date asc
) first_sales_of_prd
from sales_order o
inner join sales_line s
	on o.order_id = s.order_id
inner join products p
	on s.product_id = p.product_id
group by 
	o.order_id,
    p.product_id,
    order_date;

-- Rank each month's total sales within 2024 and 2025 separately, from highest to lowest. 
-- Display all 2024 monthly rankings first, followed by all 2025 monthly rankings.
with month_Sales as (
	select
		year(order_date) years,
		month(order_date) month_num,
		monthname(order_date) months,
		round(sum(line_total),2) current_Sales,
		rank() over (
			order by round(sum(line_total),2) desc
		) rnk_months
	from sales_order o
	inner join sales_line s
		 on o.order_id = s.order_id
	where year(order_date) = 2024
	group by 
		year(order_date),
		month(order_date) ,
		monthname(order_date)
	union all 
	select
		year(order_date) years,
		month(order_date) month_num,
		monthname(order_date) months,
		round(sum(line_total),2) current_Sales,
		rank() over (
			order by round(sum(line_total),2) desc
		) rnk_months
	from sales_order o
	inner join sales_line s
		 on o.order_id = s.order_id
	where year(order_date) = 2025
	group by 
		year(order_date),
		month(order_date) ,
		monthname(order_date)
)
select 
	years,
	months,
	current_sales,
	rnk_months
from month_Sales;
-- Analyze product sales performance by displaying each order's total sales and calculating the number of orders,
--  total quantity sold, total revenue, and average order sales for each product.
select 
	o.order_id,
	order_date,
	product_id,
	round(sum(line_total),2) total_amount,
    count(*) over (partition by product_id) Total_prd_order,
    sum(sum(quantity)) over (partition by product_id) total_qty,
    round(sum(sum(line_total)) over(
		partition by product_id ),2) total_product_sales,
	round(avg(round(sum(line_total),2)) 
		over(partition by product_id
	),2) avg_product_sales
from sales_order o
inner join sales_line s
	on o.order_id = s.order_id
group by
	o.order_id,
	order_date,
	product_id
;















    

    
    
    
    
    
    



















