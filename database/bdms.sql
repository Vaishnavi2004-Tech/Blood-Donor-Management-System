CREATE DATABASE  IF NOT EXISTS `bdms` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `bdms`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: bdms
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
-- Table structure for table `admin_account`
--

DROP TABLE IF EXISTS `admin_account`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_account` (
  `admin_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `mobile` varchar(15) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`admin_id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin_account`
--

LOCK TABLES `admin_account` WRITE;
/*!40000 ALTER TABLE `admin_account` DISABLE KEYS */;
INSERT INTO `admin_account` VALUES (1,'admin','admin123','vaishnavimanju023@gmail.com','8940905455','2026-06-15 13:55:22');
/*!40000 ALTER TABLE `admin_account` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `all_donors`
--

DROP TABLE IF EXISTS `all_donors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `all_donors` (
  `donor_id` int NOT NULL,
  `fullname` varchar(100) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `bloodgroup` varchar(10) DEFAULT NULL,
  `mobilenumber` varchar(15) DEFAULT NULL,
  `emailid` varchar(100) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `address` varchar(500) DEFAULT NULL,
  `photo` varchar(200) DEFAULT NULL,
  `status` enum('ACTIVE','INACTIVE') DEFAULT 'ACTIVE',
  PRIMARY KEY (`donor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `all_donors`
--

LOCK TABLES `all_donors` WRITE;
/*!40000 ALTER TABLE `all_donors` DISABLE KEYS */;
/*!40000 ALTER TABLE `all_donors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `deleted_donor`
--

DROP TABLE IF EXISTS `deleted_donor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `deleted_donor` (
  `donor_id` int NOT NULL,
  `fullname` varchar(100) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `bloodgroup` varchar(10) DEFAULT NULL,
  `mobilenumber` varchar(15) DEFAULT NULL,
  `emailid` varchar(100) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `address` varchar(500) DEFAULT NULL,
  `photo` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`donor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `deleted_donor`
--

LOCK TABLES `deleted_donor` WRITE;
/*!40000 ALTER TABLE `deleted_donor` DISABLE KEYS */;
/*!40000 ALTER TABLE `deleted_donor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `deleted_mail`
--

DROP TABLE IF EXISTS `deleted_mail`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `deleted_mail` (
  `mail_id` int NOT NULL AUTO_INCREMENT,
  `donor_id` int DEFAULT NULL,
  `mail_type` varchar(100) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `message` text,
  `status` varchar(50) DEFAULT NULL,
  `sent_date` datetime DEFAULT NULL,
  PRIMARY KEY (`mail_id`),
  KEY `fk_deletedmail_newdonor` (`donor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=59 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `deleted_mail`
--

LOCK TABLES `deleted_mail` WRITE;
/*!40000 ALTER TABLE `deleted_mail` DISABLE KEYS */;
INSERT INTO `deleted_mail` VALUES (26,2,'Blood Requirement Mail','Urgent Blood Requirement – vaishnavi','Dear vaishnavi,\n\nUrgent Requirement!\n\nWe need donors with blood group O+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-06-26 17:41:21'),(34,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-07 19:20:08'),(35,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-07 19:52:10'),(36,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-07 20:08:42');
/*!40000 ALTER TABLE `deleted_mail` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `deleted_sms`
--

DROP TABLE IF EXISTS `deleted_sms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `deleted_sms` (
  `sms_id` int NOT NULL,
  `donor_id` int DEFAULT NULL,
  `sms_type` varchar(50) DEFAULT NULL,
  `message` text,
  `status` varchar(20) DEFAULT NULL,
  `sent_date` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`sms_id`),
  KEY `donor_id` (`donor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `deleted_sms`
--

LOCK TABLES `deleted_sms` WRITE;
/*!40000 ALTER TABLE `deleted_sms` DISABLE KEYS */;
INSERT INTO `deleted_sms` VALUES (3,4,'Registration Confirmation','Dear Subetha, Thank you for registering as a blood donor. Your support can save lives!\n\nRegards,\nBlood Donor Management System','Sent','2026-06-26 12:09:32'),(4,2,'Blood Requirement Alert','Dear vaishnavi,\n\nUrgent Requirement!\n\nWe need donors with blood group O+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-06-26 12:11:21');
/*!40000 ALTER TABLE `deleted_sms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mail_history`
--

DROP TABLE IF EXISTS `mail_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mail_history` (
  `mail_id` int NOT NULL AUTO_INCREMENT,
  `donor_id` int DEFAULT NULL,
  `mail_type` enum('Registration Mail','Camp Alert Mail','Blood Requirement Mail') DEFAULT NULL,
  `subject` varchar(200) DEFAULT NULL,
  `message` text,
  `sent_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`mail_id`),
  KEY `fk_mailhistory_donor` (`donor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mail_history`
--

LOCK TABLES `mail_history` WRITE;
/*!40000 ALTER TABLE `mail_history` DISABLE KEYS */;
INSERT INTO `mail_history` VALUES (35,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','2026-07-07 13:50:08','Sent'),(36,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','2026-07-07 14:22:10','Sent'),(37,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','2026-07-07 14:38:42','Sent'),(38,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','2026-07-07 14:40:18','Sent'),(39,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','2026-07-07 14:49:57','Sent'),(41,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','2026-07-07 15:33:27','Sent'),(42,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','2026-07-07 13:50:08','Sent'),(46,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','2026-07-07 14:49:57','Sent');
/*!40000 ALTER TABLE `mail_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `newdonor`
--

DROP TABLE IF EXISTS `newdonor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `newdonor` (
  `donor_id` int NOT NULL AUTO_INCREMENT,
  `fullname` varchar(100) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `bloodgroup` varchar(10) DEFAULT NULL,
  `mobilenumber` varchar(15) DEFAULT NULL,
  `emailid` varchar(100) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `address` varchar(500) DEFAULT NULL,
  `photo` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`donor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `newdonor`
--

LOCK TABLES `newdonor` WRITE;
/*!40000 ALTER TABLE `newdonor` DISABLE KEYS */;
INSERT INTO `newdonor` VALUES (2,'vaishnavi','Female',21,'O+','8940905455','vaishnavimanju023@gmail.com','Thiruvarur','',NULL),(3,'subetha','Female',21,'O+','7639092070','vaishnavisup@gmail.com','chennai','',NULL),(4,'Subetha','Female',45,'O+','9865934894','vaishnavimanjuq23@gmail.com','Thanjai','Tanjore, Tn','C:\\Users\\acer\\Downloads\\camp.png'),(6,'naveenkumar','Male',27,'O-','9047198702','kmnaveenkumar45@gmail.com','Chennai','Chennai','D:\\BDMS\\Images\\images (3).jpg'),(7,'shalini','Female',21,'B-','9876543210','vaishnavisub@gmail.com','Thiruvarur','manali','D:\\BDMS\\Images\\images1.jpg'),(8,'shalini','Female',21,'B-','9876543210','vaishnavisub@gmail.com','Thiruvarur','manali','D:\\BDMS\\Images\\images1.jpg'),(9,'Naveen','Male',28,'AB-','9876543210','vaishnavimanju023@gmail.com','chennai','channai','D:\\BDMS\\Images\\images (1).jpg'),(11,'Subramaniyan','Male',52,'AB-','8489763415','subramaniyansubetha@gmail.com','Nagappatinam','vetaikaranirpu',NULL),(17,'Tara','Female',26,'AB+','8940905455','vaishnavimanju023@gmail.com','Madhurai','Madhurai','D:\\BDMS\\Images\\images1.jpg'),(20,'Vaishu','Female',22,'A+','8940905455','vaishnavimanju023@gmail.com','Thanjavur','TN',NULL),(21,'maya','Female',23,'A-','7639092070','vaishnavimanju023@gmail.com','Thiruthuraipoondi','Thiruvarur',NULL),(22,'tara','Female',24,'O+','7639092070','vaishnavimanjuq23@gmail.com','Kanjeepuram','Chennai',NULL),(23,'Sandhiya','Female',53,'B+','9865934894','vaishnavimanjuq23@gmail.com','Karaikal','Pondicherry',NULL);
/*!40000 ALTER TABLE `newdonor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `otp_verification`
--

DROP TABLE IF EXISTS `otp_verification`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `otp_verification` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(255) NOT NULL,
  `otp` varchar(10) NOT NULL,
  `expiry_time` datetime NOT NULL,
  `mobile` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `otp_verification`
--

LOCK TABLES `otp_verification` WRITE;
/*!40000 ALTER TABLE `otp_verification` DISABLE KEYS */;
INSERT INTO `otp_verification` VALUES (1,'vaishnavimanju023@gmail.com','179840','2026-06-17 21:03:47',NULL),(2,'vaishnavimanju023@gmail.com','189758','2026-06-17 21:04:10',NULL),(3,'vaishnavimanju023@gmail.com','248591','2026-06-17 21:04:14',NULL),(4,'vaishnavimanju023@gmail.com','254172','2026-06-17 21:13:36',NULL),(5,'vaishnavimanju023@gmail.com','168802','2026-06-17 21:16:42',NULL),(6,'vaishnavimanju023@gmail.com','701421','2026-06-17 21:17:46',NULL),(7,'vaishnavimanju023@gmail.com','784235','2026-06-22 10:25:37',NULL),(8,'vaishnavimanju023@gmail.com','822824','2026-06-25 09:44:30',NULL),(9,'vaishnavimanju023@gmail.com','789373','2026-06-25 09:48:53',NULL),(10,'vaishnavimanju023@gmail.com','167762','2026-06-26 18:27:56','8940905455');
/*!40000 ALTER TABLE `otp_verification` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permanent_deleted_donor`
--

DROP TABLE IF EXISTS `permanent_deleted_donor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permanent_deleted_donor` (
  `s_no` int NOT NULL AUTO_INCREMENT,
  `donor_id` int NOT NULL,
  `fullname` varchar(100) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `bloodgroup` varchar(5) DEFAULT NULL,
  `mobilenumber` varchar(15) DEFAULT NULL,
  `emailid` varchar(100) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `deleted_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`s_no`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permanent_deleted_donor`
--

LOCK TABLES `permanent_deleted_donor` WRITE;
/*!40000 ALTER TABLE `permanent_deleted_donor` DISABLE KEYS */;
INSERT INTO `permanent_deleted_donor` VALUES (1,10,'Sanjay','Male',24,'A-','9876543210','vaishnavimanjuq23@gmail.com','chennai','mylapore','D:\\BDMS\\Images\\images.jpg','2026-06-17 10:35:00'),(2,12,'','Male',12,'A+','','','','',NULL,'2026-06-17 10:34:52'),(3,13,'Manju','Female',223,'AB+','8940905455','vaishnavimanju023@gmail.com','Thiruvarur','Thiruvarur TN','D:\\BDMS\\Images\\image2.jpg','2026-06-17 10:34:57'),(4,15,'subetha','Female',43,'AB-','9876543210','vaishnavisup@gmail.com','tvr','tvr',NULL,'2026-06-17 10:35:49'),(5,16,'Vaishu','Female',32,'AB-','23456','vaishu@gmail.com','tvr','tvr',NULL,'2026-06-17 10:34:46'),(6,18,'vaishnavi','Female',24,'O+','6546546543','vaishnavisup@gmail.com','444','4444',NULL,'2026-07-07 09:00:05'),(7,19,'Tara','Male',24,'B+','8940905455','vaishnavimanju023@gmail.com','Thiruvarur','Malaysia','D:\\BDMS\\Images\\image2.jpg','2026-06-26 12:08:21'),(8,22,'tara','Female',24,'O+','7639092070','vaishnavimanjuq23@gmail.com','Kanjeepuram','Chennai',NULL,'2026-06-26 16:28:29'),(9,14,'vaishnavi','Female',22,'O+','9876543210','vaishnavimanju023@gmail.com','tvr','tvr','D:\\BDMS\\Images\\image2.jpg','2026-07-07 09:17:31'),(10,14,'vaishnavi','Female',22,'O+','9876543210','vaishnavimanju023@gmail.com','tvr','tvr','D:\\BDMS\\Images\\image2.jpg','2026-07-07 09:19:37'),(11,3,'subetha','Female',21,'O+','7639092070','vaishnavisup@gmail.com','chennai','',NULL,'2026-07-07 13:55:54'),(12,3,'subetha','Female',21,'O+','7639092070','vaishnavisup@gmail.com','chennai','',NULL,'2026-07-07 14:16:41'),(13,3,'subetha','Female',21,'O+','7639092070','vaishnavisup@gmail.com','chennai','',NULL,'2026-07-07 14:18:25'),(14,3,'subetha','Female',21,'O+','7639092070','vaishnavisup@gmail.com','chennai','',NULL,'2026-07-07 14:21:36'),(15,18,'vaishnavi','Female',24,'O+','6546546543','vaishnavisup@gmail.com','444','4444',NULL,'2026-07-07 15:33:07'),(16,2,'vaishnavi','Female',21,'O+','8940905455','vaishnavimanju023@gmail.com','Thiruvarur','',NULL,'2026-07-09 04:26:57'),(17,17,'Tara','Female',26,'AB+','8940905455','vaishnavimanju023@gmail.com','Madhurai','Madhurai','D:\\BDMS\\Images\\images1.jpg','2026-07-09 04:30:34');
/*!40000 ALTER TABLE `permanent_deleted_donor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permanent_deleted_mail`
--

DROP TABLE IF EXISTS `permanent_deleted_mail`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permanent_deleted_mail` (
  `mail_id` int NOT NULL,
  `donor_id` int DEFAULT NULL,
  `mail_type` varchar(100) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `message` text,
  `status` varchar(50) DEFAULT NULL,
  `sent_date` datetime DEFAULT NULL,
  `deleted_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`mail_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permanent_deleted_mail`
--

LOCK TABLES `permanent_deleted_mail` WRITE;
/*!40000 ALTER TABLE `permanent_deleted_mail` DISABLE KEYS */;
INSERT INTO `permanent_deleted_mail` VALUES (6,10,'Registration Mail','Blood Donation Registration Confirmation','Dear Sanjay,\n\nThank you for registering as a blood donor.\nYour support can save lives!\n\nRegards,\nBlood Donor Management System','Sent','2026-06-15 19:09:24','2026-06-16 04:25:10'),(15,2,'Blood Requirement Mail','Urgent Blood Requirement – vaishnavi','Dear vaishnavi,\n\nUrgent Requirement!\n\nWe need donors with blood group O+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-06-17 17:17:25','2026-06-26 11:51:25'),(16,2,'Registration Mail','Blood Donation Registration Confirmation','Dear vaishnavi,\n\nThank you for registering as a blood donor.\nYour support can save lives!\n\nRegards,\nBlood Donor Management System','Sent','2026-06-26 17:04:34','2026-06-26 11:51:25'),(17,2,'Registration Mail','Blood Donation Registration Confirmation','Dear vaishnavi,\n\nThank you for registering as a blood donor.\nYour support can save lives!\n\nRegards,\nBlood Donor Management System','Sent','2026-06-26 17:20:05','2026-06-26 11:51:25'),(18,4,'Blood Requirement Mail','Urgent Blood Requirement – Subetha','Dear Subetha,\n\nUrgent Requirement!\n\nWe need donors with blood group O+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-06-17 17:17:41','2026-07-07 13:48:40'),(19,22,'Blood Requirement Mail','Urgent Blood Requirement – tara','Dear tara,\n\nUrgent Requirement!\n\nWe need donors with blood group O+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-06-26 17:41:50','2026-06-26 16:31:56'),(20,3,'Blood Requirement Mail','Urgent Blood Requirement – subetha','Dear subetha,\n\nUrgent Requirement!\n\nWe need donors with blood group O+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-06-17 17:17:34','2026-07-07 09:22:14'),(21,3,'Blood Requirement Mail','Urgent Blood Requirement – subetha','Dear subetha,\n\nUrgent Requirement!\n\nWe need donors with blood group O+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-06-26 17:41:27','2026-07-07 09:22:14'),(23,4,'Registration Mail','Blood Donation Registration Confirmation','Dear Subetha,\n\nThank you for registering as a blood donor.\nYour support can save lives!\n\nRegards,\nBlood Donor Management System','Sent','2026-06-26 17:39:31','2026-07-07 13:48:40'),(24,4,'Blood Requirement Mail','Urgent Blood Requirement – Subetha','Dear Subetha,\n\nUrgent Requirement!\n\nWe need donors with blood group O+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-06-26 17:41:32','2026-07-07 13:48:40'),(37,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-07 20:10:18','2026-07-07 16:08:49'),(38,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-07 20:19:57','2026-07-07 16:35:52'),(40,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-07 21:03:27','2026-07-07 16:35:49'),(43,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-07 20:08:42','2026-07-07 16:35:47'),(45,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-07 20:19:57','2026-07-07 16:35:45'),(47,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-07 21:03:27','2026-07-07 16:35:43'),(48,23,NULL,'Blood Requirement Alert','Urgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!',NULL,'2026-07-07 20:19:58','2026-07-07 16:35:16'),(49,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-07 20:08:42','2026-07-07 16:35:41'),(50,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-07 21:03:27','2026-07-07 16:35:39'),(51,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-07 19:52:10','2026-07-07 16:35:37'),(52,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-07 20:08:42','2026-07-07 16:35:21'),(53,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-07 19:20:08','2026-07-07 16:35:24'),(54,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-07 20:10:18','2026-07-07 16:35:35'),(55,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-07 20:19:57','2026-07-07 16:35:27'),(56,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-07 21:03:27','2026-07-07 16:35:33'),(57,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-07 20:10:18','2026-07-07 16:35:31'),(58,23,'Blood Requirement Mail','Urgent Blood Requirement – Sandhiya','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-07 19:52:10','2026-07-07 16:35:29');
/*!40000 ALTER TABLE `permanent_deleted_mail` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permanent_deleted_sms`
--

DROP TABLE IF EXISTS `permanent_deleted_sms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permanent_deleted_sms` (
  `sms_id` int NOT NULL,
  `donor_id` int DEFAULT NULL,
  `sms_type` varchar(50) DEFAULT NULL,
  `message` text,
  `status` varchar(20) DEFAULT NULL,
  `sent_date` timestamp NULL DEFAULT NULL,
  `deleted_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`sms_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permanent_deleted_sms`
--

LOCK TABLES `permanent_deleted_sms` WRITE;
/*!40000 ALTER TABLE `permanent_deleted_sms` DISABLE KEYS */;
INSERT INTO `permanent_deleted_sms` VALUES (1,2,'Registration Confirmation','Dear vaishnavi, Thank you for registering as a blood donor. Your support can save lives!\n\nRegards,\nBlood Donor Management System','Sent','2026-06-26 11:34:34','2026-06-27 08:17:27'),(2,2,'Registration Confirmation','Dear vaishnavi, Thank you for registering as a blood donor. Your support can save lives!\n\nRegards,\nBlood Donor Management System','Sent','2026-06-26 11:50:06','2026-06-27 08:17:31'),(6,4,'Blood Requirement Alert','Dear Subetha,\n\nUrgent Requirement!\n\nWe need donors with blood group O+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-06-26 12:11:33','2026-06-26 12:42:39'),(8,18,'Blood Requirement Alert','Dear vaishnavi,\n\nUrgent Requirement!\n\nWe need donors with blood group O+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-06-26 12:11:44','2026-06-26 12:43:02'),(10,23,'Registration Confirmation','Dear Sandhiya, Thank you for registering as a blood donor. Your support can save lives!\n\nRegards,\nBlood Donor Management System','Sent','2026-06-27 08:11:46','2026-07-09 04:47:22'),(11,23,'Registration Confirmation','Dear Sandhiya, Thank you for registering as a blood donor. Your support can save lives!\n\nRegards,\nBlood Donor Management System','Sent','2026-06-27 08:11:56','2026-07-07 13:51:30'),(18,23,NULL,'Urgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!',NULL,'2026-07-07 14:49:58','2026-07-09 07:23:51');
/*!40000 ALTER TABLE `permanent_deleted_sms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sms_history`
--

DROP TABLE IF EXISTS `sms_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sms_history` (
  `sms_id` int NOT NULL AUTO_INCREMENT,
  `donor_id` int DEFAULT NULL,
  `sms_type` varchar(50) DEFAULT NULL,
  `message` text,
  `status` varchar(20) DEFAULT NULL,
  `sent_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`sms_id`),
  KEY `fk_smshistory_donor` (`donor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sms_history`
--

LOCK TABLES `sms_history` WRITE;
/*!40000 ALTER TABLE `sms_history` DISABLE KEYS */;
INSERT INTO `sms_history` VALUES (5,3,'Blood Requirement Alert','Dear subetha,\n\nUrgent Requirement!\n\nWe need donors with blood group O+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-06-26 12:11:27'),(9,22,'Blood Requirement Alert','Dear tara,\n\nUrgent Requirement!\n\nWe need donors with blood group O+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-06-26 12:11:50'),(12,23,'Registration Confirmation','Dear Sandhiya, Thank you for registering as a blood donor. Your support can save lives!\n\nRegards,\nBlood Donor Management System','Sent','2026-06-27 08:14:13'),(13,23,'Blood Requirement Alert','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-07 13:50:08'),(14,23,'Blood Requirement Alert','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-07 14:22:12'),(15,23,'Blood Requirement Alert','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-07 14:38:43'),(16,23,'Blood Requirement Alert','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-07 14:40:19'),(17,23,'Blood Requirement Alert','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-07 14:49:58'),(19,23,'Blood Requirement Alert','Dear Sandhiya,\n\nUrgent Requirement!\n\nWe need donors with blood group B+. If you are available, please contact the blood bank.\n\nContact - +91 89409 05455\n\nThank you!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-07 15:33:30'),(20,22,'Registration Confirmation','Dear tara, Thank you for registering as a blood donor. Your support can save lives!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-09 04:43:39'),(21,22,'Registration Confirmation','Dear tara, Thank you for registering as a blood donor. Your support can save lives!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-09 04:46:46'),(22,23,'Registration Confirmation','Dear Sandhiya, Thank you for registering as a blood donor. Your support can save lives!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-09 07:19:56'),(23,23,'Registration Confirmation','Dear Sandhiya, Thank you for registering as a blood donor. Your support can save lives!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-09 07:20:06'),(24,23,'Registration Confirmation','Dear Sandhiya, Thank you for registering as a blood donor. Your support can save lives!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-09 07:20:11'),(25,23,'Registration Confirmation','Dear Sandhiya, Thank you for registering as a blood donor. Your support can save lives!\n\nRegards,\nBlood Donor Management System','Sent','2026-07-11 14:45:41');
/*!40000 ALTER TABLE `sms_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock`
--

DROP TABLE IF EXISTS `stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock` (
  `blood` varchar(20) DEFAULT NULL,
  `units` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock`
--

LOCK TABLES `stock` WRITE;
/*!40000 ALTER TABLE `stock` DISABLE KEYS */;
INSERT INTO `stock` VALUES ('A+',38),('A-',11),('B+',11),('B-',3),('AB+',9),('AB-',2),('O+',11),('O-',3);
/*!40000 ALTER TABLE `stock` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-11 20:27:04
