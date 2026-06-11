with state_sales as (
select state, 
sum(sales) as total_sales
from super
group by state
)
select * from state_sales where total_sales > 100000;