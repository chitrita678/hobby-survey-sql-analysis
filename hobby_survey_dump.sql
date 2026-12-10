-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: hobby_survey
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
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(50) NOT NULL,
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Creative Arts'),(2,'Outdoor/Fitness'),(3,'Mind Games'),(4,'Leisure/Learning');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `survey_results`
--

DROP TABLE IF EXISTS `survey_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `survey_results` (
  `result_id` int NOT NULL AUTO_INCREMENT,
  `category_id` int NOT NULL,
  `hobby_name` varchar(60) NOT NULL,
  `region` varchar(10) NOT NULL,
  `participants` bigint DEFAULT NULL,
  `percentage` decimal(4,1) DEFAULT NULL,
  `basis` varchar(60) DEFAULT NULL,
  PRIMARY KEY (`result_id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `survey_results_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `survey_results`
--

LOCK TABLES `survey_results` WRITE;
/*!40000 ALTER TABLE `survey_results` DISABLE KEYS */;
INSERT INTO `survey_results` VALUES (1,1,'Sketching/Drawing','US',76000000,29.0,'US adults'),(2,1,'Paper Quilling','US',NULL,NULL,'No reliable estimate'),(3,2,'Hiking','US',63400000,20.5,'Americans age 6+'),(4,2,'Gardening','US',194000000,74.0,'US adults, lifetime'),(5,3,'Chess','US',35000000,15.0,'US adults'),(6,3,'Puzzles (jigsaws)','US',126000000,48.0,'US adults'),(7,4,'Reading novels','US',98000000,37.6,'US adults'),(8,4,'Listening to music','US',228000000,87.0,'Americans, daily'),(9,1,'DIY & Arts/Crafts','India',361,17.0,'2,068 respondents'),(10,2,'Outdoor Activities','India',569,28.0,'2,068 respondents'),(11,2,'Gardening & Plants','India',649,31.0,'2,068 respondents'),(12,3,'Board/Card Games','India',429,21.0,'2,068 respondents'),(13,4,'Reading','India',977,47.0,'2,068 respondents'),(14,4,'Making Music','India',443,21.0,'2,068 respondents');
/*!40000 ALTER TABLE `survey_results` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-10 18:25:53
