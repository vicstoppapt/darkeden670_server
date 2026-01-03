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
-- Dumping data for table `PotionInfo`
--

LOCK TABLES `PotionInfo` WRITE;
/*!40000 ALTER TABLE `PotionInfo` DISABLE KEYS */;
INSERT INTO `PotionInfo` VALUES (0,'Â¹?Â´? ?ÃºÂ¸Âµ Â¾???','Mini Healing Ampul',80,1,2,50000,0,'(HP,20,2,1)',1),(1,'Â¶Ã³???Â® ?ÃºÂ¸Âµ Â¾???','Light Healing Ampul',250,1,2,12500,1,'(HP,50,2,2)',1),(2,'???? ?ÃºÂ¸Âµ Â¾???','Half Healing Ampul',700,1,2,2500,2,'(HP,100,2,3)',1),(3,'Â¶Ã³?Ã¶ ?ÃºÂ¸Âµ Â¾???','Large Healing Ampul',2000,1,2,500,3,'(HP,200,2,4)',1),(4,'?Â® ?ÃºÂ¸Âµ Â¾???','Full Healing Ampul',6500,1,2,100,4,'(HP,400,2,5)',1),(5,'Â¹?Â´? Â¸Â¶Â³Âª Â¾???','Mini Mana Ampul',30,1,2,50000,0,'(MP,15,2,2)',1),(6,'Â¶Ã³???Â® Â¸Â¶Â³Âª Â¾???','Light Mana Ampul',80,1,2,12500,1,'(MP,30,2,4)',1),(7,'???? Â¸Â¶Â³Âª Â¾???','Half Mana Ampul',250,1,2,2500,2,'(MP,65,2,6)',1),(8,'Â¶Ã³?Ã¶ Â¸Â¶Â³Âª Â¾???','Large Mana Ampul',800,1,2,500,3,'(MP,125,2,8)',1),(9,'?Â® Â¸Â¶Â³Âª Â¾???','Full Mana Ampul',2200,1,2,100,4,'(MP,250,2,10)',1),(10,'??Â¶Ãµ Â»Ã§??','Blue Candy',3000,1,2,100,4,'(HP,1000,1,1000)(MP,1000,1,1000)',1),(11,'?Ã²Â»Ã¶ Â¶Â±Â±Â¹','White Rice Cake Soup',800000,1,2,100,4,'(HP,1000,1,1000)(MP,1000,1,1000)',1),(12,'?ÃºÂ¸Âµ ÂºÂ¸?Â²','Healing Bottle',30000,1,2,100,4,'(HP,600,2,6)',1),(13,'Â¸Â¶Â³Âª ÂºÂ¸?Â²','Mana Bottle',8000,1,2,100,4,'(MP,500,2,12)',1),(14,'Â½ÂºÂ¸Ã´ ?Â¦Â¸Â®?Ã·Â¼?','Small Holy Potion',1,1,1,0,0,'(HP,50,2,3)',1),(15,'Â¹?ÂµÃ£ ?Â¦Â¸Â®?Ã·Â¼?','Medium Holy Potion',1,1,1,0,0,'(HP,100,2,5)',1),(16,'Â¶Ã³?Ã¶ ?Â¦Â¸Â®?Ã·Â¼?','Large Holy Potion',1,1,1,0,0,'(HP,200,2,6)',1),(17,'?Â® ?Â¦Â¸Â®?Ã·Â¼?','Full Holy Potion',1,1,1,0,0,'(HP,400,2,8)',1),(18,'Â°Â¡Â¸Ãª?Ã¹ Â¼??Ã­','Full Rice Cake',1,1,1,0,0,'(HP,300,1,300)(MP,300,1,300)',1);
/*!40000 ALTER TABLE `PotionInfo` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-28 22:50:15
