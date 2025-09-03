-- =====================================
-- Cafe Management System - DDL Script
-- =====================================

-- Drop tables if they already exist (to avoid errors on re-run)
DROP TABLE IF EXISTS Order_Details;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Menu_Item;
DROP TABLE IF EXISTS Users;

-- ==============================
-- 1. USERS Table (Student/Admin)
-- ==============================
CREATE TABLE Users (
    User_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Password VARCHAR(100) NOT NULL,
    Role ENUM('Student', 'Admin') NOT NULL
);

-- ==============================
-- 2. MENU ITEM Table
-- ==============================
CREATE TABLE Menu_Item (
    Item_ID INT PRIMARY KEY AUTO_INCREMENT,
    Item_Name VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Availability BOOLEAN DEFAULT TRUE,
    Added_By INT,
    FOREIGN KEY (Added_By) REFERENCES Users(User_ID)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

-- ==============================
-- 3. ORDERS Table
-- ==============================
CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY AUTO_INCREMENT,
    Order_Date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    Status ENUM('Pending', 'Preparing', 'Completed', 'Cancelled') DEFAULT 'Pending',
    Payment_Status ENUM('Pending', 'Paid', 'Failed', 'Refunded') DEFAULT 'Pending',
    User_ID INT,
    FOREIGN KEY (User_ID) REFERENCES Users(User_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- ==============================
-- 4. ORDER DETAILS Table
-- ==============================
CREATE TABLE Order_Details (
    OrderDetail_ID INT PRIMARY KEY AUTO_INCREMENT,
    Order_ID INT,
    Item_ID INT,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (Item_ID) REFERENCES Menu_Item(Item_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
