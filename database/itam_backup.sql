-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: itam
-- ------------------------------------------------------
-- Server version	8.0.43

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `devices`
--

DROP TABLE IF EXISTS `devices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `devices` (
  `id` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'it',
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `serial` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `asset_code` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `issue_date` date DEFAULT NULL,
  `user` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `department` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supplier` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `manufacturer` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `warranty_period` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `warranty_type` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_online` tinyint(1) DEFAULT '0',
  `hostname` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mac_address` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qr_code_value` text COLLATE utf8mb4_unicode_ci,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `devices`
--

LOCK TABLES `devices` WRITE;
/*!40000 ALTER TABLE `devices` DISABLE KEYS */;
INSERT INTO `devices` VALUES ('DEV15341260','it','Dell OptiPlex SFF Plus 7020','Workstation','DVZKJ64','501CCDCW',NULL,'tuan','HC-QLNS','TW','TG-QTC','dell','3 năm','tại chỗ','Đang sử dụng',0,'QNA-003','00-50-56-C0-00-08','','test','2025-10-06 01:49:01','2025-10-06 01:49:01'),('DEV16169348','it','Ghế','CCDC','fd33434','12',NULL,'sds','dsd','CN','CTY','deobiet','12 tháng','tại chỗ','Đang sử dụng',0,'fdfg','00-50-56-C0-00-10','','test lần 3','2025-10-06 02:02:49','2025-10-06 02:06:36'),('DEV17382590','it','dfdf','fdfd','434343','505',NULL,'dffsd','fdsfs','CN','CTY','deobiet','12 tháng','tại chỗ','Đang sử dụng',0,'QNA-009','00-50-56-C0-00-11','','test lan 4','2025-10-06 02:23:02','2025-10-06 02:23:02'),('DEV18027896','it','fdfd','fdfd','fdfd','fdfdf',NULL,'fdfd','fdfdf','fdfd','fdfd','fdf','dfd','fdfd','Đang sử dụng',0,'fdf','fdfd','','test lan 5','2025-10-06 02:33:47','2025-10-06 02:33:47'),('DEV29490544','it','Máy trạm Dell OptiPlex 7070','Workstation','9B16X63','501CCDCW',NULL,'Tùng','Tổng hợp','TW','Infonet','HP','3 năm','tại chỗ','Đang sử dụng',0,'DNG-003','00-50-56-C0-00-08','','OK chưa nhỉ','2025-10-05 01:58:10','2025-10-05 01:58:10'),('DEV29912052','it','','','','501CCDC_client',NULL,'tuan','HC-QLNS','','','','3 năm','tại chỗ','Đang sử dụng',0,'','00-50-56-C0-00-08','','','2025-10-05 02:05:12','2025-10-05 02:05:12'),('DEV30520344','it','admin','ytyt','ytrỷy','dsdsd',NULL,'tuan','Tổng hợp','TW','Infonet','HP','3 năm','tại chỗ','Đang sử dụng',0,'DNG-003','00-50-56-C0-00-08','','sdsdfd','2025-10-05 02:15:20','2025-10-05 02:15:20'),('DEV842902090','it','May tram Compaq Elite 8300','Workstation','SGH413SHFM','43434','2014-07-01','chị Thanh','HC-QLNS','TW','Infonet','HP','3 năm','tại chỗ','đang sử dụng',1,'','','','dfgfgfg','2025-10-03 09:38:10','2025-10-05 01:39:51'),('DEV842902091','it','May tram Compaq Elite 8300','','SGH413SHBC','','2014-07-01','chị Sơn','lưu kho','TW','Infonet','HP','3 năm','tại chỗ','Hỏng',0,'','','','','2025-10-03 09:38:10','2025-10-10 07:40:57'),('DEV842902092','it','May tram Compaq Elite 8300','Workstation','SGH413SHCD','503CCDC','2014-07-01','chị Châu','lưu kho','TW','Infonet','HP','3 năm','tại chỗ','Hỏng',0,'QNA-008','00-50-56-C0-00-09','','test lần 2','2025-10-03 09:38:10','2025-10-10 07:41:07'),('DEV842902093','it','May tram Compaq Elite 8300','','SGH413SHGJ','','2014-07-01','Anh Sinh','lưu kho','TW','Infonet','HP','3 năm','tại chỗ','hỏng',0,'','','','','2025-10-03 09:38:10','2025-10-03 09:38:10'),('DEV842902094','it','May tram Compaq Elite 8300','','SGH413SJBS','','2014-07-01','Lĩnh','TCKT','TW','Infonet','HP','3 năm','tại chỗ','đang sử dụng',1,'','','','','2025-10-03 09:38:10','2025-10-03 09:38:10'),('DEV842902095','it','May tram Compaq Elite 8300','','SGH413SJBH','','2014-07-01','Chị Loan','TCKT','TW','Infonet','HP','3 năm','tại chỗ','đang sử dụng',1,'','','','','2025-10-03 09:38:10','2025-10-03 09:38:10'),('DEV842902096','it','May tram Compaq Elite 8300','','SGH413SJBK','','2014-07-01','Hữu Minh','Tín dụng','TW','Infonet','HP','3 năm','tại chỗ','đang sử dụng',1,'','','','','2025-10-03 09:38:10','2025-10-03 09:38:10'),('DEV842902097','it','May tram Compaq Elite 8300','','SGH413SHLQ','','2014-07-01','Thu Hương','lưu kho','TW','Infonet','HP','3 năm','tại chỗ','hỏng',0,'','','','','2025-10-03 09:38:10','2025-10-03 09:38:10'),('DEV842902098','it','May tram Compaq Elite 8300','','SGH413SJB4','','2014-07-01','Chị Lý','Tín dụng','TW','Infonet','HP','3 năm','tại chỗ','đang sử dụng',1,'','','','','2025-10-03 09:38:10','2025-10-03 09:38:10'),('DEV842902099','it','May tram Compaq Elite 8300','','SGH413SJB5','','2014-07-01','Anh Sơn','HC-QLNS','TW','Infonet','HP','3 năm','tại chỗ','đang sử dụng',1,'','','','','2025-10-03 09:38:10','2025-10-03 09:38:10');
/*!40000 ALTER TABLE `devices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incidents`
--

DROP TABLE IF EXISTS `incidents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incidents` (
  `id` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `device_id` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `device_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `report_date` datetime DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `resolved` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incidents`
--

LOCK TABLES `incidents` WRITE;
/*!40000 ALTER TABLE `incidents` DISABLE KEYS */;
/*!40000 ALTER TABLE `incidents` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-13 16:30:42
