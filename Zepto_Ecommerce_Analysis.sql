--  Creating table
drop table if exists zepto_tb;
create table zepto_tb(
    Sku_id serial primary key,
    Category varchar(100),
    name varchar(120) not null,
    mrp numeric(8,2),
    discountPercent numeric(5,2),
    availableQuantity int,
    discountedSellingPrice numeric(8,2),
    weightInGms int,
    outOfStock boolean,
    quantity int
);

select * from zepto_tb;

--  Data exploration
--  Count of rows
select
    count(*) as number_of_values
from zepto_tb;

--  Sample data
select * from zepto_tb
limit 10;

--  Data Cleaning: null values
select * from zepto_tb
where Category is null or
    name is null or
    mrp is null or
    discountPercent is null or
    availableQuantity is null or
    discountedSellingPrice is null or
    weightInGms is null or
    outOfStock is null or
    quantity is null;

--  Product name with category
select distinct(category) as category
from zepto_tb;

--  Products in stock and out of stock
select outofstock, count(sku_id) as skucount
from zepto_tb
group by outofstock;

--  Product name with counts
select name, count(sku_id) as product_count
from zepto_tb
group by name
having count(sku_id) > 1
order by product_count desc;

-- Data cleaning with pricing
select * from zepto_tb
where mrp = 0 or discountedSellingPrice = 0;

-- MRP is in paise instead of rupees, so update the table
update zepto_tb
set mrp = mrp / 100,
    discountedSellingPrice = discountedSellingPrice / 100;

-- Delete entries which have mrp = 0 or discountedSellingPrice = 0
delete from zepto_tb
where mrp = 0 or discountedSellingPrice = 0;

-- Data analysis

-- Q1. Find the top 10 best-value products based on the discount percentage.
select name, discountpercent
from zepto_tb
order by discountpercent desc
limit 10;

-- Q2. What are the products with high MRP but out of stock?
select distinct name, outofstock, quantity, mrp
from zepto_tb
where outofstock = true
order by mrp desc;

-- Q3. Calculate estimated revenue for each category.
select Category,
    sum(availablequantity * discountedSellingPrice) as Total_revenue
from zepto_tb
group by Category
order by total_revenue desc;

-- If we do not consider stock that is not available
select Category,
    sum(availablequantity * discountedSellingPrice) as Total_revenue
from zepto_tb
group by Category, outofstock
having outofstock = false
order by total_revenue desc;

-- Q4. Find all products where MRP is greater than 500 and discount is less than 10%.
select distinct name, mrp, discountpercent
from zepto_tb
where mrp > 500 and discountpercent < 10
order by mrp desc, discountpercent desc;

-- Q5. Identify the top 5 categories offering the highest average discount percentage.
select category, round(avg(discountpercent), 2) as avg_discount
from zepto_tb
group by category
order by avg_discount desc
limit 5;

-- Q6. Find the price per gram for products above 100g and sort by best value.
select name, weightInGms, discountedSellingPrice,
    (discountedSellingPrice / weightInGms) as mrp_per_gram
from zepto_tb
where weightInGms > 100
order by mrp_per_gram asc;

-- Q7. Group the products into categories like Low, Medium, and Bulk.
select name, weightInGms,
case
    when weightInGms < 1000 then 'Low'
    when weightInGms < 5000 then 'Medium'
    else 'Bulk'
end as Category
from zepto_tb;

-- Q8. What is the total inventory weight per category?
select category, sum(weightInGms) as total_weight
from zepto_tb
group by category;
