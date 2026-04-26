CREATE DATABASE orders_management;
USE orders_management;

CREATE TABLE customers (
  id INT PRIMARY KEY AUTO_INCREMENT,
  full_name VARCHAR(100) NOT NULL,
  phone VARCHAR(15),
  address VARCHAR(200),
  customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
  id INT PRIMARY KEY AUTO_INCREMENT,
  product_name VARCHAR(100) NOT NULL,
  category VARCHAR(50),
  price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
  stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0)
);

CREATE TABLE orders (
  id INT PRIMARY KEY AUTO_INCREMENT,
  customer_id INT NOT NULL,
  order_date DATE NOT NULL,
  status ENUM('completed', 'cancelled') DEFAULT 'completed',
  FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
  id INT PRIMARY KEY AUTO_INCREMENT,
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL CHECK (quantity > 0),
  total_price DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (order_id) REFERENCES orders(id),
  FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van An', '0901234567', '12 Le Loi, Ha Noi', 'Normal'),
('Tran Thi Binh', '0912345678', '45 Nguyen Hue, HCM', 'VIP'),
('Le Van Cuong', '0923456789', '78 Tran Phu, Da Nang', 'Normal'),
('Pham Thi Dung', '0934567890', '23 Hung Vuong, Hai Phong', 'VIP'),
('Hoang Van Em', '0945678901', '56 Dien Bien Phu, Can Tho', 'Normal'),
('Vu Thi Phuong', '0956789012', '89 Ly Thuong Kiet, Hue', 'Normal'),
('Dang Van Giang', '0967890123', '34 Pasteur, Nha Trang', 'Normal');

INSERT INTO products (product_name, category, price, stock) VALUES
('Coca Cola 330ml', 'Do uong', 12000, 100),
('Pepsi 330ml', 'Do uong', 11000, 80),
('Nuoc suoi Aquafina', 'Do uong', 8000, 150),
('Banh mi Sandwich', 'Thuc pham', 25000, 60),
('Mi tom Hao Hao', 'Thuc pham', 5000, 200),
('Sua TH True Milk', 'Thuc pham', 35000, 0),
('Xa phong Lifebuoy', 'Ve sinh', 22000, 90),
('Dau goi Sunsilk', 'Ve sinh', 55000, 45),
('Kem danh rang PS', 'Ve sinh', 30000, 75),
('Biscoff Cookies', 'Thuc pham', 65000, 30);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2025-04-01', 'completed'),
(2, '2025-04-05', 'completed'),
(3, '2025-04-10', 'cancelled'),
(4, '2025-04-15', 'completed'),
(5, '2025-04-20', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 24000),
(1, 4, 1, 25000),
(1, 7, 1, 22000),
(2, 2, 3, 33000),
(2, 5, 5, 25000),
(2, 8, 1, 55000),
(3, 3, 4, 32000),
(3, 9, 2, 60000),
(4, 6, 1, 35000),
(4, 10, 1, 65000),
(5, 1, 3, 36000),
(5, 4, 2, 50000);

-- Lấy danh sách các sản phẩm thuộc danh mục 'Nước giải khát' có giá bán từ 10.000đ đến 50.000đ và vẫn còn hàng trong kho.
SELECT product_name, price, stock
FROM products
WHERE category = 'Do uong' AND price BETWEEN 10000 AND 50000 AND stock > 0;

-- Tìm những khách hàng có họ là "Nguyễn" HOẶC địa chỉ ở "Hà Nội".
SELECT full_name, phone, address
FROM customers
WHERE full_name LIKE 'Nguyen%' OR address LIKE '%Ha Noi%';

-- In ra danh sách tổng quan Đơn hàng gồm: Mã Đơn, Ngày Mua, Trạng thái và Tên Khách Hàng. 
-- Sắp xếp kết quả theo ngày mua mới nhất lên đầu.
SELECT o.id AS order_id, o.order_date, o.status, c.full_name AS customer_name
FROM orders o
INNER JOIN customers c ON o.customer_id = c.id
ORDER BY o.order_date DESC;

-- Một khách hàng gọi lên tổng đài hỏi về chi tiết hóa đơn. 
-- Hãy in ra biên lai gồm: Tên khách hàng, Ngày mua, Tên sản phẩm, Số lượng mua, Đơn giá.
SELECT c.full_name AS customer_name, o.order_date, p.product_name, od.quantity, od.total_price
FROM orders o
INNER JOIN customers c ON o.customer_id = c.id
INNER JOIN order_details od ON o.id = od.order_id
INNER JOIN products p ON od.product_id = p.id;

-- Phòng Marketing cần danh sách những khách hàng chưa từng mua bất kỳ đơn hàng nào để gửi mã giảm giá kích cầu. 
-- Lấy ra thông tin của họ. 
SELECT full_name, phone, address
FROM customers
WHERE id NOT IN (SELECT DISTINCT customer_id FROM orders);
