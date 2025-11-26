-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: brms
-- ------------------------------------------------------
-- Server version	8.0.41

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
-- Table structure for table `admins`
--

DROP TABLE IF EXISTS `admins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admins` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','official','capitan') COLLATE utf8mb4_unicode_ci DEFAULT 'admin',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `admins_username_unique` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admins`
--

LOCK TABLES `admins` WRITE;
/*!40000 ALTER TABLE `admins` DISABLE KEYS */;
INSERT INTO `admins` VALUES (1,'Admin','admin','$2y$12$TqTQhjjGvbq1n72NCbnDJOYxHzwpkkodrsSjSN67k8jdZfe3LYuxa','admin','2025-11-01 18:30:21','2025-11-02 01:17:21'),(8,'Official','official','$2y$12$AxMfJqLqJawT4Cy.3lSlAe25wZgGgg/OvCQGH9vet6C90G4yiSD2y','official','2025-11-17 22:52:46','2025-11-17 22:52:46'),(9,'Aiko Elara','aiko123','$2y$12$Nyz.j42KFo6/a3oufHXr8unmSB5vZFBSjmCN9pBAFYhGR50hFOcwa','capitan','2025-11-24 23:33:58','2025-11-25 02:54:57');
/*!40000 ALTER TABLE `admins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `complainant_report`
--

DROP TABLE IF EXISTS `complainant_report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `complainant_report` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned DEFAULT NULL,
  `report_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date_time` datetime NOT NULL,
  `complainant_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_anonymous` tinyint(1) NOT NULL DEFAULT '0',
  `urgency_level` enum('low','medium','high','emergency') COLLATE utf8mb4_unicode_ci NOT NULL,
  `witnesses` text COLLATE utf8mb4_unicode_ci,
  `additional_info` text COLLATE utf8mb4_unicode_ci,
  `status` enum('pending','under_investigation','resolved','rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `complainant_report_user_id_foreign` (`user_id`),
  CONSTRAINT `complainant_report_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `complainant_report`
--

LOCK TABLES `complainant_report` WRITE;
/*!40000 ALTER TABLE `complainant_report` DISABLE KEYS */;
INSERT INTO `complainant_report` VALUES (8,15,'Traffic Accident','Akyat bahays','Nangawat og manok ning bataa cap dakpa nis','Simpak purok 6s','2025-11-21 20:53:00','Charlitp Sparcias','09510290333','charlito@gmail.coms',0,'low','My father','e priso ng bataa caps','under_investigation','2025-11-18 15:48:51','2025-11-25 03:13:02'),(35,1,'Theft/Robbery','sssssssssssssss','sssssssssss','ssssss','2025-11-26 04:07:00','ssssssssss','09989978823','antssssssssssc@gmail.com',0,'low','ssss','sssssssssssssssss','pending','2025-11-25 04:07:53','2025-11-25 04:14:06');
/*!40000 ALTER TABLE `complainant_report` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `document_requests`
--

DROP TABLE IF EXISTS `document_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `document_requests` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `document_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `full_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `purpose` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('pending','ready','reject') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `document_requests_reference_number_unique` (`reference_number`),
  KEY `document_requests_user_id_foreign` (`user_id`),
  CONSTRAINT `document_requests_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `document_requests`
--

LOCK TABLES `document_requests` WRITE;
/*!40000 ALTER TABLE `document_requests` DISABLE KEYS */;
INSERT INTO `document_requests` VALUES (8,14,'Certification','Crausus, Anthony Q.','Purok nangka, lala, lanaoe del norte','09510290543','anthonycrausus14.ncmc@gmail.com','for scholarship','DOC-20251118-ZIGXIA','ready','2025-11-18 11:10:56','2025-11-25 16:44:38'),(9,14,'Clearance Certification','Charlito Sparcia','Purok nangka, lala, lanaoe del norte','09510294445','carlosesparcia322@gmail.com','FOr gago ka','DOC-20251118-BAJT6Q','ready','2025-11-18 11:24:20','2025-11-25 17:16:51'),(10,15,'Clearance Certification','Lady love Opamin','Simpak Purok 3, lala, lanaoe del norte','09510290543','love@gmail.com','For work and please make 2 copies','DOC-20251118-91K2Y4','reject','2025-11-18 15:52:56','2025-11-25 04:32:24'),(11,15,'Clearance Certification','John Doe','Purok 2, Simpak, lala, lanao del norte','09876435676','takasukunami76@gmail.com','For school','DOC-20251119-5NN77A','ready','2025-11-18 20:09:12','2025-11-25 16:58:43'),(12,14,'Certification','charlito carlos esparcia','Purok nangka, lala, lanaoe del norte','09638147576','aaaaaaaaaa@gmail.com','Tesda','DOC-20251125-Z14ZN5','pending','2025-11-24 18:04:08','2025-11-25 16:32:56');
/*!40000 ALTER TABLE `document_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `events`
--

DROP TABLE IF EXISTS `events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `events` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `posted_id` bigint unsigned NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `date` date NOT NULL,
  `posted_by` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `events`
--

LOCK TABLES `events` WRITE;
/*!40000 ALTER TABLE `events` DISABLE KEYS */;
INSERT INTO `events` VALUES (1,2,'System Maintenance Notice','The system will be under maintenance on Friday night for database upgrades. and to those who are not attend die!','2025-09-20','Official','2025-11-01 21:22:31','2025-11-01 21:37:16'),(2,2,'General CLeaning','Participate all purok of simpaks','2025-12-24','Official','2025-11-01 21:36:33','2025-11-01 21:44:23'),(4,1,'General Meeting','Attend all peoples','2025-11-12','admin','2025-11-01 21:51:10','2025-11-01 21:51:25');
/*!40000 ALTER TABLE `events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `folders`
--

DROP TABLE IF EXISTS `folders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `folders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `folder_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `zip_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `original_files` json NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `date_created` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `folders`
--

LOCK TABLES `folders` WRITE;
/*!40000 ALTER TABLE `folders` DISABLE KEYS */;
INSERT INTO `folders` VALUES (22,'Files ni Cap','folder_files-ni-cap_1763481462_691c977654470.zip','[\"example.zip\", \"residency0000000.pdf\", \"REPUBLIC OF THE PHILIPPINES.pdf\"]','Mga Secret ni Cap','2025-11-18','2025-11-18 07:57:42','2025-11-18 07:57:42'),(23,'Files ng official','folder_files-ng-official_1763481505_691c97a16ab2e.zip','[\"DMM Curriculum (1).pdf\"]','Budget for 2026','2025-11-18','2025-11-18 07:58:25','2025-11-18 07:58:25'),(24,'mama','folder_mama_1764080374_6925baf6501a0.zip','[\"residency.docx\"]','mama','2025-11-25','2025-11-25 06:19:34','2025-11-25 06:19:34');
/*!40000 ALTER TABLE `folders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2025_09_12_050443_create_folders_table',1),(5,'2025_09_14_010509_create_personal_access_tokens_table',1),(6,'2025_09_14_034807_create_residents_table',1),(7,'2025_09_14_074640_create_request_documents_table',1),(8,'2025_09_16_023045_create_admins_table',1),(9,'2025_09_16_154843_create_events_table',2),(10,'2025_09_27_050210_create_complainants_table',2),(11,'2025_11_18_160343_add_status_to_residents_table',3),(12,'2025_11_18_181207_add_status_to_residents_table',4),(13,'2025_11_19_035238_modify_status_enum_in_documents_table',5),(14,'2025_11_25_072350_update_admins_role_enum_add_capitan',6),(15,'2025_11_25_113030_update_user_id_nullable_in_complainant_report',7);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  KEY `personal_access_tokens_expires_at_index` (`expires_at`)
) ENGINE=InnoDB AUTO_INCREMENT=304 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
INSERT INTO `personal_access_tokens` VALUES (252,'App\\Models\\User',18,'authToken','a21c83f381a32607bb2a1f0e0115cc2986011a4cac00c3f48de23de861750692','[\"*\"]',NULL,NULL,'2025-11-18 20:06:42','2025-11-18 20:06:42'),(256,'App\\Models\\User',19,'authToken','0c6f06a6ee52f6485ae737d8bb7ff1c6414c09117fac4fc2ea427beaae1ea392','[\"*\"]',NULL,NULL,'2025-11-18 20:49:38','2025-11-18 20:49:38'),(258,'App\\Models\\User',19,'authToken','f739a473fa013a850fb0b58b5295ea9603125f509a8b57eda8b8c1b9060fe519','[\"*\"]',NULL,NULL,'2025-11-18 20:52:33','2025-11-18 20:52:33'),(259,'App\\Models\\User',19,'authToken','80d8b47da2853f4dd3c6dcdb6f5a8eef96d4b76e57080930827b3243b607ac64','[\"*\"]',NULL,NULL,'2025-11-18 20:53:04','2025-11-18 20:53:04'),(294,'App\\Models\\User',23,'authToken','774fdfd7cd11062ed1731ea021dea3fe126b26282bf3c55f72ac76d54e87e352','[\"*\"]',NULL,NULL,'2025-11-25 06:09:34','2025-11-25 06:09:34'),(299,'App\\Models\\User',14,'authToken','5502e3420f739a205374e822f6dc9f271e6d684a62985e0dc6e4d57b663f57a0','[\"*\"]',NULL,NULL,'2025-11-25 13:57:58','2025-11-25 13:57:58'),(303,'App\\Models\\Admin',1,'admin_token','3c3ae6d67e3934fe747f853847a69f57ff78f9f523de4f8a1feb6898b1bd9518','[\"admin\"]','2025-11-25 17:16:52',NULL,'2025-11-25 14:36:36','2025-11-25 17:16:52');
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `residents`
--

DROP TABLE IF EXISTS `residents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `residents` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `first_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `middle_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `suffix` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `birth_date` date NOT NULL,
  `gender` enum('Male','Female') COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('approved','pending','reject') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `place_of_birth` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `civil_status` enum('Single','Married','Widowed','Divorced','Separated') COLLATE utf8mb4_unicode_ci NOT NULL,
  `nationality` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `religion` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `occupation` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `house_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `street` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `zone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `province` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `father_first_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `father_middle_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `father_last_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mother_first_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mother_middle_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mother_maiden_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valid_id_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `upload_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `upload_date` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `residents_email_unique` (`email`),
  KEY `residents_user_id_foreign` (`user_id`),
  CONSTRAINT `residents_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `residents`
--

LOCK TABLES `residents` WRITE;
/*!40000 ALTER TABLE `residents` DISABLE KEYS */;
INSERT INTO `residents` VALUES (12,14,'Charlito','N','Sparcia',NULL,'2003-05-19','Male','approved','ice land','Single','Filipino','Roman Catholic','developer','213123','main street','09988','Baroy, lanao del norte','Lanao del Norte','09510295555','user@gmail.com','Peter','M','Sparcia','Grace','M','Sparcia','uploads/valid_ids/T3zmKNaiVAePUCA2e3Lgi6APr2l5z84kaZQuM7Vg.jpg',NULL,'2025-11-18 10:19:59','2025-11-18 10:19:59','2025-11-24 22:53:52'),(13,15,'Lady love','V','Opamin',NULL,'2006-05-19','Female','approved','New Zeland','Single','Filipino','Roman Catholic','Teacher','213123','main street','92333','lala','Lanao del Norte','09875657767','love@gmail.com','Juan','C','Opamin','Jona joy','V','Opamin','uploads/valid_ids/dTHj1O43l4xW1ZoXTtckH0kOQJel7617lqo3VDm7.jpg',NULL,'2025-11-18 15:45:31','2025-11-18 15:45:31','2025-11-24 23:03:50'),(14,18,'Russel john','N','Constantino',NULL,'2025-08-18','Male','pending','China','Widowed','Filipino','Inglisia','Engineer','213123','main street','09988','Lala','Lanao del Norte','09786545676','russel@gmail.com','Robert','L','Comstantino','Rubelyn','J','Comstantino','uploads/valid_ids/7LZastaaPhFdwdkQEPUVWhRRz0BZWa5ZsNOgPRLL.jpg','1233333','2025-11-19 01:28:44','2025-11-18 17:28:44','2025-11-24 22:58:43'),(15,19,'Jane','M','Tayab',NULL,'2016-10-19','Female','reject','Northern, samar','Single','Filipino','Roman Catholic','Bartinding','123','main street','3324324','lala','Lanao del Norte','09786546787','jane@gmail.com','Coo Martin','B','Tayab','Hannah','L','Tayab','uploads/valid_ids/vzUJblQAn187Vz2nYVgpiHuXsTS84REK09p1rghJ.jpg',NULL,'2025-11-18 20:49:20','2025-11-18 20:49:20','2025-11-18 20:52:02'),(16,20,'Charlito Carlos','Mejos','Esparcia',NULL,'2025-09-14','Male','approved','simpak','Single','Filipino','Inglisia','Teacher','123','p 7','2','lala','lanao del norte','09638147576','carlosesparcia322@gmail.com','carlos','tomada','espacia','mnaomie','buhian','mejos','uploads/valid_ids/rKGc7WXifldCnfNZTl2lxWaDG6aeaeJE57b0xQpT.jpg','23232323','2025-11-25 02:22:51','2025-11-24 18:22:51','2025-11-25 16:23:36'),(17,23,'nana','nana','nana','Sr','2015-06-16','Male','pending','Northern, samar','Single','Filipino','Roman Catholic','developer','213123','main street','09988','lala','Lanao del Norte','09510294444','nana@gmail.com','nana','n','nana','nana','n','nana','uploads/valid_ids/UiaJmlM8gD3GEg0PMtvQ84p05SDNBENDkuHpVmlM.jpg',NULL,'2025-11-25 06:09:14','2025-11-25 06:09:14','2025-11-25 14:59:43'),(18,24,'Anthony','Q.','Crausus',NULL,'2025-11-10','Male','reject','ice land','Single','Filipino','Roman Catholic','developer','aa','p 7','09988','Baroy, lanao del norte','Lanao del Norte','09510290222','takasukunami76@gmail.com','Anthony','Q.','Crausus','mmmmmmmmm','q','mmmmmmm','uploads/valid_ids/tyLbDfodxREtaOhHhnnqNRW7iGlwCGxdFtC4UqR6.jpg','23232323','2025-11-24 23:00:57','2025-11-25 15:00:57','2025-11-25 16:19:43');
/*!40000 ALTER TABLE `residents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('407bHjSqi4V6u00S6FlzS0FOcrgawyPjhNAyWViS',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiaFlZcXM0NkpUMnVmb09UbWd2OVJ1S25lMmhnQ01yWlBWdEk3VWh2eSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1763466256),('7UxUwduoBLRT6zICs4VSox3MzTuJVSPg8ZBjpEjC',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoibmFHRFZrVEJKNEttTnpReThSTUY5bHFqYTl6NE9YR2hFWkZhYTA4ciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9iYWNrdXAiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1763469983),('wuRM3WRBJ8Bk2u6KGtb0xnuuQEVbEFC8IG7TIabh',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiRlMzTVZ2d3QxUGxMOVpHQlpFY05HWkxjM2duUUNLRVM5ck9qMmpuaiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9iYWNrdXAiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1763481235);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `profile` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','admin123@gmail.com',NULL,NULL,'admin123',NULL,'2025-11-25 11:42:48','2025-11-25 11:42:48'),(14,'Charlito Sparcia','user@gmail.com','profiles/1763622317_691ebdad1eed0.jpg',NULL,'$2y$12$DxI8PWEqLoBmmAuLmxpmrumY9fE.6lKSLFiLQ.m2zd10hZrxNRsmS',NULL,'2025-11-18 10:19:59','2025-11-19 23:05:17'),(15,'Lady love Opamin','love@gmail.com',NULL,NULL,'$2y$12$BPDAGkBEVnFhdNu4byHVcOyT0jed04K1Fn.uI5KDC8hsBP9JUhq8S',NULL,'2025-11-18 15:45:31','2025-11-18 15:45:31'),(18,'Russel','rus@gmail.com',NULL,NULL,'$2y$12$7JWRUSlRz2sBj/uQSrxcHuuto4SOYD2QEaYAUHZPLh6v9022I4fFO',NULL,'2025-11-18 17:28:44','2025-11-18 17:28:44'),(19,'Jane Tayab','jane@gmail.com',NULL,NULL,'$2y$12$RjoJShgpnhJuID6/H1eeeex4hq.bZnjmjgAr9jwl2u9i60biQwCPS',NULL,'2025-11-18 20:49:19','2025-11-18 20:49:19'),(20,'Charlito Carlos Esparcia','carlosesparcia322@gmail.com',NULL,NULL,'$2y$12$8TZikqrLYvH5ies0bZyU2eTDJtCq2vyFMSmllpU5MBlQ2MmzcbMx2',NULL,'2025-11-24 18:22:51','2025-11-24 18:22:51'),(23,'nana','nana@gmail.com',NULL,NULL,'$2y$12$6JMEzWxfrxURB66uR5tQh.6o1MT0UXOmu7fyNsynRraSCoLl.gqYu',NULL,'2025-11-25 06:09:14','2025-11-25 06:09:14'),(24,'Crausus, Anthony Q.','lala@gmail.com',NULL,NULL,'$2y$12$LBCo6DtMDKyb4TAHe4B9zuHEd/nqwDMlOIZfW1br.KJBkApX/tl.i',NULL,'2025-11-25 15:00:56','2025-11-25 15:00:56');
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

-- Dump completed on 2025-11-26  9:21:25
