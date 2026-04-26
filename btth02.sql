DROP DATABASE IF EXISTS mini_mart;
CREATE DATABASE mini_mart;
USE mini_mart;


CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255) NOT NULL,
    phone VARCHAR(20) UNIQUE,
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    price DECIMAL(10,2) CHECK (price >= 0),
    stock INT DEFAULT 0 CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    total_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Customers (7 người)
INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '090000001', 'Ha Noi', 'VIP'),
('Tran Thi B', '090000002', 'HCM', 'Normal'),
('Le Van C', '090000003', 'Da Nang', 'VIP'),
('Pham Thi D', '090000004', 'Hai Phong', 'Normal'),
('Hoang Van E', '090000005', 'Can Tho', 'Normal'),
('Do Thi F', '090000006', 'Hue', 'Normal'),
('Vu Van G', '090000007', 'Nghe An', 'Normal');

-- Products (10 sản phẩm)
INSERT INTO products (product_name, category, price, stock) VALUES
('Sua tuoi', 'Food', 20000, 50),
('Banh mi', 'Food', 10000, 100),
('Nuoc ngot', 'Drink', 15000, 80),
('Tra sua', 'Drink', 30000, 60),
('Cafe', 'Drink', 25000, 70),
('Mi goi', 'Food', 5000, 200),
('Dau goi', 'Household', 120000, 30),
('Sua tam', 'Household', 150000, 20),
('Nuoc rua chen', 'Household', 40000, 40),
('Kem danh rang', 'Household', 30000, 0);

-- Orders (5 đơn)
INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2026-04-01', 'completed'),
(2, '2026-04-02', 'completed'),
(3, '2026-04-03', 'cancelled'),
(4, '2026-04-04', 'completed'),
(5, '2026-04-05', 'completed');

-- Order Details (12 dòng)
INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 40000),
(1, 3, 1, 15000),
(2, 2, 3, 30000),
(2, 4, 1, 30000),
(3, 5, 2, 50000),
(3, 6, 5, 25000),
(4, 7, 1, 120000),
(4, 8, 1, 150000),
(4, 9, 2, 80000),
(5, 1, 3, 60000),
(5, 2, 2, 20000),
(5, 3, 1, 15000);

-- BÀI 2
-- 1. Sản phẩm “Nước giải khát” + giá 10k–50k + còn hàng
SELECT *
FROM products
WHERE category = 'Drink'
  AND price BETWEEN 10000 AND 50000
  AND stock > 0;

-- 2. Khách hàng họ "Nguyễn" HOẶC ở "Hà Nội"
SELECT *
FROM customers
WHERE full_name LIKE 'Nguyen%'
   OR address LIKE '%Ha Noi%';

-- 3. Danh sách tổng quan đơn hàng
SELECT 
    o.id AS order_id,
    o.order_date,
    o.status,
    c.full_name
FROM orders o
JOIN customers c ON o.customer_id = c.id
ORDER BY o.order_date DESC;

-- 4. Chi tiết hóa đơn
SELECT 
    c.full_name,
    o.order_date,
    p.product_name,
    od.quantity,
    p.price AS unit_price
FROM order_details od
JOIN orders o ON od.order_id = o.id
JOIN customers c ON o.customer_id = c.id
JOIN products p ON od.product_id = p.id;

-- 5. Khách hàng chưa từng mua hàng
SELECT c.*
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
WHERE o.id IS NULL;