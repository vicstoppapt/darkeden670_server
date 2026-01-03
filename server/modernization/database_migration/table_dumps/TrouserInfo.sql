-- MySQL dump 10.13  Distrib 5.5.62, for debian-linux-gnu (i686)
--
-- Host: localhost    Database: DARKEDEN
-- ------------------------------------------------------
-- Server version	5.5.62-0ubuntu0.14.04.1

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Dumping data for table `TrouserInfo`
--

LOCK TABLES `TrouserInfo` WRITE;
/*!40000 ALTER TABLE `TrouserInfo` DISABLE KEYS */;
INSERT INTO `TrouserInfo` VALUES (0,2,'Slacks M','Slacks M',2500,6,4,70000,1200,8,4,'(GEN,1)(SUM,30)',0,'',50,130,16,65,1),(1,3,'Slacks W','Slacks W',2500,6,4,70000,1200,8,4,'(GEN,2)(SUM,30)',0,'',50,130,16,65,1),(2,4,'Trouser M','Trouser M',8000,6,4,20000,2400,16,8,'(GEN,1)(SUM,45)',1,'',45,110,14,63,1),(3,5,'Trouser W','Trouser W',8000,6,4,20000,2400,16,8,'(GEN,2)(SUM,45)',1,'',45,110,14,63,1),(4,6,'Leggings M','Leggings M',16000,6,4,9100,3600,24,12,'(GEN,1)(SUM,60)',2,'',40,100,12,61,1),(5,7,'Leggings W','Leggings W',16000,6,4,9100,3600,24,12,'(GEN,2)(SUM,60)',2,'',40,100,12,61,1),(6,8,'Battle Leggings M','Battle Leggings M',24000,6,4,655,4800,32,16,'(GEN,1)(SUM,75)',3,'',35,90,10,59,1),(7,9,'Battle Leggings W','Battle Leggings W',24000,6,4,655,4800,32,16,'(GEN,2)(SUM,75)',3,'',35,90,10,59,1),(8,10,'Battle Gaiters M','Battle Gaiters M',75000,6,4,200,6000,40,20,'(GEN,1)(SUM,115)',4,'',30,80,8,57,1),(9,11,'Battle Gaiters W','Battle Gaiters W',75000,6,4,200,6000,40,20,'(GEN,2)(SUM,115)',4,'',30,80,8,57,1),(10,12,'Combat Gaiters M','Combat Gaiters M',95000,6,4,34,7200,48,24,'(GEN,1)(SUM,165)',5,'',20,70,4,55,1),(11,13,'Combat Gaiters W','Combat Gaiters W',95000,6,4,34,7200,48,24,'(GEN,2)(SUM,165)',5,'',20,70,4,55,1),(12,14,'Combat Guards M','Combat Guards M',145000,6,4,9,8400,56,28,'(GEN,1)(SUM,220)',6,'',10,60,2,53,1),(13,15,'Combat Guards W','Combat Guards W',145000,6,4,9,8400,56,28,'(GEN,2)(SUM,220)',6,'',10,60,2,53,1),(14,18,'War Guards M','War Guards M',180000,6,4,2,10000,64,32,'(GEN,1)(SUM,280)',7,'',5,50,1,51,1),(15,19,'War Guards W','War Guards W',180000,6,4,2,10000,64,32,'(GEN,2)(SUM,280)',7,'',5,50,1,51,1),(18,20,'Kahraman Guards M','Kahraman Guards M',250000,6,4,2,12000,72,36,'(GEN,1)(SUM,300)',8,'',3,40,1,49,1),(19,21,'Kahraman Guards W','Kahraman Guards W',250000,6,4,2,12000,72,36,'(GEN,2)(SUM,300)',8,'',3,40,1,49,1),(20,22,'Cuirassir Cuisse M','Cuirassir Cuisse M',500000,6,4,1,14000,80,40,'(GEN,1)(SUM,340)',9,'',2,30,1,47,1),(21,23,'Cuirassir Cuisse W','Cuirassir Cuisse W',500000,6,4,1,14000,80,40,'(GEN,2)(SUM,340)',9,'',2,30,1,47,1),(22,24,'Tournament Cuisse M','Tournament Cuisse M',500000,6,4,0,65535,88,44,'(GEN,1)(SUM,360)',10,'',1,20,1,45,1),(23,25,'Tournament Cuisse W','Tournament Cuisse W',500000,6,4,0,65535,88,44,'(GEN,2)(SUM,360)',10,'',1,20,1,45,1),(24,26,'Cling Slack M','Cling Slack M',800000,6,4,0,65535,96,48,'(GEN,1)(ADV,1)',12,'',0,100,0,40,1),(25,27,'Cling Slack W','Cling Slack W',800000,6,4,0,65535,96,48,'(GEN,2)(ADV,1)',12,'',0,100,0,40,1),(26,32,'Shell Guard M','Shell Guard M',800000,6,4,0,34000,104,52,'(GEN,1)(ADV,11)',13,'',0,100,0,40,1),(27,33,'Shell Guard W','Shell Guard W',800000,6,4,0,34000,104,52,'(GEN,2)(ADV,11)',13,'',0,100,0,40,1),(16,16,'Dragon Scale Guard M','Dragon Scale Guard M',999999,6,4,0,20000,84,42,'(GEN,1)(SUM,120)',255,'HP+5,DEF+5,PRO+5',0,0,0,0,1),(17,17,'Dragon Scale Guard W','Dragon Scale Guard W',999999,6,4,0,20000,84,42,'(GEN,2)(SUM,120)',255,'HP+5,DEF+5,PRO+5',0,0,0,0,1),(28,28,'Khali\'s Gurad','Khali\'s Gurad',250000,6,4,2,12000,72,36,'(GEN,1)(SUM,30)',8,'',3,20,1,49,1),(29,29,'Khali\'s Gurad','Khali\'s Gurad',250000,6,4,2,12000,72,36,'(GEN,2)(SUM,30)',8,'',3,20,1,49,1),(30,6,'Valkirie Leggings M','Valkirie Leggings M',16000,6,4,9100,3600,24,12,'(GEN,1)(SUM,30)',2,'',40,20,12,61,1),(31,7,'Valkirie Leggings W','Valkirie Leggings W',16000,6,4,9100,3600,24,12,'(GEN,2)(SUM,30)',2,'',40,20,12,61,1),(32,34,'Coring Gaiters M','Coring Gaiters M',800000,6,4,0,36000,112,56,'(GEN,1)(ADV,21)',14,'',0,100,0,40,1),(33,35,'Coring Gaiters W','Coring Gaiters W',800000,6,4,0,36000,112,56,'(GEN,2)(ADV,21)',14,'',0,100,0,40,1),(34,36,'Titanium Leggings M','Titanium Leggings M',1000000,6,4,0,38000,120,60,'(GEN,1)(ADV,31)',15,'',0,100,0,40,1),(35,37,'Titanium Leggings W','Titanium Leggings W',1000000,6,4,0,38000,120,60,'(GEN,2)(ADV,31)',15,'',0,100,0,40,1),(36,38,'Dyneema Keratain Gaiter M','Dyneema Keratain Gaiter M',2000000,6,4,0,38000,140,80,'(GEN,1)(ADV,51)',16,'',0,100,0,40,1),(37,39,'Dyneema Keratain Gaiter W','Dyneema Keratain Gaiter W',2000000,6,4,0,38000,140,80,'(GEN,2)(ADV,51)',16,'',0,100,0,40,1),(38,40,'Material Combat Gaiters M','Material Combat Gaiters M',2000000,6,4,0,42000,152,93,'(GEN,1)(ADV,61)',17,'',0,100,0,40,1),(39,41,'Material Combat Gaiters W','Material Combat Gaiters W',2000000,6,4,0,42000,152,93,'(GEN,2)(ADV,61)',17,'',0,100,0,40,1),(40,46,'Defensive Element Slack M','Defensive Element Slack M',2000000,6,4,0,38000,140,80,'(GEN,1)(ADV,71)',16,'',0,100,0,40,1),(41,47,'Defensive Element Slack W','Defensive Element Slack W',2000000,6,4,0,38000,140,80,'(GEN,2)(ADV,71)',16,'',0,100,0,40,1),(42,0,'Ancient Battle Guard M','Ancient Battle Guard M',0,6,4,0,38000,140,80,'(GEN,1)(ADV,1)',16,'',0,100,0,40,1),(43,0,'Ancient Battle Guard W','Ancient Battle Guard W',0,6,4,0,38000,140,80,'(GEN,2)(ADV,1)',16,'',0,100,0,40,1),(44,0,'Ancient Battle Guard M','Ancient Battle Guard M',0,6,4,0,42000,140,80,'(GEN,1)(ADV,1)',17,'',0,100,0,40,1),(45,0,'Ancient Battle Guard W','Ancient Battle Guard W',0,6,4,0,42000,140,80,'(GEN,2)(ADV,1)',17,'',0,100,0,40,1),(46,48,'HardBoiled Nickers M','HardBoiled Nickers M',0,6,4,0,38000,194,135,'(GEN,1)(ADV,81)',16,'',0,100,0,40,1),(47,49,'HardBoiled Nickers W','HardBoiled Nickers W',0,6,4,0,38000,194,135,'(GEN,2)(ADV,81)',16,'',0,100,0,40,1),(48,48,'Lovine Kampf Slacks M','Lovine Kampf Slacks M',0,6,4,0,38000,199,140,'(GEN,1)(ADV,91)',16,'',0,100,0,40,1),(49,49,'Lovine Schlacht Slack W','Lovine Schlacht Slack W',0,6,4,0,38000,199,140,'(GEN,2)(ADV,91)',16,'',0,100,0,40,1);
/*!40000 ALTER TABLE `TrouserInfo` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-28 22:50:18
