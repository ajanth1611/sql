--customer sales ranking
select customer_name,
round(sum(sales),2) as total_sales,
rank() over (
order by sum(sales/100) desc
) as sales_rank
from super
group by customer_name
order by total_sales;
--running sales total
select order_date,sales,
sum(sales) over(
order by order_date
) as running_sales
from super