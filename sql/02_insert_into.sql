INSERT INTO customers (customer_name, signup_date, city)
VALUES
('Ali', '2023-11-10', 'Dubai'),
('Sara', '2023-12-01', 'Dubai'),
('John', '2024-01-05', 'Abu Dhabi'),
('Mariam', '2024-01-20', 'Sharjah'),
('David', '2024-02-02', 'Dubai'),
('Hana', '2024-02-15', 'Abu Dhabi'),
('Omar', '2024-03-01', 'Sharjah'),
('Layla', '2024-03-10', 'Dubai'),
('Nina', '2024-04-05', 'Dubai'),
('Adam', '2024-04-15', 'Abu Dhabi');

--This is data value insertion for table named customers.


INSERT INTO products (product_name, category, price)
VALUES
('Laptop', 'Electronics', 4000),
('Phone', 'Electronics', 2500),
('Headphones', 'Accessories', 500),
('Desk', 'Furniture', 1200),
('Chair', 'Furniture', 800),
('Monitor', 'Electronics', 1500);

--This is data value insertion for table named products.


INSERT INTO orders (customer_id, product_id, order_date, quantity, discount)
VALUES
(1, 1, '2024-01-10 10:15:00', 1, 200),
(2, 2, '2024-01-15 14:30:00', 2, 0),
(3, 3, '2024-01-20 09:45:00', 3, 50),

(1, 4, '2024-02-05 16:10:00', 1, 0),
(4, 5, '2024-02-12 11:00:00', 2, 100),
(5, 1, '2024-02-20 18:30:00', 1, 300),

(6, 2, '2024-03-03 13:25:00', 1, 0),
(7, 6, '2024-03-10 17:40:00', 2, 150),
(8, 3, '2024-03-18 20:15:00', 4, 0),

(2, 1, '2024-04-01 09:10:00', 1, 100),
(3, 5, '2024-04-08 15:45:00', 2, 0),
(9, 4, '2024-04-15 19:30:00', 1, 50),

(10, 2, '2024-05-02 12:00:00', 3, 200),
(1, 3, '2024-05-10 16:20:00', 2, 0),
(5, 6, '2024-05-22 10:50:00', 1, 100);


--This is data value insertion for table named orders which has created using the primary key of products and customers table as a foreign key (as a reference).
