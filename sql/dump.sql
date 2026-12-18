-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: monexa
-- ------------------------------------------------------
-- Server version	8.0.42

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
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions` (
  `transactionId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `userId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `transactionFatherId` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` enum('Despesa','Entrada') COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` enum('Alimentação','Aluguel','Contas','Educação','Lazer','Moradia','Outros','Saúde','Transporte','Salário','Investimentos') COLLATE utf8mb4_unicode_ci NOT NULL,
  `paymentMethod` enum('Pix','Débito','Crédito') COLLATE utf8mb4_unicode_ci NOT NULL,
  `situation` enum('Pago','Pendente') COLLATE utf8mb4_unicode_ci NOT NULL,
  `installment` int DEFAULT NULL,
  `installmentNumber` int DEFAULT NULL,
  `amount` double NOT NULL,
  `totalAmountIntallment` double DEFAULT NULL,
  `date` date NOT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL,
  PRIMARY KEY (`transactionId`),
  KEY `Transactions_userId_fkey` (`userId`),
  KEY `Transactions_transactionFatherId_fkey` (`transactionFatherId`),
  CONSTRAINT `Transactions_transactionFatherId_fkey` FOREIGN KEY (`transactionFatherId`) REFERENCES `transactions` (`transactionId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Transactions_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users` (`userId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions`
--

LOCK TABLES `transactions` WRITE;
/*!40000 ALTER TABLE `transactions` DISABLE KEYS */;
INSERT INTO `transactions` VALUES ('0ae0cbb6-433a-4bef-85a5-223a01338836','9c360d65-d67f-466a-992b-93563f1e7dfa','c6bd0392-05dc-44fa-a12b-e12cb330107e','Despesa','Lazer','Crédito','Pendente',4,2,137.5,550,'2026-11-30','GTA 6','2026-10-30 16:05:29.756','2026-11-05 23:17:32.039'),('0cd9bfca-6889-4318-bbdf-044538be4b87','9c360d65-d67f-466a-992b-93563f1e7dfa',NULL,'Entrada','Salário','Pix','Pendente',NULL,NULL,600,NULL,'2026-10-01',NULL,'2026-11-06 16:31:48.815','2026-11-06 16:31:48.815'),('11607bbf-9a96-4556-8d9f-416b11c0dcc4','9c360d65-d67f-466a-992b-93563f1e7dfa','61a76042-0637-4887-a5cf-ac059861f1dc','Entrada','Salário','Crédito','Pago',2,2,1223.555,2447.11,'2026-12-03','Décimo terceiro','2026-11-03 22:38:14.991','2026-11-03 22:38:14.991'),('17b427cf-40cc-4390-a5c9-46d8cc513366','9c360d65-d67f-466a-992b-93563f1e7dfa',NULL,'Despesa','Transporte','Pix','Pendente',NULL,NULL,50,NULL,'2026-11-05','Gasolina','2026-11-06 00:18:12.854','2026-11-06 00:18:12.854'),('2d2bffea-2257-4bec-944f-4d05959f244b','9c360d65-d67f-466a-992b-93563f1e7dfa',NULL,'Despesa','Alimentação','Pix','Pago',NULL,NULL,567.8,NULL,'2026-08-17',NULL,'2026-08-17 18:30:21.996','2026-10-30 16:45:35.246'),('416430a9-ffe2-4b79-a58c-b2fd63e9aad2','9c360d65-d67f-466a-992b-93563f1e7dfa','c425f729-8850-4b17-b740-e742cd77a02b','Despesa','Alimentação','Pix','Pendente',2,2,100,200,'2026-11-28',NULL,'2026-10-29 01:57:48.120','2026-11-05 23:17:31.649'),('43cfe448-773b-4abb-bfb3-37f04b42c9b5','9c360d65-d67f-466a-992b-93563f1e7dfa',NULL,'Despesa','Alimentação','Pix','Pendente',NULL,NULL,400,NULL,'2026-10-21','teste','2026-10-21 23:14:25.963','2026-10-21 23:14:25.963'),('44f8f3aa-0268-4241-b9ac-7201a3a7e722','9c360d65-d67f-466a-992b-93563f1e7dfa','a59c127c-6eae-4a60-a0e7-b4790d7c85c0','Despesa','Outros','Pix','Pago',3,3,200,200,'2026-08-20','Aliança','2026-08-17 19:08:06.462','2026-10-29 01:34:52.150'),('4ab90d5c-133b-483b-8365-894056535cd1','9c360d65-d67f-466a-992b-93563f1e7dfa',NULL,'Despesa','Contas','Débito','Pendente',NULL,NULL,150,NULL,'2026-10-28','teste','2026-10-29 00:26:00.877','2026-10-29 00:26:00.877'),('54067120-cf03-4e3a-aab0-921786993ee0','9c360d65-d67f-466a-992b-93563f1e7dfa',NULL,'Despesa','Transporte','Crédito','Pendente',NULL,NULL,50,NULL,'2026-10-30','Gasolina crédito à vista','2026-10-30 16:09:08.627','2026-10-30 16:09:08.627'),('601068c1-a684-4a95-8928-9ccb2382d3c8','9c360d65-d67f-466a-992b-93563f1e7dfa',NULL,'Despesa','Transporte','Débito','Pago',NULL,NULL,100,NULL,'2026-10-30','Gasolina','2026-10-30 16:08:23.829','2026-10-30 16:08:23.829'),('61a76042-0637-4887-a5cf-ac059861f1dc','9c360d65-d67f-466a-992b-93563f1e7dfa',NULL,'Entrada','Salário','Crédito','Pago',2,1,1223.555,2447.11,'2026-11-03','Décimo terceiro','2026-11-03 22:38:14.988','2026-11-03 22:38:14.988'),('622a7f18-267e-4a80-813d-477440d34b65','9c360d65-d67f-466a-992b-93563f1e7dfa',NULL,'Entrada','Salário','Pix','Pendente',NULL,NULL,2447.11,NULL,'2026-10-27','Salário referente ao mês de Outubro 3','2026-10-29 00:51:03.193','2026-11-04 23:26:27.992'),('79e2cbcd-bc12-40cc-88dd-c40717503044','9c360d65-d67f-466a-992b-93563f1e7dfa',NULL,'Despesa','Transporte','Pix','Pago',NULL,NULL,100,NULL,'2026-10-30','Gasolina','2026-10-30 16:06:06.933','2026-10-30 16:06:06.933'),('7a68ee38-9ead-457b-b5d4-5e7381d15ca0','9c360d65-d67f-466a-992b-93563f1e7dfa',NULL,'Despesa','Alimentação','Pix','Pendente',4,1,100,400,'2026-10-21',NULL,'2026-10-21 23:13:19.844','2026-10-21 23:13:19.844'),('81667904-afdc-405d-83cc-a0bbc1173ab8','9c360d65-d67f-466a-992b-93563f1e7dfa','c6bd0392-05dc-44fa-a12b-e12cb330107e','Despesa','Lazer','Crédito','Pendente',4,4,137.5,550,'2027-01-30','GTA 6','2026-10-30 16:05:29.759','2026-11-03 22:34:25.180'),('8643c4b8-b4e3-4509-b5bf-024df340f5a4','9c360d65-d67f-466a-992b-93563f1e7dfa',NULL,'Despesa','Alimentação','Pix','Pago',NULL,NULL,35,NULL,'2026-11-05','Lanche','2026-11-05 23:55:51.582','2026-11-05 23:57:38.271'),('88c935f5-2499-4099-a7ae-32daf7afb1f8','9c360d65-d67f-466a-992b-93563f1e7dfa',NULL,'Despesa','Alimentação','Pix','Pendente',NULL,NULL,200,2,'2026-10-21',NULL,'2026-10-21 23:04:37.550','2026-10-21 23:04:37.550'),('89334071-fcf1-4b02-8e33-1243d8089957','9c360d65-d67f-466a-992b-93563f1e7dfa',NULL,'Entrada','Outros','Pix','Pago',NULL,NULL,230,NULL,'2026-11-05','Suspensão vendida','2026-11-05 23:49:33.646','2026-11-05 23:49:33.646'),('95e7e68d-48b4-4d37-ab68-70c35c34f059','9c360d65-d67f-466a-992b-93563f1e7dfa','7a68ee38-9ead-457b-b5d4-5e7381d15ca0','Despesa','Alimentação','Pix','Pendente',4,4,100,400,'2027-01-21',NULL,'2026-10-21 23:13:19.855','2026-10-21 23:13:19.855'),('9c8bdd7d-e315-43e0-abd8-3b373bda033f','9c360d65-d67f-466a-992b-93563f1e7dfa','7a68ee38-9ead-457b-b5d4-5e7381d15ca0','Despesa','Alimentação','Pix','Pendente',4,3,100,400,'2026-12-21',NULL,'2026-10-21 23:13:19.851','2026-10-21 23:13:19.851'),('9ff2bdd7-bb39-429f-981c-591260929620','9c360d65-d67f-466a-992b-93563f1e7dfa',NULL,'Despesa','Alimentação','Pix','Pendente',NULL,NULL,200,NULL,'2026-10-01',NULL,'2026-11-06 16:31:36.344','2026-11-06 16:31:36.344'),('a2d8f6cb-2e74-4755-9444-65260f82cd3d','9c360d65-d67f-466a-992b-93563f1e7dfa',NULL,'Entrada','Salário','Pix','Pago',NULL,NULL,2447.11,NULL,'2026-10-27','Salário referente ao mês de Outubro','2026-10-29 00:47:27.545','2026-10-29 00:47:27.545'),('a550d5c9-483d-4d19-8545-4b1f6739cffe','9c360d65-d67f-466a-992b-93563f1e7dfa',NULL,'Entrada','Salário','Pix','Pago',NULL,NULL,2447.11,NULL,'2026-10-27','Salário referente ao mês de Outubro','2026-10-29 00:49:29.024','2026-10-29 00:49:29.024'),('a59c127c-6eae-4a60-a0e7-b4790d7c85c0','9c360d65-d67f-466a-992b-93563f1e7dfa',NULL,'Despesa','Alimentação','Pix','Pago',3,1,66.66666666666667,200,'2026-08-20','Aliança','2026-08-17 19:08:06.450','2026-08-17 19:08:06.450'),('b8a8392d-58b9-40b0-9426-42de6545c25d','9c360d65-d67f-466a-992b-93563f1e7dfa',NULL,'Despesa','Alimentação','Pix','Pendente',NULL,NULL,1000,NULL,'2026-10-29',NULL,'2026-10-30 01:34:15.919','2026-10-30 01:34:15.919'),('be393076-c14f-464a-831d-f8190927509b','9c360d65-d67f-466a-992b-93563f1e7dfa',NULL,'Despesa','Alimentação','Pix','Pago',NULL,NULL,1,NULL,'2026-08-17',NULL,'2026-08-17 19:07:32.905','2026-08-17 19:07:32.905'),('c425f729-8850-4b17-b740-e742cd77a02b','9c360d65-d67f-466a-992b-93563f1e7dfa',NULL,'Despesa','Contas','Crédito','Pendente',2,1,100,200,'2026-10-28','2 parcela de 100 reais.','2026-10-29 01:57:48.115','2026-10-29 02:02:37.837'),('c6bd0392-05dc-44fa-a12b-e12cb330107e','9c360d65-d67f-466a-992b-93563f1e7dfa',NULL,'Despesa','Lazer','Crédito','Pago',4,1,137.5,550,'2026-10-30','GTA 6','2026-10-30 16:05:29.751','2026-11-03 22:34:22.674'),('cb3c2271-b259-419f-9bdf-e4cf05be1f85','9c360d65-d67f-466a-992b-93563f1e7dfa','c6bd0392-05dc-44fa-a12b-e12cb330107e','Despesa','Lazer','Crédito','Pendente',4,3,137.5,550,'2026-12-30','GTA 6','2026-10-30 16:05:29.757','2026-11-03 22:34:24.323'),('cb7b43f8-7fce-4c30-ad28-ec4a7d1d579d','9c360d65-d67f-466a-992b-93563f1e7dfa','7a68ee38-9ead-457b-b5d4-5e7381d15ca0','Despesa','Alimentação','Pix','Pendente',4,2,100,400,'2026-11-21',NULL,'2026-10-21 23:13:19.848','2026-11-05 23:17:31.199'),('d08f480a-7953-4199-b7e1-19fdbc9b1681','9c360d65-d67f-466a-992b-93563f1e7dfa','a59c127c-6eae-4a60-a0e7-b4790d7c85c0','Despesa','Alimentação','Pix','Pago',3,2,66.66666666666667,200,'2026-08-20','Aliança','2026-08-17 19:08:06.457','2026-08-17 19:08:06.457'),('d5d39ba1-83f7-41c3-b9da-a6b8519a3e16','9c360d65-d67f-466a-992b-93563f1e7dfa',NULL,'Entrada','Salário','Pix','Pago',NULL,NULL,2447.11,NULL,'2026-08-27','Salário do mês de Agosto','2026-08-17 18:51:44.083','2026-10-29 16:27:06.874');
/*!40000 ALTER TABLE `transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `userId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codeVerification` int DEFAULT NULL,
  `expirationAt` datetime(3) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL,
  PRIMARY KEY (`userId`),
  UNIQUE KEY `Users_email_key` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES ('12d5504d-82fc-436e-a9db-1794a4ab205f','lucasavellar@gmail.com','Lucas Avellar',NULL,'$2b$10$dI9FxcXraMHV0r5GJegI1.W6l8BX2eX34XdOX4dUCNOWfvynG.UKq',NULL,NULL,'2026-10-21 01:31:23.969','2026-10-21 01:31:23.969'),('2dae16b2-f90b-4839-86a5-8320aa532000','manulinda123@gmail.com','meu amor',NULL,'$2b$10$YkY6LISjNvRS4maAgDxQHOsDiTwwjebyn6KXMUjJlq2Z18UIB3e7O',NULL,NULL,'2026-10-21 22:50:24.913','2026-10-21 22:50:24.913'),('4857810a-0f25-4d08-929b-4f219eb0e163','manu@gmail.com','manu',NULL,'$2b$10$v3B0fWyjPFFTnyFTnbTt8uIuIQ.9541sP.rkw0FhLamcaTA5L/6ea',NULL,NULL,'2026-10-20 01:48:36.551','2026-10-20 01:48:36.551'),('5e2dd70e-9b73-4e01-b0b2-44e186dab625','manu3@gmail.com','Manu 3',NULL,'$2b$10$c3F8ksrmxRrvJzmOQfkIyumIBJOf2Y2d3SgX.rZxCMsq2EfPpbYPu',NULL,NULL,'2026-10-20 01:57:23.692','2026-10-20 01:57:23.692'),('9691cb79-3b0e-4b72-a5d6-86b861f35e4f','lucas@gmail.com','Lucas','users/9691cb79-3b0e-4b72-a5d6-86b861f35e4f/avatar/9691cb79-3b0e-4b72-a5d6-86b861f35e4f.jpg','$2b$10$XCvYAXQeBJMCccGrGCFCiuPlnIiOrbguTfopKvf1EojPoO35YvLQq',385571,'2026-07-30 21:37:39.000','2026-07-25 23:48:21.000','2026-07-30 21:27:39.000'),('9c360d65-d67f-466a-992b-93563f1e7dfa','avellar.dev@gmail.com','Lucas Zamora',NULL,'$2b$10$e8GKkBGiacogIe4JRZ8Au.uwnqfx1rvt.QUHae/r/JSle60GqT8eu',755756,'2026-12-18 13:05:34.210','2026-10-20 02:30:36.152','2026-12-18 12:56:16.467'),('ed8212a4-d03e-4a6f-a140-83009426c32d','manu2@gmail.com','Manu 2',NULL,'$2b$10$.BT9GzZDe3HpmoezTi3eMuIa1UC8Sg/JXzFOPf.q/3oj3N.SUHTTu',NULL,NULL,'2026-10-20 01:54:21.046','2026-10-20 01:54:21.046');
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

-- Dump completed on 2026-12-18 10:18:51
