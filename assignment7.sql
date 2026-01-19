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

--Use online bike store sample database and design a query that returns a table containing following columns: 

--order_id, customer_name, order_date, shipped_date, store_name, staff_name, final_order_amount ----

select 
so.order_id,
sc.first_name+' '+sc.last_name as[CustomerName],
so.order_date, 
so.shipped_date, 
ss.store_name,
s1.first_name+' '+s1.last_name as [StaffName],
sum ((quantity*list_price) )  as [FinalOrderAmount]
from 
sales.orders so
inner join 
sales.order_items soi
on 
so.order_id = soi.order_id
inner join 
sales.customers sc
on 
so.customer_id = sc.customer_id
inner join 
sales.stores ss
on 
so.store_id = ss.store_id
inner join
sales.staffs s1
on 
so.staff_id = s1.staff_id
group by 
so.order_id,
sc.first_name,sc.last_name,
so.order_date, 
so.shipped_date,
ss.store_name, 
s1.first_name,s1.last_name
order by order_id
