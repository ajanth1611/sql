--total sales
select sum(sales) from super;
--by region
select region,
sum(sales) as total_sales
from super
group by region
order by total_sales desc;
--monthly sales
select order_date as month,
sum(sales) as monthly_sales
from super
group by month
order by monthly_sales
LIMIT 10;
--top 10 products
select product_name as product,
sum(sales) as sales
from super
group by product
order by sales
limit 10;
--montly sales
select order_date as monthly,
sum(sales) as total_sales
from super
group by monthly
order by total_sales