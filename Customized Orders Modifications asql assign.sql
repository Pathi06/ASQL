USE S1

SELECT*FROM sales.customers
SELECT*FROM sales.orders
SELECT*FROM sales.order_items
SELECT*FROM production.products
SELECT*FROM production.brands
SELECT*FROM production.categories


/*
User sample database (online bike store) and design an instead of DML trigger to update order data using view.
View of order data should have following columns:
Order_id, order_date, required_date, shipped_date, order_status, item_id, brand_name, category_name, product_name, list_price, quantity, discount, customer_name, phone, email, customer_address

--Update should be possible on following columns only:
shipped_date, order_status, product_name, quantity, discount, phone, email, customer_address
*/

--creating a view--
CREATE VIEW OrderDetailsView AS
SELECT 
    o.order_id,
    o.order_date,
    o.required_date,
    o.shipped_date,
    o.order_status,
    oi.item_id,
    b.brand_name,
    c.category_name,
    p.product_name,
    p.list_price,
    oi.quantity,
    oi.discount,
    cu.first_name + ''+cu.last_name AS[Customer Name],
    cu.phone,
    cu.email,
    cu.street +''+cu.city+''+cu.state AS[Customer Address]
FROM sales.orders o
JOIN sales.order_items oi ON o.order_id = oi.order_id
JOIN production.products p ON oi.product_id = p.product_id
JOIN production.brands b ON p.brand_id = b.brand_id
JOIN production.categories c ON p.category_id = c.category_id
JOIN sales.customers cu ON o.customer_id = cu.customer_id;


--creating a trigger--n
----


CREATE TRIGGER trg_UpdateOrderDetails
ON OrderDetailsView
INSTEAD OF UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Update shipped_date & order_status in sales.orders
    IF UPDATE(shipped_date) OR UPDATE(order_status)
    BEGIN
        UPDATE sales.orders
        SET 
            shipped_date = COALESCE(i.shipped_date, orders.shipped_date),
            order_status = COALESCE(i.order_status, orders.order_status)
        FROM sales.orders
        INNER JOIN inserted i ON orders.order_id = i.order_id;
    END;

    -- Update product_name in production.products
    IF UPDATE(product_name)
    BEGIN
        UPDATE production.products
        SET product_name = i.product_name
        FROM production.products
        INNER JOIN sales.order_items oi ON products.product_id = oi.product_id
        INNER JOIN inserted i ON oi.item_id = i.item_id;
    END;

    -- Update quantity & discount in sales.order_items
    IF UPDATE(quantity) OR UPDATE(discount)
    BEGIN
        UPDATE sales.order_items
        SET 
            quantity = COALESCE(i.quantity, order_items.quantity),
            discount = COALESCE(i.discount, order_items.discount)
        FROM sales.order_items
        INNER JOIN inserted i ON order_items.item_id = i.item_id;
    END


    -- Update phone, email, customer_address in sales.customers
    IF UPDATE(phone) OR UPDATE(email) OR UPDATE([Customer Address])
    BEGIN
        UPDATE sales.customers
        SET 
            phone = COALESCE(i.phone, customers.phone),
            email = COALESCE(i.email, customers.email),
            Customer_Address = COALESCE(i.[Customer Address], customers.address)
        FROM sales.customers
        INNER JOIN sales.orders o ON customers.customer_id = o.customer_id
        INNER JOIN inserted i ON o.order_id = i.order_id;
    END
END

