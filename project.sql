CREATE DATABASE sales_management;
USE sales_management;

CREATE TABLE Customer (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    gender TINYINT NOT NULL CHECK (gender IN (0,1)), -- 1 Nam, 0 Nữ
    birth_date DATE NOT NULL
);


CREATE TABLE Category (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Product (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(12,2) NOT NULL CHECK (price > 0),
    category_id INT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES Category(id)
);


CREATE TABLE Orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customer(id)
);

CREATE TABLE Order_Detail (
    order_id INT,
    product_id INT,
    quantity INT NOT NULL CHECK (quantity > 0),
    price DECIMAL(12,2) NOT NULL,
    PRIMARY KEY (order_id, product_id), -- 🔥 khóa phức hợp
    FOREIGN KEY (order_id) REFERENCES Orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES Product(id)
);
INSERT INTO Category (name) VALUES
('Điện tử'),
('Thời trang'),
('Gia dụng'),
('Sách'),
('Thể thao');
INSERT INTO Customer (name, email, gender, birth_date) VALUES
('Nguyen Van A', 'a@gmail.com', 1, '2000-01-01'),
('Tran Thi B', 'b@gmail.com', 0, '2002-05-10'),
('Le Van C', 'c@gmail.com', 1, '1998-07-15'),
('Pham Thi D', 'd@gmail.com', 0, '2005-03-20'),
('Hoang Van E', 'e@gmail.com', 1, '1995-12-25');
INSERT INTO Product (name, price, category_id) VALUES
('Laptop', 15000000, 1),
('Điện thoại', 10000000, 1),
('Tai nghe', 500000, 1),
('Áo thun', 200000, 2),
('Quần jean', 500000, 2),
('Nồi cơm điện', 1200000, 3),
('Máy xay sinh tố', 800000, 3),
('Sách SQL', 150000, 4),
('Bóng đá', 300000, 5);
INSERT INTO Orders (customer_id, order_date, status) VALUES
(1, '2024-01-01 10:00:00', 'COMPLETED'),
(2, '2024-01-02 11:00:00', 'COMPLETED'),
(3, '2024-01-03 12:00:00', 'CANCELLED'),
(1, '2024-01-04 09:30:00', 'COMPLETED'),
(4, '2024-01-05 14:20:00', 'COMPLETED');
INSERT INTO Order_Detail (order_id, product_id, quantity, price) VALUES
(1, 1, 1, 15000000),  
(1, 4, 2, 200000),    
(1, 8, 1, 150000),   

(2, 2, 1, 10000000),  
(2, 5, 1, 500000),    

(4, 6, 1, 1200000),   
(4, 3, 2, 500000),    

(5, 7, 1, 800000),  
(5, 9, 1, 300000);  