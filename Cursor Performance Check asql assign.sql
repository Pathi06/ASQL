USE S1


SELECT*FROM sales.orders --order_id, order_date, shipped_data, order_status
SELECT*FROM sales.customers --customer_name
SELECT*FROM sales.staffs --staff_name
SELECT*FROM sales.stores --store_name
SELECT*FROM sales.order_items --order_amount

/*
Design a procedure to print order_id, order_date, shipped_data, order_status, customer_name, store_name, staff_name and order_amount with and 
without using cursor and check query execution cost
*/

--SP USING CURSOR--

CREATE PROCEDURE GetOrderDetails_NoCursor
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        o.order_id,
        o.order_date,
        o.shipped_date,
        o.order_status,
        c.first_name + ' ' + c.last_name AS customer_name,
        s.store_name,
        st.first_name + ' ' + st.last_name AS staff_name,
        SUM(oi.quantity * oi.list_price * (1 - oi.discount)) AS order_amount
    FROM sales.orders o
    JOIN sales.customers c ON o.customer_id = c.customer_id
    JOIN sales.stores s ON o.store_id = s.store_id
    JOIN sales.staffs st ON o.staff_id = st.staff_id
    JOIN sales.order_items oi ON o.order_id = oi.order_id
    GROUP BY o.order_id, o.order_date, o.shipped_date, o.order_status, 
             c.first_name, c.last_name, s.store_name, st.first_name, st.last_name
    ORDER BY o.order_date DESC;
END;

--WITHOUT CURSOR--

CREATE PROCEDURE GetOrderDetails_Cursor
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @order_id INT, @order_date DATE, @shipped_date DATE, @order_status NVARCHAR(50),
            @customer_name NVARCHAR(255), @store_name NVARCHAR(255), @staff_name NVARCHAR(255),
            @order_amount DECIMAL(10,2);

    -- Declare Cursor
    DECLARE order_cursor CURSOR FOR
    SELECT 
        o.order_id, o.order_date, o.shipped_date, o.order_status,
        c.first_name + ' ' + c.last_name,
        s.store_name,
        st.first_name + ' ' + st.last_name,
        SUM(oi.quantity * oi.list_price * (1 - oi.discount))
    FROM sales.orders o
    JOIN sales.customers c ON o.customer_id = c.customer_id
    JOIN sales.stores s ON o.store_id = s.store_id
    JOIN sales.staffs st ON o.staff_id = st.staff_id
    JOIN sales.order_items oi ON o.order_id = oi.order_id
    GROUP BY o.order_id, o.order_date, o.shipped_date, o.order_status, 
             c.first_name, c.last_name, s.store_name, st.first_name, st.last_name;

    OPEN order_cursor;
    FETCH NEXT FROM order_cursor INTO @order_id, @order_date, @shipped_date, 
                                    @order_status, @customer_name, @store_name, 
                                    @staff_name, @order_amount;

  
    WHILE @@FETCH_STATUS = 0
    BEGIN
        PRINT 'Order ID: ' + CAST(@order_id AS NVARCHAR(10)) + 
              ', Order Date: ' + CAST(@order_date AS NVARCHAR(20)) +
              ', Shipped Date: ' + CAST(@shipped_date AS NVARCHAR(20)) +
              ', Order Status: ' + @order_status +
              ', Customer: ' + @customer_name +
              ', Store: ' + @store_name +
              ', Staff: ' + @staff_name +
              ', Order Amount: ' + CAST(@order_amount AS NVARCHAR(20));

        FETCH NEXT FROM order_cursor INTO @order_id, @order_date, @shipped_date, 
                                        @order_status, @customer_name, @store_name, 
                                        @staff_name, @order_amount;
    END;

   
    CLOSE order_cursor;
    DEALLOCATE order_cursor;
END;
