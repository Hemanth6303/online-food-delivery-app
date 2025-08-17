-- Create the database
CREATE DATABASE IF NOT EXISTS onlinefood;
USE onlinefood;
-- Table: User
CREATE TABLE `user` (
  `user_Id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `user_Name` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `role` varchar(20) DEFAULT 'user',
  `create_Date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `last_Login_Date` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`user_Id`),
  UNIQUE KEY `user_Name` (`user_Name`),
  UNIQUE KEY `email` (`email`)
);
-- Table: Restaurants
CREATE TABLE `restaurant` (
  `restaurant_Id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `rating` float DEFAULT NULL,
  `cusine_Type` varchar(50) DEFAULT NULL,
  `is_Active` tinyint(1) DEFAULT '1',
  `user_Id` int DEFAULT NULL,
  `image_Path` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`restaurant_Id`),
  KEY `user_Id` (`user_Id`),
  CONSTRAINT `restaurant_ibfk_1` FOREIGN KEY (`user_Id`) REFERENCES `user` (`user_Id`)
);
-- Table: Menu
CREATE TABLE `menu` (
  `menu_Id` int NOT NULL AUTO_INCREMENT,
  `restaurant_Id` int NOT NULL,
  `item_Name` varchar(100) NOT NULL,
  `description` text,
  `price` decimal(8,2) NOT NULL,
  `ratings` decimal(2,1) DEFAULT NULL,
  `is_Available` tinyint(1) DEFAULT '1',
  `image_Path` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`menu_Id`),
  KEY `restaurant_Id` (`restaurant_Id`),
  CONSTRAINT `menu_ibfk_1` FOREIGN KEY (`restaurant_Id`) REFERENCES `restaurant` (`restaurant_Id`)
);

-- Table: Orders
CREATE TABLE `orders` (
  `order_Id` int NOT NULL AUTO_INCREMENT,
  `user_Id` int NOT NULL,
  `restaurant_Id` int NOT NULL,
  `order_Date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `total_Amount` decimal(10,2) NOT NULL,
  `status` varchar(20) DEFAULT 'Pending',
  `payment_Mode` varchar(20) NOT NULL,
  `address` varchar(45) NOT NULL,
  PRIMARY KEY (`order_Id`),
  KEY `user_Id` (`user_Id`),
  KEY `restaurant_Id` (`restaurant_Id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_Id`) REFERENCES `user` (`user_Id`),
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`restaurant_Id`) REFERENCES `restaurant` (`restaurant_Id`)
);

-- Table: Order Items
CREATE TABLE `orderitem` (
  `order_Item_Id` int NOT NULL AUTO_INCREMENT,
  `order_Id` int NOT NULL,
  `menu_Id` int NOT NULL,
  `quantity` int NOT NULL,
  `total_Price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`order_Item_Id`),
  KEY `order_Id` (`order_Id`),
  KEY `menu_Id` (`menu_Id`),
  CONSTRAINT `orderitem_ibfk_1` FOREIGN KEY (`order_Id`) REFERENCES `orders` (`order_Id`),
  CONSTRAINT `orderitem_ibfk_2` FOREIGN KEY (`menu_Id`) REFERENCES `menu` (`menu_Id`)
);
