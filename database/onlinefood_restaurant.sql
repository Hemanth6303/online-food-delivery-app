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
-- Table structure for table `restaurant`
--

DROP TABLE IF EXISTS `restaurant`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `restaurant`
--

LOCK TABLES `restaurant` WRITE;
/*!40000 ALTER TABLE `restaurant` DISABLE KEYS */;
INSERT INTO `restaurant` (`restaurant_Id`, `name`, `address`, `phone`, `rating`, `cusine_Type`, `is_Active`, `user_Id`, `image_Path`) VALUES (1,'Dominos','Gooty','9876543210',4.3,'Italian',1,1,'images/Dominos.png'),(2,'Biryani House','Gooty','9123456780',4.5,'Indian',1,2,'images/Biryani.jpg'),(3,'Burger King','Gooty','9876523456',4.1,'Fast Food',1,3,'images/BurgerKing.png'),(4,'Annapurna','Gooty','7826491209',4.5,'Indian',1,NULL,'images/Annapurna.jpg'),(5,'Hyderabad Chef','Gooty','9876543210',4.8,'Indian',1,NULL,'images/Hyderabad.jpg'),(6,'Amaravathi','Gooty','5678901234',4.9,'Indian',1,NULL,'images/Amaravathi.jpg'),(7,'Pizza Hut','Gooty','9087654321',4.8,'Italian',1,NULL,'images/Pizza.jpg'),(8,'Ravi Teja','Gooty','8000765432',4.5,'Indian',1,NULL,'images/RaviTeja.jpg');
/*!40000 ALTER TABLE `restaurant` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-17 19:31:35
