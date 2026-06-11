--top selling
select 
product_name,
round(sum(sales),1) as total_sales
from super
group by product_name
order by total_sales
limit 10;
--most profit product
select 
product_name,
round(sum(profit),0) as product_profit,
count(sales) as product_bought
from super
group by product_name
order by product_profit desc ,product_bought 

limit 10;
--loss product
select 
product_name,city,
round(sum(profit),0) as total_loss
from super
group by product_name,city
having sum(profit) < 0 
limit 10;