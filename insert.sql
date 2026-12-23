CREATE DATABASE metro_mobiles;
USE metro_mobiles;
CREATE TABLE phones (
phone_id INT PRIMARY KEY,
brand VARCHAR(30) NOT NULL,
model VARCHAR(50) NOT NULL,
price DECIMAL(10,2) NOT NULL,
stock INT DEFAULT 10
);
INSERT INTO phones (phone_id, brand, model, price, stock)
VALUES
(1, 'Samsung', 'Galaxy M14', 13999.00, 25),
(2, 'Redmi', 'Note 12', 15999.00, 18),
(4, 'Vivo', 'Y28', 12499.00, 12),
(5, 'Oppo', 'A58', 14999.00, 8),
(6, 'Apple', 'iPhone 13', 47999.00, 5);
INSERT INTO phones (phone_id, brand, model, price)
VALUES (3, 'Realme', 'Narzo 60', 17999.00);
CREATE TABLE old_stock (
item_id INT,
item_name VARCHAR(30)
);
INSERT INTO old_stock
VALUES (1, 'Phone Case'), (2, 'Screen Guard'), (3, 'Charger');
CREATE TABLE temp_list (
item_id INT,
item_name VARCHAR(30)
);
INSERT INTO temp_list
VALUES (1, 'Earphones'), (2, 'Power Bank'), (3, 'Data Cable');



















