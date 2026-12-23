-- =====================================================
-- SQL Practice (Retail Store): Aggregate Functions
-- =====================================================
use company_db;
DROP TABLE IF EXISTS products;

CREATE TABLE products (
    product_id    INT PRIMARY KEY,
    product_name  VARCHAR(50),
    category      VARCHAR(30),
    brand         VARCHAR(30),
    price         INT,
    stock         INT,
    units_sold    INT,
    rating        DECIMAL(2,1),   -- can be NULL (not rated yet)
    discount      INT,            -- can be NULL (no discount)
    added_date    DATE
);

INSERT INTO products (product_id, product_name, category, brand, price, stock, units_sold, rating, discount, added_date) VALUES
(1,  'Smartphone X1',        'Electronics', 'Samsung',  25000, 40,  320, 4.5, 2000, '2024-01-10'),
(2,  'Smartphone Pro',       'Electronics', 'Apple',    75000, 15,  210, 4.8, NULL, '2024-02-15'),
(3,  'Laptop Air',           'Electronics', 'Dell',     55000, 25,  140, 4.4, 3000, '2023-11-20'),
(4,  'Wireless Earbuds',     'Electronics', 'Sony',     6000,  80,  560, 4.3, 500,  '2024-03-05'),
(5,  'Smart TV 43 inch',     'Electronics', 'LG',       32000, 18,  95,  4.6, NULL, '2023-12-12'),
(6,  'Running Shoes',        'Footwear',    'Nike',     5500,  60,  430, 4.4, 600,  '2024-01-25'),
(7,  'Casual Sneakers',      'Footwear',    'Adidas',   4500,  70,  380, 4.2, NULL, '2024-04-10'),
(8,  'Leather Sandals',      'Footwear',    'Bata',     1800,  90,  250, 3.9, 200,  '2023-10-18'),
(9,  'Cotton T-Shirt',       'Clothing',    'Levis',    1200,  150, 900, 4.1, NULL, '2024-02-02'),
(10, 'Denim Jeans',          'Clothing',    'Levis',    3200,  100, 610, 4.3, 400,  '2024-03-18'),
(11, 'Formal Shirt',         'Clothing',    'Raymond',  2500,  75,  340, NULL,NULL, '2024-06-21'),
(12, 'Winter Jacket',        'Clothing',    'Puma',     4800,  30,  120, 4.0, 500,  '2023-09-09'),
(13, 'Mixer Grinder',        'Appliances',  'Philips',  4200,  45,  275, 4.5, NULL, '2024-01-30'),
(14, 'Air Fryer',            'Appliances',  'Philips',  7500,  20,  180, 4.7, 800,  '2024-05-14'),
(15, 'Microwave Oven',       'Appliances',  'IFB',      12000, 22,  130, 4.3, NULL, '2023-12-28'),
(16, 'Water Purifier',       'Appliances',  'Kent',     14500, 17,  105, NULL,NULL, '2024-07-08'),
(17, 'Notebook Pack',        'Stationery',  'Classmate',350,   300, 1500,4.0, 50,   '2024-04-22'),
(18, 'Gel Pen Set',          'Stationery',  'Reynolds', 180,   400, 2100,3.8, NULL, '2024-05-30'),
(19, 'Backpack',             'Accessories', 'Wildcraft',2800,  55,  420, 4.4, 300,  '2024-02-26'),
(20, 'Smart Watch',          'Accessories', 'Noise',    3500,  65,  480, 4.1, NULL, '2024-06-03');

-- Quick check
SELECT * FROM products;


-- =====================================================
-- QUESTIONS
-- =====================================================

-- Q1.  Count the total number of products.
select count(product_name)as 'total products'from products;  

-- Q2.  Find the minimum and maximum product price.
select min(price)as 'minimum price',max(price)as 'maximum price'from products;

-- Q3.  Find the total stock and the average price of all products.
select sum(stock),avg(price)from products;

-- Q4.  Count how many products have a rating  and how many do not.
SELECT COUNT(rating) AS products_with_rating,
    COUNT(*) - COUNT(rating) AS products_without_rating
FROM products;

-- Q5.  Find the average rating of all products (observe how NULL is handled).
select avg(rating)as avg_rating from products;

-- Q6.  Find the total units sold across all products.
select sum(units_sold)as unit_sold from products;

-- Q7.  Find the total discount given.
select sum(discount)as discount from products;

-- Q8.  Count the products in the 'Electronics' category.
select count(*)as product from products where category='electronics';

-- Q9.  Find the average price of products in the 'Clothing' category.
select avg(price)as avg_price from products where category='clothing';

-- Q10. Find the highest rating among products of brand 'Philips' or 'Levis'.
select max(rating)as 'highest rating'from products where brand in('philips','levis');

-- Q11. Find the total units sold of products priced between 2000 and 10000.
select sum( units_sold)from products where price between 2000 and 10000;

-- Q12. Count the products that have no discount.
select count(product_id)'no_discount'from products where discount is null;

-- Q13. Find the total stock of products whose name contains 'Smart'.
select sum(stock)as 'total stocks' from products where product_name like '%smart%';

-- Q14. Find the earliest and latest added date for products added after '2024-01-01'.
select max(added_date)as latest,min(added_date)as earliest from products where added_date>'2020-01-01';

-- Q15. Find the total stock of products that are NOT in the 'Stationery' or 'Accessories' category.
select sum(stock)as 'total stocks'from products where category not in ('Stationery','Accessories');


-- Q16. Find the number of distinct brands and the number of distinct categories.
select count(distinct brand)as 'brands', count(distinct category)as 'categories'from products;


-- Q17. Find the total revenue: SUM(price * units_sold).
select sum(price*units_sold)as 'total revenue'from products;

-- Q18. Find the average price of products with a rating above 4.3 and stock below 50.
select avg(price)as 'average price of products'from products where rating>4.3 and stock<50;

-- Q19. Display the name and price of the most expensive product (use ORDER BY + LIMIT 1).
select product_name,price from products order by price desc limit 1;

-- Q20. Find the total units sold for the 3 cheapest products (use a subquery with ORDER BY + LIMIT, then SUM).
select product_name, units_sold as 'units sold' from products order by price asc limit 3;