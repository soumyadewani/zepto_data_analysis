create database Inventory;
use Inventory;
select * from purchases
limit 5;
create database zepto;
use zepto;
select sku_id from zepto_v2;
select * from zepto_v2 limit 100;
select count(*) from zepto_v2;

select distinct Category from zepto_v2 order by Category;
select outOfStock ,  count(*) from zepto_v2 group by outOfStock;
select count(*), name from zepto_v2 group by name having count(*)>1 order by count(*) desc; 
-- ---- data cleaning
select * from zepto_v2 where mrp=0;
SET SQL_SAFE_UPDATES = 0;
delete from zepto_v2 where mrp=0;

update zepto_v2 set mrp=mrp/100.0 , discountedSellingPrice=discountedSellingPrice/100.0;
select * from zepto_v2 limit 100;
-- important insights
-- top 10 bext value product 
select distinct name, discountPercent from zepto_v2 order by discountPercent desc limit 10;
-- products that are high price and out of stock
select distinct name,mrp, outofstock from zepto_v2 where outofstock=true and mrp>300 order by mrp desc;
-- category by reveneu
select category , sum(discountedSellingPrice *availableQuantity) as total_rev from zepto_v2 
group by category 
order by total_rev desc;
-- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%.
select distinct name, mrp ,discountPercent from zepto_v2 where mrp >500 and discountPercent <10 ORDER BY mrp DESC, discountPercent DESC;
-- Q5. Identify the top 5 categories offering the highest average discount percentage.
SELECT category, avg(discountPercent) as avg_dis from zepto_v2 group by category order by avg_dis ;
-- Q6. Find the price per gram for products above 100g and sort by best value.
SELECT DISTINCT name, weightInGms, discountedSellingPrice,
ROUND(discountedSellingPrice/weightInGms,2) AS price_per_gram
FROM zepto_v2
WHERE weightInGms >= 100
ORDER BY price_per_gram;
--  --Q7.Group the products into categories like Low, Medium, Bulk.
SELECT DISTINCT name, weightInGms,
CASE WHEN weightInGms < 1000 THEN 'Low'
	WHEN weightInGms < 5000 THEN 'Medium'
	ELSE 'Bulk'
	END AS weight_category
FROM zepto_v2;
-- --Q8.What is the Total Inventory Weight Per Category 
SELECT category,
SUM(weightInGms * availableQuantity) AS total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight;