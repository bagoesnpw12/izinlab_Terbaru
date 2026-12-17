-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: unsmadiun_izinlab
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `ruangans`
--

DROP TABLE IF EXISTS `ruangans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ruangans` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `gedung` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kategori` enum('lab','ruang','aula') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ruang',
  `kursi` int unsigned NOT NULL DEFAULT '30',
  `meja` int unsigned NOT NULL DEFAULT '15',
  `fasilitas` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `verifikator_default` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('tersedia','dipakai','maintenance') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'tersedia',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nama` (`nama`),
  CONSTRAINT `ruangans_chk_1` CHECK (json_valid(`fasilitas`))
) ENGINE=InnoDB AUTO_INCREMENT=1009 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ruangans`
--

LOCK TABLES `ruangans` WRITE;
/*!40000 ALTER TABLE `ruangans` DISABLE KEYS */;
INSERT INTO `ruangans` VALUES (1,'L3R1 Aula 1','GEDUNG BIRU','ruang',40,20,'[\"Proyektor\",\"TV LED\",\"AC\",\"Papan Tulis\"]','Dosen Pembimbing HIMA','tersedia','2026-09-17 15:02:33','2026-12-16 14:32:34'),(2,'L3R2 Aula 2','GEDUNG BIRU','aula',40,20,'[\"Proyektor\"]','Dosen Pembimbing HIMA','tersedia','2026-09-17 15:02:33','2026-12-16 14:32:34'),(4,'L1R4 Lab 1 THP (Lab Analisis)','GEDUNG OREN','lab',30,30,'[\"Proyektor\",\"Papan Tulis\",\"Wastafel\",\"Meja Praktikum THP\"]','Dosen Pembimbing','tersedia','2026-09-17 15:02:33','2026-12-09 13:19:38'),(5,'L3R3 Kelas Umum','GEDUNG OREN','ruang',30,30,'[\"Proyektor\",\"Papan Tulis\",\"AC\",\"Stopkontak\"]','Dosen Pembimbing HIMA','tersedia','2026-09-17 15:02:33','2026-12-09 15:55:25'),(6,'L3R4 Kelas Umum','GEDUNG OREN','ruang',30,30,'[\"Proyektor\",\"Papan Tulis\",\"AC\",\"Stopkontak\"]','Dosen Pembimbing HIMA','tersedia','2026-09-17 15:02:33','2026-12-09 15:58:07'),(7,'L2R3 Ruang Kelas','GEDUNG OREN','lab',30,30,'[\"Proyektor\",\"Papan Tulis\",\"Peralatan Uji Sensorik\",\"Freezer Lab\"]','Dosen Pembimbing','tersedia','2026-09-17 15:02:33','2026-12-09 15:23:35'),(8,'L2 R2 Lab AI','GEDUNG BIRU','lab',30,30,'[\"Proyektor\",\"Papan Tulis\",\"PC High-End GPU\",\"Gigabit LAN\",\"AC\"]','Dosen Pembimbing','tersedia','2026-09-17 15:02:33','2026-12-09 03:18:20'),(9,'L2R2 Lab Kom1 (Akutansi)','GEDUNG OREN','lab',30,30,'[\"Proyektor\",\"Papan Tulis\",\"30 PC All-in-One\",\"AC\",\"Mikrotik Router\"]','Dosen Pembimbing','tersedia','2026-09-17 15:02:33','2026-12-09 15:29:14'),(10,'L2R4 Lab Mikrokontroller','GEDUNG BIRU','lab',30,30,'[\"Proyektor\",\"TV LED\",\"Oscilloscope\",\"Solder Station\",\"Kit Arduino & ESP32\"]','Dosen Pembimbing','tersedia','2026-09-17 15:02:33','2026-12-09 03:22:25'),(11,'L2R3 Lab Multimedia','GEDUNG BIRU','lab',30,27,'[\"Proyektor\",\"Papan Tulis\",\"Workstation Video Editing\",\"Lighting Studio\",\"Green Screen\"]','Dosen Pembimbing','tersedia','2026-09-17 15:02:33','2026-12-09 03:26:24'),(12,'L3R1 Kelas Umum','GEDUNG OREN','ruang',30,30,'[\"Proyektor\",\"Papan Tulis\",\"AC\",\"Podium Kuliah\"]','Dosen Pembimbing HIMA','tersedia','2026-09-17 15:02:33','2026-12-09 15:44:44'),(13,'L3R2 Kelas Umum','GEDUNG OREN','ruang',30,30,'[\"Proyektor\",\"Papan Tulis\",\"AC\",\"Podium Kuliah\"]','Dosen Pembimbing HIMA','tersedia','2026-09-17 15:02:33','2026-12-09 15:38:30'),(14,'L1R1 Lab 3 THP (Lab Produksi)','GEDUNG BIRU','lab',30,30,'[\"Proyektor\",\"Papan Tulis\",\"Jaringan Switch Cisco\",\"AC\"]','Dosen Pembimbing','tersedia','2026-09-17 15:02:33','2026-12-09 04:28:57'),(15,'L1R2 Lab 2 THP (Lab Pengembangan)','GEDUNG BIRU','ruang',40,20,'[\"Proyektor\",\"TV LED\",\"AC\",\"Sound System\"]','Dosen Pembimbing HIMA','tersedia','2026-09-17 15:02:33','2026-12-09 04:40:36'),(16,'L1R3 Ruang Meeting / Pertemuan','GEDUNG BIRU','aula',40,20,'[\"Proyektor\",\"TV LED\",\"Sound System Wireless\",\"Meja Konferensi\",\"AC Sentral\"]','Dosen Pembimbing HIMA','tersedia','2026-09-17 15:02:33','2026-12-16 15:38:48'),(1000,'L2R1 Ruang Dosen TI','GEDUNG BIRU','ruang',15,10,'[\"AC & Sirkulasi Udara\",\"Koneksi Wi-Fi UNS SSO\",\"Whiteboard\",\"Smart TV\"]','Dosen Pembimbing HIMA','tersedia','2026-12-16 15:10:41','2026-12-16 15:10:41'),(1001,'L1R4 Ruang Hima / Laktasi','GEDUNG BIRU','ruang',10,4,'[\"AC & Sirkulasi Udara\",\"Koneksi Wi-Fi UNS SSO\",\"Meja & Kursi Rapat\"]','Dosen Pembimbing HIMA','tersedia','2026-12-16 15:38:48','2026-12-16 15:38:48'),(1002,'Teras Lantai 2','GEDUNG BIRU','ruang',25,15,'[\"Pencahayaan Outdoor\",\"Koneksi Wi-Fi UNS SSO\",\"Stopkontak Outdoor\",\"Kamera CCTV Pengawas\"]','Dosen Pembimbing HIMA','tersedia','2026-12-17 01:45:20','2026-12-17 01:45:20'),(1003,'Belakang Gedung Biru','GEDUNG BIRU','ruang',20,10,'[\"Area Terbuka\",\"Penerangan Malam\",\"Kamera CCTV Pengawas 24 Jam\",\"Area Parkir Riset\"]','Dosen Pembimbing HIMA','tersedia','2026-12-17 01:45:20','2026-12-17 01:45:20'),(1004,'L2R1 Ruang Dosen Akuntansi','GEDUNG OREN','ruang',12,6,'[\"AC\",\"Meja & Kursi Dosen\",\"Koneksi Wi-Fi UNS SSO\",\"Stopkontak\"]','Dosen Pembimbing HIMA','tersedia','2026-12-17 01:45:20','2026-12-17 01:45:20'),(1005,'L2R4 Kantor','GEDUNG OREN','ruang',10,5,'[\"AC\",\"Meja & Kursi Kerja\",\"Koneksi Wi-Fi UNS SSO\",\"Stopkontak\"]','Dosen Pembimbing HIMA','tersedia','2026-12-17 01:45:20','2026-12-17 01:45:20'),(1006,'L1R1 Mushola','GEDUNG OREN','ruang',0,0,'[\"Karpet Sholat\",\"Tempat Wudhu\",\"AC / Kipas Angin\",\"Perlengkapan Ibadah\"]','Dosen Pembimbing HIMA','tersedia','2026-12-17 01:45:20','2026-12-17 01:45:20'),(1007,'L1R2 Ruang Administrasi','GEDUNG OREN','ruang',8,4,'[\"AC\",\"Meja Pelayanan\",\"Koneksi Wi-Fi UNS SSO\",\"Stopkontak\"]','Dosen Pembimbing HIMA','tersedia','2026-12-17 01:45:20','2026-12-17 01:45:20'),(1008,'L1R3 Perpustakaan','GEDUNG OREN','ruang',20,6,'[\"Rak Buku & Referensi\",\"Meja Baca\",\"AC\",\"Koneksi Wi-Fi UNS SSO\"]','Dosen Pembimbing HIMA','tersedia','2026-12-17 01:45:20','2026-12-17 01:45:20');
/*!40000 ALTER TABLE `ruangans` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-17  8:58:24
