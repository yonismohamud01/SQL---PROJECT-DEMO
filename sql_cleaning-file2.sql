-- Identify the first, second, or third purchase of each customer.

with cus_purchase as (
	select
		o.customer_id,
		o.order_date,
		round(sum(s.line_total),2) total_sales,
		row_number () over (
			partition by o.customer_id 
			order by order_date asc
		) row_num
	from sales_order o
	inner join sales_line s
		on o.order_id = s.order_id
	group by
		o.customer_id,
		o.order_date
)
select
customer_id,
order_date,
total_sales
from cus_purchase
where row_num <= 3;

-- Find the latest order for every customer.
with last_order as (
	select
		o.customer_id,
		o.order_id,
		o.order_date,
		round(sum(s.line_total) over (
			partition by order_id 
		),2)total_sales,
		row_number() over(
			partition by o.customer_id
			order by o.order_date desc
		) row_num
	from sales_order o
	inner join sales_line s
		on o.order_id = s.order_id
)
select
	customer_id,
	order_id,
	order_date,
	total_sales
from last_order
where row_num = 1;

-- Compare each month's total revenue with the previous month's revenue and calculate the percentage change.
with com_sales as (
	select
		year(order_date) years,
		month(order_date) month_num,
		monthname(order_date) as Months,
		round(sum(line_total),2) Total_Revenue,
		LAG(ROUND(SUM(line_total), 2)) OVER (
			ORDER BY year(order_date), MONTH(order_date)
		) AS Previous_Sales
	from sales_order o
	inner join sales_line s
		on o.order_id = s.order_id
	group by 
		monthname(o.order_date),
		month(order_date),
		year(order_date)
	order by 
		month(order_date) 
) 
select
	years,
    months,
    Total_Revenue,
    previous_sales,
	round(total_revenue - previous_sales,2)as change_sales,
    round(
		  (total_revenue - previous_sales ) 
			/ nullif(previous_sales,0) *100,2 
		) pct_change
from com_sales;

-- For each customer, display their current order date, previous order date, and the number of days between purchases.
with order_histomer as (
	select 
	distinct customer_id,
	order_date as current_date_order,
	lag(order_date) over(
		partition by customer_id order by order_date
		) as previous_date,
	datediff
		( order_date,
		lag(order_date) over(
		partition by customer_id order by order_date)
	) as days_between,
	row_number() over (
		partition by customer_id order by order_date desc
	) as row_num,
	round(sum(line_total),2) as current_sales,
	lag(round(sum(line_total),2)) over (
		partition by customer_id order by order_date
	) previous_sales
	from sales_order o
	inner join sales_line s
		on o.order_id = s.order_id
	group by 
		customer_id,
        order_date
)
select 
	customer_id,
    current_date_order,
    previous_date,
    days_between,
    current_sales,
    previous_sales,
    round (current_sales - previous_sales,2) as change_amount,
    round(
		 (current_sales - previous_sales )
         / nullif(previous_sales,0) * 100,2
	) pct_change
from order_histomer
where row_num = 1;
    

















