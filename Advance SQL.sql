use S1


/* M1
1. Variable Declaration, Initialization and Value Assignment 
2. Scope of Variable 
3. Conditional Statement: IF...ELSE 
4. Looping Statement: WHILE 
5. Table Variables 
6. Temporary Tables - Local and Global
*/

--1. Variable Declaration, Initialization and Value Assignment --

--Variable Declaration--

select * from sales.staffs
DECLARE @a INT 
DECLARE @b INT

DECLARE @c INT,@d INT
SET @c=100;

DECLARE @aa INT = 101;

DECLARE @name VARCHAR(20) = 'Pratham Modi';
PRINT @name

DECLARE @p INT =100;
DECLARE @q INT =200;
DECLARE @r INT;
SET @r = @p + @q
PRINT 'Sum is : '+ CAST(@r AS VARCHAR(10))

--Scope of Variable--
/*
1. Local
2. Globle 
find globle variable in sql server
*/




--1. MySQL--
/*
Global Variables: These are server-level system variables that affect the entire database server.  
  - Examples:
    - `@@global.max_connections`
    - `@@global.time_zone`
    - `@@global.sql_mode`
    - `@@global.event_scheduler`
  - Syntax:  
    ```sql
    SELECT @@global.max_connections;
    ```

- **Session Variables (Scoped Variables)**: These are variables specific to the current client session.  
  - Examples:
    - `@@session.time_zone`
    - `@@session.sql_mode`
    - `@@session.wait_timeout`
    - `@@session.tx_isolation`
  - Syntax:  
    ```sql
    SELECT @@session.time_zone;
    ```

- **User-Defined Variables**: These are variables you create within your session and are accessible only for that session.  
  - Examples:
    - `SET @myVar = 10;`
    - `SELECT @myVar;`
*/

--------------------------Conditional Statement: IF...ELSE
/*
1. IF
2. IF ELSE
3. IF ELSE_IF ELSE
4. NESTED IF ELSE
*/

--Syntax
-- 1. IF statement
/* IF boolean_expression   
BEGIN
    { statement_block }
END 
*/
--IF--
DECLARE @p INT =100;
DECLARE @q INT =200;
IF @p < @q
BEGIN
    PRINT 'P is minimum'
END 

--IF--
DECLARE @p INT =10011;
DECLARE @q INT =200;
IF @p > @q
BEGIN
    PRINT 'P is Maximum'
END 

--IF ELSE--

DECLARE @p INT =1000;
DECLARE @q INT =200;
IF @p > @q
BEGIN
    PRINT 'P is Maximum'
END 
ELSE
BEGIN
    PRINT 'Q is Maximum'
END 

--IF ELSE_IF ELSE--

DECLARE @age INT = 100;
DECLARE @w INT = 55;
IF @age >18
BEGIN
	IF @w>50
		begin
			print 'Yes'
		end
	else
		begin
		 print 'Under weight'
		end
END
ELSE
BEGIN
	PRINT 'Under age'
END



--. NESTED IF ELSE--

DECLARE @p INT = 90;

IF @p >70
BEGIN
	print 'A'
END
ELSE IF @p>60
BEGIN
	print 'B'
END
ELSE IF @p>50
BEGIN
	print 'C'
END
ELSE IF @p>40
BEGIN
	print 'D'
END
ELSE
BEGIN
 PRINT 'Fail'
END

----Looping Statement: WHILE--
/*
The WHILE statement is a control-flow statement that allows you to execute a statement block repeatedly as long as a specified condition is TRUE.

*/

-- Syntax--
/*
	WHILE Boolean_expression   
     { sql_statement | statement_block}

*/
DECLARE @counter INT = 101;
WHILE @counter <= 100
	BEGIN
	PRINT @counter;

	SET @counter += 10;
			
	END

	DECLARE @counter INT = 1;

DECLARE @counter INT = 1;
WHILE @counter <= 500
	BEGIN
			IF @counter%100=0
				BEGIN
					PRINT @counter;
				END
			SET @counter = @counter + 1;
	END

--BREAK--
--BREAK statement : exit the loop immediately and skip the rest of the code after it within a loop.--
DECLARE @counterr INT = 0;

WHILE @counterr <= 5
BEGIN
    SET @counterr = @counterr + 1;
    IF @counterr = 4
        BREAK;
    PRINT @counterr;
END

----CONTINUE
--CONTINUE statement – skip the current iteration of the loop immediately and continue the next one.

DECLARE @cntt INT = 0;

WHILE @cntt < 5
BEGIN
    SET @cntt = @cntt + 1;
    IF @cntt = 3
        CONTINUE;	
    PRINT @cntt;
END


--Example 1 Simple
DECLARE @model_year INT = 2018
select * from production.products where model_year = @model_year


--Example 2 Storing query result in a variable

DECLARE @product_count INT;
SET @product_count = (
    SELECT 
        COUNT(product_id) 
    FROM 
        production.products 
);
PRINT 'Total product is: '+ CAST( @product_count AS VARCHAR(20))



--Selecting a record into variables
-- Note: Execute all three query

DECLARE 
    @product_name VARCHAR(MAX),
    @list_price DECIMAL(10,2);

SELECT 
    @product_name = product_name,
    @list_price = list_price
FROM
    production.products
WHERE
    product_id = 100;

SELECT 
    @product_name AS product_name, 
    @list_price AS list_price;

--What are table variables--
--Table variables are kinds of variables that allow you to hold rows of data, which are similar to temporary tables.---
/*

-----How to declare table variables
DECLARE @table_variable_name TABLE (
    column_list
			);
*/
--Inserting data into the table variables--

DECLARE @t TABLE (pid int,pname varchar(MAX));

insert into @t
Select product_id,product_name from production.products;

select * from @t

/* 
Restrictions on table variables
1.you have to define the structure of the table variable during the declaration. Unlike a regular or temporary table, you cannot alter the structure of the table variables after they are declared.

2.statistics help the query optimizer to come up with a good query’s execution plan. Unfortunately, table variables do not contain statistics. Therefore, you should use table variables to hold a small number of rows.

3.you cannot use the table variable as an input or output parameter like other data types. However, you can return a table variable from a user-defined function

4.you cannot create non-clustered indexes for table variables. However, starting with SQL Server 2014, memory-optimized table variables are available with the introduction of the new In-Memory OLTP that allows you to add non-clustered indexes as part of table variable’s declaration.

5.if you are using a table variable with a join, you need to alias the table in order to execute the query.
For example:

SELECT
    brand_name,
    product_name,
    list_price
FROM
    brands b
INNER JOIN @product_table pt 
    ON p.brand_id = pt.brand_id;


--Creating temporary tables
--Temporary tables are tables that exist temporarily on the SQL Server.

--The temporary tables are useful for storing the immediate result sets that are accessed multiple times.
--The name of the temporary table starts with a hash symbol (#)

--Create temporary tables using SELECT INTO statement


*/
SELECT
    product_name,
    list_price
INTO #trek_products --- temporary table
FROM
    production.products
WHERE
    brand_id = 9;

--Create temporary tables using CREATE TABLE statement
	
CREATE TABLE #haro_products (
    product_name VARCHAR(MAX),
    list_price DEC(10,2)
);
INSERT INTO #haro_products
SELECT
    product_name,
    list_price
FROM 
    production.products
WHERE
    brand_id = 2;

	SELECT
    *
FROM
    #haro_products;

--Global temporary tables
--you may want to create a temporary table that is accessible across connections.
--global temporary table starts with a double hash symbol (##).

CREATE TABLE ##heller_products (
    product_name VARCHAR(MAX),
    list_price DEC(10,2)
);

INSERT INTO ##heller_products
SELECT
    product_name,
    list_price
FROM 
    production.products
WHERE
    brand_id = 3;


SELECT * FROM ##heller_products



--M2--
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


USE S1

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

----2. UDF Type - Scalar Value Function----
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

---3. UDF Type - Table Value Function (Multi-Statement and Inline)-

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


--4. With Options for UDF 5. Modifications in Existing UDF"--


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

--EXAMPLES--


------------Module 3 Stored Procedures-----------	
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


--CREATE STORE PROCDURE---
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

--DROP SP--

DROP PROCEDURE sp_Products

--CREATE SP--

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

EXEC uspFindProducts 5000

--ALTER SP--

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


---------------------------------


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

----Creating text parameters-------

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

----Creating optional parameters------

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



-------5.Cursor and its Lifecycle--------------------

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

---------------6.Dynamic SQL Queries - exec and sp_execute sql-------------------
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

------------ construct SQL
    SET @sql = N'SELECT TOP ' +  @topNStr  + 
                ' * FROM ' + @table + 
                    ' ORDER BY ' + @byColumn + ' DESC';
------- execute the SQL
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

	----Module 4 Transaction Management and Exception Handling

/*
"1. Exception Handling - Try...Catch
2. User Defined and Manual Exceptions - Raiserror, Throw
3. Error Functions and @@Error Global Variable
4. Transactions Commands (TCL)
5. Transaction Modes - Auto-commit, Implicit, Explicit
6. Nested Transactions"
*/


/*
The TRY CATCH construct allows you to gracefully handle exceptions in SQL Server. To use the TRY CATCH construct, you first place a group of Transact-SQL statements that could cause an exception in a BEGIN TRY...END TRY block as follows:

BEGIN TRY  
   -- statements that may cause exceptions
END TRY  

Then you use a BEGIN CATCH...END CATCH block immediately after the TRY block:

BEGIN CATCH  
   -- statements that handle exception
END CATCH  



The following illustrates a complete TRY CATCH construct:


BEGIN TRY  
   -- statements that may cause exceptions
END TRY 
BEGIN CATCH  
   -- statements that handle exception
END CATCH  
*/

--Multiplication--
CREATE PROC usp_multiple(
      @a DECIMAL,
	  @b DECIMAL,
	  @c DECIMAL OUTPUT
) AS
BEGIN
  BEGIN TRY 
     SET @c = @a*@b
  END TRY
  BEGIN CATCH
     SELECT 
	      ERROR_NUMBER() AS ErrorNumber  
            ,ERROR_SEVERITY() AS ErrorSeverity  
            ,ERROR_STATE() AS ErrorState  
            ,ERROR_PROCEDURE() AS ErrorProcedure  
            ,ERROR_LINE() AS ErrorLine  
            ,ERROR_MESSAGE() AS ErrorMessage;  
    END CATCH
END;
GO  

DECLARE @r DECIMAL;
EXEC usp_multiple 100,0,@r OUTPUT;
PRINT @r;

---DIVIDE--


CREATE PROC usp_divide(
      @a DECIMAL,
	  @b DECIMAL,
	  @c DECIMAL OUTPUT
) AS
BEGIN
  BEGIN TRY 
     SET @c = @a*@b
  END TRY
  BEGIN CATCH
     SELECT 
	      ERROR_NUMBER() AS ErrorNumber  
            ,ERROR_SEVERITY() AS ErrorSeverity  
            ,ERROR_STATE() AS ErrorState  
            ,ERROR_PROCEDURE() AS ErrorProcedure  
            ,ERROR_LINE() AS ErrorLine  
            ,ERROR_MESSAGE() AS ErrorMessage;  
    END CATCH
END;
GO  


DECLARE @r decimal;
EXEC usp_divide 10, 2, @r output;
PRINT @r;


DECLARE @r decimal;
EXEC usp_divide 5, 0, @r output;
PRINT @r;


select * from sales.staffs


USE S1

--Example 1: Handling an Insertion Error with Duplicate Values--
SELECT* FROM production.products
SELECT* FROM production.brands

SET IDENTITY_INSERT production.brands ON
   BEGIN TRY
     INSERT INTO production.brands(brand_id,brand_name)
	 VALUES(10,'VIVO');
	 PRINT 'Brand inserted successfully';
   END TRY
   BEGIN CATCH
     PRINT 'Error inserting brand';
	 PRINT 'Error Number : ' + CAST(ERROR_NUMBER() AS VARCHAR);
     PRINT 'Error Message: ' + ERROR_MESSAGE();
    PRINT 'Error Severity: ' + CAST(ERROR_SEVERITY() AS VARCHAR);
    PRINT 'Error State: ' + CAST(ERROR_STATE() AS VARCHAR);
   END CATCH;


-------------------------------------------
SELECT * FROM sys.messages
WHERE   message_id = 8134;
EXEC sp_addmessage 
    @msgnum = 50011, 
    @severity = 1, 
    @msgtext = 'Network Problem';

RAISERROR ( 50011,1,1)
EXEC sp_dropmessage 
    @msgnum = 50011;  

-----------------------------------------------

--SQL Server RAISERROR examples

--A) Using SQL Server RAISERROR with TRY CATCH block example

DECLARE
   @ErrorMessage  NVARCHAR(4000), 
    @ErrorSeverity INT, 
    @ErrorState    INT;
BEGIN TRY
    RAISERROR('Error occurred in the TRY block.', 0, 5);
END TRY
BEGIN CATCH 
   SELECT 
        @ErrorMessage = ERROR_MESSAGE(), 
        @ErrorSeverity = ERROR_SEVERITY(), 
        @ErrorState = ERROR_STATE();
		
		RAISERROR(@ErrorMessage, @ErrorSeverity, @ErrorState);
END CATCH;


--B) Using SQL Server RAISERROR statement with a dynamic message text example

DECLARE @MessageText NVARCHAR(100);
SET @MessageText = N'Cannot delete the sales order %s';

RAISERROR(
    @MessageText, -- Message text
    16, -- severity
    1, -- state
    N'2001' -- first argument to the message text
);



--THROW vs. RAISERROR

--B) Using THROW statement to rethrow an exception
CREATE TABLE t1(
    id int primary key
);
GO

THROW 50005, N'An error in query', 1;
BEGIN TRY
    INSERT INTO t1(id) VALUES(1);
    INSERT INTO t1(id) VALUES(2);
	 INSERT INTO t1(id) VALUES(3);
	 INSERT INTO t1(id) VALUES(4);
    --  cause error
	 	 INSERT INTO t1(id) VALUES(4);
END TRY
BEGIN CATCH
    PRINT('Raise the caught error again');
    THROW;
END CATCH



EXEC sys.sp_addmessage 
    @msgnum = 50020, 
    @severity = 16, 
    @msgtext =
    N'The order number %s cannot be deleted because it does not exist.', 
    @lang = 'us_english';   
GO

DECLARE @MessageText NVARCHAR(2048);
SET @MessageText =  FORMATMESSAGE(50020, N'1001');   

THROW 50020, @MessageText, 1; 

--Error Functions and @@Error Global Variable

/*
@@ERROR is a system function that returns the error number of the last Transact-SQL statement executed.
DECLARE @ErrorNumber INT;

UPDATE Employees SET Salary = Salary + 1000 WHERE EmployeeID = 5;

SET @ErrorNumber = @@ERROR; -- Capture the error immediately

IF @ErrorNumber <> 0
    PRINT 'Error Occurred: ' + CAST(@ErrorNumber AS VARCHAR);


	SQL Server introduced built-in error functions that provide more detailed error information.
	BEGIN TRY
    -- Code that might fail
    UPDATE Employees SET Salary = Salary / 0;  -- Intentional divide by zero error
END TRY
BEGIN CATCH
    PRINT 'Error Number: ' + CAST(ERROR_NUMBER() AS VARCHAR);
    PRINT 'Error Message: ' + ERROR_MESSAGE();
    PRINT 'Error Severity: ' + CAST(ERROR_SEVERITY() AS VARCHAR);
    PRINT 'Error State: ' + CAST(ERROR_STATE() AS VARCHAR);
    PRINT 'Error Procedure: ' + ISNULL(ERROR_PROCEDURE(), 'N/A');
    PRINT 'Error Line: ' + CAST(ERROR_LINE() AS VARCHAR);
END CATCH;

*/

--------------------------------------------------------4. Transactions Commands (TCL)---------------------------------------------------------------------------
/*
BEGIN TRANSACTION
COMMIT TRANSACTION
ROLLBACK TRANSACTION



SCOPE_IDENTITY() is a function that returns the last identity value generated for an identity column in the same scope (i.e., within the same session or transaction). This is typically used after an INSERT statement to retrieve the automatically generated value of an identity column, such as a primary key, for use in subsequent queries.

Scope: It only returns the identity value that was created in the current scope (such as a single INSERT statement or within the same stored procedure or trigger). It does not return values generated by triggers or other sessions.

Session: It works within the same session, meaning if you have multiple sessions or connections, each session will return its own last identity value.

SERIALIZABLE

SET TRANSACTION ISOLATION LEVEL command is used to define the isolation level for transactions. The isolation level determines how the transaction is isolated from other concurrent transactions and how the database manages locks on the data being accessed. This helps prevent issues like dirty reads, non-repeatable reads, and phantom reads.

exampls
1. Dept ID
2. Data Type Size All Column with multiple statemenet
3. example with insert, update, delete
*/


USE Student_Managment_System

SELECT*FROM Departments;

INSERT  INTO Departments(department_name, number_faculty)
VALUES('MECH',60)

BEGIN TRY
  BEGIN TRANSACTION;
     INSERT INTO Departments VALUES('CIVIL',60)
	 INSERT INTO Departments VALUES('CIVIL',60)
	 INSERT INTO Departments VALUES('CIVIL',60)
	 INSERT INTO Departments VALUES('CIVIL',60)

	 PRINT'Transaction Successfull'
  COMMIT TRANSACTION
END TRY

BEGIN CATCH 
   ROLLBACK TRANSACTION
     PRINT 'Transaction Failed' 
	 SELECT ERROR_MESSAGE() AS [ERROR MESSAGE];
END CATCH


/*
USE S1
select * from sales.orders order by order_id desc
select * from sales.order_items order by order_id desc
select * from production.stocks

*/
--------Atomicity (All-or-Nothing)--------
/*
Step 1: Insert a new order
Step 2: Add items to the order
Step 3: Update the stock
step 4: If any error occurs, roll back the transaction
*/

BEGIN TRY
   BEGIN TRANSACTION
      INSERT INTO sales.orders (customer_id, order_status, order_date, required_date, store_id, staff_id) --s1
      VALUES (1, 4, '2025-01-27', '2025-02-01', 13, 2);
	  DECLARE @OrderID INT = SCOPE_IDENTITY();  -- s2  
      INSERT INTO sales.order_items (order_id, item_id, product_id, quantity, list_price, discount)
      VALUES (@OrderID, 1, 3, 2, 100.00, 0.10);
	  UPDATE production.stocks --s3
      SET quantity = quantity - 2
      WHERE store_id = 1 AND product_id = 2;
   COMMIT TRANSACTION
END TRY

BEGIN CATCH
   IF @@ERROR <> 0
      BEGIN
          ROLLBACK TRANSACTION;
          PRINT 'Transaction failed, rolled back.';
          RETURN;
      END
         PRINT 'Transaction succeeded.';
         COMMIT TRANSACTION;
END CATCH

--------------------2. Consistency (Valid State)----------------------------

/*
1.Attempt to insert a product with a valid category and brand
2.The product's brand_id and category_id must exist in their respective tables
3.Consistency will be enforced by the foreign key constraints on brand_id and category_id
*/


BEGIN TRY
   BEGIN TRANSACTION
      INSERT INTO production.products (product_name, brand_id, category_id, model_year, list_price)
      VALUES ('New Product', 2, 100, 2025, 200.00);
   COMMIT TRANSACTION
END TRY

BEGIN CATCH
   IF @@ERROR <> 0
      BEGIN
         ROLLBACK TRANSACTION;
         PRINT 'Transaction failed, rolled back.';
         RETURN;
      END
END CATCH

-------3. Isolation (Preventing Concurrency Issues)-------------

/*
1. Staff 1 tries to update the stock of a product
2.Staff 2 also tries to update the same product before the first transaction is completed
3.Staff 2 will have to wait until the first transaction commits or rolls back
*/

SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;

BEGIN TRY
   BEGIN TRANSACTION
      INSERT INTO production.products values('A',23,1,2015,12345)
   COMMIT TRANSACTION
END TRY

BEGIN CATCH
   IF @@ERROR <> 0
       BEGIN
          ROLLBACK TRANSACTION;
          PRINT 'Transaction failed, rolled back.';
          RETURN;
       END
END CATCH

----4. Durability (Permanent Changes)-----

/*
Step 1: Insert an order
Step 2: Add items to the order
Step 3: Commit the transaction
Step 4: imulate a system crash here. When the system is restarted, the transaction will have already been committed and will persist in the database.
*/
BEGIN TRY
   BEGIN TRANSACTION
      INSERT INTO sales.orders (customer_id, order_status, order_date, required_date, store_id, staff_id)
      VALUES (2, 1, '2025-01-27', '2025-02-01', 2, 1);

      DECLARE @OrderID INT = SCOPE_IDENTITY();  -- Get the order_id


      INSERT INTO sales.order_items (order_id, item_id, product_id, quantity, list_price, discount)
      VALUES (@OrderID, 1, 5, 1, 150.00, 0.05);

   COMMIT TRANSACTION
      PRINT 'Transaction committed.'
END TRY


------------------------------------M5 Trigger------------------------------------------------ 
/*
1. Trigger Types - DML, DDL, Logon
2. DML Triggers Definition and Modification
3. Inserted and Deleted Table in DML Trigger
4. DDL Triggers Definition and Modification
5. Using Eventdata in DDL Triggers
6. Enable/Disable Triggers
7. InsteadOf Triggers for Complex Views
*/

-----------1. Trigger Types - DML, DDL, Logon---------

/*
SQL Server triggers are special stored procedures that are executed automatically in response to the database object, database, and server events. SQL Server provides three type of triggers:

1. Data manipulation language (DML) triggers which are invoked automatically in response to INSERT, UPDATE, and DELETE events against tables.
2. Data definition language (DDL) triggers which fire in response to CREATE, ALTER, and DROP statements. DDL triggers also fire in response to some system stored procedures that perform DDL-like operations.
3. Logon triggers which fire in response to LOGON events

*/


---------2. DML Triggers Definition and Modification-------------
---------3.Inserted and Deleted Table in DML Trigger-------------


---------4. DDL Triggers Definition and Modification---------------

/*
SQL Server DDL triggers respond to server or database events rather than to table data modifications. These events created by the Transact-SQL statement that normally starts with one of the following keywords CREATE, ALTER, DROP, GRANT, DENY, REVOKE, or UPDATE STATISTICS.
*/

/*
For example, you can write a DDL trigger to log whenever a user issues a CREATE TABLE or ALTER TABLE statement.

The DDL triggers are useful in the following cases:

-Record changes in the database schema.
-Prevent some specific changes to the database schema.
-Respond to a change in the database schema.



CREATE TRIGGER trigger_name
ON { DATABASE |  ALL SERVER}
[WITH ddl_trigger_option]
FOR {event_type | event_group }
AS {sql_statement}


trigger_name
Specify the user-defined name of trigger after the CREATE TRIGGER keywords. Note that you don’t have to specify a schema for a DDL trigger because it isn’t related to an actual database table or view.

 DATABASE | ALL SERVER
Use DATABASE if the trigger respond to database-scoped events or ALL SERVER if the trigger responds to the server-scoped events.

 ddl_trigger_option
The ddl_trigger_option specifies ENCRYPTION and/or EXECUTE AS clause. ENCRYPTION encrypts the definition of the trigger. EXECUTE AS defines the security context under which the trigger is executed.

 event_type | event_group
The event_type indicates a DDL event that causes the trigger to fire e.g., CREATE_TABLE, ALTER_TABLE, etc.

The event_group is a group of event_type event such as DDL_TABLE_EVENTS.


*/

/*
-- 5.we used the EVENTDATA() function that returns the information about server or database events. The function is only available inside DDL or logon trigger.
*/

--Eaxmples
use db_asql

CREATE TABLE index_logs (
    log_id INT IDENTITY PRIMARY KEY,
    event_data XML NOT NULL,
    changed_by SYSNAME NOT NULL
);
GO


--create a DDL trigger to track index changes and insert events data into the index_logs table:

CREATE TRIGGER trg_index_changes
ON DATABASE
FOR	
    CREATE_INDEX,
    ALTER_INDEX, 
    DROP_INDEX
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO index_logs (
        event_data,
        changed_by
    )
    VALUES (
        EVENTDATA(),
        USER
    );
END;
GO

-------------------6. Enable/Disable Triggers----------------------------------

--SQL Server DISABLE TRIGGER

--Sometimes, for the troubleshooting or data recovering purpose, you may want to disable a trigger temporarily.

/*
DISABLE TRIGGER [schema_name.][trigger_name] 
ON [object_name | DATABASE | ALL SERVER]


-First, specify the name of the schema to which the trigger belongs and the name of the trigger that you want to disable after the DISABLE TRIGGER keywords.
-Second, specify the table name or view that the trigger was bound to if the trigger is a DML trigger. Use DATABASE if the trigger is DDL database-scoped trigger, or SERVER if the trigger is DDL server-scoped trigger.

*/

--Examples

CREATE TABLE sales.members (
    member_id INT IDENTITY PRIMARY KEY,
    customer_id INT NOT NULL,
    member_level CHAR(10) NOT NULL
);



CREATE TRIGGER sales.trg_members_insert
ON sales.members
AFTER INSERT
AS
BEGIN
    PRINT 'A new member has been inserted';
END;




INSERT INTO sales.members(customer_id, member_level)
VALUES(1,'Silver');


--To disable the sales.trg_members_insert trigger, you use the following DISABLE TRIGGER statement:
DISABLE TRIGGER sales.trg_members_insert 
ON sales.members;

INSERT INTO sales.members(customer_id, member_level)
VALUES(2,'Gold');




--Disable all trigger on a table

--DISABLE TRIGGER ALL ON table_name;

CREATE TRIGGER sales.trg_members_delete
ON sales.members
AFTER DELETE
AS
BEGIN
    PRINT 'A new member has been deleted';
END;


DISABLE TRIGGER ALL ON sales.members;
LogonAuditTrigger
DISABLE TRIGGER ALL ON LogonAudit
--Disable all triggers on a database
DISABLE TRIGGER ALL ON DATABASE;



--SQL Server ENABLE TRIGGER
/*
The ENABLE TRIGGER statement allows you to enable a trigger so that the trigger can be fired whenever an event occurs.

ENABLE TRIGGER [schema_name.][trigger_name] 
ON [object_name | DATABASE | ALL SERVER]


In this syntax:

First, specify the name of the trigger that you want to enable. Optionally, you can specify the name of the schema to which the trigger belongs.
Second, specify the table to which the trigger belongs if the trigger is a DML trigger. Use DATABASE if the trigger is a DDL database-scoped trigger or ALL SERVER if the trigger is DDL server-scoped trigger.


*/


ENABLE TRIGGER sales.trg_members_insert
ON sales.members;

--Enable all triggers of a table
--ENABLE TRIGGER ALL ON table_name;


--Enable all triggers of a database
--ENABLE TRIGGER ALL ON DATABASE; 


--SQL Server View Trigger Definition

--Getting trigger definition by querying from a system view


SELECT 
    definition   
FROM 
    sys.sql_modules  
WHERE 
    object_id = OBJECT_ID('sales.trg_members_delete'); 

--Getting trigger definition using OBJECT_DEFINITION function

SELECT 
    OBJECT_DEFINITION (
        OBJECT_ID(
            'sales.trg_members_delete'
        )
    ) AS trigger_definition;



--Getting trigger definition using sp_helptext stored procedure

EXEC sp_helptext 'sales.trg_members_delete' ;

--SQL Server List All Triggers
SELECT  
    name,
    is_instead_of_trigger
FROM 
    sys.triggers  
WHERE 
    type = 'TR';

	Select * from sys.triggers

--SQL Server DROP TRIGGER


/*
The SQL Server DROP TRIGGER statement drops one or more triggers from the database. The following illustrates the syntax of the DROP TRIGGER statement that removes DML triggers:


DROP TRIGGER [ IF EXISTS ] [schema_name.]trigger_name [ ,...n ];



In this syntax:

IF EXISTS conditionally removes the trigger only when it already exists.
schema_name is the name of the schema to which the DML trigger belongs.
trigger_name is the name of the trigger that you wish to remove.



If you want to remove multiple triggers at once, you need to separate triggers by commas.

To remove one or more DDL triggers, you use the following form of the DROP TRIGGER statement:
DROP TRIGGER [ IF EXISTS ] trigger_name [ ,...n ]   
ON { DATABASE | ALL SERVER };
In this syntax:

DATABASE indicates that the scope of the DDL trigger applies to the current database.
ALL SERVER indicates the scope of the DDL trigger applies to the current server.

To remove a LOGON event trigger, you use the following syntax:
DROP TRIGGER [ IF EXISTS ] trigger_name [ ,...n ]   
ON ALL SERVER;

*/


--A) SQL Server DROP TRIGGER – drop a DML trigger example

DROP TRIGGER IF EXISTS sales.trg_member_insert;
DROP TRIGGER IF EXISTS trg_members_delete;

--B) SQL Server DROP TRIGGER – drop a DDL trigger example

DROP TRIGGER IF EXISTS trg_index_changes;

-------------7. InsteadOf Triggers for Complex Views-------------------

--An INSTEAD OF trigger is a trigger that allows you to skip an INSERT, DELETE, or UPDATE statement to a table or a view and execute other statements defined in the trigger instead. The actual insert, delete, or update operation does not occur at all.

--In other words, an INSTEAD OF trigger skips a DML statement and execute other statements.

/*
CREATE TRIGGER [schema_name.] trigger_name
ON {table_name | view_name }
INSTEAD OF {[INSERT] [,] [UPDATE] [,] [DELETE] }
AS
{sql_statements}
*/



/*
SQL Server INSTEAD OF trigger example
A typical example of using an INSTEAD OF trigger is to override an insert, update, or delete operation on a view.

Suppose, an application needs to insert new brands into the production.brands table. However, the new brands should be stored in another table called production.brand_approvals for approval before inserting into the production.brands table.

To accomplish this, you create a view called production.vw_brands for the application to insert new brands. If brands are inserted into the view, an INSTEAD OF trigger will be fired to insert brands into the production.brand_approvals table.

*/


CREATE TABLE production.brand_approvals(
    brand_id INT IDENTITY PRIMARY KEY,
    brand_name VARCHAR(255) NOT NULL
);



-- creates a new view named production.vw_brands against the production.brands and production.brand_approvals tables:

CREATE VIEW production.vw_brands 
AS
SELECT
    brand_name,
    'Approved' approval_status
FROM
    production.brands
UNION
SELECT
    brand_name,
    'Pending Approval' approval_status
FROM
    production.brand_approvals;


--Once a row is inserted into the production.vw_brands view, we need to route it to the production.brand_approvals table via the following INSTEAD OF trigger:


CREATE TRIGGER production.trg_vw_brands 
ON production.vw_brands
INSTEAD OF INSERT
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO production.brand_approvals ( 
        brand_name
    )
    SELECT
        i.brand_name
    FROM
        inserted i
    WHERE
        i.brand_name NOT IN (
            SELECT 
                brand_name
            FROM
                production.brands
        );
END


--The trigger inserts the new brand name into the production.brand_approvals if the brand name does not exist in the production.brands.

--Let’s insert a new brand into the production.vw_brands view:

INSERT INTO production.vw_brands(brand_name)
VALUES('Eddy Merckx');



SELECT
	brand_name,
	approval_status
FROM
	production.vw_brands;



SELECT 
	*
FROM 
	production.brand_approvals;

--SQL Server INSTEAD OF Trigger

--An INSTEAD OF trigger is a trigger that allows you to skip an INSERT, DELETE, or UPDATE statement to a table or a view and execute other statements defined in the trigger instead. The actual insert, delete, or update operation does not occur at all.

--In other words, an INSTEAD OF trigger skips a DML statement and execute other statements.

/*
CREATE TRIGGER [schema_name.] trigger_name
ON {table_name | view_name }
INSTEAD OF {[INSERT] [,] [UPDATE] [,] [DELETE] }
AS
{sql_statements}
*/



/*
SQL Server INSTEAD OF trigger example
A typical example of using an INSTEAD OF trigger is to override an insert, update, or delete operation on a view.

Suppose, an application needs to insert new brands into the production.brands table. However, the new brands should be stored in another table called production.brand_approvals for approval before inserting into the production.brands table.

To accomplish this, you create a view called production.vw_brands for the application to insert new brands. If brands are inserted into the view, an INSTEAD OF trigger will be fired to insert brands into the production.brand_approvals table.

*/


CREATE TABLE production.brand_approvals(
    brand_id INT IDENTITY PRIMARY KEY,
    brand_name VARCHAR(255) NOT NULL
);



-- creates a new view named production.vw_brands against the production.brands and production.brand_approvals tables:

CREATE VIEW production.vw_brands 
AS
SELECT
    brand_name,
    'Approved' approval_status
FROM
    production.brands
UNION
SELECT
    brand_name,
    'Pending Approval' approval_status
FROM
    production.brand_approvals;


--Once a row is inserted into the production.vw_brands view, we need to route it to the production.brand_approvals table via the following INSTEAD OF trigger:


CREATE TRIGGER production.trg_vw_brands 
ON production.vw_brands
INSTEAD OF INSERT
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO production.brand_approvals ( 
        brand_name
    )
    SELECT
        i.brand_name
    FROM
        inserted i
    WHERE
        i.brand_name NOT IN (
            SELECT 
                brand_name
            FROM
                production.brands
        );
END


--The trigger inserts the new brand name into the production.brand_approvals if the brand name does not exist in the production.brands.

--Let’s insert a new brand into the production.vw_brands view:

INSERT INTO production.vw_brands(brand_name)
VALUES('Eddy Merckx');



SELECT
	brand_name,
	approval_status
FROM
	production.vw_brands;



SELECT 
	*
FROM 
	production.brand_approvals;

---------Logon----------

/*
NEVER RUN THIS 
IF WE RUN THIS THE SYSTEM WILL CRASH AND WE NEED TO RE INSTALL THE HOLE SOFTWARE
SO, NEVER RUN THIS 
IT IS ONLY FOR INFORMATIONAL PURPOSE
*/


- Create a table to store logon information
CREATE TABLE LogonAudit (
    LogonTime DATETIME,
    Username NVARCHAR(100)
);

-- Create the logon trigger
CREATE TRIGGER LogonAuditTrigger
ON ALL SERVER
FOR LOGON
AS
BEGIN
    INSERT INTO LogonAudit (LogonTime, Username)
    VALUES (GETDATE(), ORIGINAL_LOGIN());
END;

select * from LogonAudit

----------------------- TO CHECK LOGIN INFO --------------

-- Create a table for logging the changes


CREATE TABLE production.product_audits(
    change_id INT IDENTITY PRIMARY KEY,
    product_id INT NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    brand_id INT NOT NULL,
    category_id INT NOT NULL,
    model_year SMALLINT NOT NULL,
    list_price DEC(10,2) NOT NULL,
    updated_at DATETIME NOT NULL,
    operation CHAR(3) NOT NULL,
    CHECK(operation = 'INS' or operation='DEL')
);

drop table production.product_audits
select * from production.product_audits
select * from production.products

SELECT * FROM production.products ORDER BY product_id DESC

INSERT INTO production.products(
    product_name, 
    brand_id, 
    category_id, 
    model_year, 
    list_price
)
VALUES (
    'Test product',
    2,
    2,
    2010,
    5999
);


DELETE FROM 
    production.products
WHERE 
    product_id = 1004;

------------ CREATING TRIGGER---------------

--   1. CREATE TRIGGER

---The CREATE TRIGGER statement allows you to create a new trigger that is fired automatically whenever an event such as INSERT, DELETE, or UPDATE occurs against a table.
/*
CREATE TRIGGER [schema_name.]trigger_name
ON table_name
AFTER  {[INSERT],[UPDATE],[DELETE]}
[NOT FOR REPLICATION]
AS
{sql_statements}

*/

select * from  production.products

CREATE TRIGGER production.trg_product_audit
ON production.products
AFTER INSERT, DELETE
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO production.product_audits(
        product_id, 
        product_name,
        brand_id,
        category_id,
        model_year,
        list_price, 
        updated_at, 
        operation
    )
    SELECT
        i.product_id,
        product_name,
        brand_id,
        category_id,
        model_year,
        i.list_price,
        GETDATE(),
        'INS'
    FROM
        inserted i
    UNION ALL
    SELECT
        d.product_id,
        product_name,
        brand_id,
        category_id,
        model_year,
        d.list_price,
        GETDATE(),
        'DEL'
    FROM
        deleted d;
END




--------------------------------------------M6 INDEX--------------------------------------------

/*
SQL Server supports two primary types of indexes:
1. Clustered Index (Controls the physical order of data)
2. Non-Clustered Index (Stores index separately and includes a pointer to the data)
*/

/*
--- Query Performance Comparison--
1. Without Index (Slow): SELECT * FROM production.products WHERE list_price = 500.00;
- If there is no index on list_price, SQL Server performs a Table Scan (checking every row).
2. With Index (Fast):SELECT * FROM production.products WHERE list_price = 500.00;
- With the IX_Products_ListPrice index, SQL Server performs an Index Seek (efficient retrieval).


--- When to Use Which Index?--
Index Type Use When
\\Clustered Index : Queries frequently search by Primary Key or need range-based retrieval
(e.g., searching by product_id).
\\Non-ClusteredIndex : Queries frequently filter data using WHERE conditions on non-PK columns
(e.g., searching products by list_price).
\\Composite NonClustered Index : Queries frequently search by multiple columns together (e.g., searching
orders by customer_id and order_date).


• Clustered Index: Controls physical order of rows. Only one per
table.
• Non-Clustered Index: Improves query performance for specific
columns without affecting row order.
• Use Both Wisely: Having the right indexes significantly boosts
SQL Server performance.

*/


/*
----1. Clustered Index Example---------
A clustered index determines the physical order of rows in a table. Since the Primary Key
(PK) constraint automatically creates a clustered index, we already have clustered indexes
on PRIMARY KEY columns.
*/
select* from production. products
---Example 1: Existing Clustered Index----
--PRIMARY KEY creates a Cluster Index

CREATE TABLE production.productss
(
product_id INT  PRIMARY KEY,
product_name VARCHAR(20) NOT NULL
)

---Example 2: Manually Creating a Clustered Index---

/*
By default, the Primary Key column (product_id) already has a clustered index.
However, if we want to create a clustered index on another column (removing the default
PK clustered index), we can do:
*/

--Drop exisiting clustered index on PRIMARY KEY if needed-----


ALTER TABLE production.productss
DROP  PRIMARY KEY 


--Create  Clustered Index on product_name --

CREATE CLUSTERED INDEX IX_products_name
ON products(product_name)


/*
---2. Non-Clustered Index Example
A non-clustered index does not affect the physical order of rows. It simply maintains an
index structure with a pointer to the actual data.
*/

----Example 1: Creating a Non-Clustered Index on list_price

CREATE NONCLUSTERED INDEX IX_product_ListPrice
ON products(list_price)














-------------------------------

CREATE TRIGGER trg_index_changes
ON DATABASE
FOR	
    CREATE_INDEX,
    ALTER_INDEX, 
    DROP_INDEX
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO index_logs (
        event_data,
        changed_by
    )
    VALUES (
        EVENTDATA(),
        USER
    );
END;
GO



CREATE NONCLUSTERED INDEX nidx_fname
ON sales.customers(first_name);
GO

CREATE NONCLUSTERED INDEX nidx_lname
ON sales.customers(last_name);
GO

exec sp_rename 'sales.customers.zip_code','pincodecode','column'

SELECT 
    *
FROM
    index_logs;

	insert into sales.customers(first_name,last_name,email) values ('A','B','C')







-----------------M7 SSMS Utilities------------

/*

1. Database Files and File Groups
2. Backup and Restore
3. Attach and Detach
4. Online and Offline
5. DB Script Generation
6. Database and File Shrink
7. SQL Server Jobs
8. User Creation and Rights Management
9. Linked Servers


*/

--------------------------------------

-----------M8   SQLCMD Utility----------------------

/*
	
"1. Connecting SQL Server using SQLCMD
2. Query Execution using SQLCMD
3. Execution of TSQL file using SQLCMD
4. Output File Generation using SQLCMD
5. DAC (Dedicated Admin Connection)"
*/

--M8 SHOULD BE PERFORMED IN CMD-------





-------------------Module 9 XQuery in SQL Server---------------------


/*
-	
"1. XML Type Data
2. Check Existence of Data within XML (@xml.exist())
3. Create an Instance of XML Data (@xml.query())
4. Get Value of an XML Tag in SQL (@xml.value())
5. Get Data as SQL Table from XML Node (@xml.nodes())
6. Modifications (Insert, Update and Delete) in XML Data (@xml.modify())"
*/


select * from sales.staffs FOR XML AUTO


DECLARE @xmlData XML
SET @xmlData = '<Books>
                   <Book>
                       <Title>SQL Server Guide</Title>
                       <Author>John Doe</Author>
                       <Price>39.99</Price>
                   </Book>
                   <Book>
                       <Title>XML for Beginners</Title>
                       <Author>Jane Doe</Author>
                       <Price>29.99</Price>
                   </Book>
               </Books>'


--2. Check Existence of Data within XML (@xml.exist())

/*
The exist() method is used to check whether a specific element or attribute exists in an XML document. It returns 1 if the element exists, otherwise 0.
*/

DECLARE @xml XML = '<Books>
						<Book>
						<Title>SQL Server </Title>
						</Book>
					</Books>'
SELECT @xml.exist('/Books/Book[Title="SQL Server Guide"]')
-- Returns 1 (True)


--3. Create an Instance of XML Data (@xml.query())

/*
The query() method is used to extract portions of an XML document. It returns the result as an XML fragment.
*/

DECLARE @xml XML = '<Books>
						<Book>
						<Title>SQL Server Guide</Title>
						<Title1>SQL Server Guide-1</Title1>

						</Book>
					</Books>'
SELECT @xml.query('/Books/Book/Title1')
-- Returns <Title>SQL Server Guide</Title>


--4. Get Value of an XML Tag in SQL (@xml.value())
/*

The value() method extracts the scalar value of an XML element or attribute. You need to specify the data type of the returned value.

*/


DECLARE @xml XML = '<Books>
						<Book>
						<Title>SQL Server Guide</Title>
						<Price>39.99</Price>
						</Book>
					</Books>'
SELECT @xml.value('(/Books/Book/Price)[1]', 'decimal(5,2)')


--5. Get Data as SQL Table from XML Node (@xml.nodes())

/*
The nodes() method is used to shred XML data into a relational format, where each node in the XML can be represented as a row in a table.
*/

DECLARE @xml XML = '<Books>
                     <Book><Title>SQL Server Guide</Title><Price>39.99</Price></Book>
                     <Book><Title>XML for Beginners</Title><Price>29.99</Price></Book>
                   </Books>'
 
SELECT T.C.value('(Title)[1]', 'VARCHAR(100)') AS Title,
       T.C.value('(Price)[1]', 'DECIMAL(5,2)') AS Price
FROM @xml.nodes('/Books/Book') AS T(C)

/*
1. T is the alias for the table (in this case, representing the XML data).
2. C represents a FOR XML PATH (or a similar XML-based method of accessing specific nodes), or it's likely an alias for a method such as nodes() used for extracting XML elements.
*/
-- Returns a table with Title and Price for each book


--6. Modifications (Insert, Update, and Delete) in XML Data (@xml.modify())

/*
The modify() method allows you to update XML data by performing insert, delete, and replace operations.
*/

--Insert
DECLARE @xml XML = '<Books><Book><Title>SQL Server Guide</Title></Book></Books>'
SET @xml.modify('insert <Price>39.99</Price> into (/Books/Book)[1]')
SELECT @xml
-- Inserts a <Price> element into the first Book node


--Update (Replace):
DECLARE @xml XML = '<Books><Book><Price>39.99</Price></Book></Books>'
SET @xml.modify('replace value of (/Books/Book/Price/text())[1] with 449.99')
SELECT @xml
-- Updates the price to 49.99

--Delete
DECLARE @xml XML = '<Books>
						<Book>
								<Price>39.99</Price>
						</Book>
					</Books>'
SET @xml.modify('delete (/Books/Book/Price)[1]')
SELECT @xml
-- Deletes the Price element from the first Book node
		

--Example

-- Step 1: Declare an XML variable and assign XML data

CREATE TABLE Bookss (
    ID INT PRIMARY KEY,
    BookDetails XML
);
INSERT INTO Bookss(ID, BookDetails)
VALUES (1,'<Book>
                <Title>SQL Server Guide</Title>
                <Author>John Doe</Author>
                <Price>39.99</Price>
           </Book>' ),
	   (2,' <Book>
                       <Title>XML for Beginners</Title>
                       <Author>Jane Doe</Author>
                       <Price>29.99</Price>
             </Book>');
select * from Bookss

SELECT ID, BookDetails.exist('/Book[Title="XML for Beginners"]') AS TitleExists 
FROM Bookss ;


SELECT BookDetails.query('/Book/Title') AS BookTitle
FROM Bookss;

SELECT id, BookDetails.value('(/Book/Price)[1]', 'decimal(5,2)') AS BookPrice
FROM Bookss;


DECLARE @NewAuthor XML = '<Author>Harshal</Author>';

UPDATE Bookss
SET BookDetails.modify('insert sql:variable("@NewAuthor") as last into (/Book/Author)[1]')
WHERE ID = 1;

DECLARE @NewAuthor XML = '<Author>Harshal</Author>';

UPDATE Bookss
SET BookDetails.modify('replace sql:variable("@NewAuthor") as last into (/Book/Author)[1]')
WHERE ID = 1;
select * from Bookss

DECLARE @id INT = 1;

UPDATE Bookss
SET BookDetails.modify('delete /Book')
WHERE ID = @id;


use db_GETBasicSql

SELECT *
FROM sales.staffs
FOR XML AUTO;

SELECT *
FROM sales.staffs
FOR JSON AUTO;
/*


Step 1: Declares an XML variable and assigns it a sample XML structure.
Step 2: Checks if a specific title exists in the XML using the exist() method.
Step 3: Retrieves the title of the first book using the query() method.
Step 4: Gets the price of the first book as a decimal using the value() method.
Step 5: Shreds the XML data into a relational format using the nodes() method.
Step 6: Inserts a new book element into the XML using the modify() method.
Step 7: Updates the price of the first book using the modify() method.
Step 8: Deletes the price element of the second book using the modify() method.

*/


/*
AFTER PERFORMING THIS MODULES YOUR ADVANCE SQL IS COMPLETED
*/



