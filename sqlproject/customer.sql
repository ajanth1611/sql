-- Top Customers
SELECT
    customer_name,
    SUM(sales) AS total_spending
FROM super
group by customer_name
order by total_spending
limit 10;
-- Customer Order Count
SELECT
    customer_name,
    COUNT(order_id) AS total_orders
FROM super
GROUP BY customer_name
ORDER BY total_orders DESC
limit 10;
-- Average Customer Purchase
SELECT
    customer_name,
    AVG(sales) AS avg_purchase
FROM super
GROUP BY customer_name
ORDER BY avg_purchase DESC;
-- Customers With High Purchases
select 
customer_name,sales
from super
where sales > (select avg(sales) from super);
