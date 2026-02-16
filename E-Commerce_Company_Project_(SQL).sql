-- createing a database for the E_Commerce_Company Projest.
create database case_study_E_Commerce_Company;  -- DDL command

-- select the database for useing all the query inside the databse. 
use case_study_E_Commerce_Company;

-- import tables using the "Table Data Import Wizerd".

-- selecting  all the tables one by one for overviewing the table data.
select * from `e-commerce-customers`;
select * from `e-commerce-orderdetails`;
select * from `e-commerce-orders`;
select * from `e-commerce-products`;

-- START DATA CLEANING.

-- renameing the ID columns for all the tables. they has some unnecessary character infront of them by defult.
-- for customers table.
alter table `e-commerce-customers`
rename column ï»¿customer_id to customer_id;
-- for orderdetails table
alter table `e-commerce-orderdetails`
rename column ï»¿order_id to order_id;
-- for orders table
alter table `e-commerce-orders`
rename column ï»¿order_id to order_id;
-- for products table.
alter table `e-commerce-products`
rename column ï»¿product_id to product_id;

-- change the data type of the order_date column in `e-commerce-orders` table.
alter table `e-commerce-orders`
modify column order_date date; 

-- 1. You can analyze all the tables by describing their contents.(Task: Describe the Tables:)
desc `e-commerce-customers`;
desc `e-commerce-orderdetails`;
desc `e-commerce-orders`;
desc `e-commerce-products`;

-- 2. Identify the top 3 cities with the highest number of customers to determine key markets for targeted marketing and logistic optimization.
select location, count(*) as Total_customars
from `e-commerce-customers`
group by location
order by count(*) desc
limit 3;      -- this cities must be focused as a part of marketing strategies

-- 3. Determine the distribution of customers by the number of orders placed. This insight will help in segmenting customers into one-time buyers, 
--    occasional shoppers, and regular customers for tailored marketing strategies.
with cte_t as(select customer_id, count(*) as total_orders 
from `e-commerce-orders`
group by customer_id)
select *,
case when total_orders = 1 then "One_Time_buyer."
when total_orders between 2 and 4 then "Occasional Shoppers."
else  'Regular customers.' end as Cust_Segmentation
from cte_t
;

-- 4. As per the Engagement Depth Analysis question, What is the trend of the number of customers v/s number of orders?
with cte_t as(select customer_id, count(*) as total_orders 
from `e-commerce-orders`
group by customer_id)
select total_orders,count(*) Total_customers
from cte_t
group by total_orders
order by total_orders
;       -- as the no of total order increases the no of customers decreases.

-- 5. As per the Engagement Depth Analysis question, Which customers category does the company experiences the most?
-- Ans:- "Occasional Shoppers."

-- 6. Identify products where the average purchase quantity per order is 2 but with a high total revenue, suggesting premium product trends.
select product_id,
avg(quantity) as AvgQuantity,
sum(quantity*price_per_unit) as TotalRevenue
from `e-commerce-orderdetails`
group by product_id
having avg(quantity) = 2
order by sum(quantity*price_per_unit) desc
;

-- 7. Among products with an average purchase quantity of two, which ones exhibit the highest total revenue?
-- Ans:- product_id 1.
 
-- 8. For each product category, calculate the unique number of customers purchasing from it. This will help understand 
--    which categories have wider appeal across the customer base.
select p.category as category,
count(distinct(o.customer_id)) as unique_customers
from `e-commerce-products` p join `e-commerce-orderdetails` od
on p.product_id = od.product_id
join `e-commerce-orders` o
on od.order_id = o.order_id
group by p.category
order by unique_customers desc;

-- 9. As per the last question, Which product category needs more focus as it is in high demand among the customers?
-- Ans:- Electronics

-- 10. Analyze the month-on-month percentage change in total sales to identify growth trends.
with cte_d as (select date_format(order_date,"%Y-%m") as Month,
sum(total_amount) as TotalSales,
lag(sum(total_amount)) over(order by date_format(order_date,"%Y-%m")) as previous_sales
from `e-commerce-orders`
group by date_format(order_date,"%Y-%m")
order by date_format(order_date,"%Y-%m"))
select Month,TotalSales,
round(((TotalSales - previous_sales)/previous_sales)*100,2) as PercentChange
from cte_d
;

-- 11. As per Sales Trend Analysis question, During which month did the sales experience the largest decline?
-- Ans:- Feb-2024.
with cte_d as (select date_format(order_date,"%Y-%m") as Month,
sum(total_amount) as TotalSales,
lag(sum(total_amount)) over(order by date_format(order_date,"%Y-%m")) as previous_sales
from `e-commerce-orders`
group by date_format(order_date,"%Y-%m")
order by date_format(order_date,"%Y-%m"))
select Month,TotalSales,
round(((TotalSales - previous_sales)/previous_sales)*100,2) as PercentChange
from cte_d
order by PercentChange
;

-- 12. As per Sales Trend Analysis question, What could be inferred about the sales trend from March to August?
-- Ans:- Sales fluctuated with no clear trend

-- 13. Examine how the average order value changes month-on-month. Insights can guide pricing and promotional strategies to enhance order value.
with cte_m as (select date_format(order_date,"%Y-%m") as Month,
round(avg(total_amount),2) as AvgOrderValue,
round(lag(avg(total_amount)) over(order by date_format(order_date,"%Y-%m")),2) as p_v
from `e-commerce-orders`
group by date_format(order_date,"%Y-%m")
order by date_format(order_date,"%Y-%m"))
select Month,AvgOrderValue,
(AvgOrderValue - p_v) as ChangeInValue
from cte_m
order by ChangeInValue desc;

-- 14. As per last question, Which month has the highest change in the average order value?
-- Ans:- December-2023.

-- 15. Based on sales data, identify products with the fastest turnover rates, suggesting high demand and the need for frequent restocking.
select product_id,
count(*) as SalesFrequency
from `e-commerce-orderdetails`
group by product_id
order by SalesFrequency desc
limit 5;

-- 16. As per last question, Which product_id has the highest turnover rates and needs to be restocked frequently?
-- Ans:- product_id 7.

-- 17. List products purchased by less than 40% of the customer base, indicating potential mismatches between inventory and customer interest.
select p.product_id,p.name,
count(distinct(c.customer_id)) as UniqueCustomerCount
from `e-commerce-products` p join `e-commerce-orderdetails` od
on p.product_id = od.product_id
join `e-commerce-orders` o 
on o.order_id = od.order_id
join `e-commerce-customers` c
on c.customer_id = o.customer_id
group by p.product_id,p.name
having UniqueCustomerCount < 40;

-- 18. Why might certain products have purchase rates below 40% of the total customer base?
-- Ans:- poor visibility on the platfrom.

-- 19. What could be a strategic action to improve the sales of these underperforming products?
-- Ans:- Implement targeted marketing campaigns to raise awareness and interest.

-- 20. Evaluate the month-on-month growth rate in the customer base to understand the effectiveness of marketing campaigns and market expansion efforts.
with cte_fd as (select customer_id,
min(date_format(order_date,"%Y-%m")) as FirstPurchaseMonth
from `e-commerce-orders`
group by customer_id)
select FirstPurchaseMonth,
count(*) as TotalNewCustomers
from cte_fd
group by FirstPurchaseMonth
order by FirstPurchaseMonth
;

-- 21. As per last question, What can be inferred about the growth trend in the customer base from the result table?
-- Ans:- It is downward trend which implies the marketing campaign are not much effective.

-- 22. Identify the months with the highest sales volume, aiding in planning for stock levels, marketing efforts, 
--     and staffing in anticipation of peak demand periods.
select date_format(order_date,"%Y-%m") as Month,
sum(total_amount) as TotalSales
from `e-commerce-orders`
group by date_format(order_date,"%Y-%m")
order by TotalSales desc
;

-- 23. As per last question, Which months will require major restocking of product and increased staffs?
-- Ans:- September and December.