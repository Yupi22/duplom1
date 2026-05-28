-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: cfif31.ru    Database: ISPr25-24_GryaznovNS_duplom
-- ------------------------------------------------------
-- Server version	8.0.45-0ubuntu0.24.04.1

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
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `customer_id` int NOT NULL AUTO_INCREMENT,
  `company_name` varchar(200) NOT NULL,
  `contact_person` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` text,
  `inn` varchar(12) DEFAULT NULL,
  `kpp` varchar(9) DEFAULT NULL,
  `ogrn` varchar(15) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'РЖД Логистика','Иванов И.И.','info@rzd-log.ru','+7 (495) 123-45-67','г. Москва, ул. Ленина, 1','7701234567','770101001','1027700123456','2026-05-27 20:55:06','2026-05-27 20:55:06'),(2,'ТрансСтрой','Петров П.П.','info@transstroy.ru','+7 (495) 234-56-78','г. Москва, ул. Строителей, 10','7702345678','770201002','1027700234567','2026-05-27 20:55:06','2026-05-27 20:55:06'),(3,'ТехноИнтеграция','Сидоров С.С.','info@techno.ru','+7 (495) 345-67-89','г. Москва, ул. Техническая, 5','7703456789','770301003','1027700345678','2026-05-27 20:55:06','2026-05-27 20:55:06'),(4,'БизнесСофт','Козлова А.В.','info@bizsoft.ru','+7 (495) 456-78-90','г. Москва, ул. Софтверная, 15','7704567890','770401004','1027700456789','2026-05-27 20:55:06','2026-05-27 20:55:06');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employees`
--

DROP TABLE IF EXISTS `employees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees` (
  `employee_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `patronymic` varchar(50) DEFAULT NULL,
  `position` varchar(100) NOT NULL,
  `department` varchar(100) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `hire_date` date DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `login` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `last_login` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`employee_id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `login` (`login`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employees`
--

LOCK TABLES `employees` WRITE;
/*!40000 ALTER TABLE `employees` DISABLE KEYS */;
INSERT INTO `employees` VALUES (1,'Иван','Иванов','Петрович','Генеральный директор','Руководство','ivanov@rzd-tech.ru','+7 (495) 111-22-33','2024-01-15',1,'ivanov','admin123','2026-05-27 23:57:42','2026-05-27 20:55:06','2026-05-27 20:57:42'),(2,'Петр','Петров','Сергеевич','Руководитель проектов','Управление проектами','petrov@rzd-tech.ru','+7 (495) 444-55-66','2024-01-20',1,'petrov','admin123','2026-05-27 23:56:39','2026-05-27 20:55:06','2026-05-27 20:56:39'),(3,'Анна','Сидорова','Алексеевна','Ведущий разработчик','Разработка','sidorova@rzd-tech.ru','+7 (495) 777-88-99','2024-02-01',1,'sidorova','admin123','2026-05-27 23:56:38','2026-05-27 20:55:06','2026-05-27 20:56:38'),(4,'Дмитрий','Козлов','Андреевич','Системный администратор','IT отдел','kozlov@rzd-tech.ru','+7 (495) 888-99-00','2024-02-15',1,'kozlov','admin123','2026-05-27 23:56:36','2026-05-27 20:55:06','2026-05-27 20:56:36'),(5,'Елена','Новикова','Владимировна','Бухгалтер','Бухгалтерия','novikova@rzd-tech.ru','+7 (495) 999-00-11','2024-03-01',1,'novikova','admin123','2026-05-27 23:56:34','2026-05-27 20:55:06','2026-05-27 20:56:34'),(6,'Admin','Adminov','Adminovich','Администратор','Администрирование','admin@rzd-tech.ru','+7 (495) 000-00-00','2024-01-01',1,'admin','admin123',NULL,'2026-05-27 20:55:06','2026-05-27 20:55:06');
/*!40000 ALTER TABLE `employees` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `expenses`
--

DROP TABLE IF EXISTS `expenses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `expenses` (
  `expense_id` int NOT NULL AUTO_INCREMENT,
  `project_id` int DEFAULT NULL,
  `expense_type` enum('hosting','domain','ssl','development','design','other') NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `expense_date` date DEFAULT NULL,
  `description` text,
  `paid_by` int DEFAULT NULL,
  `payment_status` enum('pending','paid','overdue') DEFAULT 'pending',
  `invoice_number` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`expense_id`),
  KEY `project_id` (`project_id`),
  KEY `paid_by` (`paid_by`),
  CONSTRAINT `expenses_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`project_id`) ON DELETE CASCADE,
  CONSTRAINT `expenses_ibfk_2` FOREIGN KEY (`paid_by`) REFERENCES `employees` (`employee_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expenses`
--

LOCK TABLES `expenses` WRITE;
/*!40000 ALTER TABLE `expenses` DISABLE KEYS */;
INSERT INTO `expenses` VALUES (1,1,'hosting',5000.00,'2024-02-01','Хостинг на полгода',1,'paid','INV-2024-001','2026-05-27 20:55:06'),(2,1,'domain',1500.00,'2024-02-01','Продление домена',1,'paid','INV-2024-002','2026-05-27 20:55:06'),(4,3,'ssl',3000.00,'2024-03-01','SSL сертификат',3,'pending','INV-2024-004','2026-05-27 20:55:06'),(6,1,'design',15000.00,'2024-02-10','Дизайн интерфейса',1,'paid','INV-2024-006','2026-05-27 20:55:06'),(7,4,'development',100000.00,'2024-03-10','Разработка мобильного приложения',2,'pending','INV-2024-007','2026-05-27 20:55:06'),(8,5,'hosting',30000.00,'2024-03-15','Облачные сервисы',1,'paid','INV-2024-008','2026-05-27 20:55:06');
/*!40000 ALTER TABLE `expenses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory`
--

DROP TABLE IF EXISTS `inventory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory` (
  `inventory_id` int NOT NULL AUTO_INCREMENT,
  `inventory_number` varchar(50) NOT NULL,
  `item_name` varchar(200) NOT NULL,
  `item_type` enum('printer','computer','monitor','chair','table','desk','lamp','phone','other') NOT NULL,
  `brand` varchar(100) DEFAULT NULL,
  `model` varchar(100) DEFAULT NULL,
  `serial_number` varchar(100) DEFAULT NULL,
  `location` varchar(200) DEFAULT NULL,
  `room_number` varchar(50) DEFAULT NULL,
  `assigned_to` int DEFAULT NULL,
  `purchase_date` date DEFAULT NULL,
  `purchase_price` decimal(15,2) DEFAULT NULL,
  `status` enum('in_use','in_stock','repair','written_off') DEFAULT 'in_use',
  `condition` enum('excellent','good','satisfactory','poor') DEFAULT 'good',
  `description` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`inventory_id`),
  UNIQUE KEY `inventory_number` (`inventory_number`),
  KEY `assigned_to` (`assigned_to`),
  CONSTRAINT `inventory_ibfk_1` FOREIGN KEY (`assigned_to`) REFERENCES `employees` (`employee_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory`
--

LOCK TABLES `inventory` WRITE;
/*!40000 ALTER TABLE `inventory` DISABLE KEYS */;
INSERT INTO `inventory` VALUES (1,'INV-001','Принтер HP LaserJet Pro','printer','HP','LaserJet Pro M404dn','HP-2024-001','Офис 101, отдел разработки','101',1,'2023-05-10',25000.00,'in_use','excellent','Основной принтер для печати документов','2026-05-27 20:55:06','2026-05-27 20:55:06'),(2,'INV-002','Офисный стул','chair','Metta','M-8000','MT-2024-002','Офис 101, рабочее место №1','101',1,'2023-06-15',12000.00,'in_use','good','Компьютерное кресло с подлокотниками','2026-05-27 20:55:06','2026-05-27 20:55:06'),(3,'INV-003','Письменный стол','desk','Ikea','Bekant','IK-2024-003','Офис 101, рабочее место №1','101',1,'2023-04-20',18000.00,'in_use','excellent','Регулируемый по высоте стол','2026-05-27 20:55:06','2026-05-27 20:55:06'),(4,'INV-004','Монитор Dell','monitor','Dell','UltraSharp U2723QE','DL-2024-004','Офис 102, отдел дизайна','102',2,'2023-07-01',45000.00,'in_use','excellent','27\" 4K монитор','2026-05-27 20:55:06','2026-05-27 20:55:06'),(5,'INV-005','Ноутбук HP','computer','HP','EliteBook 840','HP-2024-005','Офис 102, рабочее место','102',2,'2023-08-10',85000.00,'in_use','good','Ноутбук для разработчика','2026-05-27 20:55:06','2026-05-27 20:55:06'),(6,'INV-006','Офисный стул','chair','Metta','M-6000','MT-2024-006','Офис 103, переговорная','103',NULL,'2023-09-05',8000.00,'in_use','good','Гостевой стул','2026-05-27 20:55:06','2026-05-27 20:55:06'),(7,'INV-007','Лампа настольная','lamp','Xiaomi','Mjtds','XM-2024-007','Офис 101, стол менеджера','101',1,'2023-10-12',2500.00,'in_use','excellent','Светодиодная лампа с регулировкой','2026-05-27 20:55:06','2026-05-27 20:55:06'),(8,'INV-008','Принтер Canon','printer','Canon','Pixma G1411','CN-2024-008','Офис 104, бухгалтерия','104',NULL,'2023-11-20',18000.00,'repair','satisfactory','В ремонте, неисправен картридж','2026-05-27 20:55:06','2026-05-27 20:55:06'),(10,'INV-010','Стол переговорный','table','Ikea','Idasen','IK-2024-010','Переговорная комната','103',NULL,'2024-02-01',35000.00,'in_use','excellent','Большой переговорный стол','2026-05-27 20:55:06','2026-05-27 20:55:06'),(11,'INV-011','Монитор LG','monitor','LG','27UL500','LG-2024-011','Офис 101, отдел разработки','101',3,'2024-01-20',32000.00,'in_use','excellent','27\" 4K монитор для разработчика','2026-05-27 20:55:06','2026-05-27 20:55:06'),(12,'INV-012','Клавиатура Logitech','other','Logitech','MX Keys','LOG-2024-012','Офис 101, рабочее место','101',1,'2024-02-10',12000.00,'in_use','excellent','Беспроводная клавиатура','2026-05-27 20:55:06','2026-05-27 20:55:06');
/*!40000 ALTER TABLE `inventory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `projects`
--

DROP TABLE IF EXISTS `projects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `projects` (
  `project_id` int NOT NULL AUTO_INCREMENT,
  `project_name` varchar(200) NOT NULL,
  `customer_id` int DEFAULT NULL,
  `project_manager_id` int DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `status` enum('planned','in_progress','completed','on_hold','cancelled') DEFAULT 'planned',
  `budget` decimal(15,2) DEFAULT NULL,
  `description` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`project_id`),
  KEY `customer_id` (`customer_id`),
  KEY `project_manager_id` (`project_manager_id`),
  CONSTRAINT `projects_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`) ON DELETE SET NULL,
  CONSTRAINT `projects_ibfk_2` FOREIGN KEY (`project_manager_id`) REFERENCES `employees` (`employee_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `projects`
--

LOCK TABLES `projects` WRITE;
/*!40000 ALTER TABLE `projects` DISABLE KEYS */;
INSERT INTO `projects` VALUES (1,'Разработка CRM системы',1,1,'2024-01-15','2024-06-30','in_progress',1500000.00,'Разработка внутренней CRM для управления проектами','2026-05-27 20:55:06','2026-05-27 20:55:06'),(3,'Внедрение BI-системы',1,3,'2024-03-01','2024-08-31','planned',2000000.00,'Аналитическая платформа для отчетности','2026-05-27 20:55:06','2026-05-27 20:55:06'),(4,'Мобильное приложение',3,2,'2024-04-01','2024-09-30','planned',1200000.00,'Разработка мобильного приложения для клиентов','2026-05-27 20:55:06','2026-05-27 20:55:06'),(5,'Миграция в облако',4,1,'2024-03-15','2024-07-15','in_progress',800000.00,'Перенос инфраструктуры в облако','2026-05-27 20:55:06','2026-05-27 20:55:06');
/*!40000 ALTER TABLE `projects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `session_id` int NOT NULL AUTO_INCREMENT,
  `employee_id` int NOT NULL,
  `token` varchar(500) NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text,
  `expires_at` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`session_id`),
  KEY `employee_id` (`employee_id`),
  CONSTRAINT `sessions_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tasks`
--

DROP TABLE IF EXISTS `tasks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tasks` (
  `task_id` int NOT NULL AUTO_INCREMENT,
  `project_id` int DEFAULT NULL,
  `assigned_to` int DEFAULT NULL,
  `task_name` varchar(200) NOT NULL,
  `description` text,
  `priority` enum('low','medium','high','critical') DEFAULT 'medium',
  `status` enum('new','in_progress','testing','completed') DEFAULT 'new',
  `created_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `due_date` date DEFAULT NULL,
  `completed_date` datetime DEFAULT NULL,
  `estimated_hours` decimal(8,2) DEFAULT NULL,
  `actual_hours` decimal(8,2) DEFAULT NULL,
  PRIMARY KEY (`task_id`),
  KEY `project_id` (`project_id`),
  KEY `assigned_to` (`assigned_to`),
  CONSTRAINT `tasks_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`project_id`) ON DELETE CASCADE,
  CONSTRAINT `tasks_ibfk_2` FOREIGN KEY (`assigned_to`) REFERENCES `employees` (`employee_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tasks`
--

LOCK TABLES `tasks` WRITE;
/*!40000 ALTER TABLE `tasks` DISABLE KEYS */;
INSERT INTO `tasks` VALUES (1,1,1,'Разработка архитектуры','Спроектировать БД и API','high','completed','2026-05-27 23:55:06','2024-02-15',NULL,80.00,NULL),(2,1,3,'Разработка фронтенда','Создать интерфейс администратора','high','in_progress','2026-05-27 23:55:06','2024-03-15',NULL,120.00,NULL),(4,3,3,'Настройка серверов','Подготовка инфраструктуры','high','new','2026-05-27 23:55:06','2024-03-20',NULL,60.00,NULL),(5,1,4,'Тестирование','Провести тестирование системы','medium','new','2026-05-27 23:55:06','2024-03-25',NULL,40.00,NULL),(7,4,2,'Анализ требований','Собрать требования к мобильному приложению','high','new','2026-05-27 23:55:06','2024-04-15',NULL,40.00,NULL),(8,5,1,'Планирование миграции','Разработать план переноса данных','high','in_progress','2026-05-27 23:55:06','2024-04-01',NULL,30.00,NULL);
/*!40000 ALTER TABLE `tasks` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-28  1:24:04
