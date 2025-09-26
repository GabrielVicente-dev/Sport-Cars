-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: sportcars
-- ------------------------------------------------------
-- Server version	8.0.36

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
-- Table structure for table `carros`
--

DROP TABLE IF EXISTS `carros`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carros` (
  `IdCarro` int NOT NULL AUTO_INCREMENT,
  `NomeCarro` varchar(80) NOT NULL,
  `DescricaoCarro` varchar(200) DEFAULT NULL,
  `ValorCarro` decimal(10,2) NOT NULL,
  `IdMarca` int DEFAULT NULL,
  PRIMARY KEY (`IdCarro`),
  KEY `IdMarca` (`IdMarca`),
  CONSTRAINT `carros_ibfk_1` FOREIGN KEY (`IdMarca`) REFERENCES `marca` (`IdMarca`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carros`
--

LOCK TABLES `carros` WRITE;
/*!40000 ALTER TABLE `carros` DISABLE KEYS */;
/*!40000 ALTER TABLE `carros` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cidade`
--

DROP TABLE IF EXISTS `cidade`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cidade` (
  `IdCidade` int NOT NULL AUTO_INCREMENT,
  `NomeCidade` varchar(70) NOT NULL,
  `IdEstado` int NOT NULL,
  PRIMARY KEY (`IdCidade`),
  KEY `IdEstado` (`IdEstado`),
  CONSTRAINT `cidade_ibfk_1` FOREIGN KEY (`IdEstado`) REFERENCES `estados` (`IdEstado`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cidade`
--

LOCK TABLES `cidade` WRITE;
/*!40000 ALTER TABLE `cidade` DISABLE KEYS */;
INSERT INTO `cidade` VALUES (1,'Rio Branco',1),(2,'Maceió',2),(3,'Macapá',3),(4,'Manaus',4),(5,'Salvador',5),(6,'Fortaleza',6),(7,'Brasília',7),(8,'Vitória',8),(9,'Goiânia',9),(10,'São Luís',10),(11,'Cuiabá',11),(12,'Campo Grande',12),(13,'Belém',13),(14,'João Pessoa',14),(15,'Curitiba',15),(16,'Recife',16),(17,'Teresina',17),(18,'Rio de Janeiro',18),(19,'Natal',19),(20,'Porto Alegre',20),(21,'Porto Velho',21),(22,'Boa Vista',22),(23,'Florianópolis',23),(24,'Aracaju',24),(25,'Palmas',25),(26,'São Paulo',26);
/*!40000 ALTER TABLE `cidade` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `IdCliente` int NOT NULL AUTO_INCREMENT,
  `NomeCliente` varchar(100) NOT NULL,
  `IdadeCliente` int NOT NULL,
  `CpfCliente` char(11) NOT NULL,
  `IdCidade` int DEFAULT NULL,
  PRIMARY KEY (`IdCliente`),
  UNIQUE KEY `CpfCliente` (`CpfCliente`),
  KEY `IdCidade` (`IdCidade`),
  CONSTRAINT `cliente_ibfk_1` FOREIGN KEY (`IdCidade`) REFERENCES `cidade` (`IdCidade`),
  CONSTRAINT `cliente_chk_1` CHECK ((`IdadeCliente` between 19 and 100))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estados`
--

DROP TABLE IF EXISTS `estados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `estados` (
  `IdEstado` int NOT NULL AUTO_INCREMENT,
  `NomeEstado` varchar(70) NOT NULL,
  `SiglaEstado` char(2) NOT NULL,
  PRIMARY KEY (`IdEstado`),
  UNIQUE KEY `SiglaEstado` (`SiglaEstado`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estados`
--

LOCK TABLES `estados` WRITE;
/*!40000 ALTER TABLE `estados` DISABLE KEYS */;
INSERT INTO `estados` VALUES (1,'Acre','AC'),(2,'Alagoas','AL'),(3,'Amapá','AP'),(4,'Amazonas','AM'),(5,'Bahia','BA'),(6,'Ceará','CE'),(7,'Distrito Federal','DF'),(8,'Espírito Santo','ES'),(9,'Goiás','GO'),(10,'Maranhão','MA'),(11,'Mato Grosso','MT'),(12,'Mato Grosso do Sul','MS'),(13,'Pará','PA'),(14,'Paraíba','PB'),(15,'Paraná','PR'),(16,'Pernambuco','PE'),(17,'Piauí','PI'),(18,'Rio de Janeiro','RJ'),(19,'Rio Grande do Norte','RN'),(20,'Rio Grande do Sul','RS'),(21,'Rondônia','RO'),(22,'Roraima','RR'),(23,'Santa Catarina','SC'),(24,'Sergipe','SE'),(25,'Tocantins','TO'),(26,'São Paulo','SP');
/*!40000 ALTER TABLE `estados` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `marca`
--

DROP TABLE IF EXISTS `marca`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `marca` (
  `IdMarca` int NOT NULL AUTO_INCREMENT,
  `NomeMarca` varchar(30) NOT NULL,
  `PaisOrigem` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`IdMarca`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `marca`
--

LOCK TABLES `marca` WRITE;
/*!40000 ALTER TABLE `marca` DISABLE KEYS */;
/*!40000 ALTER TABLE `marca` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `statustrabalho`
--

DROP TABLE IF EXISTS `statustrabalho`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `statustrabalho` (
  `IdStatus` int NOT NULL AUTO_INCREMENT,
  `DescricaoStatus` varchar(100) NOT NULL,
  PRIMARY KEY (`IdStatus`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `statustrabalho`
--

LOCK TABLES `statustrabalho` WRITE;
/*!40000 ALTER TABLE `statustrabalho` DISABLE KEYS */;
INSERT INTO `statustrabalho` VALUES (1,'APTO'),(2,'NÃO APTO');
/*!40000 ALTER TABLE `statustrabalho` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendedor`
--

DROP TABLE IF EXISTS `vendedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendedor` (
  `IdVendedor` int NOT NULL AUTO_INCREMENT,
  `NomeVendedor` varchar(100) NOT NULL,
  `IdadeVendedor` int NOT NULL,
  `CpfVendedor` char(11) DEFAULT NULL,
  `IdCidade` int DEFAULT NULL,
  `IdStatus` int DEFAULT NULL,
  PRIMARY KEY (`IdVendedor`),
  UNIQUE KEY `CpfVendedor` (`CpfVendedor`),
  KEY `IdCidade` (`IdCidade`),
  KEY `fk_vendedor_status` (`IdStatus`),
  CONSTRAINT `fk_vendedor_status` FOREIGN KEY (`IdStatus`) REFERENCES `statustrabalho` (`IdStatus`),
  CONSTRAINT `vendedor_ibfk_1` FOREIGN KEY (`IdCidade`) REFERENCES `cidade` (`IdCidade`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendedor`
--

LOCK TABLES `vendedor` WRITE;
/*!40000 ALTER TABLE `vendedor` DISABLE KEYS */;
INSERT INTO `vendedor` VALUES (6,'joaquim',37,'99988877754',2,NULL),(11,'julio',68,'2323265898',3,NULL),(12,'claudio 59',68,'87954865874',5,NULL),(13,'constantino',73,'45689898987',4,NULL),(14,'miguel',19,'54879856587',1,NULL);
/*!40000 ALTER TABLE `vendedor` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-25 20:57:02
