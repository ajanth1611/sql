---view
create view sales_view as
select category,
round(sum(sales),0) as total_sales,
round(sum(profit),0) as total_profit
from super
group by category;
select *from sales_view;
--index
create index idx_order_date
on super(order_date);