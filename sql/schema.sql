-- My Medical Shop database (MySQL)
-- Tables for login, medicines, customers, suppliers, employees,
-- purchases, sales/bills and reports.
CREATE DATABASE IF NOT EXISTS my_medical_shop;
USE my_medical_shop;

CREATE TABLE admin (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(60) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  role ENUM('admin','pharmacist') NOT NULL DEFAULT 'admin'
);

CREATE TABLE medicines (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(150) NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  stock INT NOT NULL DEFAULT 0,
  expiry_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(120) NOT NULL,
  phone VARCHAR(30),
  city VARCHAR(80),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(150) NOT NULL,
  phone VARCHAR(30),
  city VARCHAR(80),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(120) NOT NULL,
  role VARCHAR(80) NOT NULL,
  phone VARCHAR(30),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE purchases (
  id INT AUTO_INCREMENT PRIMARY KEY,
  medicine_id INT NOT NULL,
  supplier_id INT,
  quantity INT NOT NULL,
  purchase_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (medicine_id) REFERENCES medicines(id),
  FOREIGN KEY (supplier_id) REFERENCES suppliers(id)
);

CREATE TABLE bills (
  id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT,
  customer_name VARCHAR(120),
  phone VARCHAR(30),
  subtotal DECIMAL(10,2) NOT NULL,
  vat DECIMAL(10,2) NOT NULL,
  total DECIMAL(10,2) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE bill_items (
  id INT AUTO_INCREMENT PRIMARY KEY,
  bill_id INT NOT NULL,
  medicine_id INT NOT NULL,
  quantity INT NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (bill_id) REFERENCES bills(id),
  FOREIGN KEY (medicine_id) REFERENCES medicines(id)
);

-- Sample medicines
INSERT INTO medicines (name, price, stock, expiry_date) VALUES
('Paracetamol 500mg (20 tablets)', 8.00, 120, '2027-06-01'),
('Ibuprofen 400mg (15 tablets)', 12.50, 64, '2027-03-01'),
('Vitamin C 1000mg (20 tablets)', 24.00, 40, '2027-09-01'),
('Cough Syrup 100ml', 18.00, 9, '2027-01-01'),
('Hand Sanitizer 250ml', 9.50, 6, '2027-02-01');

-- Reports
-- Low stock report
SELECT name, stock FROM medicines WHERE stock <= 10 ORDER BY stock ASC;
-- Expiry report
SELECT name, expiry_date FROM medicines ORDER BY expiry_date ASC;
-- Stock value
SELECT SUM(price * stock) AS stock_value FROM medicines;
-- Daily sales report
SELECT DATE(created_at) AS day, COUNT(*) AS bills, SUM(total) AS sales
FROM bills GROUP BY DATE(created_at) ORDER BY day DESC;
