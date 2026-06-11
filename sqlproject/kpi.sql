select 
round(sum(sales),0) as total_sales,
round(sum(profit),0) as total_profit,
count(distinct customer_id) as total_orders,
round(avg(discount),2) as avg_discount
from super;
