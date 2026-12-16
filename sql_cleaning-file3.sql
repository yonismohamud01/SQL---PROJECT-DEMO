-- How would you retrieve each customer's next order date?
with customer_order_hst as (
	select
	customer_id,
	order_date as latest_order_date,
	lead (order_date) over (
		partition by customer_id order by order_date
	) next_order_Date,
	row_number() over (
		partition by customer_id order by order_date desc
	) row_num
	from sales_order
) 
select
customer_id,
latest_order_date,
next_order_date
from customer_order_hst
where row_num = 2;

-- calculate the difference between current sales and the next order's sales?
with customer_order_hst as (
	select
	customer_id,
	order_date as PRV_order_date,
	lead (order_date) over (
		partition by customer_id order by order_date
	) Letest_order_date,
	row_number() over (
		partition by customer_id order by order_date desc
	) row_num,
    round(sum(line_total),2) PRV_total_sales,
    lead(round(sum(line_total),2)) over (
		partition by customer_id order by order_date
	) Latest_total_sales
	from sales_order o
    inner join sales_line s
		on o.order_id = s.order_id
    group by 
		customer_id,
        order_date
)
select
customer_id,
PRV_order_date,
Letest_order_date,
PRV_total_sales,
Latest_total_sales
from customer_order_hst
where row_num = 2;
    
    
    
    
    
    
    
    

    
    
    
    
    
    
    