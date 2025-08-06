-- RoyalFeast Database Schema
-- Create database
CREATE DATABASE IF NOT EXISTS royalfeast;
USE royalfeast;

-- Drop tables if they exist
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS food_items;
DROP TABLE IF EXISTS users;

-- Create users table with phone number
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role ENUM('user', 'admin') DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create food_items table
CREATE TABLE food_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    rating DECIMAL(3,2) DEFAULT 0.0,
    image_url VARCHAR(500),
    hotel_name VARCHAR(100),
    category VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create orders table
CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    date_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2) DEFAULT 0.0,
    status ENUM('pending', 'confirmed', 'preparing', 'out_for_delivery', 'delivered', 'cancelled') DEFAULT 'pending',
    delivery_address TEXT NOT NULL,
    payment_method ENUM('COD', 'UPI', 'Card') NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    customer_phone VARCHAR(15) NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Create order_items table
CREATE TABLE order_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    food_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (food_id) REFERENCES food_items(id) ON DELETE CASCADE
);

-- Insert sample admin user
INSERT INTO users (name, email, phone, password_hash, role) VALUES 
('Admin User', 'admin@royalfeast.com', '9876543210', 'admin123', 'admin');

-- Insert sample regular user
INSERT INTO users (name, email, phone, password_hash, role) VALUES 
('John Doe', 'john@example.com', '9876543211', 'password123', 'user');

-- Insert 20 food items with real images
INSERT INTO food_items (name, description, price, rating, image_url, hotel_name, category) VALUES
('Butter Chicken', 'Creamy, rich and flavorful Indian curry with tender chicken pieces', 280.00, 4.8, 'https://images.unsplash.com/photo-1565557623262-b51c2513a641?w=400&h=300&fit=crop', 'The Oberoi', 'North Indian'),
('Masala Dosa', 'Crispy rice crepe with spicy potato filling and coconut chutney', 80.00, 4.7, 'https://images.unsplash.com/photo-1589302168068-964664d93dc0?w=400&h=300&fit=crop', 'CTR', 'South Indian'),
('Hyderabadi Biryani', 'Aromatic basmati rice with tender meat and authentic spices', 250.00, 4.9, 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=400&h=300&fit=crop', 'Ranganna Military Hotel', 'Biryani'),
('Pizza Margherita', 'Classic Italian pizza with fresh mozzarella and basil', 350.00, 4.6, 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=400&h=300&fit=crop', 'The Ritz-Carlton', 'Italian'),
('Thai Green Curry', 'Classic Thai curry with vegetables and coconut milk', 350.00, 4.5, 'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=400&h=300&fit=crop', 'ITC Windsor', 'Asian'),
('Gulab Jamun', 'Soft milk-solid balls in sweet sugar syrup', 90.00, 4.9, 'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=400&h=300&fit=crop', 'Gokulam Grand', 'Dessert'),
('Chicken Tikka', 'Grilled chicken skewers with aromatic spices', 260.00, 4.8, 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=400&h=300&fit=crop', 'The Oberoi', 'North Indian'),
('Idli Sambar', 'Steamed rice cakes served with lentil soup', 60.00, 4.4, 'https://images.unsplash.com/photo-1589302168068-964664d93dc0?w=400&h=300&fit=crop', 'CTR', 'South Indian'),
('Veg Biryani', 'Aromatic rice with fresh vegetables and spices', 180.00, 4.5, 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=400&h=300&fit=crop', 'Ranganna Military Hotel', 'Biryani'),
('Pasta Alfredo', 'Creamy pasta with mushrooms and parmesan cheese', 320.00, 4.5, 'https://images.unsplash.com/photo-1621996346565-e3dbc353d2e5?w=400&h=300&fit=crop', 'The Ritz-Carlton', 'Italian'),
('Sushi Platter', 'Fresh and delicious Japanese delicacy', 600.00, 4.9, 'https://images.unsplash.com/photo-1579584425555-c3ce17fd4351?w=400&h=300&fit=crop', 'ITC Windsor', 'Asian'),
('Rasmalai', 'Cottage cheese dumplings in sweet milk', 120.00, 4.8, 'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=400&h=300&fit=crop', 'Gokulam Grand', 'Dessert'),
('Dal Makhani', 'Creamy black lentils cooked overnight', 150.00, 4.6, 'https://images.unsplash.com/photo-1565557623262-b51c2513a641?w=400&h=300&fit=crop', 'The Oberoi', 'North Indian'),
('Vada Pav', 'Spicy potato fritter in soft bread with chutney', 40.00, 4.3, 'https://images.unsplash.com/photo-1589302168068-964664d93dc0?w=400&h=300&fit=crop', 'CTR', 'South Indian'),
('Chicken Biryani', 'Fragrant rice with tender chicken and spices', 220.00, 4.7, 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=400&h=300&fit=crop', 'Ranganna Military Hotel', 'Biryani'),
('Lasagna', 'Layered pasta with meat sauce and cheese', 380.00, 4.7, 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=400&h=300&fit=crop', 'The Ritz-Carlton', 'Italian'),
('Pad Thai', 'Stir-fried rice noodles with shrimp and peanuts', 280.00, 4.4, 'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=400&h=300&fit=crop', 'ITC Windsor', 'Asian'),
('Kulfi', 'Traditional Indian ice cream with cardamom', 80.00, 4.6, 'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=400&h=300&fit=crop', 'Gokulam Grand', 'Dessert'),
('Paneer Tikka', 'Grilled cottage cheese with spices', 200.00, 4.5, 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=400&h=300&fit=crop', 'The Oberoi', 'North Indian'),
('Upma', 'Semolina breakfast with vegetables', 50.00, 4.2, 'https://images.unsplash.com/photo-1589302168068-964664d93dc0?w=400&h=300&fit=crop', 'CTR', 'South Indian');

-- Insert sample orders
INSERT INTO orders (user_id, total_amount, status, delivery_address, payment_method, customer_name, customer_phone) VALUES 
(2, 360.00, 'delivered', '123 Main Street, Bangalore, Karnataka 560001', 'COD', 'John Doe', '9876543211'),
(2, 580.00, 'confirmed', '456 Park Avenue, Bangalore, Karnataka 560002', 'UPI', 'John Doe', '9876543211');

-- Insert sample order items
INSERT INTO order_items (order_id, food_id, quantity, price) VALUES 
(1, 1, 1, 280.00),
(1, 6, 1, 90.00),
(2, 3, 2, 250.00),
(2, 8, 1, 60.00);