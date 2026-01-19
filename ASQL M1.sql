/*
1. Variable Declaration, Initialization and Value Assignment 
2. Scope of Variable 
3. Conditional Statement: IF...ELSE 
4. Looping Statement: WHILE 
5. Table Variables 
6. Temporary Tables - Local and Global
*/
use db_RachitTraining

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

---------------------Scope of Variable
/*
1. Local
2. Globle 
find globle variable in sql server
*/

---------------------------Conditional Statement: IF...ELSE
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

DECLARE @p INT =100;
DECLARE @q INT =200;
IF @p < @q
BEGIN
    PRINT 'P is minimum'
END 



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

DECLARE @p INT = 500;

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


-----------------------------------Looping Statement: WHILE
/*
The WHILE statement is a control-flow statement that allows you to execute a statement block repeatedly as long as a specified condition is TRUE.

*/

-- Syntax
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

WHILE @counter <= 500
	BEGIN
			IF @counter%100=0
				BEGIN
					PRINT @counter;
				END
			SET @counter = @counter + 1;
	END


--------BREAK
--BREAK statement : exit the loop immediately and skip the rest of the code after it within a loop.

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


	-------------------What are table variables
--------Table variables are kinds of variables that allow you to hold rows of data, which are similar to temporary tables.

/*

-----How to declare table variables
DECLARE @table_variable_name TABLE (
    column_list
			);

*/
-------Inserting data into the table variables

DECLARE @t TABLE (pid int,pname varchar(MAX));

insert into @t
Select product_id,product_name from production.products;

select * from @t

/*

---Restrictions on table variables

-- you have to define the structure of the table variable during the declaration. Unlike a regular or temporary table, you cannot alter the structure of the table variables after they are declared.

-- statistics help the query optimizer to come up with a good query’s execution plan. Unfortunately, table variables do not contain statistics. Therefore, you should use table variables to hold a small number of rows.

-- you cannot use the table variable as an input or output parameter like other data types. However, you can return a table variable from a user-defined function

-- you cannot create non-clustered indexes for table variables. However, starting with SQL Server 2014, memory-optimized table variables are available with the introduction of the new In-Memory OLTP that allows you to add non-clustered indexes as part of table variable’s declaration.

-- if you are using a table variable with a join, you need to alias the table in order to execute the query.
For example:

SELECT
    brand_name,
    product_name,
    list_price
FROM
    brands b
INNER JOIN @product_table pt 
    ON p.brand_id = pt.brand_id;

*/

--Creating temporary tables
--Temporary tables are tables that exist temporarily on the SQL Server.

--The temporary tables are useful for storing the immediate result sets that are accessed multiple times.
--The name of the temporary table starts with a hash symbol (#)

--Create temporary tables using SELECT INTO statement

select * from production.products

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



