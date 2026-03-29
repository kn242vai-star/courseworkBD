SELECT * FROM Products;

--Товари з категоріями--
SELECT Products.name, Products.brand, Categories.category_name
FROM Products
JOIN Categories ON Products.category_id = Categories.category_id;

--Товари з постачальниками--
SELECT Products.name, Suppliers.name AS supplier
FROM Products
JOIN Suppliers ON Products.supplier_id = Suppliers.supplier_id;

--Всі замовлення--
SELECT * FROM Orders;

--Замовлення з клієнтами--
SELECT Orders.order_id, Users.name, Orders.order_date
FROM Orders
JOIN Users ON Orders.user_id = Users.user_id;

--Товари в замовленнях--
SELECT Orders.order_id, Products.name, OrderDetails.quantity
FROM OrderDetails
JOIN Products ON OrderDetails.product_id = Products.product_id
JOIN Orders ON Orders.order_id = OrderDetails.order_id;

--Загальна сума кожного замовлення--
SELECT Orders.order_id,
SUM(Products.price * OrderDetails.quantity) AS total_price
FROM OrderDetails
JOIN Products ON OrderDetails.product_id = Products.product_id
JOIN Orders ON Orders.order_id = OrderDetails.order_id
GROUP BY Orders.order_id;

--Найдорожчі парфуми--
SELECT name, price
FROM Products
ORDER BY price DESC;

--Товари дешевші за 3000--
SELECT name, price
FROM Products
WHERE price < 3000;

--Кількість товарів на складі--
SELECT name, stock
FROM Products;

--Кількість товарів у кожній категорії--
SELECT Categories.category_name,
COUNT(Products.product_id) AS product_count
FROM Products
JOIN Categories ON Products.category_id = Categories.category_id
GROUP BY Categories.category_name;

--Замовлення конкретного користувача--
SELECT *
FROM Orders
WHERE user_id = 1;

--Товари певного бренду--
SELECT *
FROM Products
WHERE brand = 'Dior';

--Найпопулярніші товари--
SELECT Products.name,
SUM(OrderDetails.quantity) AS total_sold
FROM OrderDetails
JOIN Products ON OrderDetails.product_id = Products.product_id
GROUP BY Products.name
ORDER BY total_sold DESC;

--Користувачі та їх замовлення--
SELECT Users.name, Orders.order_id
FROM Users
LEFT JOIN Orders ON Users.user_id = Orders.user_id;