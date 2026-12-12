-- Exploring the dataset
SELECT * 
FROM bigquery-public-data.thelook_ecommerce.products
LIMIT 10;

-- How many products do we have in the catalogue?

SELECT DISTINCT category AS unique_category
FROM bigquery-public-data.thelook_ecommerce.products;

-- How many unique product?
SELECT COUNT(DISTINCT Category) AS total_category
FROM `bigquery-public-data.thelook_ecommerce.products`;

--Which 10 products have the highest retail prices in our store? I want to see their names, categories, brands and prices.

SELECT name, category, brand, retail_price, cost
FROM `bigquery-public-data.thelook_ecommerce.products`
ORDER BY retail_price DESC
LIMIT 10 ;

--how many products belong to each category and the average retail price of products in each category.

SELECT
  category, 
  COUNT(*) AS total_products, 
  ROUND(AVG(retail_price),2) AS avg_price, 

  FROM `bigquery-public-data.thelook_ecommerce.products` 

  GROUP BY category
  ORDER BY total_products;

--Identify product categories that contain more than 500 products. Show me each category and its total number of products, starting with the largest.

SELECT 
  category, 
  COUNT(*) AS total_products

FROM `bigquery-public-data.thelook_ecommerce.products` 
GROUP BY category -- So this will list all the products, and count how many of each product. 
HAVING total_products > 500
ORDER BY total_products DESC ;

--The product name, category, and actual sale price for the first 20 matching sales records.

SELECT 
  p.name, 
  ROUND (sale_price ,2) AS round_sale_price


FROM `bigquery-public-data.thelook_ecommerce.products` AS p 

JOIN `bigquery-public-data.thelook_ecommerce.order_items` AS oi 

ON p.id = oi.product_id

LIMIT 20;

--Show me the product name, brand, listed retail price and actual sale price for 15 order items. I want to compare our listed prices with the prices customers actually paid.

SELECT 
  p.name,
  p.brand,
  ROUND (p.retail_price, 2) AS rounded_retail_price,
  ROUND (oi.sale_price, 2) AS rounded_sale_price

FROM `bigquery-public-data.thelook_ecommerce.products` AS p 

JOIN `bigquery-public-data.thelook_ecommerce.order_items` AS oi 

ON p.id = oi.product_id

LIMIT 15;

--Which products in our catalogue have never appeared in any customer order? I want to identify products that may need further investigation?"

SELECT 
  p.id, 
  p.category, 
  oi.id AS order_item_id


FROM `bigquery-public-data.thelook_ecommerce.products` AS p 
LEFT JOIN `bigquery-public-data.thelook_ecommerce.order_items` AS oi 

ON p.id = oi.product_id

WHERE oi.id IS NULL;


--Which product categories contain the highest number of products that have never appeared in any order-item record?

SELECT 
  p.category,
  COUNT(*) AS products_without_orders

FROM `bigquery-public-data.thelook_ecommerce.products` AS p 
LEFT JOIN `bigquery-public-data.thelook_ecommerce.order_items` AS oi 

ON p.id = oi.product_id

WHERE oi.id IS NULL 

GROUP BY p.category

ORDER BY products_without_orders DESC;

--Compare the number of order items associated with Men's and Women's products across different categories. Which department performs better in each category?""

SELECT 
  p.category,
  p.department, 
  COUNT(oi.id) AS ordered_items


FROM `bigquery-public-data.thelook_ecommerce.products` AS p 
INNER JOIN `bigquery-public-data.thelook_ecommerce.order_items` AS oi 

ON p.id = oi.product_id

GROUP BY p.category, p.department

ORDER BY p.category ASC, ordered_items DESC;


-- Department that generated most revenue per category

SELECT
  p.category, 
  p.department, 
  ROUND(SUM(oi.sale_price) ,2) as total_sale_price


FROM `bigquery-public-data.thelook_ecommerce.products` AS p 
INNER JOIN `bigquery-public-data.thelook_ecommerce.order_items` AS oi 

ON p.id = oi.product_id

GROUP BY 
  p.category, 
  p.department

ORDER BY 
  p.category,
  total_sale_price DESC;

-- How much sales value is associated with completed orders each month?

SELECT 

  DATE_TRUNC (DATE(o.created_at), MONTH) AS order_month, 
  ROUND(SUM(oi.sale_price ), 2) AS monthly_sale_value

 
FROM `bigquery-public-data.thelook_ecommerce.orders` AS o
INNER JOIN `bigquery-public-data.thelook_ecommerce.order_items` AS oi 

ON o.order_id = oi.order_id

WHERE o.status = 'Complete'

GROUP BY order_month

ORDER BY order_month ASC;

-- Let's do the same monthly sales, but with man and women 

SELECT 

  DATE_TRUNC (DATE(o.created_at), MONTH) AS order_month, 
  p.department,
  ROUND(SUM(oi.sale_price ), 2) AS monthly_sale_value

 
FROM `bigquery-public-data.thelook_ecommerce.orders` AS o
INNER JOIN `bigquery-public-data.thelook_ecommerce.order_items` AS oi 

ON o.order_id = oi.order_id

INNER JOIN bigquery-public-data.thelook_ecommerce.products AS p
ON p.id = oi.product_id

WHERE o.status = 'Complete'

GROUP BY order_month, p.department

ORDER BY order_month ASC





