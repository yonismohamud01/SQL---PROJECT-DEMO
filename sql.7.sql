with product_per as (
select 
	p.productname,
	abs(round(sum(s.quantity * s.unitpriceusd * (1-discountamountusd) ),1)) as total_revenue,
case
   when abs(sum(s.quantity * s.unitpriceusd * (1-discountamountusd) )) >= 10000 then "high"
   when abs(sum(s.quantity * s.unitpriceusd * (1-discountamountusd) )) >= 1000  then 'medium'
   else 'low'
end  performance
from sales s
left join products p
   on p.productid = s.productid
group by productname
order by total_revenue desc 
)
select *,
dense_rank() over (order by total_revenue desc) as rank_product
from product_per;