create database Sales_analysis

use Sales_analysis

select * from Sales_data

EXEC sp_help Sales_data

-- Avg order value
select round(AVG(unitprice),2) as AOV
from sales_data

-- total sales by each category

select Category, 
round(sum(Sales),2) as total_sales
from Sales_data
group by Category

-- top 3 categories by sales

select top 3 Category, 
round(sum(Sales),2) as total_sales
from Sales_data
group by Category
order by total_sales desc

-- top 5 selling products

select top 5 Product,
ROUND(sum(sales),2) as total_sales
from Sales_data
group by Product
order by total_sales desc

-- yearly sales contribution

select year(OrderDate) as year,
round(sum(sales),2) as total_sales,
round((sum(sales) / (select sum(sales) from Sales_data) * 100),2) as sales_contribution
from sales_data
group by YEAR(OrderDate)
order by YEAR(OrderDate)

-- Year on Year sale growth

with cte as (
            select year(OrderDate) as year,
            round(sum(sales),2) as total_sales
            from sales_data
            group by year(OrderDate)
)
select *,
lag(total_sales) over(order by year) as previous_year_sales,
ROUND(
(total_sales - lag(total_sales) over(order by year)) 
/
lag(total_sales) over(order by year) * 100,2) as growth_percentage
from cte

-- Monthly sales contribution

select year(orderdate) as year,
Format(orderdate, 'MMM') as month,
round(sum(sales),2) as total_sales
from Sales_data
group by year(orderdate),
         Format(orderdate, 'MMM')
order by year(orderdate),
         Format(orderdate, 'MMM')

-- best selling month
select top 1 Format(orderdate, 'yyyy-MMM') as month,
round(sum(sales),2) as total_sales
from Sales_data
group by Format(orderdate, 'yyyy-MMM')
order by total_sales desc

-- top 5 customers by revenue

select top 5 CustomerID,
sum(sales) as total_sales
from Sales_data
group by CustomerID
order by total_sales desc

-- customers who placed more than 10 orders

select top 10 CustomerID,
count(*) as total_orders
from Sales_data
group by CustomerID
having count(*) > 10
order by total_orders desc

-- Avg discount by category

select Category,
round(AVG(discount),2) as avg_discount
from Sales_data
group by Category

-- region with the highest sales

select Region,
sum(sales) as total_sales
from Sales_data
group by Region
order by total_sales desc

-- sales made during weekends

select OrderDate, 
DATENAME(weekday, orderdate) as weekdays,
Sales
from Sales_data
where DATENAME(weekday, orderdate) in ('saturday','sunday')

-- customers who purchased from multiple categories

select CustomerID,
count(distinct Category) as category_cunt
from Sales_data
group by CustomerID
having count(distinct Category) > 1

-- Month on Month sale growth

with cte as (
            select Format(orderdate, 'yyyy-MM') as month_name,
            sum(sales) as total_sales
            from sales_data
            group by Format(orderdate, 'yyyy-MM')
)
select *,
lag(total_sales) over(order by month_name) as prev_sales,
round((total_sales - lag(total_sales) over(order by month_name)) * 100
/
lag(total_sales) over(order by month_name),2) as MOM_growth
from cte;

-----------------------------------------------------------------------------
with cte as (
            select FORMAT(orderdate, 'yyyy-MMM') as month_name,
            sum(Sales) as total_sales
            from Sales_data
            group by FORMAT(orderdate, 'yyyy-MMM')
)
select *,
lag(total_sales) over(order by month_name) as previous_month_sales,

ROUND((total_sales - lag(total_sales) over(order by month_name)) * 100
/
lag(total_sales) over(order by month_name),2) as growth_percentage
from cte

-- percentage contribution of each category to total sales

select Category,
sum(sales) as category_sales,
round(sum(sales) / (select sum(sales) from Sales_data),2) * 100 as category_percentage
from Sales_data
group by Category

--
SELECT
    Category,
    SUM(Sales) AS CategorySales,
    ROUND(
        SUM(Sales) * 100.0 /
        (SELECT SUM(Sales) FROM Sales_data),
        2
    ) AS SalesContributionPercentage
FROM Sales_data
GROUP BY Category

-- region's percentage contribution to total sales

select Region,
sum(sales) as region_sales,
ROUND(sum(sales) * 100 / (select sum(sales) from sales_data),2) as region_percentage
from Sales_data
group by Region

-- cumulative sales by month

with cte as (
            select YEAR(orderdate) as year,
                   MONTH(orderdate) as month,
                   sum(sales) as monthly_sales
            from Sales_data
            group by YEAR(orderdate),
                     MONTH(orderdate)
)
select *,
sum(monthly_sales) over(order by year, month) as cumulative_sales
from cte

-- top-selling product in each region.

with cte as (
            select region, product,
            sum(sales) as total_sales,
            ROW_NUMBER() over(partition by region order by sum(sales) desc) as rnk
            from Sales_data
            group by Region, Product
)
select * from cte where rnk like 1

-- top-selling product in each Category.

with cte as (
            select Category,
                    Product,
                    sum(sales) as total_sales,
                    ROW_NUMBER() over(partition by category order by sum(sales) desc) as rnk
            from Sales_data
            group by Category,
                     Product
)
select * from cte where rnk = 1

