CREATE DATABASE  IF NOT EXISTS `onlinefood` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `onlinefood`;
-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
--
-- Host: localhost    Database: onlinefood
-- ------------------------------------------------------
-- Server version	8.0.37

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=87 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` (`menu_Id`, `restaurant_Id`, `item_Name`, `description`, `price`, `ratings`, `is_Available`, `image_Path`) VALUES (1,1,'Margherita Pizza','Classic cheese and tomato pizza with fresh basil',249.00,4.5,1,'images/margherita.jpg'),(2,1,'Pasta Alfredo','Creamy white sauce pasta with mushrooms',299.00,4.3,1,'images/alfredo.jpg'),(3,2,'Garlic Bread','Toasted garlic bread with herbs and cheese',149.00,4.2,1,'images/garlic_bread.jpg'),(4,2,'Paneer Butter Masala','Cottage cheese cooked in creamy tomato gravy',199.00,4.6,1,'images/paneer.jpg'),(5,2,'Chicken Biryani','Aromatic basmati rice with marinated chicken',249.00,4.7,1,'images/chickenbiryani.jpg'),(6,2,'Butter Naan','Soft Indian bread with butter topping',49.00,4.4,1,'images/naan.jpg'),(7,2,'Cold Coffee','Chilled coffee blended with ice cream',99.00,4.5,1,'images/cold_coffee.jpg'),(8,2,'Veg Sandwich','Grilled sandwich with fresh vegetables and sauces',89.00,4.3,1,'images/sandwich.jpg'),(9,2,'Brownie with Ice Cream','Chocolate brownie served with vanilla ice cream',129.00,4.8,1,'images/brownie.jpg'),(10,2,'Veg Manchurian','Fried veggie balls in spicy garlic sauce',179.00,4.4,1,'images/manchurian.jpg'),(11,2,'Hakka Noodles','Stir-fried noodles with veggies and sauces',159.00,4.3,1,'images/noodles.jpg'),(12,2,'Spring Rolls','Crispy rolls filled with veggies',99.00,4.2,1,'images/spring_rolls.jpg'),(13,4,'Masala Dosa','Thin rice crepe filled with spiced potato masala',60.00,4.9,1,'images/masala_dosa.jpg\n'),(14,4,'Idli','Soft steamed rice cakes, served with sambar & chutney',35.00,4.8,1,'images/idli.jpg'),(15,4,'Upma','Semolina porridge tempered with spices & veggies',45.00,4.8,1,'images/upma.jpg'),(16,4,'Ven Pongal','Savory rice-lentil porridge with pepper & cumin',50.00,4.6,1,'images/ven_pongal.jpg\n'),(17,4,'Medu Vada	','Savory lentil doughnuts, crispy outside, soft interior	',40.00,4.5,1,'images/medu_vada.jpg\n'),(18,4,'Rava Idli	','Semolina-based steamed cakes, lighter than traditional idli	',45.00,4.1,1,'images/rava_idli.jpg\n'),(19,4,'Poori with Potato Masala','Deep-fried bread served with spiced potato curry	',50.00,4.4,1,'images/poori_masala.jpg\n'),(20,4,'Lemon Rice	','Tangy rice flavored with lemon, curry leaves & peanuts	',40.00,4.0,1,'images/lemon_rice.jpg\n'),(21,4,'Curd Rice	','Comforting rice in creamy yogurt, garnished with spices	',35.00,3.9,1,'images/curd_rice.jpg\n'),(22,4,'Paneer Paratha Pockets	','Whole wheat pockets stuffed with paneer & spices	',70.00,4.7,1,'images/paneer_paratha.jpg\n'),(23,6,'Masala Dosa','Thin rice crepe filled with spiced potato masala',55.00,4.9,1,'images/masala_dosa.jpg'),(24,6,'Idli','Soft steamed rice cakes, served with sambar & chutney',30.00,4.8,1,'images/idli.jpg'),(25,6,'Upma','Semolina porridge tempered with spices & veggies',40.00,4.8,1,'images/upma.jpg'),(26,6,'Ven Pongal','Savory rice-lentil porridge with pepper & cumin',45.00,4.6,1,'images/ven_pongal.jpg\n'),(27,6,'Medu Vada	','Savory lentil doughnuts, crispy outside, soft interior	',35.00,4.5,1,'images/medu_vada.jpg'),(28,6,'Rava Idli','Semolina-based steamed cakes, lighter than traditional idli',40.00,4.1,1,'images/rava_idli.jpg'),(29,6,'Poori with Potato Masala','Deep-fried bread served with spiced potato curry',50.00,4.4,1,'images/poori_masala.jpg'),(30,6,'Lemon Rice','Tangy rice flavored with lemon, curry leaves & peanuts',35.00,4.0,1,'images/lemon_rice.jpg'),(31,6,'Curd Rice','Comforting rice in creamy yogurt, garnished with spices',30.00,3.9,1,'images/curd_rice.jpg'),(32,6,'Paneer Paratha Pockets','Whole wheat pockets stuffed with paneer & spices',65.00,4.7,1,'images/paneer_paratha.jpg'),(33,8,'Masala Dosa','Thin rice crepe filled with spiced potato masala',55.00,4.9,1,'images/masala_dosa.jpg'),(34,8,'Idli','Soft steamed rice cakes, served with sambar & chutney',30.00,4.8,1,'images/idli.jpg'),(35,8,'Upma','Semolina porridge tempered with spices & veggies',40.00,4.8,1,'images/upma.jpg'),(36,8,'Ven Pongal','Savory rice-lentil porridge with pepper & cumin',45.00,4.6,1,'images/ven_pongal.jpg'),(37,8,'Medu Vada','Savory lentil doughnuts, crispy outside, soft interior',35.00,4.5,1,'images/medu_vada.jpg'),(38,8,'Rava Idli','Semolina-based steamed cakes, lighter than traditional idli',40.00,4.1,1,'images/rava_idli.jpg'),(39,8,'Poori with Potato Masala','Deep-fried bread served with spiced potato curry',50.00,4.4,1,'images/poori_masala.jpg'),(40,8,'Lemon Rice','Tangy rice flavored with lemon, curry leaves & peanuts',35.00,4.0,1,'images/lemon_rice.jpg'),(41,8,'Curd Rice','Comforting rice in creamy yogurt, garnished with spices',30.00,3.9,1,'images/curd_rice.jpg'),(42,8,'Paneer Paratha Pockets','Whole wheat pockets stuffed with paneer & spices',65.00,4.7,1,'images/paneer_paratha.jpg'),(43,3,'Whopper	','Flame-grilled beef patty with lettuce, tomato, onion, pickles, and mayo.	',199.00,4.5,1,'images/whopper.jpg\n'),(44,3,'Chicken Whopper	','Flame-grilled chicken patty with fresh veggies and creamy mayo.	',189.00,4.4,1,'images/chicken_whopper.jpg\n'),(45,3,'Veg Whopper	','Crispy veggie patty with fresh lettuce, tomato, onions, and mayo.	',169.00,4.3,1,'images/veg_whopper.jpg\n'),(46,3,'Crispy Veg Burger	','Golden-fried veg patty with lettuce and mayonnaise.	',99.00,4.2,1,'images/crispy_veg_burger.jpg\n'),(47,3,'Paneer Royale Burger	','Thick paneer patty with spicy sauce, lettuce, and onions.	',179.00,4.4,1,'images/paneer_royale_burger.jpg\n'),(48,3,'Crispy Chicken Burger	','Juicy fried chicken patty with lettuce and mayo.	',119.00,4.3,1,'images/crispy_chicken_burger.jpg\n'),(49,3,'Fiery Chicken Burger	','Spicy chicken patty with fiery sauce, lettuce, and cheese.	',199.00,4.5,1,'images/fiery_chicken_burger.jpg\n'),(50,3,'French Fries (Medium)	','Crispy golden potato fries with a sprinkle of salt.	',89.00,4.4,1,'images/french_fries_medium.jpg\n'),(51,3,'Peri Peri Fries	','Crispy fries coated with spicy peri peri seasoning.	',109.00,4.5,1,'images/peri_peri_fries.jpg\n'),(52,3,'Chicken Nuggets (6 pcs)	','Juicy bite-sized fried chicken pieces served with dip.	',149.00,4.3,1,'\r images/chicken_nuggets.jpg\n'),(53,3,'Veggie Strips (6 pcs)	','Crispy vegetable strips with tangy dipping sauce.	',129.00,4.4,1,'images/veggie_strips.jpg'),(54,3,'Chocolate Mousse Cup	','Rich and creamy chocolate mousse dessert.	',79.00,4.6,1,'images/chocolate_mousse_cup.jpg\n'),(55,3,'Soft Serve Cone	','Creamy vanilla soft serve in a crunchy cone.	',39.00,4.5,1,'images/soft_serve_cone.jpg\n'),(56,3,'Coke (Medium)	','Chilled Coca-Cola soft drink.	',59.00,4.3,1,'images/coke_medium.jpg'),(57,7,'Margherita Pizza','Classic pizza with fresh mozzarella, tomato sauce, and basil.',249.00,4.5,1,'images/margherita.jpg'),(58,1,'Veggie Supreme Pizza','Loaded with onions, capsicum, mushrooms, corn, and olives.',299.00,4.6,1,'images/veggie_supreme_pizza.jpg'),(59,1,'Farmhouse Pizza','Topped with fresh vegetables like tomatoes, onions, capsicum, and mushrooms.',329.00,4.6,1,'images/farmhouse_pizza.jpg'),(60,1,'Pepperoni Pizza','Classic pepperoni slices on cheesy tomato base.',349.00,4.7,1,'images/pepperoni_pizza.jpg'),(61,1,'BBQ Chicken Pizza','Grilled chicken, BBQ sauce, onions, and cheese.',369.00,4.7,1,'images/bbq_chicken_pizza.jpg'),(62,1,'Paneer Tikka Pizza','Paneer tikka chunks, capsicum, onions, and spicy sauce.',319.00,4.5,1,'images/paneer_tikka_pizza.jpg'),(63,1,'Chicken Supreme Pizza','Loaded with grilled chicken, pepperoni, and cheese.',379.00,4.6,1,'images/chicken_supreme_pizza.jpg'),(64,1,'Cheese Burst Pizza','Extra cheesy delight with a stuffed cheese crust.',299.00,4.5,1,'images/cheese_burst_pizza.jpg'),(65,1,'Mexican Green Wave Pizza','Spicy jalapenos, capsicum, onions, and cheese.',329.00,4.4,1,'images/mexican_green_wave_pizza.jpg'),(66,7,'Deluxe Veggie Pizza','Mushrooms, onions, capsicum, corn, and paneer.',339.00,4.6,1,'images/deluxe_veggie_pizza.jpg'),(67,7,'Tandoori Chicken Pizza','Smoky tandoori chicken with onions and capsicum.',359.00,4.5,1,'images/tandoori_chicken_pizza.jpg'),(68,7,'Garlic Bread','Toasted bread with garlic butter and herbs.',99.00,4.4,1,'images/garlic_bread.jpg'),(69,7,'Cheesy Garlic Bread','Garlic bread topped with melted cheese.',129.00,4.5,1,'images/cheesy_garlic_bread.jpg'),(70,7,'Coke (Medium)','Chilled Coca-Cola soft drink.',59.00,4.3,1,'images/coke_medium.jpg'),(71,7,'Brownie with Ice Cream','Warm brownie topped with vanilla ice cream.',149.00,4.6,1,'images/brownie_icecream.jpg');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-17 19:31:36
