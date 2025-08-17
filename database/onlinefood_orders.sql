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
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` (`order_Id`, `user_Id`, `restaurant_Id`, `order_Date`, `total_Amount`, `status`, `payment_Mode`, `address`) VALUES (21,1,4,'2025-08-17 08:11:51',230.00,'pending','Cash on Delivery','2/12,Isurallapalli village'),(22,1,8,'2025-08-17 08:36:25',200.00,'pending','Cash on Delivery','2/12 Isurallapalli village'),(23,1,4,'2025-08-17 08:55:45',270.00,'pending','Cash on Delivery','2/12 Isurallapalli village,gooty mandal'),(24,1,3,'2025-08-17 10:45:58',545.00,'pending','Cash on Delivery','Arogya diary,tadipatri road,Gooty ');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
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
