--sales by region
select 
region,
round(sum(sales),0) as total_sales
from super
group by region
order by total_sales;
--profit by state
select 
state,
round(sum(profit),0) as total_profit
from super
group by state
order by total_profit desc
limit 10;
---profit by city
select city,
round(sum(profit),0) as total_profit
from super
group by city
order by total_profit desc
limit 10;



       