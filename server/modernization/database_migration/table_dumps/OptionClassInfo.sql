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
-- Dumping data for table `OptionClassInfo`
--

LOCK TABLES `OptionClassInfo` WRITE;
/*!40000 ALTER TABLE `OptionClassInfo` DISABLE KEYS */;
INSERT INTO `OptionClassInfo` VALUES (0,'STR','Èû',3,5,0,'STR'),(1,'DEX','µ¦½º',3,5,0,'DEX'),(2,'INT','ÀÎÆ®',3,5,0,'INT'),(3,'HP','HP',2,5,1,'HP'),(4,'MP','MP',2,5,1,'MP'),(5,'HPSteal','ÇÇÈí¼ö',4,3,4,'HPSTL'),(6,'MPSTL','¿¥ÇÇÈí¼ö',4,3,4,'MPSTL'),(7,'HPRGN','ÇÇ¸®Á¨',4,3,4,'HPRGN'),(8,'MPRGN','¿¥ÇÇ¸®Á¨',4,3,4,'MPRGN'),(9,'TOHIT','¸íÁß·ü',2,5,1,'TOHIT'),(10,'DEF','È¸ÇÇÀ²',2,5,1,'DEF'),(11,'DAM','µ¥¹ÌÁö',4,5,2,'DAM'),(12,'PRO','¹æ¾îÀ²',2,5,1,'PRO'),(13,'Durability','³»±¸µµ',1,5,4,'DUR'),(14,'Poison Resistance','µ¶ÀúÇ×·Â',2,3,3,'PORES'),(15,'Acid Resistance','»êÀúÇ×·Â',2,3,3,'ACRES'),(16,'Curse Resistance','ÀúÁÖÀúÇ×·Â',2,3,3,'CURES'),(17,'Blood Resistance','ÇÇÀúÇ×·Â',2,3,3,'BLRES'),(18,'VIS','½Ã¾ß',1,3,4,'VIS'),(19,'ASPD','°ø°Ý¼Óµµ',2,5,2,'ASPD'),(20,'Critical Hit','Å©¸®Æ¼ÄÃ',2,5,2,'CRI'),(21,'Luck','Çà¿î',2,3,4,'LUCK'),(22,'All Registance','¸ðµç ÀúÇ×·Â',4,5,3,'RES'),(23,'All Attributes','¸ðµç´É·ÂÄ¡',4,3,0,'ATTR'),(24,'Ater Balance','?????????????',0,1,5,'STR2DEX'),(25,'Ianthinus Balance','?????????????',0,1,5,'STR2INT'),(26,'Croceus Balance','?????·è???????',0,1,5,'DEX2STR'),(27,'Cyan Balance','?????·è????????',0,1,5,'DEX2INT'),(28,'Magenta Balance','?????????????',0,1,5,'INT2STR'),(29,'Glaucus Balance','?????? ????????',0,1,5,'INT2DEX'),(30,'Cosume MP','½ºÅ³»ç¿ë½Ã ¸¶³ª°¨¼Ò 50%',0,1,5,'CONSMP'),(31,'Translation','Åë¿ª',0,1,5,'TRANS'),(32,'Magic Damage','¸¶¹ýµ¥¹ÌÁö',0,1,5,'MDAM'),(33,'Physical Damage','¹°¸®µ¥¹ÌÁö',0,1,5,'PDAM'),(34,'GPRC','????¨é????',0,1,5,'GPRC'),(35,'Potion Price','Æ÷¼Ç °¡°Ý',0,1,5,'PPRC'),(36,'Magic Protection','¸¶¹ý¹æ¾î·Â',0,1,5,'MPRO'),(37,'Physical Protection','¹°¸®¹æ¾î·Â',0,1,5,'');
/*!40000 ALTER TABLE `OptionClassInfo` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-28 22:50:14
