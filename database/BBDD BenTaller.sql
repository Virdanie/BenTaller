CREATE DATABASE  IF NOT EXISTS `bentaller` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `bentaller`;
-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: bentaller
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `anotaciones`
--

DROP TABLE IF EXISTS `anotaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `anotaciones` (
  `id_anotaciones` int NOT NULL AUTO_INCREMENT,
  `id_manual` int DEFAULT NULL,
  `id_usuario` int DEFAULT NULL,
  `texto` varchar(800) DEFAULT NULL,
  `fecha` datetime DEFAULT NULL,
  PRIMARY KEY (`id_anotaciones`),
  KEY `fk_id_manual_idx` (`id_manual`),
  KEY `fk_id_usuario_idx` (`id_usuario`),
  CONSTRAINT `fk_id_manual` FOREIGN KEY (`id_manual`) REFERENCES `manuales` (`id_manual`),
  CONSTRAINT `fk_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `anotaciones`
--

LOCK TABLES `anotaciones` WRITE;
/*!40000 ALTER TABLE `anotaciones` DISABLE KEYS */;
INSERT INTO `anotaciones` VALUES (36,2,2,'Página 14, sección de montaje de volante motor. El manual indica un par de apriete de 2,5 Nm para la prensa del embrague. La mayoría de kits de embrague modernos montan tornillos más resistentes y se recomienda subir el par de apriete a 7,5 Nm. ¡Comprobar a la hora del montaje!','2026-04-10 14:00:42'),(38,1,1,'En la página 269 indican la capacidad de aecite del motor: 5,3 litros. Recomiendo echar 5,5 l por cambio de aceite. Estos motores consumen un poco y pueden llegar a sufrir averías por baja presión de aceite.','2026-04-13 18:38:34');
/*!40000 ALTER TABLE `anotaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria`
--

DROP TABLE IF EXISTS `categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria` (
  `id_categoria` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria`
--

LOCK TABLES `categoria` WRITE;
/*!40000 ALTER TABLE `categoria` DISABLE KEYS */;
INSERT INTO `categoria` VALUES (1,'Piezas'),(2,'Líquidos');
/*!40000 ALTER TABLE `categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `manuales`
--

DROP TABLE IF EXISTS `manuales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `manuales` (
  `id_manual` int NOT NULL AUTO_INCREMENT,
  `titulo` varchar(255) DEFAULT NULL,
  `nombre_archivo` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_manual`),
  UNIQUE KEY `nombre_UNIQUE` (`titulo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `manuales`
--

LOCK TABLES `manuales` WRITE;
/*!40000 ALTER TABLE `manuales` DISABLE KEYS */;
INSERT INTO `manuales` VALUES (1,'Manual de usuario Seat León 2004','manual-seat-leon.pdf'),(2,'Manual de taller Seat León 2004','manual-taller-seat-leon.pdf'),(3,'Manual de taller Peugeot 206','manual-taller-peugeot-206.pdf'),(4,'Manual de usuario Hyundai Tucson 2021','manual-hyundai-tucson.pdf'),(5,'Manual de usuario Opel Astra J','manual-opel-astra-j.pdf');
/*!40000 ALTER TABLE `manuales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `matriculas`
--

DROP TABLE IF EXISTS `matriculas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `matriculas` (
  `id` int NOT NULL AUTO_INCREMENT,
  `matricula` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `matriculas`
--

LOCK TABLES `matriculas` WRITE;
/*!40000 ALTER TABLE `matriculas` DISABLE KEYS */;
/*!40000 ALTER TABLE `matriculas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `piezas`
--

DROP TABLE IF EXISTS `piezas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `piezas` (
  `id_pieza` int NOT NULL AUTO_INCREMENT,
  `id_producto` int DEFAULT NULL,
  `id_vehiculo` int DEFAULT NULL,
  `marca` varchar(255) DEFAULT NULL,
  `precio` double DEFAULT NULL,
  `referencia` varchar(255) DEFAULT NULL,
  `descripcion` varchar(800) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_pieza`),
  KEY `fk_id_producto_idx` (`id_producto`),
  KEY `fk_id_vehiculo_idx` (`id_vehiculo`),
  CONSTRAINT `fk_id_producto` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`),
  CONSTRAINT `fk_id_vehiculo` FOREIGN KEY (`id_vehiculo`) REFERENCES `vehiculo` (`id_vehiculo`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `piezas`
--

LOCK TABLES `piezas` WRITE;
/*!40000 ALTER TABLE `piezas` DISABLE KEYS */;
INSERT INTO `piezas` VALUES (1,1,1,'Bosch',15.3,'BS580','Dimensiones: 153mm x 64mm','\\images\\piezas\\pieza1.jpg'),(2,1,2,'AD',12,'AD876','Dimensiones:  121mm x 46mm ','\\images\\piezas\\pieza2.jpg'),(3,1,1,'WIX',13,'W8896','Dimensiones: 135mm x 50mm','\\images\\piezas\\pieza3.jpg'),(4,1,3,'Mann-Filter',18.9,'M58463','Dimensiones: 153mm x 64mm','\\images\\piezas\\pieza4.jpg'),(5,2,1,'Bosch',20.1,'BS889','Dimensiones: 364mm x 185mm','\\images\\piezas\\pieza5.jpg'),(6,2,2,'Blueprint',22,'BP8746','Dimensiones: 364mm x 184mm','\\images\\piezas\\pieza6.jpg'),(7,2,3,'WIX',18,'W88632','Dimensiones: 405mm x 156mm','\\images\\piezas\\pieza7.jpg'),(8,2,1,'AD',19,'AD236','Dimensiones: 280mm x 162mm','\\images\\piezas\\pieza8.jpg'),(9,4,1,'Ajusa',4.5,'AJ11','Diámetro interior: 60mm. Diámetro exterior: 62.5mm','\\images\\piezas\\pieza9.jpg'),(10,4,3,'Elring',8.2,'E2235-48','Diámetro interior: 62mm. Diámetro exterior: 65mm. Borde cuadrado','\\images\\piezas\\pieza10.jpg'),(11,4,2,'Metalcaucho',3.8,'MC-112-45','Diámetro interior: 55mm. Diámetro exterior: 58mm.','\\images\\piezas\\pieza11.jpg'),(12,3,3,'Febi',8.45,'FB22365','Dimensiones: 279mm x 205mm','\\images\\piezas\\pieza12.jpg'),(13,3,1,'Mann-Filter',9.3,'M33934','Dimensiones: 283mm x 206mm','\\images\\piezas\\pieza13.jpg'),(14,3,1,'Mahle',11,'MH-347','Dimensiones: 304mm x 199mm','\\images\\piezas\\pieza14.jpg'),(15,3,3,'Purflux',9.2,'PF25612','Dimensiones: 296mm x 202mm','\\images\\piezas\\pieza15.jpg'),(16,5,2,'Metalcaucho',15,'MC-556-1','Longitud: 230mm. Diámetro: 85mm','\\images\\piezas\\pieza16.jpg'),(17,5,3,'Cautex',21.1,'CX443','Medida de rosca: M80','\\images\\piezas\\pieza17.jpg'),(18,5,3,'Japanparts',40,'JPP-665','Longitud: 245mm. Diámetro: 80mm','\\images\\piezas\\pieza18.jpg'),(19,6,1,'Febi',12.5,'FB8796','Altura: 105mm. Diámetro: 71mm. Diámetro interior: 20mm','\\images\\piezas\\pieza19.jpg'),(20,6,3,'Mann-Filter',22.8,'M65325','Altura: 90mm. Diámetro: 72mm. Diámetro interior: 20mm','\\images\\piezas\\pieza20.jpg'),(21,6,1,'Ridex',10.5,'RX-55-32-3','Altura: 93mm. Diámetro: 88mm. Diámetro interior: 19mm','\\images\\piezas\\pieza21.jpg'),(22,6,2,'Bosch',24,'BS214','Altura: 55mm. Diámetro: 111mm','\\images\\piezas\\pieza22.jpg'),(23,6,3,'Purflux',26,'PF97881','Altura: 59mm. Diámetro: 113mm','\\images\\piezas\\pieza23.jpg'),(24,7,1,'Febi',4.5,'FB12032','Diámetro entradas: 4mm','\\images\\piezas\\pieza24.jpg'),(25,7,1,'Cautex',3.5,'CX004','Diámetro entradas: 4.5mm','\\images\\piezas\\pieza25.jpg'),(26,8,2,'Repsol 5W30 SC3',45,'RP-530-SC3','Recomendaciones del fabricante: BMW Longlife-04, DEXOS 2, MB 229.51, MB 229.52, GM LL-B-025, VW 505 00, VW 505 01','\\images\\piezas\\pieza26.jpg'),(27,8,1,'Repsol 5W30 SCC',48,'RP-530-SCC','Recomendaciones del fabricante: BMW Longlife-04, DEXOS 2, MB 229.51, MB 229.52, GM LL-B-025, VW 505 00, VW 505 01','\\images\\piezas\\pieza27.jpg'),(28,8,1,'Repsol 5W40',40,'RP-540','Recomendaciones del fabricante: VW 505 00, VW 505 01','\\images\\piezas\\pieza28.jpg'),(29,8,1,'Repsol 10W40',37,'RP-1040','Recomendaciones del fabricante: VW 501 01, VW 502 00, VW 505 00, MB 226.5, MB 229.3, Renault RN0700, Renault RN0710','\\images\\piezas\\pieza29.jpg'),(30,8,3,'Mobil 1 (5W30)',50,'MB530','Recomendaciones del fabricante: MB 229.31, MB 229.51, VW 504 00, VW 507 00, BMW Longlife-04, Porsche C30','\\images\\piezas\\pieza30.jpg'),(31,8,3,'Mobil 3000 (5W30 XE)',48,'MB530XE','Recomendaciones del fabricante: MB 229.31, MB 229.51, VW 504 00, VW 507 00, BMW Longlife-04, Porsche C30','\\images\\piezas\\pieza31.jpg'),(32,8,3,'Castrol LL (5W30)',55,'CS-530-LL','Recomendaciones del fabricante: VW 507 00, MB 229.51, VW 504 00, MB 229.31, OV0401547-G30, OV0401547-D30, Porsche C30, BMW Longlife-04, Renault RN0710, MB 229.52, Renault RN0700','\\images\\piezas\\pieza32.jpg'),(33,9,1,'Motul 75W80',20,'MT-7580','Especificación: API GL-4, API GL-5','\\images\\piezas\\pieza33.jpg'),(34,9,2,'Motul 75W90',23,'MT-7590','Especificación: API GL-4, API GL-5','\\images\\piezas\\pieza34.jpg'),(35,10,1,'AD',14.9,'AD688','Recomendaciones del fabricante: VW G 004 000 M2, VW G 002 000, VW G 002 500, BMW 83 29 0 429 576, BMW 83 19 2 179 990, BMW 81 22 9 407 758, BMW 82 11 0 148 132, BMW 82 11 1 468 041, Chrysler MS-11655B, Chrysler MS-10838, PSA 9979.A3, PSA 9730.A5, PSA 9979.69, PSA 9730.A1, PSA 9979.64, Fiat 9.55550-AG3, Hyundai 00232-19017, Hyundai 03100-00130, JLR LR 003401, Opel 19 49 715, Opel 19 40 715, Opel 19 40 766, PSA S71 2710','\\images\\piezas\\pieza35.jpg'),(36,10,3,'Febi',19.55,'FB58263','Recomendaciones del fabricante: VW G 004 000 M2, VW G 002 000, VW G 002 500, BMW 83 29 0 429 576, BMW 83 19 2 179 990, BMW 81 22 9 407 758, BMW 82 11 0 148 132, BMW 82 11 1 468 041, Chrysler MS-11655B, Chrysler MS-10838, PSA 9979.A3, PSA 9730.A5, PSA 9979.69, PSA 9730.A1, PSA 9979.64, Fiat 9.55550-AG3, Hyundai 00232-19017, Hyundai 03100-00130, JLR LR 003401, Opel 19 49 715, Opel 19 40 715, Opel 19 40 766, PSA S71 2710, Saab 93 160 548, Saab 93 165 227, Saab 90 392 706','\\images\\piezas\\pieza36.jpg'),(37,10,1,'Liqui Moly',23,'LM899','Recomendaciones del fabricante: BMW 81 22 9 407 758, Fiat 9.55550-AG3, Ford WSS-M2C204-A, MAN M 3289, MB 345.0, Opel 1940 766, VW G 002 000, VW G 004 000, ZF TE-ML 02K','\\images\\piezas\\pieza37.jpg'),(38,11,2,'Castrol',12,'CS-880','Especificación DOT: DOT 4','\\images\\piezas\\pieza38.jpg'),(39,11,3,'Valeo',8.755,'VAL123','Especificación DOT: DOT 4','\\images\\piezas\\pieza39.jpg'),(40,12,1,'Cepsa 10%',17.2,'C777','Recomendaciones del fabricante: ASTM D3306, ASTM D1384, CUNA NC 956 / 16, SAE J1034 BS 6580-20, NF R 15601 type 1, DAIMLER DBL 7700.30, MAN 324-SNF, VAG TL-774 D, MTU MTL 5048, VAG TL-774 F','\\images\\piezas\\pieza40.jpg'),(41,12,2,'AD 30%',23.2,'AD778','Recomendaciones del fabricante: BMW GS 9400, Cummins 85T8-2, Chrysler MS-7170, MB 326.0, MB 326.2, Fiat 9.55523, Iveco 18-1830, Ford ESD-M97B49-A, GM QL 130100, Saab 6901 599, JIC-501, MAN 324 NF, MTU MTL 5048, VW TL-774 C','\\images\\piezas\\pieza41.jpg'),(42,12,3,'AD 50%',28.1,'AD779','Recomendaciones del fabricante: VW TL-774 D, VW TL-774 F, CUMMINS 32-9011, DAF 74002, Deutz 0199-99-1115, Fiat 9.55523, Ford WSS-M97B44-D, GM 6277-M, JLR CMR 8229, JOHN DEERE JDM H5, Komatsu 07.892, Leyland DW03245403, Liebherr MD1-36-130, MAN 324 SNF, MB 325.3, Mitsubishi JQ07913-0, MTU MTL 5048, MWM 0199-99-2091, Renault 41-01-001, Opel QL 130100, Volvo 128 6083','\\images\\piezas\\pieza42.jpg'),(43,12,1,'IAT 10%',20.4,'IAT667','Recomendaciones del fabricante: ASTM D3306, ASTM D1384, CUNA NC 956 / 16, SAE J1034 BS 6580-20, NF R 15601 type 1, DAIMLER DBL 7700.30, MAN 324-SNF, VAG TL-774 D, MTU MTL 5048, VAG TL-774 F','\\images\\piezas\\pieza43.jpg'),(44,12,2,'Olipes 30%',26.1,'OLI668','Recomendaciones del fabricante: ASTM D3306, ASTM D1384, CUNA NC 956 / 16, SAE J1034 BS 6580-20, NF R 15601 type 1, DAIMLER DBL 7700.30, MAN 324-SNF, VAG TL-774 D, MTU MTL 5048, VAG TL-774 F','\\images\\piezas\\pieza44.jpg'),(45,12,3,'Valeo 50%',30.8,'VAL669','Recomendaciones del fabricante: VW TL-774 D, VW TL-774 F, CUMMINS 32-9011, DAF 74002, Deutz 0199-99-1115, Fiat 9.55523, Ford WSS-M97B44-D, GM 6277-M, JLR CMR 8229, JOHN DEERE JDM H5, Komatsu 07.892, Leyland DW03245403, Liebherr MD1-36-130, MAN 324 SNF, MB 325.3, Mitsubishi JQ07913-0, MTU MTL 5048, MWM 0199-99-2091, Renault 41-01-001, Opel QL 130100, Volvo 128 6083','\\images\\piezas\\pieza45.jpg'),(46,13,1,'AD',4.4,'AD604','Rango temperatura hasta [°C]: -40','\\images\\piezas\\pieza46.jpg'),(47,13,3,'Motul',6.6,'MT-880','Rango temperatura hasta [°C]: -25','\\images\\piezas\\pieza47.jpg'),(48,14,2,'AD',26.8,'AD640','Norma de emisiones: Euro 4, Euro 5, Euro 6','\\images\\piezas\\pieza48.jpg'),(49,14,2,'Repsol',33.1,'RP-AD15','Norma de emisiones: Euro 4, Euro 5, Euro 6','\\images\\piezas\\pieza49.jpg'),(50,15,1,'3RG',105,'3RG-450','Válido para vehículos diésel equipados con filtro anti partículas (FAP)','\\images\\piezas\\pieza50.jpg'),(51,15,3,'Combutec',130.4,'CTEC61159','Válido para vehículos diésel equipados con filtro anti partículas (FAP)','\\images\\piezas\\pieza51.jpg'),(52,16,1,'Liqui Moly',3.8,'LM265','Tipo: Estabilizador de viscosidad','\\images\\piezas\\pieza52.jpg'),(53,16,1,'Motul',4.9,'MT-8740','Tipo: Alta protección anticorrosiva','\\images\\piezas\\pieza53.jpg'),(54,17,2,'Goodyear',15.4,'GY-76325','Sólo para vehículos gasolina','\\images\\piezas\\pieza54.jpg'),(55,17,3,'Liqui Moly',13.8,'LM780','Sólo para vehículos diésel','\\images\\piezas\\pieza55.jpg');
/*!40000 ALTER TABLE `piezas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productos`
--

DROP TABLE IF EXISTS `productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productos` (
  `id_producto` int NOT NULL AUTO_INCREMENT,
  `id_categoria` int DEFAULT NULL,
  `nombre` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_producto`),
  KEY `fk_id_categoria_idx` (`id_categoria`),
  CONSTRAINT `fk_id_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos`
--

LOCK TABLES `productos` WRITE;
/*!40000 ALTER TABLE `productos` DISABLE KEYS */;
INSERT INTO `productos` VALUES (1,1,'Filtro de aceite'),(2,1,'Filtro de aire'),(3,1,'Filtro de habitáculo'),(4,1,'Juntas soporte filtro de aceite'),(5,1,'Caja de filtro de aceite'),(6,1,'Filtro de combustible'),(7,1,'Válvula del filtro de combustible'),(8,2,'Aceite de motor'),(9,2,'Aceite de transmisión'),(10,2,'Líquido de dirección asistida'),(11,2,'Líquido de frenos'),(12,2,'Anticongelante'),(13,2,'Líquido limpiaparabrisas'),(14,2,'Ad Blue'),(15,2,'Cerina'),(16,2,'Aditivo aceite de motor'),(17,2,'Adidtivo combustible');
/*!40000 ALTER TABLE `productos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seguimiento`
--

DROP TABLE IF EXISTS `seguimiento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `seguimiento` (
  `id_seguimiento` int NOT NULL AUTO_INCREMENT,
  `id_usuario` int DEFAULT NULL,
  `id_vehiculo` int DEFAULT NULL,
  `entrada` varchar(255) DEFAULT NULL,
  `fecha` datetime(6) DEFAULT NULL,
  `texto` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_seguimiento`),
  KEY `fk_id_usuario_idx` (`id_usuario`),
  KEY `fk_usuario_seguimiento_idx` (`id_usuario`),
  KEY `fk_vehiculo_seguimiento_idx` (`id_vehiculo`),
  CONSTRAINT `fk_usuario_seguimiento` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  CONSTRAINT `fk_vehiculo_seguimiento` FOREIGN KEY (`id_vehiculo`) REFERENCES `vehiculo` (`id_vehiculo`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seguimiento`
--

LOCK TABLES `seguimiento` WRITE;
/*!40000 ALTER TABLE `seguimiento` DISABLE KEYS */;
INSERT INTO `seguimiento` VALUES (8,1,1,'Primera entrada Seat leon','2026-03-27 12:12:14.212124','Código P380. Calentadores, normalmente falla el cable del calentador nº 3, por estar tan cerca de la caja del filtro de aceite, se calienta y se quema. Revisar'),(16,1,2,'Cambio aceite 13/04/26','2026-04-13 18:36:26.906110','Se le ha cambiado el aceite 5W30 SC3 por un Repsol 5W30 LL por petición del cliente. Revisar filtro habitáculo para próximo cambio.');
/*!40000 ALTER TABLE `seguimiento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) DEFAULT NULL,
  `pass` varchar(255) DEFAULT NULL,
  `rol` varchar(255) DEFAULT NULL,
  `activo` tinyint(1) NOT NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `nombre_UNIQUE` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'manolo','$2a$10$zg.oqSB4OgzSnAy3YopkJeXjwvTWJbTVeoZctuK1y33.7JGmUFy0S','ROLE_USER',1),(2,'benito','$2a$10$jtPECe3kA8Oye26LbO70M.6lOa2HCggZAdr7tG9CZwe.ekTRRu8Y2','ROLE_USER',1),(3,'admin','$2a$10$DDpCeuJx1xoYkFT8rbk9nu0MCuMXLR.N3TQnIP8nT0x0sNwFuHw.K','ROLE_ADMIN',1),(18,'pepe','$2a$10$ke6SA7Tw7mkHvPh4cX5UG.u6g3japzkUMjhDxoeA1aKUtWBXayAjW','ROLE_USER',0),(19,'paco','$2a$10$M6ph/tRIn8kkDuKsUHbwU.FkMCaZXqf/5ZUUdXm3.DnxipigeP4Jq','ROLE_USER',0);
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vehiculo`
--

DROP TABLE IF EXISTS `vehiculo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vehiculo` (
  `id_vehiculo` int NOT NULL AUTO_INCREMENT,
  `matricula` varchar(255) DEFAULT NULL,
  `modelo` varchar(255) DEFAULT NULL,
  `color` varchar(255) DEFAULT NULL,
  `tlf_contacto` varchar(255) DEFAULT NULL,
  `otros` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_vehiculo`),
  UNIQUE KEY `matricula_UNIQUE` (`matricula`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vehiculo`
--

LOCK TABLES `vehiculo` WRITE;
/*!40000 ALTER TABLE `vehiculo` DISABLE KEYS */;
INSERT INTO `vehiculo` VALUES (1,'5605 CVL','Seat León III','Rojo','111222333','Código de motor: ARL'),(2,'1065 HPS','Opel Astra H','Gris oscuro','444555666','Coche primo Benito'),(3,'3562 MFD','Hyundai Tucson 2021','Azul marino','777888999',NULL);
/*!40000 ALTER TABLE `vehiculo` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-13 19:14:38
