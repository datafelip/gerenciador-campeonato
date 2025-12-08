-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: db_campeonato
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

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
-- Table structure for table `tbl_campeonatos`
--

DROP TABLE IF EXISTS `tbl_campeonatos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_campeonatos` (
  `id_campeonato` int(11) NOT NULL AUTO_INCREMENT,
  `titulo` varchar(100) NOT NULL,
  `data_inicio` datetime NOT NULL,
  `intervalo_minutos` int(11) NOT NULL DEFAULT 1440,
  `pontos_vitoria` int(11) DEFAULT 3,
  `pontos_empate` int(11) DEFAULT 1,
  `pontos_derrota` int(11) DEFAULT 0,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_campeonato`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_campeonatos`
--

LOCK TABLES `tbl_campeonatos` WRITE;
/*!40000 ALTER TABLE `tbl_campeonatos` DISABLE KEYS */;
/*!40000 ALTER TABLE `tbl_campeonatos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_equipes`
--

DROP TABLE IF EXISTS `tbl_equipes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_equipes` (
  `id_equipe` int(11) NOT NULL AUTO_INCREMENT,
  `id_campeonato` int(11) NOT NULL,
  `nome` varchar(80) NOT NULL,
  `cidade` varchar(90) NOT NULL,
  PRIMARY KEY (`id_equipe`),
  KEY `id_campeonato` (`id_campeonato`),
  CONSTRAINT `tbl_equipes_ibfk_1` FOREIGN KEY (`id_campeonato`) REFERENCES `tbl_campeonatos` (`id_campeonato`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_equipes`
--

LOCK TABLES `tbl_equipes` WRITE;
/*!40000 ALTER TABLE `tbl_equipes` DISABLE KEYS */;
/*!40000 ALTER TABLE `tbl_equipes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_jogos`
--

DROP TABLE IF EXISTS `tbl_jogos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_jogos` (
  `id_jogo` int(11) NOT NULL AUTO_INCREMENT,
  `id_campeonato` int(11) NOT NULL,
  `rodada` int(11) NOT NULL,
  `turno` tinyint(4) NOT NULL DEFAULT 1,
  `equipe_casa` int(11) DEFAULT NULL,
  `equipe_fora` int(11) DEFAULT NULL,
  `data_hora` datetime DEFAULT NULL,
  `cidade` varchar(100) DEFAULT NULL,
  `gols_casa` int(11) DEFAULT NULL,
  `gols_fora` int(11) DEFAULT NULL,
  `jogado` tinyint(4) DEFAULT 0,
  PRIMARY KEY (`id_jogo`),
  KEY `id_campeonato` (`id_campeonato`),
  KEY `equipe_casa` (`equipe_casa`),
  KEY `equipe_fora` (`equipe_fora`),
  CONSTRAINT `tbl_jogos_ibfk_1` FOREIGN KEY (`id_campeonato`) REFERENCES `tbl_campeonatos` (`id_campeonato`) ON DELETE CASCADE,
  CONSTRAINT `tbl_jogos_ibfk_2` FOREIGN KEY (`equipe_casa`) REFERENCES `tbl_equipes` (`id_equipe`) ON DELETE SET NULL,
  CONSTRAINT `tbl_jogos_ibfk_3` FOREIGN KEY (`equipe_fora`) REFERENCES `tbl_equipes` (`id_equipe`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_jogos`
--

LOCK TABLES `tbl_jogos` WRITE;
/*!40000 ALTER TABLE `tbl_jogos` DISABLE KEYS */;
/*!40000 ALTER TABLE `tbl_jogos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_times`
--

DROP TABLE IF EXISTS `tbl_times`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_times` (
  `id_time` int(11) NOT NULL AUTO_INCREMENT,
  `id_campeonato` int(11) DEFAULT NULL,
  `nome` varchar(120) NOT NULL,
  `cidade` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_time`),
  KEY `id_campeonato` (`id_campeonato`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_times`
--

LOCK TABLES `tbl_times` WRITE;
/*!40000 ALTER TABLE `tbl_times` DISABLE KEYS */;
INSERT INTO `tbl_times` VALUES (1,NULL,'killers','Coroa de espinhos');
/*!40000 ALTER TABLE `tbl_times` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_usuarios`
--

DROP TABLE IF EXISTS `tbl_usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_usuarios` (
  `id_usuario` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `name` varchar(150) NOT NULL,
  `cargo` tinyint(4) NOT NULL DEFAULT 0,
  `email` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_usuarios`
--

LOCK TABLES `tbl_usuarios` WRITE;
/*!40000 ALTER TABLE `tbl_usuarios` DISABLE KEYS */;
INSERT INTO `tbl_usuarios` VALUES (1,'admin','8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918','Henri',2,NULL),(2,'trainner','8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918','Aguiar',1,NULL),(3,'player','8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918','Kemi',0,NULL);
/*!40000 ALTER TABLE `tbl_usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_usuarios_time`
--

DROP TABLE IF EXISTS `tbl_usuarios_time`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_usuarios_time` (
  `id_usuario` int(11) NOT NULL,
  `id_time` int(11) NOT NULL,
  PRIMARY KEY (`id_usuario`,`id_time`),
  KEY `id_time` (`id_time`),
  CONSTRAINT `tbl_usuarios_time_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `tbl_usuarios` (`id_usuario`) ON DELETE CASCADE,
  CONSTRAINT `tbl_usuarios_time_ibfk_2` FOREIGN KEY (`id_time`) REFERENCES `tbl_times` (`id_time`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_usuarios_time`
--

LOCK TABLES `tbl_usuarios_time` WRITE;
/*!40000 ALTER TABLE `tbl_usuarios_time` DISABLE KEYS */;
INSERT INTO `tbl_usuarios_time` VALUES (2,1);
/*!40000 ALTER TABLE `tbl_usuarios_time` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-08 10:43:00
