CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date DATE,
    total_amount NUMERIC(10,2)
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_name VARCHAR(100),
    quantity INT,
    price NUMERIC(10,2)
);

INSERT INTO customers (customer_name, city) VALUES
('Nguyễn Văn A', 'Hà Nội'),
('Trần Thị B', 'Đà Nẵng'),
('Lê Văn C', 'Hồ Chí Minh'),
('Phạm Thị D', 'Hà Nội'),
('Hoàng Văn E', 'Cần Thơ');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2024-12-20', 3000.00),
(2, '2025-01-05', 1500.00),
(1, '2025-02-10', 2500.00),
(3, '2025-02-15', 12000.00),
(4, '2025-03-01', 800.00);

INSERT INTO order_items (order_id, product_name, quantity, price) VALUES
(1, 'Laptop Dell', 1, 3000.00),
(2, 'Chuột Logitech', 2, 750.00),
(3, 'Bàn phím cơ', 1, 2500.00),
(4, 'iPhone 15', 1, 12000.00);

--1
SELECT 
    c.customer_name AS "Tên khách", 
    o.order_date AS "Ngày đặt hàng", 
    o.total_amount AS "Tổng tiền"
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;
--2
SELECT 
    SUM(total_amount) AS total_revenue,
    AVG(total_amount) AS average_order_value,
    MAX(total_amount) AS max_order_value,
    MIN(total_amount) AS min_order_value,
    COUNT(order_id) AS total_orders
FROM orders;
--3
SELECT 
    c.city, 
    SUM(o.total_amount) AS total_city_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.city
HAVING SUM(o.total_amount) > 10000;
--4
SELECT 
    c.customer_name, 
    o.order_date, 
    oi.product_name, 
    oi.quantity, 
    oi.price
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id;
--5
SELECT customer_name 
FROM customers 
WHERE customer_id = (
    SELECT customer_id 
    FROM orders 
    GROUP BY customer_id 
    ORDER BY SUM(total_amount) DESC 
    LIMIT 1
);
--6
SELECT city FROM customers
UNION
SELECT c.city FROM customers c JOIN orders o ON c.customer_id = o.customer_id;

SELECT city FROM customers
INTERSECT
SELECT c.city FROM customers c JOIN orders o ON c.customer_id = o.customer_id;