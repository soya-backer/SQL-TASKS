-- 1. Displaying records – SELECT
-- Purpose: Retrieve all columns or selected columns from a table.
-- Solved example
-- Display all records from the products table.
SELECT * FROM products;
-- Practice Questions
-- 1. Display all records from the orders table.
select* from orders;
-- 2. Display only product name, brand and price from the products table.
select product_name,brand,price from products;
-- 3. Display only customer name, city and amount from the orders table.
select customer_name,city,amount from orders;
-- 4. Display product name, category and stock from the products table.
select product_name,category,stock from products;

-- 2. Filtering records – WHERE
-- 1. Display products that belong to the Grocery category.
select * from products where category='grocery';
-- 2. Find products manufactured by Logitech.
select* from products where brand='logitech';
-- 3. Display products with a price greater than ■2,000.
select product_name,price from products where price>2000;
-- 4. Find products with stock less than 100.
select product_name,stock from products where stock>100;
-- 5. Display orders placed by customers from Kochi.
select customer_name,city from orders where city='kochi';
-- 6. Find orders where the payment mode is UPI.
select order_id,payment_mode from orders where payment_mode='upi';
-- 7. Display orders with the status Cancelled.
select* from orders where status='cancelled';
-- 8. Find orders placed after 1st March 2025.
select* from orders where order_date>'2025-03-01';
-- 9. Display products with a rating greater than 4.2.
select product_name,rating from products where rating>4.2;
-- 10. Find orders where the quantity is greater than 2.
select* from orders where quantity>2;
-- 11. Display products with a price between ■500 and ■2,500.
select product_name,price from products where price between '500' and '2500';
-- 12. Find orders placed in January 2025.
select order_id,order_date from orders where order_date between '2025-01-01' and '2025-01-31';
select order_id,order_date from orders where year(order_date)=2025 and month(order_date)=01; 
-- 13. Display orders that are neither Cancelled nor Returned.
select* from orders where status in ('Cancelled','Returned');

-- 3. Sorting records – ORDER BY
-- 1. Display products from highest price to lowest price.
select product_name,price from products order by price desc;
-- 2. Arrange products alphabetically by product name.
select product_name from products order by product_name asc;
-- 3. Display orders from the oldest to the newest.
select* from orders order by order_date asc;
-- 4. Arrange orders based on amount, highest first.
select * from orders order by amount desc;
-- 5. Display products based on rating, highest first.
select* from products order by rating desc;
-- 6. Arrange customers alphabetically by name.
select customer_name from orders order by customer_name asc;
-- 7. Display products based on stock, lowest first.
select stock from products order by stock asc;

-- 4. Limiting records – LIMIT
-- 1. Display the 3 cheapest products.
select product_name,price from products order by price asc limit 3;
-- 2. Display the 5 products with the highest stock.
select product_name,stock from products order by stock desc limit 5;
-- 3. Display the latest 5 orders.
select* from orders order by order_date desc limit 5;
-- 4. Display the 3 orders with the highest amount.
select* from orders order by amount desc limit 3;
-- 5. Display any 5 records from the orders table.
select* from orders order by order_id limit 5;
-- 6. Find the 3 products with the lowest ratings.
select product_name,rating from products order by rating asc limit 3;


-- 5. Grouping records – GROUP BY
-- 1. Find the number of products available under each brand.
select product_name,brand from products group by brand;
-- 2. Find the average price of products in each category.

-- 3. Calculate the total stock available under each category.
-- 4. Find the highest-priced product in each category.
-- 5. Count the number of orders placed from each city.
-- 6. Find the total order amount for each payment mode.
-- 7. Count the number of orders under each status.
-- 8. Find the total quantity ordered in each category.
-- 9. Find the total amount spent by each customer.
-- 10. Find the average order amount for each city.
-- 11. Count the number of products launched in each year.
-- 12. Find the total quantity ordered by each customer.