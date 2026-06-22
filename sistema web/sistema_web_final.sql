CREATE DATABASE  IF NOT EXISTS `sistema_web` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `sistema_web`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: sistema_web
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
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `ID_CLIENTE` int NOT NULL AUTO_INCREMENT,
  `NOMBRES` varchar(100) NOT NULL,
  `APELLIDO_PATERNO` varchar(100) NOT NULL,
  `APELLIDO_MATERNO` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`ID_CLIENTE`)
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES (1,'Jessica Antonia','Faundez','Carceres'),(2,'Carlos Eduardo','Muñoz','Pérez'),(3,'María Fernanda','López','García'),(4,'Andrés Felipe','Rojas','Hernández'),(5,'Valentina Paz','Soto','Morales'),(6,'Diego Alejandro','Castro','Fuentes'),(7,'Camila Beatriz','Vargas','Jiménez'),(8,'Sebastián Ignacio','Torres','Reyes'),(9,'Catalina Andrea','Flores','Díaz'),(10,'Felipe Mauricio','González','Martínez'),(11,'Alejandra Isabel','Ramírez','Gutiérrez'),(12,'Pablo Rodrigo','Álvarez','Ortega'),(13,'Natalia Francisca','Herrera','Mendoza'),(14,'Matías Esteban','Núñez','Paredes'),(15,'Daniela Constanza','Vega','Sandoval'),(16,'Rodrigo Patricio','Mora','Espinoza'),(17,'Francisca Valentina','Ríos','Contreras'),(18,'José Miguel','Pizarro','Araneda'),(19,'Claudia Marcela','Sepúlveda','Valenzuela'),(20,'Ricardo Andrés','Fuentes','Muñoz'),(21,'Andrea Soledad','Acuña','Carrasco'),(22,'Gonzalo Hernán','Cabrera','Moya'),(23,'Patricia Elena','Medina','Bravo'),(24,'Cristián Alberto','Figueroa','Tapia'),(25,'Lorena Marcela','Alarcón','Villarroel'),(26,'Marco Antonio','Urrutia','Cárdenas'),(27,'Javiera Paz','Salinas','Ibáñez'),(28,'Tomás Ignacio','Carrillo','Peña'),(29,'Ximena Alejandra','Saldaña','Riquelme'),(30,'Héctor Danilo','Escobar','Aguilar'),(31,'Marcela Viviana','Pino','Palma'),(32,'Eduardo Alejandro','Molina','Cuevas'),(33,'Paola Lorena','Cortés','Leiva'),(34,'Ignacio Matías','Barros','Navarrete'),(35,'Sandra Fabiola','Rojas','Fonseca'),(36,'Miguel Ángel','Guzmán','Bustos'),(37,'Verónica Andrea','Salazar','Toro'),(38,'Álvaro Enrique','Mena','Ojeda'),(39,'Carolina Paz','Parra','Astudillo'),(40,'Luis Humberto','Cáceres','Olivares'),(41,'Ana María','Quezada','Villagra'),(42,'Jorge Esteban','Uribe','Cofré'),(43,'Rosa Elena','Vergara','Acevedo'),(44,'Hernán Patricio','Leal','Barrientos'),(45,'Cecilia Macarena','Aravena','Quiroga'),(46,'Osvaldo René','Meza','Candia'),(47,'Gloria Inés','Hidalgo','Espíndola'),(48,'Raúl Arturo','Pedraza','Araya'),(49,'Carla Daniela','Mansilla','Inostroza'),(50,'Nelson Osvaldo','Arriagada','Maturana'),(51,'Susana Pamela','Olave','Zenteno'),(52,'Joaquín Andrés','Espejo','Maldonado'),(53,'Tamara Valentina','Rivas','Saavedra'),(54,'Esteban Rodrigo','Poblete','Caro'),(55,'Lucía Beatriz','Naranjo','Vilches');
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente_oferta`
--

DROP TABLE IF EXISTS `cliente_oferta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente_oferta` (
  `ID_CLIENTE_OFERTA` int NOT NULL AUTO_INCREMENT,
  `ID_CLIENTE` int NOT NULL,
  `ID_OFERTA` int NOT NULL,
  `FEC_ASOCIACION` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `ESTADO` varchar(20) NOT NULL DEFAULT 'activa',
  PRIMARY KEY (`ID_CLIENTE_OFERTA`),
  KEY `fk_clienteoferta_cliente` (`ID_CLIENTE`),
  KEY `fk_clienteoferta_oferta` (`ID_OFERTA`),
  CONSTRAINT `fk_clienteoferta_cliente` FOREIGN KEY (`ID_CLIENTE`) REFERENCES `cliente` (`ID_CLIENTE`),
  CONSTRAINT `fk_clienteoferta_oferta` FOREIGN KEY (`ID_OFERTA`) REFERENCES `oferta` (`ID_OFERTA`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente_oferta`
--

LOCK TABLES `cliente_oferta` WRITE;
/*!40000 ALTER TABLE `cliente_oferta` DISABLE KEYS */;
INSERT INTO `cliente_oferta` VALUES (1,1,1,'2026-06-21 22:34:21','activa'),(2,2,2,'2026-06-21 22:34:21','activa'),(3,3,3,'2026-06-21 22:34:21','activa'),(4,4,4,'2026-06-21 22:34:21','activa'),(5,5,5,'2026-06-21 22:34:21','activa'),(6,6,6,'2026-06-21 22:34:21','activa'),(7,7,7,'2026-06-21 22:34:21','activa'),(8,8,8,'2026-06-21 22:34:21','activa'),(9,9,9,'2026-06-21 22:34:21','activa'),(10,10,10,'2026-06-21 22:34:21','activa'),(12,2,2,'2026-06-21 22:35:35','activa'),(13,3,3,'2026-06-21 22:35:35','activa'),(14,4,4,'2026-06-21 22:35:35','activa'),(15,5,5,'2026-06-21 22:35:35','activa'),(16,6,6,'2026-06-21 22:35:35','activa'),(17,7,7,'2026-06-21 22:35:35','activa'),(18,8,8,'2026-06-21 22:35:35','activa'),(19,9,9,'2026-06-21 22:35:35','activa'),(20,10,10,'2026-06-21 22:35:35','activa');
/*!40000 ALTER TABLE `cliente_oferta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comuna`
--

DROP TABLE IF EXISTS `comuna`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comuna` (
  `ID_COMUNA` int NOT NULL AUTO_INCREMENT,
  `NOMBRE` varchar(100) NOT NULL,
  PRIMARY KEY (`ID_COMUNA`)
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comuna`
--

LOCK TABLES `comuna` WRITE;
/*!40000 ALTER TABLE `comuna` DISABLE KEYS */;
INSERT INTO `comuna` VALUES (1,'Santiago'),(2,'Providencia'),(3,'Las Condes'),(4,'Maipú'),(5,'La Florida'),(6,'Ñuñoa'),(7,'San Miguel'),(8,'Pudahuel'),(9,'Cerrillos'),(10,'La Cisterna'),(11,'El Bosque'),(12,'Pedro Aguirre Cerda'),(13,'Lo Espejo'),(14,'San Ramón'),(15,'La Granja'),(16,'La Pintana'),(17,'San Bernardo'),(18,'Puente Alto'),(19,'Peñalolén'),(20,'Macul'),(21,'Renca'),(22,'Conchalí'),(23,'Huechuraba'),(24,'Recoleta'),(25,'Independencia'),(26,'Vitacura'),(27,'Lo Barnechea'),(28,'Quilicura'),(29,'Lampa'),(30,'Colina'),(31,'Buin'),(32,'Paine'),(33,'Melipilla'),(34,'Talagante'),(35,'Peñaflor'),(36,'Padre Hurtado'),(37,'Curacaví'),(38,'María Pinto'),(39,'El Monte'),(40,'Isla de Maipo'),(41,'Alhué'),(42,'San Pedro'),(43,'Calera de Tango'),(44,'Pirque'),(45,'San José de Maipo'),(46,'Lo Prado'),(47,'Cerro Navia'),(48,'Quinta Normal'),(49,'Estación Central'),(50,'Maipú Norte'),(51,'Pudahuel Sur'),(52,'Chicureo'),(53,'Batuco'),(54,'Til Til'),(55,'El Arrayán');
/*!40000 ALTER TABLE `comuna` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `direccion`
--

DROP TABLE IF EXISTS `direccion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `direccion` (
  `ID_DIRECCION` int NOT NULL AUTO_INCREMENT,
  `ID_CLIENTE` int NOT NULL,
  `TIPO` varchar(20) NOT NULL,
  `CALLE` varchar(200) NOT NULL,
  `ID_COMUNA` int NOT NULL,
  `OBSERVACION` text,
  PRIMARY KEY (`ID_DIRECCION`),
  KEY `fk_direccion_cliente` (`ID_CLIENTE`),
  KEY `fk_direccion_comuna` (`ID_COMUNA`),
  CONSTRAINT `fk_direccion_cliente` FOREIGN KEY (`ID_CLIENTE`) REFERENCES `cliente` (`ID_CLIENTE`),
  CONSTRAINT `fk_direccion_comuna` FOREIGN KEY (`ID_COMUNA`) REFERENCES `comuna` (`ID_COMUNA`)
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `direccion`
--

LOCK TABLES `direccion` WRITE;
/*!40000 ALTER TABLE `direccion` DISABLE KEYS */;
INSERT INTO `direccion` VALUES (1,1,'instalacion','Los Alerces # 234',4,'Al frente del domicilio hay una plaza'),(2,1,'facturacion','Los Alerces # 234',4,'Al frente del domicilio hay una plaza'),(3,2,'instalacion','Av. Vicuña Mackenna 456',5,NULL),(4,2,'facturacion','Av. Vicuña Mackenna 456',5,NULL),(5,3,'instalacion','Calle Las Rosas 12',2,'Portón verde'),(6,3,'facturacion','Calle Las Rosas 12',2,'Portón verde'),(7,4,'instalacion','Pasaje Los Pinos 8',3,NULL),(8,4,'facturacion','Av. Las Condes 1200',3,NULL),(9,5,'instalacion','Calle Uno 55',7,'Segundo piso'),(10,5,'facturacion','Calle Uno 55',7,'Segundo piso'),(11,6,'instalacion','Av. Américo Vespucio 900',9,NULL),(12,6,'facturacion','Av. Américo Vespucio 900',9,NULL),(13,7,'instalacion','Los Olivos 34',10,NULL),(14,7,'facturacion','Los Olivos 34',10,NULL),(15,8,'instalacion','Calle Maule 77',1,'Casa azul'),(16,8,'facturacion','Calle Maule 77',1,'Casa azul'),(17,9,'instalacion','Pasaje El Sol 3',11,NULL),(18,9,'facturacion','Pasaje El Sol 3',11,NULL),(19,10,'instalacion','Av. La Florida 400',5,'Edificio B'),(20,10,'facturacion','Av. La Florida 400',5,'Edificio B'),(21,11,'instalacion','Calle Larga 90',13,NULL),(22,11,'facturacion','Calle Larga 90',13,NULL),(23,12,'instalacion','Los Castaños 22',14,NULL),(24,12,'facturacion','Los Castaños 22',14,NULL),(25,13,'instalacion','Av. Grecia 500',6,'Dpto 203'),(26,13,'facturacion','Av. Grecia 500',6,'Dpto 203'),(27,14,'instalacion','Calle Roble 18',15,NULL),(28,14,'facturacion','Calle Roble 18',15,NULL),(29,15,'instalacion','Pasaje Laurel 5',16,NULL),(30,15,'facturacion','Pasaje Laurel 5',16,NULL),(31,16,'instalacion','Av. Departamental 1200',7,NULL),(32,16,'facturacion','Av. Departamental 1200',7,NULL),(33,17,'instalacion','Calle Los Lirios 67',17,NULL),(34,17,'facturacion','Calle Los Lirios 67',17,NULL),(35,18,'instalacion','Av. Concha y Toro 200',11,'Casa color salmón'),(36,18,'facturacion','Av. Concha y Toro 200',11,'Casa color salmón'),(37,19,'instalacion','Calle Las Araucarias 44',20,NULL),(38,19,'facturacion','Calle Las Araucarias 44',20,NULL),(39,20,'instalacion','Pasaje Orquídea 9',21,NULL),(40,20,'facturacion','Pasaje Orquídea 9',21,NULL),(41,21,'instalacion','Av. Walker Martínez 800',22,NULL),(42,21,'facturacion','Av. Walker Martínez 800',22,NULL),(43,22,'instalacion','Los Boldos 30',18,'Cerca del metro'),(44,22,'facturacion','Los Boldos 30',18,'Cerca del metro'),(45,23,'instalacion','Calle Temuco 11',23,NULL),(46,23,'facturacion','Calle Temuco 11',23,NULL),(47,24,'instalacion','Av. Ossa 400',6,NULL),(48,24,'facturacion','Av. Ossa 400',6,NULL),(49,25,'instalacion','Calle Los Álamos 7',8,NULL),(50,25,'facturacion','Calle Los Álamos 7',8,NULL),(51,26,'instalacion','Pasaje Violeta 3',19,NULL),(52,26,'facturacion','Pasaje Violeta 3',19,NULL),(53,27,'instalacion','Av. Eyzaguirre 120',24,NULL),(54,27,'facturacion','Av. Eyzaguirre 120',24,NULL);
/*!40000 ALTER TABLE `direccion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipo`
--

DROP TABLE IF EXISTS `equipo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipo` (
  `ID_EQUIPO` int NOT NULL AUTO_INCREMENT,
  `CODIGO_EQUIPO` varchar(20) NOT NULL,
  `DESCRIPCION` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`ID_EQUIPO`)
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipo`
--

LOCK TABLES `equipo` WRITE;
/*!40000 ALTER TABLE `equipo` DISABLE KEYS */;
INSERT INTO `equipo` VALUES (1,'567','Router WiFi 6'),(2,'78765','Decodificador HD'),(3,'570','Modem DOCSIS 3.1'),(4,'571','Router Mesh nodo 1'),(5,'572','Router Mesh nodo 2'),(6,'573','Extensor WiFi'),(7,'574','ONT Fibra'),(8,'575','Switch 8 puertos'),(9,'576','Switch 16 puertos'),(10,'577','Patch panel'),(11,'578','Cámara IP exterior'),(12,'579','Cámara IP interior'),(13,'580','DVR 4 canales'),(14,'581','DVR 8 canales'),(15,'582','Monitor 21 pulgadas'),(16,'583','Decodificador 4K'),(17,'584','Decodificador premium'),(18,'585','Control remoto universal'),(19,'586','Teclado IP'),(20,'587','Teléfono IP básico'),(21,'588','Teléfono IP HD'),(22,'589','Teléfono inalámbrico'),(23,'590','Central VOIP'),(24,'591','Gateway VOIP'),(25,'592','UPS 500VA'),(26,'593','UPS 1000VA'),(27,'594','Rack 9U'),(28,'595','Rack 6U'),(29,'596','Cable UTP cat6 (rollo)'),(30,'597','Fibra óptica patch cord'),(31,'598','Medidor de señal'),(32,'599','Splitter coaxial'),(33,'600','Amplificador señal'),(34,'601','Antena exterior'),(35,'602','Antena interior'),(36,'603','Panel solar 200W'),(37,'604','Batería respaldo'),(38,'605','Hub USB industrial'),(39,'606','Convertidor fibra-cobre'),(40,'607','Transceiver SFP'),(41,'608','Access point interior'),(42,'609','Access point exterior'),(43,'610','Controlador Wi-Fi'),(44,'611','Sensor movimiento'),(45,'612','Sensor puerta'),(46,'613','Sensor humo'),(47,'614','Sirena alarma'),(48,'615','Panel alarma'),(49,'616','Cerradura inteligente'),(50,'617','Timbre IP'),(51,'618','Smart TV 43 pulgadas'),(52,'619','Decodificador Android TV'),(53,'620','Stick streaming'),(54,'621','Adaptador coaxial'),(55,'622','Soporte rack pared');
/*!40000 ALTER TABLE `equipo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gestion_ot`
--

DROP TABLE IF EXISTS `gestion_ot`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gestion_ot` (
  `ID_TRANSACCION` int NOT NULL AUTO_INCREMENT,
  `DATO_TRANSAC` text NOT NULL,
  `FEC_INGRESO` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `ID_ESTADO` int NOT NULL DEFAULT '0',
  `DESC_TRANSAC` text,
  `FEC_INI_PROCESO` datetime DEFAULT NULL,
  `FEC_FIN_PROCESO` datetime DEFAULT NULL,
  PRIMARY KEY (`ID_TRANSACCION`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gestion_ot`
--

LOCK TABLES `gestion_ot` WRITE;
/*!40000 ALTER TABLE `gestion_ot` DISABLE KEYS */;
INSERT INTO `gestion_ot` VALUES (1,'{\"accion\":\"alta-cliente\",\"datosCliente\":{\"nombres\":\"Ana Prueba\",\"apellidoPaterno\":\"Test\",\"apellidoMaterno\":\"Uno\",\"direccion-instalacion\":{\"calle\":\"Calle Test 1\",\"comuna\":\"Santiago\"},\"direccion-facturacion\":{\"calle\":\"Calle Test 1\",\"comuna\":\"Santiago\"}},\"oferta\":{\"codigo-oferta\":\"34R\",\"servicios-opcionales\":[\"331\",\"345\"],\"equipos-opcionales\":[\"567\",\"78765\"]}}','2026-06-09 19:21:10',1,'Procesado correctamente','2026-06-09 19:22:10','2026-06-09 19:23:10'),(2,'{\"accion\":\"alta-cliente\",\"datosCliente\":{\"nombres\":\"Pedro Prueba\",\"apellidoPaterno\":\"Test\",\"apellidoMaterno\":\"Dos\",\"direccion-instalacion\":{\"calle\":\"Calle Test 2\",\"comuna\":\"Maipú\"},\"direccion-facturacion\":{\"calle\":\"Calle Test 2\",\"comuna\":\"Maipú\"}},\"oferta\":{\"codigo-oferta\":\"56F\",\"servicios-opcionales\":[\"350\",\"360\"],\"equipos-opcionales\":[\"570\",\"571\"]}}','2026-06-10 19:21:10',1,'Procesado correctamente','2026-06-10 19:22:10','2026-06-10 19:23:10'),(3,'{\"accion\":\"alta-cliente\",\"datosCliente\":{\"nombres\":\"Maria Test\",\"apellidoPaterno\":\"García\",\"apellidoMaterno\":\"Tres\",\"direccion-instalacion\":{\"calle\":\"Av. Test 3\",\"comuna\":\"La Florida\"},\"direccion-facturacion\":{\"calle\":\"Av. Test 3\",\"comuna\":\"La Florida\"}},\"oferta\":{\"codigo-oferta\":\"12B\",\"servicios-opcionales\":[\"331\"],\"equipos-opcionales\":[\"567\"]}}','2026-06-11 19:21:10',1,'Procesado correctamente','2026-06-11 19:22:10','2026-06-11 19:24:10'),(4,'{\"accion\":\"alta-cliente\",\"datosCliente\":{\"nombres\":\"Carlos Error\",\"apellidoPaterno\":\"\",\"apellidoMaterno\":\"Cuatro\",\"direccion-instalacion\":{\"calle\":\"Calle Error 4\",\"comuna\":\"Ñuñoa\"},\"direccion-facturacion\":{\"calle\":\"Calle Error 4\",\"comuna\":\"Ñuñoa\"}},\"oferta\":{\"codigo-oferta\":\"34R\",\"servicios-opcionales\":[],\"equipos-opcionales\":[]}}','2026-06-11 19:21:10',2,'Error: apellido paterno no puede estar vacío','2026-06-11 19:22:10','2026-06-11 19:22:40'),(5,'{\"accion\":\"alta-cliente\",\"datosCliente\":{\"nombres\":\"Luisa Prueba\",\"apellidoPaterno\":\"Cinco\",\"apellidoMaterno\":\"Test\",\"direccion-instalacion\":{\"calle\":\"Pasaje 5\",\"comuna\":\"Pudahuel\"},\"direccion-facturacion\":{\"calle\":\"Pasaje 5\",\"comuna\":\"Pudahuel\"}},\"oferta\":{\"codigo-oferta\":\"78G\",\"servicios-opcionales\":[\"555\"],\"equipos-opcionales\":[\"567\"]}}','2026-06-12 19:21:10',1,'Procesado correctamente','2026-06-12 19:22:10','2026-06-12 19:23:10'),(6,'{\"accion\":\"alta-cliente\",\"datosCliente\":{\"nombres\":\"Roberto Seis\",\"apellidoPaterno\":\"Morales\",\"apellidoMaterno\":\"Test\",\"direccion-instalacion\":{\"calle\":\"Los Pinos 6\",\"comuna\":\"Las Condes\"},\"direccion-facturacion\":{\"calle\":\"Los Pinos 6\",\"comuna\":\"Las Condes\"}},\"oferta\":{\"codigo-oferta\":\"90S\",\"servicios-opcionales\":[\"360\",\"365\"],\"equipos-opcionales\":[\"583\"]}}','2026-06-12 19:21:10',1,'Procesado correctamente','2026-06-12 19:23:10','2026-06-12 19:25:10'),(7,'{\"accion\":\"alta-cliente\",\"datosCliente\":{\"nombres\":\"Elena Siete\",\"apellidoPaterno\":\"López\",\"apellidoMaterno\":\"Q\",\"direccion-instalacion\":{\"calle\":\"Calle 7\",\"comuna\":\"Providencia\"},\"direccion-facturacion\":{\"calle\":\"Calle 7\",\"comuna\":\"Providencia\"}},\"oferta\":{\"codigo-oferta\":\"INVALIDA\",\"servicios-opcionales\":[],\"equipos-opcionales\":[]}}','2026-06-13 19:21:10',2,'Error: código de oferta INVALIDA no existe','2026-06-13 19:22:10','2026-06-13 19:22:25'),(8,'{\"accion\":\"alta-cliente\",\"datosCliente\":{\"nombres\":\"Hugo Ocho\",\"apellidoPaterno\":\"Ramos\",\"apellidoMaterno\":\"V\",\"direccion-instalacion\":{\"calle\":\"Av. 8\",\"comuna\":\"San Miguel\"},\"direccion-facturacion\":{\"calle\":\"Av. 8\",\"comuna\":\"San Miguel\"}},\"oferta\":{\"codigo-oferta\":\"11C\",\"servicios-opcionales\":[\"331\",\"345\"],\"equipos-opcionales\":[\"567\",\"78765\"]}}','2026-06-13 19:21:10',1,'Procesado correctamente','2026-06-13 19:22:10','2026-06-13 19:24:10'),(9,'{\"accion\":\"alta-cliente\",\"datosCliente\":{\"nombres\":\"Isabel Nueve\",\"apellidoPaterno\":\"Fuentes\",\"apellidoMaterno\":\"A\",\"direccion-instalacion\":{\"calle\":\"Calle 9\",\"comuna\":\"Cerrillos\"},\"direccion-facturacion\":{\"calle\":\"Calle 9\",\"comuna\":\"Cerrillos\"}},\"oferta\":{\"codigo-oferta\":\"22T\",\"servicios-opcionales\":[\"331\",\"345\",\"360\"],\"equipos-opcionales\":[\"567\",\"78765\"]}}','2026-06-14 19:21:10',1,'Procesado correctamente','2026-06-14 19:22:10','2026-06-14 19:25:10'),(10,'{\"accion\":\"alta-cliente\",\"datosCliente\":{\"nombres\":\"Jorge Diez\",\"apellidoPaterno\":\"Soto\",\"apellidoMaterno\":\"M\",\"direccion-instalacion\":{\"calle\":\"Calle 10\",\"comuna\":\"Maipú\"},\"direccion-facturacion\":{\"calle\":\"Calle 10\",\"comuna\":\"Maipú\"}},\"oferta\":{\"codigo-oferta\":\"33M\",\"servicios-opcionales\":[\"331\"],\"equipos-opcionales\":[\"567\"]}}','2026-06-14 19:21:10',1,'Procesado correctamente','2026-06-14 19:23:10','2026-06-14 19:24:10'),(11,'{\"accion\":\"alta-cliente\",\"datosCliente\":{\"nombres\":\"Karla Once\",\"apellidoPaterno\":\"Vargas\",\"apellidoMaterno\":\"N\",\"direccion-instalacion\":{\"calle\":\"Calle 11\",\"comuna\":\"Puente Alto\"},\"direccion-facturacion\":{\"calle\":\"Calle 11\",\"comuna\":\"Puente Alto\"}},\"oferta\":{\"codigo-oferta\":\"56F\",\"servicios-opcionales\":[\"355\"],\"equipos-opcionales\":[\"574\"]}}','2026-06-15 19:21:10',1,'Procesado correctamente','2026-06-15 19:22:10','2026-06-15 19:23:10'),(12,'{\"accion\":\"alta-cliente\",\"datosCliente\":{\"nombres\":\"Leonardo Doce\",\"apellidoPaterno\":\"Castro\",\"apellidoMaterno\":\"O\",\"direccion-instalacion\":{\"calle\":\"Calle 12\",\"comuna\":\"La Cisterna\"},\"direccion-facturacion\":{\"calle\":\"Calle 12\",\"comuna\":\"La Cisterna\"}},\"oferta\":{\"codigo-oferta\":\"44X\",\"servicios-opcionales\":[\"445\",\"450\"],\"equipos-opcionales\":[\"575\",\"592\"]}}','2026-06-15 19:21:10',1,'Procesado correctamente','2026-06-15 19:23:10','2026-06-15 19:26:10'),(13,'{\"accion\":\"alta-cliente\",\"datosCliente\":{\"nombres\":\"Marcela Trece\",\"apellidoPaterno\":\"Herrera\",\"apellidoMaterno\":\"P\",\"direccion-instalacion\":{\"calle\":\"Calle 13\",\"comuna\":\"Recoleta\"},\"direccion-facturacion\":{\"calle\":\"Calle 13\",\"comuna\":\"Recoleta\"}},\"oferta\":{\"codigo-oferta\":\"12B\",\"servicios-opcionales\":[\"331\",\"345\"],\"equipos-opcionales\":[\"567\"]}}','2026-06-16 19:21:10',1,'Procesado correctamente','2026-06-16 19:22:10','2026-06-16 19:23:10'),(14,'{\"accion\":\"alta-cliente\",\"datosCliente\":{\"nombres\":\"Nicolas Catorce\",\"apellidoPaterno\":\"Pino\",\"apellidoMaterno\":\"Q\",\"direccion-instalacion\":{\"calle\":\"Calle 14\",\"comuna\":\"Renca\"},\"direccion-facturacion\":{\"calle\":\"Calle 14\",\"comuna\":\"Renca\"}},\"oferta\":{\"codigo-oferta\":\"90S\",\"servicios-opcionales\":[\"360\",\"370\"],\"equipos-opcionales\":[\"619\"]}}','2026-06-16 19:21:10',1,'Procesado correctamente','2026-06-16 19:22:10','2026-06-16 19:24:10'),(15,'{\"accion\":\"alta-cliente\",\"datosCliente\":{\"nombres\":\"Olga Quince\",\"apellidoPaterno\":\"Meza\",\"apellidoMaterno\":\"R\",\"direccion-instalacion\":{\"calle\":\"Calle 15\",\"comuna\":\"El Bosque\"},\"direccion-facturacion\":{\"calle\":\"Calle 15\",\"comuna\":\"El Bosque\"}},\"oferta\":{\"codigo-oferta\":\"55Z\",\"servicios-opcionales\":[\"445\",\"450\",\"455\"],\"equipos-opcionales\":[\"575\",\"576\",\"592\"]}}','2026-06-17 19:21:10',1,'Procesado correctamente','2026-06-17 19:22:10','2026-06-17 19:27:10'),(16,'{\"accion\":\"alta-cliente\",\"datosCliente\":{\"nombres\":\"Patricio Dieciséis\",\"apellidoPaterno\":\"Bravo\",\"apellidoMaterno\":\"S\",\"direccion-instalacion\":{\"calle\":\"Calle 16\",\"comuna\":\"Independencia\"},\"direccion-facturacion\":{\"calle\":\"Calle 16\",\"comuna\":\"Independencia\"}},\"oferta\":{\"codigo-oferta\":\"78G\",\"servicios-opcionales\":[\"555\",\"560\"],\"equipos-opcionales\":[\"567\"]}}','2026-06-17 19:21:10',2,'Error: servicio 560 no pertenece a la oferta 78G','2026-06-17 19:22:10','2026-06-17 19:22:30'),(17,'{\"accion\":\"alta-cliente\",\"datosCliente\":{\"nombres\":\"Quela Diecisiete\",\"apellidoPaterno\":\"Araya\",\"apellidoMaterno\":\"T\",\"direccion-instalacion\":{\"calle\":\"Calle 17\",\"comuna\":\"Vitacura\"},\"direccion-facturacion\":{\"calle\":\"Calle 17\",\"comuna\":\"Vitacura\"}},\"oferta\":{\"codigo-oferta\":\"34R\",\"servicios-opcionales\":[\"331\"],\"equipos-opcionales\":[\"567\"]}}','2026-06-18 19:21:10',1,'Procesado correctamente','2026-06-18 19:22:10','2026-06-18 19:23:10'),(18,'{\"accion\":\"alta-cliente\",\"datosCliente\":{\"nombres\":\"Raúl Dieciocho\",\"apellidoPaterno\":\"Tapia\",\"apellidoMaterno\":\"U\",\"direccion-instalacion\":{\"calle\":\"Calle 18\",\"comuna\":\"Lo Barnechea\"},\"direccion-facturacion\":{\"calle\":\"Calle 18\",\"comuna\":\"Lo Barnechea\"}},\"oferta\":{\"codigo-oferta\":\"56F\",\"servicios-opcionales\":[\"355\",\"360\"],\"equipos-opcionales\":[\"574\",\"571\"]}}','2026-06-18 19:21:10',1,'Procesado correctamente','2026-06-18 19:23:10','2026-06-18 19:25:10'),(19,'{\"accion\":\"alta-cliente\",\"datosCliente\":{\"nombres\":\"Sara Diecinueve\",\"apellidoPaterno\":\"Ibáñez\",\"apellidoMaterno\":\"V\",\"direccion-instalacion\":{\"calle\":\"Calle 19\",\"comuna\":\"Quilicura\"},\"direccion-facturacion\":{\"calle\":\"Calle 19\",\"comuna\":\"Quilicura\"}},\"oferta\":{\"codigo-oferta\":\"22T\",\"servicios-opcionales\":[\"331\",\"360\",\"345\"],\"equipos-opcionales\":[\"567\",\"583\",\"78765\"]}}','2026-06-19 07:21:10',1,'Procesado correctamente','2026-06-19 07:22:10','2026-06-19 07:26:10'),(20,'{\"accion\":\"alta-cliente\",\"datosCliente\":{\"nombres\":\"Tomas Veinte\",\"apellidoPaterno\":\"Núñez\",\"apellidoMaterno\":\"W\",\"direccion-instalacion\":{\"calle\":\"Calle 20\",\"comuna\":\"Colina\"},\"direccion-facturacion\":{\"calle\":\"Calle 20\",\"comuna\":\"Colina\"}},\"oferta\":{\"codigo-oferta\":\"33M\",\"servicios-opcionales\":[\"331\",\"345\"],\"equipos-opcionales\":[\"567\",\"78765\"]}}','2026-06-19 13:21:10',0,NULL,NULL,NULL),(21,'{\"accion\":\"cambio-producto\",\"codigo-cliente\":\"1\",\"oferta\":{\"codigo-nueva-oferta\":\"56F\",\"servicios-opcionales\":[\"355\",\"360\"],\"equipos-opcionales\":[\"574\",\"583\"]}}','2026-06-10 19:21:10',1,'Procesado correctamente','2026-06-10 19:22:10','2026-06-10 19:24:10'),(22,'{\"accion\":\"cambio-producto\",\"codigo-cliente\":\"2\",\"oferta\":{\"codigo-nueva-oferta\":\"22T\",\"servicios-opcionales\":[\"331\",\"345\",\"360\"],\"equipos-opcionales\":[\"567\",\"78765\",\"583\"]}}','2026-06-11 19:21:10',1,'Procesado correctamente','2026-06-11 19:22:10','2026-06-11 19:25:10'),(23,'{\"accion\":\"cambio-producto\",\"codigo-cliente\":\"9999\",\"oferta\":{\"codigo-nueva-oferta\":\"34R\",\"servicios-opcionales\":[],\"equipos-opcionales\":[]}}','2026-06-11 19:21:10',2,'Error: cliente con código 9999 no existe','2026-06-11 19:22:10','2026-06-11 19:22:20'),(24,'{\"accion\":\"cambio-producto\",\"codigo-cliente\":\"3\",\"oferta\":{\"codigo-nueva-oferta\":\"78G\",\"servicios-opcionales\":[\"555\"],\"equipos-opcionales\":[\"567\"]}}','2026-06-12 19:21:10',1,'Procesado correctamente','2026-06-12 19:22:10','2026-06-12 19:23:10'),(25,'{\"accion\":\"cambio-producto\",\"codigo-cliente\":\"4\",\"oferta\":{\"codigo-nueva-oferta\":\"90S\",\"servicios-opcionales\":[\"360\",\"365\",\"370\"],\"equipos-opcionales\":[\"583\",\"619\"]}}','2026-06-13 19:21:10',1,'Procesado correctamente','2026-06-13 19:23:10','2026-06-13 19:26:10'),(26,'{\"accion\":\"cambio-producto\",\"codigo-cliente\":\"5\",\"oferta\":{\"codigo-nueva-oferta\":\"INVALIDA\",\"servicios-opcionales\":[],\"equipos-opcionales\":[]}}','2026-06-14 19:21:10',2,'Error: código de oferta INVALIDA no existe','2026-06-14 19:22:10','2026-06-14 19:22:20'),(27,'{\"accion\":\"cambio-producto\",\"codigo-cliente\":\"6\",\"oferta\":{\"codigo-nueva-oferta\":\"44X\",\"servicios-opcionales\":[\"445\",\"450\"],\"equipos-opcionales\":[\"575\",\"592\"]}}','2026-06-14 19:21:10',1,'Procesado correctamente','2026-06-14 19:23:10','2026-06-14 19:26:10'),(28,'{\"accion\":\"cambio-producto\",\"codigo-cliente\":\"7\",\"oferta\":{\"codigo-nueva-oferta\":\"55Z\",\"servicios-opcionales\":[\"445\",\"450\",\"455\"],\"equipos-opcionales\":[\"575\",\"576\"]}}','2026-06-15 19:21:10',1,'Procesado correctamente','2026-06-15 19:22:10','2026-06-15 19:25:10'),(29,'{\"accion\":\"cambio-producto\",\"codigo-cliente\":\"8\",\"oferta\":{\"codigo-nueva-oferta\":\"12B\",\"servicios-opcionales\":[\"331\"],\"equipos-opcionales\":[\"567\"]}}','2026-06-16 19:21:10',1,'Procesado correctamente','2026-06-16 19:22:10','2026-06-16 19:23:10'),(30,'{\"accion\":\"cambio-producto\",\"codigo-cliente\":\"9\",\"oferta\":{\"codigo-nueva-oferta\":\"56F\",\"servicios-opcionales\":[\"355\",\"365\"],\"equipos-opcionales\":[\"574\"]}}','2026-06-17 19:21:10',1,'Procesado correctamente','2026-06-17 19:22:10','2026-06-17 19:24:10'),(31,'{\"accion\":\"cambio-producto\",\"codigo-cliente\":\"10\",\"oferta\":{\"codigo-nueva-oferta\":\"34R\",\"servicios-opcionales\":[\"331\",\"345\"],\"equipos-opcionales\":[\"567\",\"78765\"]}}','2026-06-17 19:21:10',2,'Error: cliente ya tiene la oferta 34R activa','2026-06-17 19:22:10','2026-06-17 19:22:15'),(32,'{\"accion\":\"cambio-producto\",\"codigo-cliente\":\"11\",\"oferta\":{\"codigo-nueva-oferta\":\"22T\",\"servicios-opcionales\":[\"331\",\"360\"],\"equipos-opcionales\":[\"567\",\"583\"]}}','2026-06-18 19:21:10',1,'Procesado correctamente','2026-06-18 19:22:10','2026-06-18 19:24:10'),(33,'{\"accion\":\"cambio-producto\",\"codigo-cliente\":\"12\",\"oferta\":{\"codigo-nueva-oferta\":\"90S\",\"servicios-opcionales\":[\"360\",\"370\",\"375\"],\"equipos-opcionales\":[\"619\"]}}','2026-06-18 19:21:10',1,'Procesado correctamente','2026-06-18 19:23:10','2026-06-18 19:25:10'),(34,'{\"accion\":\"cambio-producto\",\"codigo-cliente\":\"13\",\"oferta\":{\"codigo-nueva-oferta\":\"78G\",\"servicios-opcionales\":[\"555\"],\"equipos-opcionales\":[\"567\"]}}','2026-06-19 13:21:10',0,NULL,NULL,NULL),(35,'{\"accion\":\"cambio-producto\",\"codigo-cliente\":\"14\",\"oferta\":{\"codigo-nueva-oferta\":\"33M\",\"servicios-opcionales\":[\"331\",\"345\"],\"equipos-opcionales\":[\"567\"]}}','2026-06-19 16:21:10',0,NULL,NULL,NULL),(36,'{\"accion\":\"asignacion-agenda\",\"numero-OT\":\"1\",\"id-tecnico\":\"1\"}','2026-06-10 19:21:10',1,'Procesado correctamente','2026-06-10 19:22:10','2026-06-10 19:23:10'),(37,'{\"accion\":\"asignacion-agenda\",\"numero-OT\":\"2\",\"id-tecnico\":\"2\"}','2026-06-11 19:21:10',1,'Procesado correctamente','2026-06-11 19:22:10','2026-06-11 19:23:10'),(38,'{\"accion\":\"asignacion-agenda\",\"numero-OT\":\"9999\"}','2026-06-11 19:21:10',2,'Error: OT número 9999 no existe','2026-06-11 19:22:10','2026-06-11 19:22:18'),(39,'{\"accion\":\"asignacion-agenda\",\"numero-OT\":\"3\",\"id-tecnico\":\"3\"}','2026-06-12 19:21:10',1,'Procesado correctamente','2026-06-12 19:22:10','2026-06-12 19:23:10'),(40,'{\"accion\":\"asignacion-agenda\",\"numero-OT\":\"4\"}','2026-06-12 19:21:10',1,'OT sin técnico asignado, agenda registrada','2026-06-12 19:22:10','2026-06-12 19:23:10'),(41,'{\"accion\":\"asignacion-agenda\",\"numero-OT\":\"5\",\"id-tecnico\":\"9999\"}','2026-06-13 19:21:10',2,'Error: técnico con id 9999 no existe','2026-06-13 19:22:10','2026-06-13 19:22:18'),(42,'{\"accion\":\"asignacion-agenda\",\"numero-OT\":\"6\",\"id-tecnico\":\"4\"}','2026-06-14 19:21:10',1,'Procesado correctamente','2026-06-14 19:22:10','2026-06-14 19:23:10'),(43,'{\"accion\":\"asignacion-agenda\",\"numero-OT\":\"7\",\"id-tecnico\":\"5\"}','2026-06-14 19:21:10',1,'Procesado correctamente','2026-06-14 19:23:10','2026-06-14 19:24:10'),(44,'{\"accion\":\"asignacion-agenda\",\"numero-OT\":\"8\",\"id-tecnico\":\"6\"}','2026-06-15 19:21:10',1,'Procesado correctamente','2026-06-15 19:22:10','2026-06-15 19:23:10'),(45,'{\"accion\":\"asignacion-agenda\",\"numero-OT\":\"9\",\"id-tecnico\":\"7\"}','2026-06-16 19:21:10',1,'Procesado correctamente','2026-06-16 19:22:10','2026-06-16 19:23:10'),(46,'{\"accion\":\"asignacion-agenda\",\"numero-OT\":\"10\",\"id-tecnico\":\"8\"}','2026-06-17 19:21:10',1,'Procesado correctamente','2026-06-17 19:22:10','2026-06-17 19:23:10'),(47,'{\"accion\":\"asignacion-agenda\",\"numero-OT\":\"11\",\"id-tecnico\":\"9\"}','2026-06-17 19:21:10',1,'Procesado correctamente','2026-06-17 19:23:10','2026-06-17 19:24:10'),(48,'{\"accion\":\"asignacion-agenda\",\"numero-OT\":\"12\",\"id-tecnico\":\"10\"}','2026-06-18 19:21:10',1,'Procesado correctamente','2026-06-18 19:22:10','2026-06-18 19:23:10'),(49,'{\"accion\":\"asignacion-agenda\",\"numero-OT\":\"13\"}','2026-06-19 13:21:10',0,NULL,NULL,NULL),(50,'{\"accion\":\"asignacion-agenda\",\"numero-OT\":\"14\",\"id-tecnico\":\"1\"}','2026-06-19 18:21:10',0,NULL,NULL,NULL);
/*!40000 ALTER TABLE `gestion_ot` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oferta`
--

DROP TABLE IF EXISTS `oferta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `oferta` (
  `ID_OFERTA` int NOT NULL AUTO_INCREMENT,
  `CODIGO_OFERTA` varchar(20) NOT NULL,
  `DESCRIPCION` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`ID_OFERTA`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oferta`
--

LOCK TABLES `oferta` WRITE;
/*!40000 ALTER TABLE `oferta` DISABLE KEYS */;
INSERT INTO `oferta` VALUES (1,'34R','Oferta Residencial Básica'),(2,'56F','Oferta Fibra Premium'),(3,'12B','Oferta Básica Hogar'),(4,'78G','Oferta Gaming Ultra'),(5,'90S','Oferta Streaming'),(6,'11C','Oferta Cable + Internet'),(7,'22T','Oferta Triple Pack'),(8,'33M','Oferta Móvil Hogar'),(9,'44X','Oferta Empresarial Básica'),(10,'55Z','Oferta Empresarial Pro'),(11,'OF1782096309186','Oferta de prueba'),(12,'OF1782096345288','wea'),(13,'OF1782096369234','Oferta de prueba');
/*!40000 ALTER TABLE `oferta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oferta_equipo`
--

DROP TABLE IF EXISTS `oferta_equipo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `oferta_equipo` (
  `ID_OFERTA` int NOT NULL,
  `ID_EQUIPO` int NOT NULL,
  PRIMARY KEY (`ID_OFERTA`,`ID_EQUIPO`),
  KEY `fk_ofertaequipo_equipo` (`ID_EQUIPO`),
  CONSTRAINT `fk_ofertaequipo_equipo` FOREIGN KEY (`ID_EQUIPO`) REFERENCES `equipo` (`ID_EQUIPO`),
  CONSTRAINT `fk_ofertaequipo_oferta` FOREIGN KEY (`ID_OFERTA`) REFERENCES `oferta` (`ID_OFERTA`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oferta_equipo`
--

LOCK TABLES `oferta_equipo` WRITE;
/*!40000 ALTER TABLE `oferta_equipo` DISABLE KEYS */;
INSERT INTO `oferta_equipo` VALUES (1,1),(2,1),(3,1),(4,1),(5,1),(6,1),(7,1),(8,1),(9,1),(10,1),(11,1),(12,1),(13,1),(1,2),(3,2),(5,2),(6,2),(7,2),(8,2),(11,2),(12,2),(13,2),(1,3),(4,3),(7,3),(2,4),(6,5),(7,5),(9,5),(10,5),(9,6),(10,6),(2,7),(4,8),(10,10),(9,11),(10,11),(9,12),(10,12),(5,19),(8,34);
/*!40000 ALTER TABLE `oferta_equipo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oferta_servicio`
--

DROP TABLE IF EXISTS `oferta_servicio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `oferta_servicio` (
  `ID_OFERTA` int NOT NULL,
  `ID_SERVICIO` int NOT NULL,
  PRIMARY KEY (`ID_OFERTA`,`ID_SERVICIO`),
  KEY `fk_ofertaservicio_servicio` (`ID_SERVICIO`),
  CONSTRAINT `fk_ofertaservicio_oferta` FOREIGN KEY (`ID_OFERTA`) REFERENCES `oferta` (`ID_OFERTA`),
  CONSTRAINT `fk_ofertaservicio_servicio` FOREIGN KEY (`ID_SERVICIO`) REFERENCES `servicio` (`ID_SERVICIO`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oferta_servicio`
--

LOCK TABLES `oferta_servicio` WRITE;
/*!40000 ALTER TABLE `oferta_servicio` DISABLE KEYS */;
INSERT INTO `oferta_servicio` VALUES (1,1),(2,1),(3,1),(6,1),(7,1),(8,1),(9,1),(10,1),(11,1),(12,1),(13,1),(1,2),(3,2),(6,2),(7,2),(11,2),(12,2),(13,2),(1,3),(11,3),(12,3),(13,3),(2,4),(4,4),(8,4),(10,4),(2,5),(5,5),(7,5),(2,6),(5,6),(7,6),(5,7),(7,7),(5,8),(2,9),(4,9),(5,9),(4,10),(1,13),(3,13),(6,13),(7,13),(1,14),(6,14),(6,15),(9,24),(10,24),(9,25),(9,26),(9,27),(8,33),(8,34),(4,44),(4,45),(9,51),(10,51),(10,52);
/*!40000 ALTER TABLE `oferta_servicio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orden_trabajo`
--

DROP TABLE IF EXISTS `orden_trabajo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orden_trabajo` (
  `ID_OT` int NOT NULL AUTO_INCREMENT,
  `ID_CLIENTE` int NOT NULL,
  `TIPO_OT` varchar(50) NOT NULL,
  `ESTADO_OT` varchar(50) NOT NULL DEFAULT 'Pendiente',
  `FEC_CREACION` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `FEC_EJECUCION` datetime DEFAULT NULL,
  `ID_TECNICO` int DEFAULT NULL,
  PRIMARY KEY (`ID_OT`),
  KEY `fk_ordentrabajo_cliente` (`ID_CLIENTE`),
  KEY `fk_ordentrabajo_tecnico` (`ID_TECNICO`),
  CONSTRAINT `fk_ordentrabajo_cliente` FOREIGN KEY (`ID_CLIENTE`) REFERENCES `cliente` (`ID_CLIENTE`),
  CONSTRAINT `fk_ordentrabajo_tecnico` FOREIGN KEY (`ID_TECNICO`) REFERENCES `tecnico` (`ID_TECNICO`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orden_trabajo`
--

LOCK TABLES `orden_trabajo` WRITE;
/*!40000 ALTER TABLE `orden_trabajo` DISABLE KEYS */;
/*!40000 ALTER TABLE `orden_trabajo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ot_detalle`
--

DROP TABLE IF EXISTS `ot_detalle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ot_detalle` (
  `ID_OT_DETALLE` int NOT NULL AUTO_INCREMENT,
  `ID_OT` int NOT NULL,
  `TIPO_ACTIVO` varchar(20) NOT NULL,
  `ID_ACTIVO` int NOT NULL,
  `ESTADO` varchar(20) NOT NULL DEFAULT 'pendiente',
  PRIMARY KEY (`ID_OT_DETALLE`),
  KEY `fk_otdetalle_ot` (`ID_OT`),
  CONSTRAINT `fk_otdetalle_ot` FOREIGN KEY (`ID_OT`) REFERENCES `orden_trabajo` (`ID_OT`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ot_detalle`
--

LOCK TABLES `ot_detalle` WRITE;
/*!40000 ALTER TABLE `ot_detalle` DISABLE KEYS */;
/*!40000 ALTER TABLE `ot_detalle` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `servicio`
--

DROP TABLE IF EXISTS `servicio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `servicio` (
  `ID_SERVICIO` int NOT NULL AUTO_INCREMENT,
  `CODIGO_SERVICIO` varchar(20) NOT NULL,
  `DESCRIPCION` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`ID_SERVICIO`)
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `servicio`
--

LOCK TABLES `servicio` WRITE;
/*!40000 ALTER TABLE `servicio` DISABLE KEYS */;
INSERT INTO `servicio` VALUES (1,'331','Internet 100 Mbps'),(2,'345','Telefonía Fija'),(3,'350','Internet 200 Mbps'),(4,'355','Internet 500 Mbps'),(5,'360','Netflix incluido'),(6,'365','Disney+ incluido'),(7,'370','HBO Max incluido'),(8,'375','Prime Video incluido'),(9,'380','Paramount+ incluido'),(10,'385','Spotify Premium'),(11,'390','Cable básico 80 canales'),(12,'395','Cable Premium 150 canales'),(13,'400','Cable deportes'),(14,'405','Cable películas'),(15,'410','Cable infantil'),(16,'415','Seguridad web'),(17,'420','Antivirus hogar'),(18,'425','Correo empresarial'),(19,'430','Nube 1TB'),(20,'435','Nube 5TB'),(21,'440','Soporte prioritario 24/7'),(22,'445','IP fija'),(23,'450','VPN empresarial'),(24,'455','Firewall gestionado'),(25,'460','Monitoreo red'),(26,'465','Wi-Fi extenders'),(27,'470','Mesh Wi-Fi'),(28,'475','Televisión 4K'),(29,'480','Televisión HD'),(30,'485','Radio digital'),(31,'490','Alarma hogar'),(32,'495','Cámara IP 1'),(33,'500','Cámara IP 4'),(34,'505','Portería virtual'),(35,'510','Control acceso'),(36,'515','Intercom IP'),(37,'520','Domótica básica'),(38,'525','Smart home pack'),(39,'530','Asistente virtual'),(40,'535','Internet backup LTE'),(41,'540','Internet 1 Gbps'),(42,'545','Televisión deportes HD'),(43,'550','Paquete familia'),(44,'555','Paquete gamer'),(45,'560','Paquete emprendedor'),(46,'565','Paquete estudiante'),(47,'570','Doble banda Wi-Fi'),(48,'575','Wi-Fi analytics'),(49,'580','Control parental'),(50,'585','Gestión remota router'),(51,'590','SLA empresa'),(52,'595','Soporte técnico presencial'),(53,'600','Instalación express'),(54,'605','Migración datos'),(55,'610','Capacitación uso');
/*!40000 ALTER TABLE `servicio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tecnico`
--

DROP TABLE IF EXISTS `tecnico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tecnico` (
  `ID_TECNICO` int NOT NULL AUTO_INCREMENT,
  `NOMBRES` varchar(100) NOT NULL,
  `APELLIDO` varchar(100) NOT NULL,
  PRIMARY KEY (`ID_TECNICO`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tecnico`
--

LOCK TABLES `tecnico` WRITE;
/*!40000 ALTER TABLE `tecnico` DISABLE KEYS */;
INSERT INTO `tecnico` VALUES (1,'Juan Pablo','Muñoz'),(2,'Pedro Antonio','Lagos'),(3,'Sergio Enrique','Valdivia'),(4,'Luis Felipe','Contreras'),(5,'Roberto Ariel','Fuentes'),(6,'Mauricio Esteban','Pérez'),(7,'Gonzalo Andrés','Riquelme'),(8,'Rodrigo Iván','Navarro'),(9,'Felipe Javier','Ibáñez'),(10,'Cristóbal Ignacio','Vera');
/*!40000 ALTER TABLE `tecnico` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-21 22:51:52
