CREATE DATABASE fashion_braand1_db;
USE fashion_braand1_db;
CREATE TABLE users (
 user_id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100),
 age INT,
 gender VARCHAR(20)
);
CREATE TABLE styles (
 style_id INT AUTO_INCREMENT PRIMARY KEY,
 style_name VARCHAR(50)
);
CREATE TABLE brands (
 brand_id INT AUTO_INCREMENT PRIMARY KEY,
 brand_name VARCHAR(100),
 category VARCHAR(50),
 price_range VARCHAR(50)
);
CREATE TABLE user_preferences (
 preference_id INT AUTO_INCREMENT PRIMARY KEY,
 user_id INT,
 style_id INT,
 FOREIGN KEY (user_id) REFERENCES users(user_id),
 FOREIGN KEY (style_id) REFERENCES styles(style_id)
);
CREATE TABLE brand_styles (
 brand_style_id INT AUTO_INCREMENT PRIMARY KEY,
 brand_id INT,
 style_id INT,
 FOREIGN KEY (brand_id) REFERENCES brands(brand_id),
 FOREIGN KEY (style_id) REFERENCES styles(style_id)
);
INSERT INTO users (name, age, gender) VALUES
('chandan', 22, 'Male'),
('chanavi', 25, 'Female'),
('Rohit', 28, 'Male');
INSERT INTO styles (style_name) VALUES
('Casual'),
('Formal'),
('Ethnic');
INSERT INTO brands (brand_name, category, price_range) VALUES
('Zara', 'Clothing', 'High'),
('H&M', 'Clothing', 'Medium'),
('FabIndia', 'Ethnic Wear', 'Medium');
INSERT INTO user_preferences (user_id, style_id) VALUES
(1, 1),
(2, 3),
(3, 2);
INSERT INTO brand_styles (brand_id, style_id) VALUES
(1, 1),
(2, 1),
(3, 3);
SHOW TABLES;
SELECT*FROM users;
SELECT*FROM styles;
SELECT*FROM brands;
SELECT*FROM user_preferences;
SELECT*FROM brand_styles;
