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
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` (`user_Id`, `name`, `user_Name`, `password`, `email`, `phone`, `address`, `role`, `create_Date`, `last_Login_Date`) VALUES (1,'Hemanth','Hemanth1042@','Msi@2002','bhupalamhemanth1042@gmail.com','6303500737','Gooty Mandal,Ananthapur','User','2025-07-26 17:11:00','2025-08-17 10:43:59'),(2,'Jayanth5061','Jayanth5061','Swiggy','bhupalamjayanth123@gmail.com','9361312576','Sri srinivasa deluxe pgfor gents,room no:201','user','2025-07-28 14:23:36','2025-07-28 17:23:11'),(3,'Ramu123@','Ramu123@','ramu123','bhupalamhemanh1042@gmail.com','6303500737','2/12 isurallapalle village','user','2025-07-28 17:18:51','2025-08-09 13:57:39'),(4,'latha789','latha789','Latha123','Latha@gmail.com','8008906455','2/12 Isurallapalle','user','2025-07-28 17:42:52',NULL),(5,'kishore123','kishore123','kishore123','kishore123@gmail.com','6503275698','tondapadu','user','2025-08-04 08:21:25','2025-08-09 07:39:36'),(6,'jithu2002','jithu2002','jithu2002','jithu2002@gmail.com','8261099864','hyderabad','user','2025-08-09 06:53:18','2025-08-09 07:40:30'),(7,'padma','padma8008','padma8008','padma2002@gmail.com','8008906455','isurallapalle','user','2025-08-09 07:45:55',NULL);
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-17 19:31:37
