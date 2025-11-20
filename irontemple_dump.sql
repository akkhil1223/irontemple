-- MySQL dump 10.13  Distrib 8.1.0, for macos13 (x86_64)
--
-- Host: localhost    Database: irontemple
-- ------------------------------------------------------
-- Server version	8.1.0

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
-- Table structure for table `Admin`
--

DROP TABLE IF EXISTS `Admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Admin` (
  `adminID` int unsigned NOT NULL AUTO_INCREMENT,
  `branchID` int unsigned NOT NULL,
  `role` varchar(50) NOT NULL,
  PRIMARY KEY (`adminID`),
  KEY `branchID` (`branchID`),
  CONSTRAINT `admin_ibfk_1` FOREIGN KEY (`branchID`) REFERENCES `GymBranch` (`branchID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Admin`
--

LOCK TABLES `Admin` WRITE;
/*!40000 ALTER TABLE `Admin` DISABLE KEYS */;
INSERT INTO `Admin` VALUES (1,1,'Branch Manager'),(2,2,'Assistant Manager'),(3,3,'Operations Supervisor'),(4,4,'Front Desk Coordinator'),(5,5,'Membership Manager'),(6,6,'Trainer Coordinator'),(7,7,'Facilities Manager'),(8,8,'Customer Relations Officer'),(9,9,'Fitness Program Director'),(10,10,'Membership Manager'),(11,11,'Branch Manager'),(12,12,'Assistant Manager'),(13,13,'Operations Supervisor'),(14,14,'Front Desk Coordinator'),(15,15,'Membership Manager'),(16,16,'Trainer Coordinator'),(17,17,'Facilities Manager'),(18,18,'Customer Relations Officer'),(19,19,'Fitness Program Director'),(20,20,'Branch Manager');
/*!40000 ALTER TABLE `Admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `AppAccount`
--

DROP TABLE IF EXISTS `AppAccount`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AppAccount` (
  `appUserID` int unsigned NOT NULL AUTO_INCREMENT,
  `password` varchar(255) NOT NULL,
  PRIMARY KEY (`appUserID`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `AppAccount`
--

LOCK TABLES `AppAccount` WRITE;
/*!40000 ALTER TABLE `AppAccount` DISABLE KEYS */;
INSERT INTO `AppAccount` VALUES (1,'pass123'),(2,'pass234'),(3,'pass345'),(4,'pass456'),(5,'pass567'),(6,'pass678'),(7,'pass789'),(8,'pass890'),(9,'pass901'),(10,'pass012'),(11,'pass111'),(12,'pass222'),(13,'pass333'),(14,'pass444'),(15,'pass555'),(16,'pass666'),(17,'pass777'),(18,'pass888'),(19,'pass999'),(20,'pass000');
/*!40000 ALTER TABLE `AppAccount` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `AppAccountMember`
--

DROP TABLE IF EXISTS `AppAccountMember`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AppAccountMember` (
  `appUserID` int unsigned NOT NULL,
  `memberID` int unsigned NOT NULL,
  `name` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`appUserID`,`memberID`),
  UNIQUE KEY `phone` (`phone`),
  KEY `memberID` (`memberID`),
  CONSTRAINT `appaccountmember_ibfk_1` FOREIGN KEY (`appUserID`) REFERENCES `AppAccount` (`appUserID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `appaccountmember_ibfk_2` FOREIGN KEY (`memberID`) REFERENCES `Member` (`memberID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `AppAccountMember`
--

LOCK TABLES `AppAccountMember` WRITE;
/*!40000 ALTER TABLE `AppAccountMember` DISABLE KEYS */;
INSERT INTO `AppAccountMember` VALUES (1,1,'John Doe','555-1010','123 Main St, Boston, MA'),(2,2,'Jane Smith','555-1011','456 Elm St, Cambridge, MA'),(3,3,'Alice Johnson','555-1012','789 Oak St, Somerville, MA'),(4,4,'Bob Brown','555-1013','321 Pine St, Quincy, MA'),(5,5,'Charlie Green','555-1014','654 Maple St, Brookline, MA'),(6,6,'Diana White','555-1015','987 Cedar St, Lowell, MA'),(7,7,'Ethan Black','555-1016','147 Birch St, Worcester, MA'),(8,8,'Fiona Blue','555-1017','258 Spruce St, Salem, MA'),(9,9,'George Gray','555-1018','369 Walnut St, Newton, MA'),(10,10,'Hannah Red','555-1019','159 Chestnut St, Medford, MA'),(11,11,'Ian Orange','555-1020','753 Poplar St, Chelsea, MA'),(12,12,'Julia Purple','555-1021','852 Hickory St, Peabody, MA'),(13,13,'Kevin Yellow','555-1022','951 Ash St, Revere, MA'),(14,14,'Laura Cyan','555-1023','357 Fir St, Everett, MA'),(15,15,'Michael Magenta','555-1024','258 Magnolia St, Malden, MA'),(16,16,'Nina Violet','555-1025','147 Sycamore St, Braintree, MA'),(17,17,'Oscar Lime','555-1026','369 Willow St, Framingham, MA'),(18,18,'Paula Teal','555-1027','753 Redwood St, Lexington, MA'),(19,19,'Quentin Indigo','555-1028','852 Alder St, Concord, MA'),(20,20,'Rachel Coral','555-1029','951 Dogwood St, Waltham, MA');
/*!40000 ALTER TABLE `AppAccountMember` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `AppAccountTrainer`
--

DROP TABLE IF EXISTS `AppAccountTrainer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AppAccountTrainer` (
  `appUserID` int unsigned NOT NULL,
  `trainerID` int unsigned NOT NULL,
  `name` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`appUserID`,`trainerID`),
  UNIQUE KEY `phone` (`phone`),
  KEY `trainerID` (`trainerID`),
  CONSTRAINT `appaccounttrainer_ibfk_1` FOREIGN KEY (`appUserID`) REFERENCES `AppAccount` (`appUserID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `appaccounttrainer_ibfk_2` FOREIGN KEY (`trainerID`) REFERENCES `Trainer` (`trainerID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `AppAccountTrainer`
--

LOCK TABLES `AppAccountTrainer` WRITE;
/*!40000 ALTER TABLE `AppAccountTrainer` DISABLE KEYS */;
INSERT INTO `AppAccountTrainer` VALUES (1,1,'John Smith','555-0101','123 Main St, Boston, MA'),(2,2,'Emily Johnson','555-0102','45 Maple Ave, Cambridge, MA'),(3,3,'Michael Brown','555-0103','78 Oak St, Somerville, MA'),(4,4,'Sarah Davis','555-0104','12 Pine St, Quincy, MA'),(5,5,'David Wilson','555-0105','90 Cedar Rd, Brookline, MA'),(6,6,'Laura Martinez','555-0106','33 Birch St, Lowell, MA'),(7,7,'Daniel Taylor','555-0107','55 Elm St, Worcester, MA'),(8,8,'Olivia Anderson','555-0108','77 Walnut St, Salem, MA'),(9,9,'James Thomas','555-0109','22 Chestnut Ave, Newton, MA'),(10,10,'Sophia Jackson','555-0110','101 Spruce St, Medford, MA'),(11,11,'William White','555-0111','18 Ash St, Chelsea, MA'),(12,12,'Isabella Harris','555-0112','42 Fir Rd, Peabody, MA'),(13,13,'Alexander Clark','555-0113','66 Cypress Ln, Revere, MA'),(14,14,'Mia Lewis','555-0114','89 Redwood St, Everett, MA'),(15,15,'Ethan Robinson','555-0115','34 Willow St, Malden, MA'),(16,16,'Ava Walker','555-0116','58 Poplar Rd, Braintree, MA'),(17,17,'Benjamin Hall','555-0117','21 Magnolia St, Framingham, MA'),(18,18,'Charlotte Allen','555-0118','73 Sycamore St, Lexington, MA'),(19,19,'Lucas Young','555-0119','15 Dogwood Ave, Concord, MA'),(20,20,'Amelia King','555-0120','97 Hawthorn Rd, Waltham, MA');
/*!40000 ALTER TABLE `AppAccountTrainer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Facility`
--

DROP TABLE IF EXISTS `Facility`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Facility` (
  `facilityID` int unsigned NOT NULL AUTO_INCREMENT,
  `branchID` int unsigned NOT NULL,
  `facilityType` varchar(100) NOT NULL,
  `capacity` int DEFAULT NULL,
  `availability` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`facilityID`),
  KEY `branchID` (`branchID`),
  CONSTRAINT `facility_ibfk_1` FOREIGN KEY (`branchID`) REFERENCES `GymBranch` (`branchID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Facility`
--

LOCK TABLES `Facility` WRITE;
/*!40000 ALTER TABLE `Facility` DISABLE KEYS */;
INSERT INTO `Facility` VALUES (1,1,'Treadmill',10,1),(2,1,'Weight Room',15,1),(3,1,'Swimming Pool',20,1),(4,2,'Yoga Studio',12,1),(5,2,'Cardio Zone',10,1),(6,2,'Spin Room',8,1),(7,3,'Treadmill',10,1),(8,3,'Weight Room',15,1),(9,3,'Boxing Area',8,1),(10,4,'Functional Training',12,1),(11,4,'Cardio Zone',10,1),(12,5,'Pilates Studio',10,1),(13,5,'Weight Room',15,1),(14,6,'Swimming Pool',20,1),(15,6,'Treadmill',10,1),(16,7,'Yoga Studio',12,1),(17,7,'Boxing Area',8,1),(18,8,'Spin Room',8,1),(19,9,'Treadmill',10,1),(20,10,'Weight Room',15,1);
/*!40000 ALTER TABLE `Facility` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `FacilityBooking`
--

DROP TABLE IF EXISTS `FacilityBooking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `FacilityBooking` (
  `bookingID` int unsigned NOT NULL AUTO_INCREMENT,
  `facilityID` int unsigned NOT NULL,
  `appUserID` int unsigned NOT NULL,
  `date` date NOT NULL,
  `startTime` time NOT NULL,
  `endTime` time NOT NULL,
  PRIMARY KEY (`bookingID`),
  KEY `facilityID` (`facilityID`),
  KEY `appUserID` (`appUserID`),
  CONSTRAINT `facilitybooking_ibfk_1` FOREIGN KEY (`facilityID`) REFERENCES `Facility` (`facilityID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `facilitybooking_ibfk_2` FOREIGN KEY (`appUserID`) REFERENCES `AppAccount` (`appUserID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `FacilityBooking`
--

LOCK TABLES `FacilityBooking` WRITE;
/*!40000 ALTER TABLE `FacilityBooking` DISABLE KEYS */;
INSERT INTO `FacilityBooking` VALUES (1,1,1,'2025-11-10','08:00:00','09:00:00'),(2,2,2,'2025-11-11','09:00:00','10:00:00'),(3,3,3,'2025-11-12','10:00:00','11:00:00'),(4,4,4,'2025-11-13','11:00:00','12:00:00'),(5,5,5,'2025-11-14','12:00:00','13:00:00'),(6,6,6,'2025-11-15','13:00:00','14:00:00'),(7,7,7,'2025-11-16','14:00:00','15:00:00'),(8,8,8,'2025-11-17','15:00:00','16:00:00'),(9,9,9,'2025-11-18','16:00:00','17:00:00'),(10,10,10,'2025-11-19','17:00:00','18:00:00'),(11,11,11,'2025-11-20','18:00:00','19:00:00'),(12,12,12,'2025-11-21','07:00:00','08:00:00'),(13,13,13,'2025-11-22','08:00:00','09:00:00'),(14,14,14,'2025-11-23','09:00:00','10:00:00'),(15,15,15,'2025-11-24','10:00:00','11:00:00'),(16,16,16,'2025-11-25','11:00:00','12:00:00'),(17,17,17,'2025-11-26','12:00:00','13:00:00'),(18,18,18,'2025-11-27','13:00:00','14:00:00'),(19,19,19,'2025-11-28','14:00:00','15:00:00'),(20,20,20,'2025-11-29','15:00:00','16:00:00');
/*!40000 ALTER TABLE `FacilityBooking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `GymBranch`
--

DROP TABLE IF EXISTS `GymBranch`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `GymBranch` (
  `branchID` int unsigned NOT NULL AUTO_INCREMENT,
  `branchName` varchar(100) NOT NULL,
  `location` varchar(255) NOT NULL,
  `openingHours` time NOT NULL,
  `closingHours` time NOT NULL,
  PRIMARY KEY (`branchID`),
  UNIQUE KEY `branchName` (`branchName`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `GymBranch`
--

LOCK TABLES `GymBranch` WRITE;
/*!40000 ALTER TABLE `GymBranch` DISABLE KEYS */;
INSERT INTO `GymBranch` VALUES (1,'Downtown FitZone','Boston, MA','06:00:00','22:00:00'),(2,'Northside Gym','Cambridge, MA','05:30:00','21:30:00'),(3,'EastEnd Fitness','Somerville, MA','06:00:00','22:00:00'),(4,'PowerHouse','Quincy, MA','05:00:00','23:00:00'),(5,'EliteFit','Brookline, MA','07:00:00','21:00:00'),(6,'IronParadise','Lowell, MA','06:30:00','22:30:00'),(7,'UrbanFlex','Worcester, MA','06:00:00','22:00:00'),(8,'PrimeLift','Salem, MA','05:30:00','23:00:00'),(9,'ActiveLife','Newton, MA','06:00:00','21:30:00'),(10,'MetroFit','Medford, MA','06:00:00','22:00:00'),(11,'CityGym','Chelsea, MA','06:30:00','22:30:00'),(12,'TitanStrength','Peabody, MA','05:00:00','23:00:00'),(13,'NextLevel','Revere, MA','06:00:00','22:00:00'),(14,'PulseFitness','Everett, MA','05:30:00','21:30:00'),(15,'BodyZone','Malden, MA','06:00:00','22:00:00'),(16,'CoreGym','Braintree, MA','06:00:00','22:00:00'),(17,'TheTrainHouse','Framingham, MA','05:00:00','22:00:00'),(18,'LiftLab','Lexington, MA','06:30:00','22:30:00'),(19,'ProGym','Concord, MA','06:00:00','21:30:00'),(20,'BalanceCenter','Waltham, MA','07:00:00','21:00:00');
/*!40000 ALTER TABLE `GymBranch` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `MealPlan`
--

DROP TABLE IF EXISTS `MealPlan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `MealPlan` (
  `mealPlanID` int unsigned NOT NULL AUTO_INCREMENT,
  `planName` varchar(100) NOT NULL,
  `planID` int unsigned NOT NULL,
  `date` date NOT NULL,
  `duration` int DEFAULT NULL,
  `description` text,
  `calories` int DEFAULT NULL,
  PRIMARY KEY (`mealPlanID`),
  KEY `planID` (`planID`),
  CONSTRAINT `mealplan_ibfk_1` FOREIGN KEY (`planID`) REFERENCES `WorkoutPlan` (`planID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `MealPlan`
--

LOCK TABLES `MealPlan` WRITE;
/*!40000 ALTER TABLE `MealPlan` DISABLE KEYS */;
INSERT INTO `MealPlan` VALUES (1,'Weight Loss Plan',1,'2025-01-01',30,'Low-calorie meals for fat reduction',1500),(2,'Muscle Gain',2,'2025-01-02',30,'High-protein meals for muscle building',2500),(3,'Balanced Diet',3,'2025-01-03',30,'Well-rounded diet for overall health',2000),(4,'Keto Plan',4,'2025-01-04',30,'Low-carb ketogenic meals',1800),(5,'Vegan Detox',5,'2025-01-05',30,'Plant-based detox meals',1600),(6,'Paleo Plan',6,'2025-01-06',30,'Paleo-friendly meals',2000),(7,'Cardio Boost',7,'2025-01-07',30,'Meals to support high cardio',1900),(8,'Strength Fuel',8,'2025-01-08',30,'Protein-rich meals for strength training',2300),(9,'Flexi Diet',9,'2025-01-09',30,'Flexible balanced diet',2100),(10,'Recovery Plan',10,'2025-01-10',30,'Meals for muscle recovery',2000),(11,'Endurance Fuel',11,'2025-01-11',30,'Energy-packed meals for endurance',2200),(12,'Low Fat Plan',12,'2025-01-12',30,'Low-fat meals',1800),(13,'High Carb',13,'2025-01-13',30,'Carb-heavy meals for energy',2400),(14,'Gluten-Free',14,'2025-01-14',30,'Gluten-free meal plan',2000),(15,'Detox Cleanse',15,'2025-01-15',30,'Detox meals and juices',1500),(16,'Vegan Muscle',16,'2025-01-16',30,'Vegan high-protein diet',2200),(17,'Keto Boost',17,'2025-01-17',30,'Keto diet with high fats',2100),(18,'Balanced Energy',18,'2025-01-18',30,'Meals for daily energy',2000),(19,'Paleo Strength',19,'2025-01-19',30,'Paleo diet for strength',2300),(20,'Flex Meal Plan',20,'2025-01-20',30,'Flexible meals for active lifestyle',2100);
/*!40000 ALTER TABLE `MealPlan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `MealPlanMember`
--

DROP TABLE IF EXISTS `MealPlanMember`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `MealPlanMember` (
  `mealPlanID` int unsigned NOT NULL,
  `memberID` int unsigned NOT NULL,
  PRIMARY KEY (`mealPlanID`,`memberID`),
  KEY `memberID` (`memberID`),
  CONSTRAINT `mealplanmember_ibfk_1` FOREIGN KEY (`mealPlanID`) REFERENCES `MealPlan` (`mealPlanID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `mealplanmember_ibfk_2` FOREIGN KEY (`memberID`) REFERENCES `Member` (`memberID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `MealPlanMember`
--

LOCK TABLES `MealPlanMember` WRITE;
/*!40000 ALTER TABLE `MealPlanMember` DISABLE KEYS */;
INSERT INTO `MealPlanMember` VALUES (1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8),(9,9),(10,10),(11,11),(12,12),(13,13),(14,14),(15,15),(16,16),(17,17),(18,18),(19,19),(20,20);
/*!40000 ALTER TABLE `MealPlanMember` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `MealPlanTrainer`
--

DROP TABLE IF EXISTS `MealPlanTrainer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `MealPlanTrainer` (
  `mealPlanID` int unsigned NOT NULL,
  `trainerID` int unsigned NOT NULL,
  PRIMARY KEY (`mealPlanID`,`trainerID`),
  KEY `trainerID` (`trainerID`),
  CONSTRAINT `mealplantrainer_ibfk_1` FOREIGN KEY (`mealPlanID`) REFERENCES `MealPlan` (`mealPlanID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `mealplantrainer_ibfk_2` FOREIGN KEY (`trainerID`) REFERENCES `Trainer` (`trainerID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `MealPlanTrainer`
--

LOCK TABLES `MealPlanTrainer` WRITE;
/*!40000 ALTER TABLE `MealPlanTrainer` DISABLE KEYS */;
INSERT INTO `MealPlanTrainer` VALUES (1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8),(9,9),(10,10),(11,11),(12,12),(13,13),(14,14),(15,15),(16,16),(17,17),(18,18),(19,19),(20,20);
/*!40000 ALTER TABLE `MealPlanTrainer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Member`
--

DROP TABLE IF EXISTS `Member`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Member` (
  `memberID` int unsigned NOT NULL AUTO_INCREMENT,
  `branchID` int unsigned NOT NULL,
  `name` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `appUserID` int unsigned DEFAULT NULL,
  PRIMARY KEY (`memberID`),
  UNIQUE KEY `appUserID` (`appUserID`),
  KEY `branchID` (`branchID`),
  CONSTRAINT `member_ibfk_1` FOREIGN KEY (`branchID`) REFERENCES `GymBranch` (`branchID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Member`
--

LOCK TABLES `Member` WRITE;
/*!40000 ALTER TABLE `Member` DISABLE KEYS */;
INSERT INTO `Member` VALUES (1,1,'John Doe','555-1010',1),(2,2,'Jane Smith','555-1011',2),(3,3,'Alice Johnson','555-1012',3),(4,4,'Bob Brown','555-1013',4),(5,5,'Charlie Green','555-1014',5),(6,6,'Diana White','555-1015',6),(7,7,'Ethan Black','555-1016',7),(8,8,'Fiona Blue','555-1017',8),(9,9,'George Gray','555-1018',9),(10,10,'Hannah Red','555-1019',10),(11,11,'Ian Orange','555-1020',11),(12,12,'Julia Purple','555-1021',12),(13,13,'Kevin Yellow','555-1022',13),(14,14,'Laura Cyan','555-1023',14),(15,15,'Michael Magenta','555-1024',15),(16,16,'Nina Violet','555-1025',16),(17,17,'Oscar Lime','555-1026',17),(18,18,'Paula Teal','555-1027',18),(19,19,'Quentin Indigo','555-1028',19),(20,20,'Rachel Coral','555-1029',20);
/*!40000 ALTER TABLE `Member` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Membership`
--

DROP TABLE IF EXISTS `Membership`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Membership` (
  `membershipID` int unsigned NOT NULL AUTO_INCREMENT,
  `memberID` int unsigned NOT NULL,
  `branchID` int unsigned NOT NULL,
  `membershipType` enum('single','recreational','all access') NOT NULL,
  `status` enum('Active','Expired','Cancelled','Paused') NOT NULL DEFAULT 'Active',
  `joinDate` date NOT NULL,
  `endDate` date DEFAULT NULL,
  PRIMARY KEY (`membershipID`),
  KEY `membershipType` (`membershipType`),
  CONSTRAINT `membership_ibfk_1` FOREIGN KEY (`membershipType`) REFERENCES `MembershipType` (`membershipType`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Membership`
--

LOCK TABLES `Membership` WRITE;
/*!40000 ALTER TABLE `Membership` DISABLE KEYS */;
INSERT INTO `Membership` VALUES (1,1,1,'single','Active','2025-01-01','2025-02-01'),(2,2,2,'recreational','Active','2025-02-05','2025-05-05'),(3,3,3,'all access','Active','2025-03-10','2025-09-10'),(4,4,4,'single','Expired','2024-06-01','2024-07-01'),(5,5,5,'recreational','Active','2025-04-15','2025-07-15'),(6,6,6,'all access','Paused','2025-05-01','2025-11-01'),(7,7,7,'single','Active','2025-06-01','2025-07-01'),(8,8,8,'recreational','Cancelled','2025-02-01','2025-05-01'),(9,9,9,'all access','Active','2025-03-01','2025-09-01'),(10,10,10,'single','Active','2025-07-01','2025-08-01'),(11,11,11,'recreational','Active','2025-01-15','2025-04-15'),(12,12,12,'all access','Active','2025-02-20','2025-08-20'),(13,13,13,'single','Active','2025-03-05','2025-04-05'),(14,14,14,'recreational','Active','2025-04-10','2025-07-10'),(15,15,15,'all access','Active','2025-05-15','2025-11-15'),(16,16,16,'single','Active','2025-06-20','2025-07-20'),(17,17,17,'recreational','Active','2025-07-25','2025-10-25'),(18,18,18,'all access','Active','2025-08-30','2026-02-28'),(19,19,19,'single','Active','2025-09-05','2025-10-05'),(20,20,20,'recreational','Active','2025-10-10','2026-01-10');
/*!40000 ALTER TABLE `Membership` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `MembershipType`
--

DROP TABLE IF EXISTS `MembershipType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `MembershipType` (
  `membershipType` enum('single','recreational','all access') NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `description` text,
  PRIMARY KEY (`membershipType`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `MembershipType`
--

LOCK TABLES `MembershipType` WRITE;
/*!40000 ALTER TABLE `MembershipType` DISABLE KEYS */;
INSERT INTO `MembershipType` VALUES ('single',25.00,'Access to gym floor and basic equipment.'),('recreational',45.00,'Includes gym, swimming pool, and group fitness classes.'),('all access',70.00,'Unlimited access to all gym facilities, personal training, and spa.');
/*!40000 ALTER TABLE `MembershipType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Payment`
--

DROP TABLE IF EXISTS `Payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Payment` (
  `paymentID` int unsigned NOT NULL AUTO_INCREMENT,
  `membershipID` int unsigned NOT NULL,
  `dateOfPayment` date NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `paymentMethod` enum('Cash','Card','Online') NOT NULL,
  PRIMARY KEY (`paymentID`),
  KEY `membershipID` (`membershipID`),
  CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`membershipID`) REFERENCES `Membership` (`membershipID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Payment`
--

LOCK TABLES `Payment` WRITE;
/*!40000 ALTER TABLE `Payment` DISABLE KEYS */;
INSERT INTO `Payment` VALUES (1,1,'2025-01-01',25.00,'Cash'),(2,2,'2025-02-05',45.00,'Card'),(3,3,'2025-03-10',70.00,'Online'),(4,4,'2024-06-01',25.00,'Cash'),(5,5,'2025-04-15',45.00,'Card'),(6,6,'2025-05-01',70.00,'Online'),(7,7,'2025-06-01',25.00,'Cash'),(8,8,'2025-02-01',45.00,'Card'),(9,9,'2025-03-01',70.00,'Online'),(10,10,'2025-07-01',25.00,'Cash'),(11,11,'2025-01-15',45.00,'Card'),(12,12,'2025-02-20',70.00,'Online'),(13,13,'2025-03-05',25.00,'Cash'),(14,14,'2025-04-10',45.00,'Card'),(15,15,'2025-05-15',70.00,'Online'),(16,16,'2025-06-20',25.00,'Cash'),(17,17,'2025-07-25',45.00,'Card'),(18,18,'2025-08-30',70.00,'Online'),(19,19,'2025-09-05',25.00,'Cash'),(20,20,'2025-10-10',45.00,'Card');
/*!40000 ALTER TABLE `Payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Trainer`
--

DROP TABLE IF EXISTS `Trainer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Trainer` (
  `trainerID` int unsigned NOT NULL AUTO_INCREMENT,
  `branchID` int unsigned NOT NULL,
  `name` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `email` varchar(100) NOT NULL,
  `specialisation` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`trainerID`),
  UNIQUE KEY `email` (`email`),
  KEY `branchID` (`branchID`),
  CONSTRAINT `trainer_ibfk_1` FOREIGN KEY (`branchID`) REFERENCES `GymBranch` (`branchID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Trainer`
--

LOCK TABLES `Trainer` WRITE;
/*!40000 ALTER TABLE `Trainer` DISABLE KEYS */;
INSERT INTO `Trainer` VALUES (1,1,'Tom Trainer','555-2001','tom@example.com','Strength Training'),(2,2,'Sara Coach','555-2002','sara@example.com','Yoga'),(3,3,'Mike Muscle','555-2003','mike@example.com','Cardio'),(4,4,'Linda Lift','555-2004','linda@example.com','CrossFit'),(5,5,'Alex Fit','555-2005','alex@example.com','Personal Training'),(6,6,'Nora Health','555-2006','nora@example.com','Pilates'),(7,7,'Jake Power','555-2007','jake@example.com','Strength Training'),(8,8,'Emma Core','555-2008','emma@example.com','Yoga'),(9,9,'Ryan Flex','555-2009','ryan@example.com','Cardio'),(10,10,'Mia Strong','555-2010','mia@example.com','CrossFit'),(11,11,'Luke Energy','555-2011','luke@example.com','Personal Training'),(12,12,'Olivia Enduro','555-2012','olivia@example.com','Pilates'),(13,13,'Chris Max','555-2013','chris@example.com','Strength Training'),(14,14,'Sophia Motion','555-2014','sophia@example.com','Yoga'),(15,15,'David Sprint','555-2015','david@example.com','Cardio'),(16,16,'Ava Flex','555-2016','ava@example.com','CrossFit'),(17,17,'Ethan Peak','555-2017','ethan@example.com','Personal Training'),(18,18,'Isabella Core','555-2018','isabella@example.com','Pilates'),(19,19,'Liam Power','555-2019','liam@example.com','Strength Training'),(20,20,'Mason Fit','555-2020','mason@example.com','Yoga');
/*!40000 ALTER TABLE `Trainer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `WorkoutPlan`
--

DROP TABLE IF EXISTS `WorkoutPlan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `WorkoutPlan` (
  `planID` int unsigned NOT NULL AUTO_INCREMENT,
  `planName` varchar(100) NOT NULL,
  `date` date NOT NULL,
  `duration` int DEFAULT NULL,
  `description` text,
  PRIMARY KEY (`planID`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `WorkoutPlan`
--

LOCK TABLES `WorkoutPlan` WRITE;
/*!40000 ALTER TABLE `WorkoutPlan` DISABLE KEYS */;
INSERT INTO `WorkoutPlan` VALUES (1,'Full Body Blast','2025-01-01',60,'Intense full-body workout targeting all major muscle groups'),(2,'Cardio Burn','2025-01-02',45,'High-intensity cardio workout to burn fat'),(3,'Strength Builder','2025-01-03',50,'Focus on strength training with weights'),(4,'Yoga Flex','2025-01-04',60,'Flexibility and core-focused yoga routine'),(5,'HIIT Express','2025-01-05',30,'Quick high-intensity interval training'),(6,'Core Power','2025-01-06',40,'Strengthening core muscles'),(7,'Leg Day Special','2025-01-07',50,'Lower body strength and endurance'),(8,'Upper Body Pump','2025-01-08',55,'Chest, back, shoulders, and arms workout'),(9,'Endurance Run','2025-01-09',60,'Cardio-based endurance training'),(10,'Pilates Flow','2025-01-10',45,'Pilates for core stability and flexibility'),(11,'Functional Fitness','2025-01-11',50,'Functional exercises for daily movements'),(12,'Power Lifting','2025-01-12',60,'Heavy lifting and power training'),(13,'Stretch & Relax','2025-01-13',40,'Stretching exercises for recovery'),(14,'Cycling Challenge','2025-01-14',50,'Indoor cycling high-intensity session'),(15,'Boxing Basics','2025-01-15',45,'Boxing techniques and cardio'),(16,'Full Body Strength','2025-01-16',60,'Combination of weights and bodyweight exercises'),(17,'Cardio & Core','2025-01-17',50,'Cardio exercises focusing on core muscles'),(18,'Mobility & Balance','2025-01-18',45,'Improve mobility and balance'),(19,'Bootcamp Blast','2025-01-19',60,'Full-body bootcamp session'),(20,'Speed & Agility','2025-01-20',40,'Drills to improve speed and agility');
/*!40000 ALTER TABLE `WorkoutPlan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `WorkoutPlanMember`
--

DROP TABLE IF EXISTS `WorkoutPlanMember`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `WorkoutPlanMember` (
  `planID` int unsigned NOT NULL,
  `memberID` int unsigned NOT NULL,
  PRIMARY KEY (`planID`,`memberID`),
  KEY `memberID` (`memberID`),
  CONSTRAINT `workoutplanmember_ibfk_1` FOREIGN KEY (`planID`) REFERENCES `WorkoutPlan` (`planID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `workoutplanmember_ibfk_2` FOREIGN KEY (`memberID`) REFERENCES `Member` (`memberID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `WorkoutPlanMember`
--

LOCK TABLES `WorkoutPlanMember` WRITE;
/*!40000 ALTER TABLE `WorkoutPlanMember` DISABLE KEYS */;
INSERT INTO `WorkoutPlanMember` VALUES (1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8),(9,9),(10,10),(11,11),(12,12),(13,13),(14,14),(15,15),(16,16),(17,17),(18,18),(19,19),(20,20);
/*!40000 ALTER TABLE `WorkoutPlanMember` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `WorkoutPlanTrainer`
--

DROP TABLE IF EXISTS `WorkoutPlanTrainer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `WorkoutPlanTrainer` (
  `planID` int unsigned NOT NULL,
  `trainerID` int unsigned NOT NULL,
  PRIMARY KEY (`planID`,`trainerID`),
  KEY `trainerID` (`trainerID`),
  CONSTRAINT `workoutplantrainer_ibfk_1` FOREIGN KEY (`planID`) REFERENCES `WorkoutPlan` (`planID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `workoutplantrainer_ibfk_2` FOREIGN KEY (`trainerID`) REFERENCES `Trainer` (`trainerID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `WorkoutPlanTrainer`
--

LOCK TABLES `WorkoutPlanTrainer` WRITE;
/*!40000 ALTER TABLE `WorkoutPlanTrainer` DISABLE KEYS */;
INSERT INTO `WorkoutPlanTrainer` VALUES (1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8),(9,9),(10,10),(11,11),(12,12),(13,13),(14,14),(15,15),(16,16),(17,17),(18,18),(19,19),(20,20);
/*!40000 ALTER TABLE `WorkoutPlanTrainer` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-19 19:10:54
