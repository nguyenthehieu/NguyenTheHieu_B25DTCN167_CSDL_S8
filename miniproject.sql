CREATE DATABASE sale_management;
USE sale_management;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    gender ENUM('Male', 'Female'),
    date_of_birth DATE
);

CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(50) NOT NULL
);

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(150) NOT NULL,
    price DECIMAL(12,2) NOT NULL CHECK (price >= 0),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_details (
    order_id INT,
    product_id INT,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(12,2) NOT NULL CHECK (unit_price >= 0),
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers (full_name, email, gender, date_of_birth) 
VALUES
('Nguyen Van A', 'a@gmail.com', 'Male', '2000-01-01'),
('Tran Thi B', 'b@gmail.com', 'Female', '1999-05-10'),
('Le Van C', 'c@gmail.com', 'Male', '2001-07-20'),
('Pham Thi D', 'd@gmail.com', 'Female', '1998-03-15');

INSERT INTO categories (category_name) 
VALUES
('Electronics'),
('Clothing'),
('Books');

INSERT INTO products (product_name, price, category_id) VALUES
('iPhone 13', 20000000, 1),
('Laptop Dell', 25000000, 1),
('T-Shirt', 200000, 2),
('Jeans', 500000, 2),
('SQL Book', 150000, 3);

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2024-01-10'),
(2, '2024-02-15'),
(1, '2024-03-20'),
(3, '2024-04-05');

INSERT INTO order_details (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 20000000),
(1, 3, 2, 200000),

(2, 2, 1, 25000000),

(3, 5, 3, 150000),
(3, 4, 1, 500000),

(4, 3, 2, 200000),
(4, 5, 1, 150000);

SELECT * 
FROM customers, categories, products, orders;

UPDATE products
SET price = 22000000
WHERE product_id = 1;

UPDATE customers
SET email = 'newemail@gmail.com'
WHERE customer_id = 2;

DELETE FROM order_details
WHERE order_id = 3 AND product_id = 5;

SELECT full_name AS 'Họ tên', email AS 'Email',
CASE 
	WHEN gender = 'Male' THEN 'Nam'
	WHEN gender = 'Female' THEN 'Nữ'
	ELSE 'Khác'
END AS 'Giới tính'
FROM customers;

SELECT full_name, email, YEAR(NOW()) - YEAR(date_of_birth) AS age
FROM customers
ORDER BY age ASC
LIMIT 3;

SELECT o.order_id, o.order_date, c.full_name
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id;

SELECT c.category_name, COUNT(p.product_id) AS total_products
FROM categories c
JOIN products p ON c.category_id = p.category_id
GROUP BY c.category_name
HAVING COUNT(p.product_id) >= 2;

SELECT product_name, price
FROM products
WHERE price > (
    SELECT AVG(price) FROM products
);

SELECT full_name, email
FROM customers
WHERE customer_id NOT IN (
    SELECT customer_id FROM orders
);