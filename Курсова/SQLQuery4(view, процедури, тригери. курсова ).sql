--view--
--Дорогі парфуми--
GO
CREATE VIEW ExpensivePerfumes AS
SELECT name, brand, price
FROM Products
WHERE price > 3500;
GO
SELECT * FROM ExpensivePerfumes;

--Товари з категоріями--
GO
CREATE VIEW ProductsWithCategory AS
SELECT Products.name,
Products.brand,
Products.price,
Categories.category_name
FROM Products
JOIN Categories ON Products.category_id = Categories.category_id;
GO
SELECT * FROM ProductsWithCategory;

--Замовлення з клієнтами--
GO
CREATE VIEW OrdersWithUsers AS
SELECT Orders.order_id,
Users.name,
Orders.order_date,
Orders.status
FROM Orders
JOIN Users ON Orders.user_id = Users.user_id;
GO
SELECT * FROM OrdersWithUsers;

--STORED PROCEDURE--
--Пошук парфумів по бренду--
GO
CREATE PROCEDURE GetProductsByBrand
@brand VARCHAR(50)
AS
BEGIN
SELECT *
FROM Products
WHERE brand = @brand
END

EXEC GetProductsByBrand 'Dior'

--Товари по категорії--
GO
CREATE PROCEDURE GetProductsByCategory
@category INT
AS
BEGIN
SELECT *
FROM Products
WHERE category_id = @category
END

EXEC GetProductsByCategory '1'

--Замовлення користувача--
GO
CREATE PROCEDURE GetOrdersByUser
@user INT
AS
BEGIN
SELECT *
FROM Orders
WHERE user_id = @user
END

EXEC GetProductsByCategory '1'

--TRIGGER--
--Зменшення складу після замовлення--
GO
CREATE TRIGGER ReduceStock
ON OrderDetails
AFTER INSERT
AS
BEGIN
UPDATE Products
SET stock = stock - inserted.quantity
FROM inserted
WHERE Products.product_id = inserted.product_id
END
--перевірка--
SELECT * FROM Products;

INSERT INTO OrderDetails VALUES (1,1,2);

--Заборона від’ємного складу--
GO
CREATE TRIGGER CheckStock
ON Products
AFTER UPDATE
AS
BEGIN
IF EXISTS (SELECT * FROM Products WHERE stock < 0)
BEGIN
ROLLBACK TRANSACTION
PRINT 'Помилка: товару недостатньо на складі'
END
END
--перевірка--
UPDATE Products
SET stock = -5
WHERE product_id = 1;