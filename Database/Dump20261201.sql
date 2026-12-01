-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: bankmanagementsystem
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `accounts`
--

DROP TABLE IF EXISTS `accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `account_number` varchar(20) NOT NULL,
  `balance` decimal(15,2) DEFAULT '0.00',
  `account_type` varchar(30) DEFAULT 'Savings',
  PRIMARY KEY (`id`),
  UNIQUE KEY `account_number` (`account_number`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `accounts_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts`
--

LOCK TABLES `accounts` WRITE;
/*!40000 ALTER TABLE `accounts` DISABLE KEYS */;
INSERT INTO `accounts` VALUES (1,1,'1630841664',100.00,'Savings'),(2,2,'1717289975',401.00,'Savings'),(3,3,'1840724764',100.00,'Savings'),(4,4,'1567508119',5000.00,'Savings'),(5,5,'1758156181',2532.00,'Savings'),(6,6,'1729761660',10049.00,'Savings'),(7,7,'1757203450',5400.00,'Savings'),(8,8,'1272610489',8000.00,'Savings');
/*!40000 ALTER TABLE `accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `login`
--

DROP TABLE IF EXISTS `login`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `login` (
  `formno` varchar(20) DEFAULT NULL,
  `cardnumber` varchar(20) DEFAULT NULL,
  `pin` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `login`
--

LOCK TABLES `login` WRITE;
/*!40000 ALTER TABLE `login` DISABLE KEYS */;
/*!40000 ALTER TABLE `login` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `account_number` varchar(20) NOT NULL,
  `transaction_type` varchar(30) NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `transaction_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions`
--

LOCK TABLES `transactions` WRITE;
/*!40000 ALTER TABLE `transactions` DISABLE KEYS */;
INSERT INTO `transactions` VALUES (1,'1630841664','Deposit',200.00,'2026-10-06 15:14:07'),(2,'1717289975','Deposit',500.00,'2026-10-06 15:21:33'),(3,'1630841664','Transfer Sent',100.00,'2026-10-06 15:22:38'),(4,'1717289975','Transfer Received',100.00,'2026-10-06 15:22:38'),(5,'1840724764','Deposit',300.00,'2026-10-06 15:24:34'),(6,'1840724764','Transfer Sent',200.00,'2026-10-06 15:24:52'),(7,'1717289975','Transfer Received',200.00,'2026-10-06 15:24:52'),(8,'1717289975','Withdraw',400.00,'2026-10-06 15:25:44'),(9,'1567508119','Deposit',5000.00,'2026-10-08 14:25:49'),(10,'1758156181','Deposit',1.00,'2026-10-09 05:04:20'),(11,'1758156181','Transfer Sent',1.00,'2026-10-09 05:08:48'),(12,'1717289975','Transfer Received',1.00,'2026-10-09 05:08:48'),(13,'1758156181','Deposit',132.00,'2026-10-09 05:12:25'),(14,'1758156181','Withdraw',100.00,'2026-10-09 05:12:37'),(15,'1729761660','Deposit',10000.00,'2026-10-09 05:15:34'),(16,'1729761660','Withdraw',51.00,'2026-10-09 05:15:51'),(17,'1757203450','Deposit',1000.00,'2026-10-09 07:09:46'),(18,'1757203450','Withdraw',500.00,'2026-10-09 07:09:59'),(19,'1757203450','Transfer Sent',100.00,'2026-10-09 07:11:11'),(20,'1729761660','Transfer Received',100.00,'2026-10-09 07:11:11'),(21,'1758156181','Deposit',5000.00,'2026-10-09 07:29:46'),(22,'1758156181','Withdraw',2500.00,'2026-10-09 07:31:03'),(23,'1272610489','Deposit',8000.00,'2026-10-09 07:50:57'),(24,'1272610489','Withdraw',1000.00,'2026-10-09 07:51:21'),(25,'1272610489','Transfer Sent',5000.00,'2026-10-09 07:53:05'),(26,'1757203450','Transfer Received',5000.00,'2026-10-09 07:53:05'),(27,'1272610489','Deposit',6000.00,'2026-10-17 06:11:57');
/*!40000 ALTER TABLE `transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'test1','abc@gmail.com','10101010','1029','2026-10-06 15:13:20'),(2,'test2','bac@gmail.com','202020','202020','2026-10-06 15:21:17'),(3,'test3','pqr@gmail.com','55555','55555','2026-10-06 15:24:19'),(4,'saurabh','saurabh@yahoo.com','12345678','12345','2026-10-08 14:24:32'),(5,'riddhi','rid@gmail.com','9022611257','12345678','2026-10-09 05:03:34'),(6,'vaishnavi V','vaish@gmail.com','11111111111','12345678','2026-10-09 05:14:43'),(7,'riddhik','riddhi@gmail.com','1234567890','12345678','2026-10-09 07:09:07'),(8,'Yadnesh','Yadnesh@gmail.com','102938','102938','2026-10-09 07:50:02');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-01 23:39:32
