
--------Module 2 UDF - User Defined Functions



/*
"1. UDF - Definition and Usage
2. UDF Type - Scalar Value Function
3. UDF Type - Table Value Function (Multi-Statement and Inline)
4. With Options for UDF
5. Modifications in Existing UDF"
*/

--SQL Server Scalar Functions
--SQL Server Table-valued Functions
---Multi-statement table-valued functions (MSTVF)

--1. Creating a scalar function

/*
CREATE FUNCTION [schema_name.]function_name (parameter_list)
RETURNS data_type AS
BEGIN
    statements
    RETURN value
END
*/

CREATE OR ALTER FUNCTION sales.udfNeSales
(   @quantity INT,
    @list_price BIGINT,
    @discount DEC(4,2)
)
RETURNS DEC(10,2)
AS
BEGIN
	RETURN @quantity*@list_price*(1-@discount)
END


SELECT sales.udfNeSales(10,99,0.2) as [Net Sales];


SELECT 
    order_id, 
    SUM(sales.udfNeSales(quantity, list_price, discount)) as [Net Sales]
FROM 
    sales.order_items
GROUP BY 
    order_id

DROP FUNCTION sales.udfNeSales;



--SQL Server Table-valued Functions

CREATE OR ALTER FUNCTION udfProductInYear
(@my INT,
@min INT,
@max INT)
RETURNS TABLE
AS

RETURN
	 SELECT 
        *
    FROM
        production.products
    WHERE
        model_year = @my
		AND
		list_price BETWEEN @min AND @max



select * from udfProductInYear(2018,1000,3000) ORDER by list_price



CREATE OR ALTER FUNCTION udf_ProductInYear (
    @start_year INT,
    @end_year INT
)
RETURNS TABLE
AS
RETURN
    SELECT 
        product_name,
        model_year,
        list_price
    FROM
        production.products
    WHERE
        model_year BETWEEN @start_year AND @end_year

SELECT * FROM udf_ProductInYear(2018,2019)


---Multi-statement table-valued functions (MSTVF)

SELECT * FROM sales.customers
select * from sales.staffs

CREATE FUNCTION udfContacts()
    RETURNS @contacts TABLE (
        first_name VARCHAR(50),
        last_name VARCHAR(50),
        email VARCHAR(255),
        phone VARCHAR(25),
        contact_type VARCHAR(20)
    )
AS
BEGIN
    INSERT INTO @contacts
    SELECT 
        first_name, 
        last_name, 
        email, 
        phone,
        'Staff'
    FROM
        sales.staffs;

    INSERT INTO @contacts
    SELECT 
        first_name, 
        last_name, 
        email, 
        phone,
        'Customer'
    FROM
        sales.customers;
    RETURN;
END;

select * from udfContacts()


CREATE OR ALTER FUNCTION udfStoreCategoryNetSales(@s_id INT,@c_id INT)
RETURNS @StoreWise TABLE
(
Store_ID INT,
Store_Name Varchar(100),
Category_Name Varchar(100),
Total_Product INT,
Net_Sales DECIMAL(10,2)
)
AS
BEGIN
		INSERT INTO @StoreWise
		SELECT ss.store_id,ss.store_name,pc.category_name,COUNT(soi.product_id),SUM(soi.quantity*soi.list_price*(1-soi.discount))
		FROM sales.stores ss
		INNER JOIN sales.orders so ON so.store_id = ss.store_id
		INNER JOIN sales.order_items soi ON soi.order_id = so.order_id
		INNER JOIN production.products pp ON pp.product_id = soi.product_id
		INNER JOIN production.categories pc ON pc.category_id = pp.category_id
		WHERE ss.store_id=@s_id AND pc.category_id = @c_id
		GROUP BY ss.store_id,ss.store_name,pc.category_name;

		RETURN;
END;

select * from udfStoreCategoryNetSales(2,5)