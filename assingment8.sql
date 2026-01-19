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

/*se online bike store sample database and design a query that returns a table containing following columns: 
-------------brand_name, category_name, product_name, model_year, total_available_stock ------------*/

select pb.brand_name, pc.category_name, pp.product_name, pp.model_year, sum (ps.product_id*ps.quantity) as[TotalAvailableStocks]
from production.products pp
inner join production.brands pb
on pp.brand_id = pb.brand_id
inner join production.categories pc
on pp. category_id = pc.category_id
inner join production.stocks ps
on pp.product_id = ps.product_id
group by pb.brand_name, pc.category_name, pp.product_name, pp.model_year
order by model_year