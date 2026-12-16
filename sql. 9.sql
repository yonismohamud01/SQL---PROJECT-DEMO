use sales_db;

-- identify products priced above the average product price.

select 
p.product_name,
s.unit_price
from products p
left join sales_line s
  on p.product_id = s.product_id
where s.unit_price > (
   select 
   avg(s.unit_price) avg_sales
   from sales_line
   )
order by s.unit_price desc;

-- calculate total sales by month and identify months exceeding $300,000.
select
	monthname(o.order_date) month,
	round(sum(l.line_total),1) total_sales
from sales_order o
left join sales_line l
    on o.order_id = l.order_id
group by
	monthname(o.order_date)
having 
	sum(l.line_total) > 300000
order by  
	monthname(o.order_date) desc;
    
--  find customers who have never placed an order.

select 
	c.customer_id,
	c.customer_name
from customers c
left join sales_order o
  on c.customer_id = o.customer_id
where not exists(
	select 1 from sales_order o
    where o.customer_id = c.customer_id
);

-- identify orders whose total value exceeds the average order value.

SELECT
    o.order_id,
    SUM(s.line_total) AS total_sales
FROM sales_order o
LEFT JOIN sales_line s
    ON s.order_id = o.order_id
GROUP BY o.order_id
HAVING SUM(s.line_total) > (
    SELECT AVG(avg_orders.total_sales)
    FROM (
        SELECT
            order_id,
            SUM(line_total) AS total_sales
        FROM sales_line
        GROUP BY order_id
    ) AS avg_orders
);


