-- Q1: Total sales revenue by product category for each month
select d.year, d.month, p.category, SUM(f.revenue) AS total_revenue
from fact_sales f
join dim_date d ON f.date_id = d.date_id
join dim_product p ON f.product_id = p.product_id
group by d.year, d.month, p.category
order by d.year, d.month, p.category;

-- Q2: Top 2 performing stores by total revenue
select s.store_name, SUM(f.revenue) AS total_revenue
from fact_sales f
join dim_store s ON f.store_id = s.store_id
group by s.store_name
order by total_revenue DESC
limit 2;

-- Q3: Month-over-month sales trend across all stores
select d.year, d.month, SUM(f.revenue) AS monthly_sales
from fact_sales f
join dim_date d ON f.date_id = d.date_id
group by d.year, d.month
order by d.year, d.month;
