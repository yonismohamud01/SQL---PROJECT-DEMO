use for_pt;

select *
from sales_orders;

select *
from sales_order_details;


select max(order_id)
from sales_order_details;
select max(order_detail_id)
from sales_order_details;

insert into sales_order_details 
(order_id, product_id, quantity, unit_price, discount_pct, discount_amount,line_subtotal, line_total, unit_cost, line_cost,line_profit)
value
(1951,5,3,540,0.05,27,1620,1593,1290,1290,303);

insert into sales_orders
(customer_id,
product_id,
employee_id,
order_date,
region_id,
payment_method,
order_status,
payment_status,
ship_date,
delivery_date,
subtotal,
order_discount_pct,
order_discount_amount,
net_sales,
tax_rate,
tax_amount,
shipping_cost,
total_amount,
total_cost,
gross_profit)
value
(1,
5,
1,
now(),
1,
'cash',
'delivered',
'paid',
now(),
now(),
1620,
0.05,
27,
1593,
0.00,
0.00,
0.00,
1593,
1290,
303);


SELECT * FROM for_pt.payments;

insert into payments
(
order_id,
customer_id,
payment_date,
payment_method,
transaction_reference,
payment_amount,
currency,
payment_status,
payment_type,
refund_amount,
created_at
)
value
(
1951,
1,
now(),
'Cash',
'FPT-PAY-0001951',
1593,
'USD',
'Completed',
'Sales',
0.00,
now()
);

SELECT * FROM for_pt.payment_details;
insert into payment_details
(payment_id,
payment_method,
payment_provider,
transaction_reference,
amount,
currency,
payment_status,
payment_date,
created_at)
value
(1951, 'Cash', 'Cash register','FPT-PAY-0001951',1593,'USD','Complated',now(),now());

select *
from sales_orders
where order_date = curdate()
and order_date < curdate() + interval 1 day;



