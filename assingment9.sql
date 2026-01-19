use DbPrathamTraining

select * from production.brands
select * from production.categories
select * from production.products
select * from production.stocks

select * from sales.customers
select * from sales.orders
select * from sales.order_items
select * from sales.staffs
select * from sales.stores

----------------------------------------Retrieve all the products having nth highest list price.--------------------------

SELECT *
FROM production.products
WHERE list_price = (SELECT MAX(list_price) FROM production.products)
ORDER BY product_id;

SELECT 
    product_id, 
    product_name, 
    brand_id, 
    category_id, 
    model_year, 
    MAX(list_price) AS max_list_price,
FROM 
    production.products
GROUP BY 
    product_id, 
    product_name, 
    brand_id, 
    category_id, 
    model_year
ORDER BY 
    product_id;
