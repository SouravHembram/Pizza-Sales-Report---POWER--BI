use Pizza_DB
Select * from pizza_sales
select sum(total_price)as Total_Revenue from pizza_sales
select sum(total_price)/COUNT(DISTINCT order_id) as Avg_Order_value from pizza_sales
Select sum(quantity) as Total_Pizza_Sold from pizza_sales
select Count(distinct order_id) as Total_order from pizza_sales
select Cast(Cast(sum(quantity) as decimal(10,2))/
Cast(count(distinct order_id)as decimal(10,2)) as decimal(10,2)) as Avg_Pizza_Per_Order from pizza_sales

--------CHarts data calculation------------
--Daily Trend for total orders--
Select DATENAME(DW, order_date) as order_day, COUNT(DISTINCT order_id) as Total_orders 
from pizza_sales
group by DATENAME(DW, order_date)

-----Monthly trend for total orders-----

Select DATENAME(MONTH, order_date) as Month_Name, COUNT(Distinct order_id) as Total_Orders
from pizza_sales
group by DATENAME(MONTH, order_date)
order by Total_Orders desc

---------Percentage of sales by pizza category--------
Select pizza_category, sum(total_price) as Total_Sales ,sum(total_price) *100 /
(Select sum(total_price) from pizza_sales where Month(order_date)= 1 )as PCT
from pizza_sales
where Month(order_date) = 1
group by pizza_category
-------------percentage of sales by pizza size------------
Select pizza_size, Cast(sum(total_price)as decimal(10,2)) as Total_Sales ,Cast(sum(total_price) *100 /
(Select sum(total_price) from pizza_sales where datepart(quarter, order_date)=1) as decimal(10,2)) as PCT
from pizza_sales
where datepart(quarter, order_date)=1
group by pizza_size
order by PCT desc
--------------Top 5 best Sellers by revenue , total quantity and total orders---------------
select Top 5 pizza_name, sum(total_price)as Total_Revenue from pizza_sales
group by pizza_name
order by Total_Revenue desc

select Top 5 pizza_name, sum(total_price)as Total_Revenue from pizza_sales
group by pizza_name
order by Total_Revenue asc


select Top 5 pizza_name, sum(quantity)as Total_quantity from pizza_sales
group by pizza_name
order by Total_quantity desc

select top 5 pizza_name , COUNT(distinct order_id) as Total_Orders from pizza_sales
group by pizza_name
order by Total_Orders desc
