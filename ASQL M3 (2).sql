

--------Module 3 Stored Procedures
--Definition and Usage
/*

"1. Definition and Usage
2. Input and Output Parameters
3. Return Value from SP
4. With Options for SP
5. Cursor and its Lifecycle
6. Dynamic SQL Queries - exec and sp_executesql
7. Useful System Defined SP and Views"
*/

SELECT 
	product_name, 
	list_price
FROM 
	production.products
ORDER BY 
	product_name;

	--Note that in addition to the CREATE PROCEDURE keywords, you can use the CREATE PROC keywords to make the statement shorter.


CREATE PROC sp_Products
AS
BEGIN
	SELECT 
        product_name, 
        list_price
    FROM 
        production.products
    ORDER BY 
        product_name;
END

EXEC sp_Products

DROP PROCEDURE sp_Products


CREATE PROCEDURE uspFindProducts(@min_list_price AS DECIMAL)
AS
BEGIN
    SELECT
        product_name,
        list_price
    FROM 
        production.products
    WHERE
        list_price >= @min_list_price
    ORDER BY
        list_price;
END;
exec uspFindProducts 5000


CREATE OR ALTER PROCEDURE uspFindProductsss(@pname AS VARCHAR(MAX))
AS
BEGIN
    SELECT
        product_name,
        list_price
    FROM 
        production.products
    WHERE
        product_name = @pname
    ORDER BY
        list_price;
END;

EXEC uspFindProductsss 'Trek 820 - 2016';


CREATE OR ALTER PROCEDURE sp_FindProducts(
    @min_list_price AS DECIMAL
    ,@max_list_price AS DECIMAL
)
AS
BEGIN
    SELECT
        product_name,
        list_price
    FROM 
        production.products
    WHERE
        /*list_price >= @min_list_price AND
        list_price <= @max_list_price*/

			list_price BETWEEN @min_list_price AND @max_list_price
    ORDER BY
        list_price;
END;


exec sp_FindProducts 1500,5000

--Creating text parameters

ALTER PROCEDURE uspFindProducts(
    @min_list_price AS DECIMAL
    ,@max_list_price AS DECIMAL
    ,@name AS VARCHAR(max)
)
AS
BEGIN
    SELECT
        product_name,
        list_price
    FROM 
        production.products
    WHERE
        list_price >= @min_list_price AND
        list_price <= @max_list_price AND
        product_name LIKE '%' + @name + '%'
    ORDER BY
        list_price;
END;


EXECUTE uspFindProducts 
    @min_list_price = 900, 
    @max_list_price = 1000,
    @name = 'b';


--Creating optional parameters

/*
--When you execute the uspFindProducts stored procedure,
you must pass all three arguments corresponding to the three parameters.

--SQL Server allows you to specify default values for parameters so that when you call stored procedures,
you can skip the parameters with default values.
*/

ALTER PROCEDURE uspFindProducts(
    @min_list_price AS DECIMAL = 1000
    ,@max_list_price AS DECIMAL = 5000
    ,@name AS VARCHAR(max)
)
AS
BEGIN
    SELECT
        product_name,
        list_price
    FROM 
        production.products
    WHERE
        list_price >= @min_list_price AND
        list_price <= @max_list_price AND
        product_name LIKE '%' + @name + '%'
    ORDER BY
        list_price;
END;



EXECUTE uspFindProducts 
    @name = 'Trek';

	EXECUTE uspFindProducts 
    @min_list_price = 4000,
    @name = 'Trek';

CREATE OR ALTER PROC uspGetProductList(
    @model_year SMALLINT
) AS 
BEGIN
    DECLARE @product_list VARCHAR(MAX);

    SET @product_list = '';

    SELECT
        @product_list += product_name 
                       + CHAR(10)
    FROM 
        production.products
    WHERE
        model_year = @model_year
    ORDER BY 
        product_name;

    PRINT @product_list;
END;

EXEC uspGetProductList 2017

CREATE OR ALTER PROCEDURE uspFindProductByModel (
    @model_year SMALLINT,
    @product_count INT OUTPUT
) AS
BEGIN
    SELECT 
        product_name,
        list_price
    FROM
        production.products
    WHERE
        model_year = @model_year;

    SELECT @product_count = @@ROWCOUNT;
END;

DECLARE @count INT;

EXEC uspFindProductByModel
    @model_year = 2018,
    @product_count = @count OUTPUT;

SELECT @count AS 'Number of products found';

SELECT * FROM  sales.customers



--CURSOR

DECLARE 
    @product_name VARCHAR(MAX), 
    @list_price   DECIMAL;

DECLARE Product_Cursor CURSOR
FOR SELECT product_name,list_price FROM production.products
OPEN Product_Cursor
FETCH NEXT FROM Product_Cursor INTO  @product_name,@list_price;
WHILE @@FETCH_STATUS = 0
	 BEGIN
        PRINT @product_name + CAST(@list_price AS varchar);
        FETCH NEXT FROM Product_Cursor INTO @product_name,@list_price;
     END;
CLOSE Product_Cursor;
DEALLOCATE Product_Cursor;

DECLARE @StoreID INT = 2; 
DECLARE @ProductID INT;
DECLARE @Quantity INT;

DECLARE Stocks_Update CURSOR
FOR SELECT product_id,quantity
FROM production.stocks
WHERE store_id=@StoreID
OPEN Stocks_Update
FETCH NEXT FROM Stocks_Update INTO @ProductID,@Quantity
WHILE @@FETCH_STATUS = 0
BEGIN
	UPDATE production.stocks SET quantity=@Quantity*2
	WHERE store_id=@StoreID AND product_id=@ProductID
	FETCH NEXT FROM Stocks_Update INTO @ProductID,@Quantity
END
CLOSE Stocks_Update;
DEALLOCATE Stocks_Update;


create proc StockUpdate(
@SID int)
AS
BEGIN
DECLARE @StoreID INT = @SID; 
DECLARE @ProductID INT;
DECLARE @Quantity INT;

DECLARE Stocks_Update CURSOR
FOR SELECT product_id,quantity
FROM production.stocks
WHERE store_id=@StoreID
OPEN Stocks_Update
FETCH NEXT FROM Stocks_Update INTO @ProductID,@Quantity
WHILE @@FETCH_STATUS = 0
BEGIN
	UPDATE production.stocks SET quantity=@Quantity*2
	WHERE store_id=@StoreID AND product_id=@ProductID
	FETCH NEXT FROM Stocks_Update INTO @ProductID,@Quantity
END
CLOSE Stocks_Update;
DEALLOCATE Stocks_Update;
END

EXEC StockUpdate 2
SELECT * FROM production.stocks where store_id=2

DECLARE @ProductID INT;
DECLARE @ProductName VARCHAR(MAX);
DECLARE @TotalSales DECIMAL(18, 2);

DECLARE Sales_Reports CURSOR
FOR SELECT product_id,product_name from production.products
OPEN Sales_Reports
FETCH NEXT FROM Sales_Reports INTO @ProductID,@ProductName
WHILE @@FETCH_STATUS =0
BEGIN
	
	SELECT @TotalSales = SUM(soi.quantity*soi.list_price*(1-soi.discount))
	FROM sales.order_items soi
	WHERE soi.product_id = @ProductID

	INSERT INTO #SalesReport (product_id, product_name, total_sales)
    VALUES (@ProductID, @ProductName, ISNULL(@TotalSales, 0));
FETCH NEXT FROM Sales_Reports INTO @ProductID,@ProductName
END
CLOSE Sales_Reports
DEALLOCATE Sales_Reports


CREATE TABLE #SalesReport (product_id int, product_name varchar(max), total_sales DEC(18,2))

SELECT * FROM #SalesReport


SELECT * FROM production.products WHERE model_year=2018
and list_price>500
EXEC sp_executesql N'SELECT * FROM production.products';


DECLARE 
    @table NVARCHAR(128),
    @sql NVARCHAR(MAX);
SET @table = N'production.products';
SET @sql = N'SELECT * FROM ' + @table;
EXEC sp_executesql @sql;


CREATE OR ALTER PROC usp_query (
    @table NVARCHAR(128)
)
AS
BEGIN

    DECLARE @sql NVARCHAR(MAX);
    -- construct SQL
    SET @sql = N'SELECT * FROM ' + @table;
    -- execute the SQL
    EXEC sp_executesql @sql;
    
END;

EXEC usp_query 'production.STOCKS';



CREATE OR ALTER PROC usp_query_topn(
    @table NVARCHAR(128),
    @topN INT,
    @byColumn NVARCHAR(128)
)
AS
BEGIN
    DECLARE 
        @sql NVARCHAR(MAX),
        @topNStr NVARCHAR(MAX);

    SET @topNStr  = CAST(@topN as nvarchar(max));

    -- construct SQL
    SET @sql = N'SELECT TOP ' +  @topNStr  + 
                ' * FROM ' + @table + 
                    ' ORDER BY ' + @byColumn + ' DESC';
    -- execute the SQL
    EXEC sp_executesql @sql;
    
END;


EXEC usp_query_topn 
        'production.products',
        5, 
        'list_price';
EXEC usp_query_topn 
        'production.stocks',
        10, 
        'quantity';


EXEC sp_executesql 
N'SELECT * FROM production.products 
WHERE list_price> @listPrice AND category_id = @categoryId
ORDER BY list_price DESC', 
N'@listPrice DECIMAL(10,2), 
@categoryId INT',
@listPrice = 450,@categoryId = 1;