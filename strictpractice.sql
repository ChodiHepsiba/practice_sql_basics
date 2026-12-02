-- 1. CUSTOMERS TABLE
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    age INT,
    signup_date DATE
);

-- 2. PRODUCTS TABLE
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price INT
);

-- 3. ORDERS TABLE
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 4. ORDER_ITEMS TABLE
CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- INSERT CUSTOMERS
INSERT INTO customers VALUES
(1, 'Hepsi', 'Nellore', 21, '2024-01-10'),
(2, 'Priya', 'Tirupati', 22, '2024-02-15'),
(3, 'Rahul', 'Chennai', 25, '2024-01-20'),
(4, 'Sai', 'Nellore', 23, '2024-03-05'),
(5, 'Anitha', 'Vijayawada', 24, '2024-02-28'),
(6, 'Kiran', 'Hyderabad', 26, '2024-03-12'),
(7, 'Divya', 'Nellore', 21, '2024-04-01'),
(8, 'Arjun', 'Chennai', 27, '2024-04-10'),
(9, 'Lakshmi', 'Tirupati', 28, '2024-05-02'),
(10, 'Vamsi', 'Hyderabad', 24, '2024-05-15');

-- INSERT PRODUCTS
INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 50000),
(102, 'Mobile', 'Electronics', 20000),
(103, 'Headphones', 'Electronics', 2000),
(104, 'T-Shirt', 'Fashion', 800),
(105, 'Shoes', 'Fashion', 2500),
(106, 'Book', 'Education', 500),
(107, 'Watch', 'Fashion', 5000),
(108, 'Tablet', 'Electronics', 30000);

-- INSERT ORDERS
INSERT INTO orders VALUES
(1001, 1, '2024-06-01', 52000),
(1002, 2, '2024-06-02', 20000),
(1003, 3, '2024-06-03', 3300),
(1004, 1, '2024-06-05', 2500),
(1005, 4, '2024-06-06', 50000),
(1006, 5, '2024-06-07', 800),
(1007, 6, '2024-06-08', 30000),
(1008, 7, '2024-06-10', 2000),
(1009, 8, '2024-06-11', 5500),
(1010, 2, '2024-06-12', 500);

-- INSERT ORDER ITEMS
INSERT INTO order_items VALUES
(1, 1001, 101, 1),
(2, 1001, 103, 1),
(3, 1002, 102, 1),
(4, 1003, 103, 1),
(5, 1003, 106, 2),
(6, 1004, 105, 1),
(7, 1005, 101, 1),
(8, 1006, 104, 1),
(9, 1007, 108, 1),
(10, 1008, 103, 1),
(11, 1009, 107, 1),
(12, 1010, 106, 1);



----BASICS(1-30)-SELECT , WHERE , ORDER BY
SELECT *
FROM customers;

SELECT * 
FROM orders;

SELECT *
FROM products;

SELECT *
FROM order_items;

SELECT customer_name,city
from customers;

SELECT product_name,price
from products;

SELECT *
FROM customers
WHERE city='Tirupati';


SELECT *
FROM customers
WHERE city='Nellore';

SELECT *
FROM products 
WHERE category='Electronics';

SELECT *
FROM products 
WHERE price >  1000;

SELECT *
FROM products
WHERE price< 500;

SELECT *
FROM products
WHERE price BETWEEN 500 AND 2000;

SELECT *
FROM customers
WHERE age > 30;

SELECT age
from customers;

select customer_name ,age
from customers
where age < 25;

select *
from orders
where total_amount > 5000;

select *
from products
where category='Electronics' AND price > 1000;

select *
from customers
where city='Tirupati' and age>25;

select *
from products
where price=500 or
      price=1000 or
	  price=1500;

select *
from products
where price in(500,1000,1500);

select *
from customers
where customer_name like 'a%';

select *
from products
where product_name ='Mobile';


Select *
from customers
where city <> 'Tirupati';

select *
from products
order by price desc;

select *
from products
order by price asc;

select *
from customers
order by age desc;

select *
from customers
order by customer_name asc;

select *
from products
order by price desc
limit 5;

select *
from products
order by price asc
limit 10;

select *
from customers
order by age desc
limit 3;

select *
from orders
order by order_date asc
limit 5;

select *
from products
where category='Electronics'
order by price desc;

select *
from customers
where city='Tirupati'
order by age asc;


----------AGGREGARTE + GROUP BY ----------(31-60)
select count(*)
from customers;

select count(*)
from products;

select count(*)
from orders;

select sum(price) as total_price
from products;

select avg(price) as avg_price
from products;

select max(price) as max_price_product
from products;

select min(price) as lowest_price 
from products;

select sum(total_amount) as total_amount_sum
from orders;

select avg(total_amount) as avg_total_amount 
from orders;

select city,
count(*) as total_customers
from customers
group by city;

select city,
count(*) as total_customers
from customers
group by city
order by total_customers desc;

select category,count(*) as total_products
from products
group by category
order by total_products desc;

select category, avg(price) as avg_price
from products
group by category
order by avg_price asc;


select 
