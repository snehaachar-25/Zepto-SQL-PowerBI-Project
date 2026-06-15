

Drop table if exists Zepto ;

Create table Zepto (
SKU_ID SERIAL PRIMARY KEY ,
Category VARCHAR(120),
name VARCHAR (150) NOT NULL,
mrp NUMERIC (8,2),
discountPercent NUMERIC (5,2),
availableQuantity  INTEGER,
discountedSellingPrice NUMERIC(8,2),
weightInGms INTEGE,
outOfStock
quantity

);

-- data exploration 

-- count of rows 
SELECT COUNT(*) FROM Zepto;

--sample data 
SELECT * FROM Zepto 
LIMIT 30;

--NULL VALUES 
SELECT * FROM Zepto 
WHERE name IS NULL 
OR
category IS NULL 
OR
mrp IS NULL 
OR
discountpercent IS NULL 
OR
discountedsellingprice IS NULL 
OR
weightingms IS NULL 
OR
outofstock IS NULL 
OR
quantity IS NULL;

-- different product category 
SELECT DISTINCT category 
FROM zepto 
ORDER BY category;

-- product in stock v/s out of stock 
SELECT outofstock , COUNT (SKU_ID)
FROM zepto
GROUP BY outofstock;

-- product names present multiple times 
SELECT name,
       COUNT(SKU_ID) AS "Number of SKUs"
FROM zepto
GROUP BY name
HAVING COUNT(SKU_ID) > 1
ORDER BY COUNT(SKU_ID) DESC;

--DATA CLEANING 
--PRODUCT WITH PRICE =0
SELECT * FROM Zepto 
where mrp = 0 or discountedsellingprice = 0;

DELETE FROM zepto 
where mrp =0;

--convert paise to rupees 
UPDATE zepto
SET mrp = mrp / 100.0,
    discountedsellingprice = discountedsellingprice / 100.0;

SELECT mrp, discountedsellingprice
FROM zepto;

-- BUSINESS INSIGHTS QUERIES
--1. FIND THE TOP 10 BEST VALUESS PRODUCTS BASED ON THE DISCOUNTED PERCENTAGE 

SELECT name,mrp,discountpercent from zepto 
order by discountpercent DESC
LIMIT 10;

--2. what are the products with high mrp but out of stock 
SELECT distinct name , mrp 
FROM zepto 
where outofstock = true and mrp > 300  
ORDER BY mrp desc ;

--3. Calculate estimaated revenue for each category 
SELECT category,
SUM (discountedsellingprice * availablequantity) AS total_revenue
FROM zepto 
GROUP BY category 
ORDER BY total_revenue ;


--4. FIND ALL PRODUCTS WHERE MRP IS GREATER THAN RS 500 & DISCOUNT IS LESS THAN 10%
SELECT DISTINCT name ,mrp, discountpercent
FROM zepto
WHERE mrp >500 and discountpercent < 10
ORDER BY mrp DESC, discountpercent DESC ;

--5. Identify the top 5 category offering the highest average discount is less than 10% 
SELECT  category,
ROUND(AVG (discountpercent ),2) AS avg_discount
FROM zepto 
GROUP BY CATEGORY 
ORDER BY avg_discount DESC
LIMIT 5;

--6.Find the price per gram for product above 100 g & sort by best value 
SELECT DISTINCT name,mrp, weightingms, discountedsellingprice ,
ROUND(discountedsellingprice/weightingms,2) as price_per_gram
FROM zepto 
WHERE weightingms >= 100
ORDER BY price_per_gram ;

--7.GROUP THE PRODUCTS INTO CATEGORY LIKE LOW, MEDIUM AND BULK
SELECT category ,
CASE WHEN weightingms < 1000 THEN' low '
     WHEN weightingms < 5000 THEN  'medium'
	 ELSE 'BULK' 
     END AS weight_category
FROM zepto ;

--8. WHAT IS THE TOTAL INVENTORY WEIGHT PER CATEGORY 
SELECT category,
SUM (availablequantity * weightingms ) AS total_weight
FROM zepto 
GROUP BY category 
ORDER BY total_weight;

--Top 5 categories with highest average discount.
SELECT
category,
AVG(discountPercent) AS avg_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC
LIMIT 5;

--Rank products based on MRP.
SELECT
name,
category,
mrp,
RANK() OVER(ORDER BY mrp DESC) AS ranking
FROM zepto;

--Rank products within each category.
SELECT
name,
category,
mrp,
DENSE_RANK() OVER(
PARTITION BY category
ORDER BY mrp DESC
) AS category_rank
FROM zepto;

--Find duplicate product names.
SELECT
name,
COUNT(*)
FROM zepto
GROUP BY name
HAVING COUNT(*) > 1;

--Find the category contributing the most products.
SELECT
category,
COUNT(*) AS total
FROM zepto
GROUP BY category
ORDER BY total DESC
LIMIT 1;

--Find premium products.Conditions:
--MRP > ₹100 & Discount < 10%
SELECT
name,
mrp/100,
discountPercent
FROM zepto
WHERE mrp > 10000
AND discountPercent < 10;


--Categorize products by price.
SELECT
name,
mrp/100,
CASE
WHEN mrp < 2000 THEN 'Budget'
WHEN mrp BETWEEN 2000 AND 5000 THEN 'Mid Range'
ELSE 'Premium'
END AS price_segment
FROM zepto;

--Categorize products by discount.
SELECT
name,
discountPercent,
CASE
WHEN discountPercent < 10 THEN 'Low'
WHEN discountPercent BETWEEN 10 AND 20 THEN 'Medium'
ELSE 'High'
END AS discount_segment
FROM zepto;


--Find the top 10 products with maximum savings.
SELECT
name,
(mrp-discountedSellingPrice)/100 AS savings
FROM zepto
ORDER BY savings DESC
LIMIT 10;




