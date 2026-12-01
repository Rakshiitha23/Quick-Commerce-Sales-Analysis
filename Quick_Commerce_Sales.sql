select *from sales;

#Q1 Find the total number of orders
select count(*) as Total_Orders 
from sales;

#Q2 Calculate total revenue
select sum(Order_Value) as Total_Revenue 
from sales;

#Q3 Find total sales by company
select Company, 
sum(Order_Value) as Total_Sales 
from sales 
group by Company 
order by Total_Sales desc;

#Q4 Find the top 5 cities by total sales
select City, 
sum(Order_Value) as Total_Sales 
from sales 
group by City 
order by Total_Sales desc 
limit 5;

#Q5 Find the most popular product category
select Product_Category,
count(*) as Total_Orders 
from sales 
group by Product_Category 
order by Total_Orders desc;

#Q6 Calculate average delivery time by company
select Company, 
avg(Delivery_Time_Min) as Avg_Delivery_Time 
from sales 
group by Company 
order by Avg_Delivery_Time asc;

#Q7 Find average customer ating by company
select Company, 
round(Avg(Customer_Rating),2) as Avg_Customer_Rating 
from sales 
group by Company 
order by Avg_Customer_Rating desc;

#Q8 Compare discounted and non-discounted orders
select 
Discount_Applied, 
count(*)as Total_Orders, 
sum(Order_Value)as Total_revenue,
round(Avg(Order_Value),2) as Avg_Order_Value 
from sales 
group by Discount_Applied;

#Q9 Find the top 10 highest value orders
select
 Order_ID,
 Company,
 City,
 Product_Category,
 Order_Value
 from sales 
 order by Order_Value desc 
 limit 10;

#Q10 Rank companies based on total revenue
select 
Company,
sum(Order_value) as Total_revenue,
rank() over(
  order by sum(Order_Value)desc
  ) as Revenue_Rank
from sales 
group by Company;