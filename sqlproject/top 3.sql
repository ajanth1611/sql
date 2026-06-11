select *from(
select category,product_name,
round(sum(sales),0) as total_sales,
rank() over(
partition by category
order by sum(sales) desc
) as rank_num
from super
group by category,product_name
) ranked_product
where rank_num <= 3;