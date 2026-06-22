-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 22, 2026 at 09:20 AM
-- Server version: 8.0.30
-- PHP Version: 8.2.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `tugas_akhir`
--

-- --------------------------------------------------------

--
-- Table structure for table `deteksi`
--

CREATE TABLE `deteksi` (
  `id` int NOT NULL,
  `id_kamera` int DEFAULT NULL,
  `jenis_benda` varchar(100) NOT NULL,
  `kepercayaan` float NOT NULL DEFAULT '0',
  `waktu` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `bukti` varchar(500) DEFAULT NULL,
  `id_petugas` int DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `deteksi`
--

INSERT INTO `deteksi` (`id`, `id_kamera`, `jenis_benda`, `kepercayaan`, `waktu`, `bukti`, `id_petugas`) VALUES
(478, NULL, 'sabit', 0.785156, '2026-06-18 02:03:10', 'det_1781748190.jpg', 1),
(479, NULL, 'sabit', 0.827637, '2026-06-18 02:03:25', 'det_1781748205.jpg', 1),
(480, NULL, 'sabit', 0.785156, '2026-06-18 02:03:38', 'det_1781748218.jpg', 1),
(481, NULL, 'sabit', 0.812988, '2026-06-18 02:03:43', 'det_1781748223.jpg', 1),
(482, NULL, 'sabit', 0.760742, '2026-06-18 02:03:48', 'det_1781748228.jpg', 1),
(483, NULL, 'sabit', 0.767578, '2026-06-18 02:03:55', 'det_1781748235.jpg', 1),
(484, NULL, 'sabit', 0.785156, '2026-06-18 02:19:43', 'det_1781749183.jpg', 1),
(485, NULL, 'sabit', 0.785156, '2026-06-18 02:19:48', 'det_1781749188.jpg', 1),
(486, NULL, 'sabit', 0.583008, '2026-06-18 02:19:53', 'det_1781749193.jpg', 1),
(487, NULL, 'sabit', 0.785156, '2026-06-22 08:07:11', 'det_1782115631.jpg', 1),
(488, NULL, 'sabit', 0.825684, '2026-06-22 08:07:16', 'det_1782115636.jpg', 1),
(489, NULL, 'sabit', 0.809082, '2026-06-22 08:07:21', 'det_1782115641.jpg', 1),
(490, NULL, 'sabit', 0.73877, '2026-06-22 08:07:26', 'det_1782115646.jpg', 1),
(491, NULL, 'sabit', 0.583008, '2026-06-22 08:07:31', 'det_1782115651.jpg', 1),
(492, NULL, 'sabit', 0.785156, '2026-06-22 08:13:32', 'det_1782116012.jpg', 1),
(493, NULL, 'sabit', 0.834473, '2026-06-22 08:17:14', 'det_1782116234.jpg', 1),
(494, NULL, 'golok', 0.562012, '2026-06-22 08:17:48', 'det_1782116268.jpg', 1),
(495, NULL, 'sabit', 0.785156, '2026-06-22 08:26:33', 'det_1782116793.jpg', 1),
(496, NULL, 'sabit', 0.786621, '2026-06-22 08:26:38', 'det_1782116798.jpg', 1),
(497, NULL, 'sabit', 0.756348, '2026-06-22 08:26:43', 'det_1782116803.jpg', 1),
(498, NULL, 'sabit', 0.785156, '2026-06-22 08:52:02', 'det_1782118322.jpg', 5),
(499, NULL, 'sabit', 0.819824, '2026-06-22 08:52:19', 'det_1782118339.jpg', 5),
(500, NULL, 'sabit', 0.785156, '2026-06-22 08:52:21', 'det_1782118341.jpg', 5),
(501, NULL, 'sabit', 0.773438, '2026-06-22 08:52:26', 'det_1782118346.jpg', 5),
(502, NULL, 'sabit', 0.625977, '2026-06-22 08:52:31', 'det_1782118351.jpg', 5),
(503, NULL, 'sabit', 0.785156, '2026-06-22 08:52:46', 'det_1782118366.jpg', 5),
(504, NULL, 'sabit', 0.791992, '2026-06-22 08:52:51', 'det_1782118371.jpg', 5),
(505, NULL, 'sabit', 0.785156, '2026-06-22 08:55:14', 'det_1782118514.jpg', 5),
(506, NULL, 'sabit', 0.795898, '2026-06-22 08:55:19', 'det_1782118519.jpg', 5),
(507, NULL, 'sabit', 0.785156, '2026-06-22 08:56:34', 'det_1782118594.jpg', 5),
(508, NULL, 'sabit', 0.771973, '2026-06-22 08:56:39', 'det_1782118599.jpg', 5);

--
-- Triggers `deteksi`
--
DELIMITER $$
CREATE TRIGGER `after_deteksi_insert` AFTER INSERT ON `deteksi` FOR EACH ROW BEGIN
            DECLARE v_nama_toko VARCHAR(255);
            DECLARE v_laporan_id INT;
            SELECT nama_toko INTO v_nama_toko FROM petugas_minimarket WHERE id = NEW.id_petugas;
            
            INSERT INTO laporan_keamanan (id_deteksi, id_kamera, id_petugas, nama_toko, jenis_benda, kepercayaan, waktu, bukti)
            VALUES (NEW.id, NEW.id_kamera, NEW.id_petugas, v_nama_toko, NEW.jenis_benda, NEW.kepercayaan, NEW.waktu, NEW.bukti);
            
            SET v_laporan_id = LAST_INSERT_ID();
            
            INSERT INTO notifikasi_pusat (id_laporan, sudah_dibaca)
            VALUES (v_laporan_id, 0);
        END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `kamera`
--

CREATE TABLE `kamera` (
  `id` int NOT NULL,
  `url_stream` varchar(500) DEFAULT NULL,
  `status` enum('online','offline') DEFAULT 'offline',
  `dibuat_pada` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kamera`
--

INSERT INTO `kamera` (`id`, `url_stream`, `status`, `dibuat_pada`) VALUES
(1, 'rtsp://192.168.1.5/live/ch00_0', 'online', '2026-04-07 00:40:35');

-- --------------------------------------------------------

--
-- Table structure for table `laporan_keamanan`
--

CREATE TABLE `laporan_keamanan` (
  `id` int NOT NULL,
  `id_deteksi` int DEFAULT NULL,
  `id_kamera` int DEFAULT NULL,
  `id_petugas` int DEFAULT NULL,
  `nama_toko` varchar(255) DEFAULT NULL,
  `jenis_benda` varchar(100) NOT NULL,
  `kepercayaan` float NOT NULL DEFAULT '0',
  `waktu` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `bukti` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `laporan_keamanan`
--

INSERT INTO `laporan_keamanan` (`id`, `id_deteksi`, `id_kamera`, `id_petugas`, `nama_toko`, `jenis_benda`, `kepercayaan`, `waktu`, `bukti`) VALUES
(282, 478, NULL, 1, 'Rumah susu ', 'sabit', 0.785156, '2026-06-18 02:03:10', 'det_1781748190.jpg'),
(283, 479, NULL, 1, 'Rumah susu ', 'sabit', 0.827637, '2026-06-18 02:03:25', 'det_1781748205.jpg'),
(284, 480, NULL, 1, 'Rumah susu ', 'sabit', 0.785156, '2026-06-18 02:03:38', 'det_1781748218.jpg'),
(285, 481, NULL, 1, 'Rumah susu ', 'sabit', 0.812988, '2026-06-18 02:03:43', 'det_1781748223.jpg'),
(286, 482, NULL, 1, 'Rumah susu ', 'sabit', 0.760742, '2026-06-18 02:03:48', 'det_1781748228.jpg'),
(287, 483, NULL, 1, 'Rumah susu ', 'sabit', 0.767578, '2026-06-18 02:03:55', 'det_1781748235.jpg'),
(288, 484, NULL, 1, 'Rumah susu ', 'sabit', 0.785156, '2026-06-18 02:19:43', 'det_1781749183.jpg'),
(289, 485, NULL, 1, 'Rumah susu ', 'sabit', 0.785156, '2026-06-18 02:19:48', 'det_1781749188.jpg'),
(290, 486, NULL, 1, 'Rumah susu ', 'sabit', 0.583008, '2026-06-18 02:19:53', 'det_1781749193.jpg'),
(291, 487, NULL, 1, 'Rumah susu ', 'sabit', 0.785156, '2026-06-22 08:07:11', 'det_1782115631.jpg'),
(292, 488, NULL, 1, 'Rumah susu ', 'sabit', 0.825684, '2026-06-22 08:07:16', 'det_1782115636.jpg'),
(293, 489, NULL, 1, 'Rumah susu ', 'sabit', 0.809082, '2026-06-22 08:07:21', 'det_1782115641.jpg'),
(294, 490, NULL, 1, 'Rumah susu ', 'sabit', 0.73877, '2026-06-22 08:07:26', 'det_1782115646.jpg'),
(295, 491, NULL, 1, 'Rumah susu ', 'sabit', 0.583008, '2026-06-22 08:07:31', 'det_1782115651.jpg'),
(296, 492, NULL, 1, 'Rumah susu ', 'sabit', 0.785156, '2026-06-22 08:13:32', 'det_1782116012.jpg'),
(297, 493, NULL, 1, 'Rumah susu ', 'sabit', 0.834473, '2026-06-22 08:17:14', 'det_1782116234.jpg'),
(298, 494, NULL, 1, 'Rumah susu ', 'golok', 0.562012, '2026-06-22 08:17:48', 'det_1782116268.jpg'),
(299, 495, NULL, 1, 'Rumah susu ', 'sabit', 0.785156, '2026-06-22 08:26:33', 'det_1782116793.jpg'),
(300, 496, NULL, 1, 'Rumah susu ', 'sabit', 0.786621, '2026-06-22 08:26:38', 'det_1782116798.jpg'),
(301, 497, NULL, 1, 'Rumah susu ', 'sabit', 0.756348, '2026-06-22 08:26:43', 'det_1782116803.jpg'),
(302, 498, NULL, 5, 'Rehan Store', 'sabit', 0.785156, '2026-06-22 08:52:02', 'det_1782118322.jpg'),
(303, 499, NULL, 5, 'Rehan Store', 'sabit', 0.819824, '2026-06-22 08:52:19', 'det_1782118339.jpg'),
(304, 500, NULL, 5, 'Rehan Store', 'sabit', 0.785156, '2026-06-22 08:52:21', 'det_1782118341.jpg'),
(305, 501, NULL, 5, 'Rehan Store', 'sabit', 0.773438, '2026-06-22 08:52:26', 'det_1782118346.jpg'),
(306, 502, NULL, 5, 'Rehan Store', 'sabit', 0.625977, '2026-06-22 08:52:31', 'det_1782118351.jpg'),
(307, 503, NULL, 5, 'Rehan Store', 'sabit', 0.785156, '2026-06-22 08:52:46', 'det_1782118366.jpg'),
(308, 504, NULL, 5, 'Rehan Store', 'sabit', 0.791992, '2026-06-22 08:52:51', 'det_1782118371.jpg'),
(309, 505, NULL, 5, 'Rehan Store', 'sabit', 0.785156, '2026-06-22 08:55:14', 'det_1782118514.jpg'),
(310, 506, NULL, 5, 'Rehan Store', 'sabit', 0.795898, '2026-06-22 08:55:19', 'det_1782118519.jpg'),
(311, 507, NULL, 5, 'Rehan Store', 'sabit', 0.785156, '2026-06-22 08:56:34', 'det_1782118594.jpg'),
(312, 508, NULL, 5, 'Rehan Store', 'sabit', 0.771973, '2026-06-22 08:56:39', 'det_1782118599.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `notifikasi`
--

CREATE TABLE `notifikasi` (
  `id` int NOT NULL,
  `id_deteksi` int DEFAULT NULL,
  `jenis_benda` varchar(100) DEFAULT NULL,
  `kepercayaan` float DEFAULT NULL,
  `waktu` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `bukti` varchar(500) DEFAULT NULL,
  `sudah_dibaca` tinyint(1) DEFAULT '0',
  `id_petugas` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `notifikasi`
--

INSERT INTO `notifikasi` (`id`, `id_deteksi`, `jenis_benda`, `kepercayaan`, `waktu`, `bukti`, `sudah_dibaca`, `id_petugas`) VALUES
(478, 478, 'sabit', 0.785156, '2026-06-18 02:03:10', NULL, 0, 1),
(479, 479, 'sabit', 0.827637, '2026-06-18 02:03:25', NULL, 0, 1),
(480, 480, 'sabit', 0.785156, '2026-06-18 02:03:38', NULL, 0, 1),
(481, 481, 'sabit', 0.812988, '2026-06-18 02:03:43', NULL, 0, 1),
(482, 482, 'sabit', 0.760742, '2026-06-18 02:03:48', NULL, 0, 1),
(483, 483, 'sabit', 0.767578, '2026-06-18 02:03:55', NULL, 0, 1),
(484, 484, 'sabit', 0.785156, '2026-06-18 02:19:43', NULL, 0, 1),
(485, 485, 'sabit', 0.785156, '2026-06-18 02:19:48', NULL, 0, 1),
(486, 486, 'sabit', 0.583008, '2026-06-18 02:19:53', NULL, 0, 1),
(487, 487, 'sabit', 0.785156, '2026-06-22 08:07:11', NULL, 0, 1),
(488, 488, 'sabit', 0.825684, '2026-06-22 08:07:16', NULL, 0, 1),
(489, 489, 'sabit', 0.809082, '2026-06-22 08:07:21', NULL, 0, 1),
(490, 490, 'sabit', 0.73877, '2026-06-22 08:07:26', NULL, 0, 1),
(491, 491, 'sabit', 0.583008, '2026-06-22 08:07:31', NULL, 0, 1),
(492, 492, 'sabit', 0.785156, '2026-06-22 08:13:32', NULL, 0, 1),
(493, 493, 'sabit', 0.834473, '2026-06-22 08:17:14', NULL, 0, 1),
(494, 494, 'golok', 0.562012, '2026-06-22 08:17:48', NULL, 0, 1),
(495, 495, 'sabit', 0.785156, '2026-06-22 08:26:33', NULL, 0, 1),
(496, 496, 'sabit', 0.786621, '2026-06-22 08:26:38', NULL, 0, 1),
(497, 497, 'sabit', 0.756348, '2026-06-22 08:26:43', NULL, 0, 1),
(498, 498, 'sabit', 0.785156, '2026-06-22 08:52:02', NULL, 0, 5),
(499, 499, 'sabit', 0.819824, '2026-06-22 08:52:19', NULL, 0, 5),
(500, 500, 'sabit', 0.785156, '2026-06-22 08:52:21', NULL, 0, 5),
(501, 501, 'sabit', 0.773438, '2026-06-22 08:52:26', NULL, 0, 5),
(502, 502, 'sabit', 0.625977, '2026-06-22 08:52:31', NULL, 0, 5),
(503, 503, 'sabit', 0.785156, '2026-06-22 08:52:46', NULL, 0, 5),
(504, 504, 'sabit', 0.791992, '2026-06-22 08:52:51', NULL, 0, 5),
(505, 505, 'sabit', 0.785156, '2026-06-22 08:55:14', NULL, 0, 5),
(506, 506, 'sabit', 0.795898, '2026-06-22 08:55:19', NULL, 0, 5),
(507, 507, 'sabit', 0.785156, '2026-06-22 08:56:34', NULL, 0, 5),
(508, 508, 'sabit', 0.771973, '2026-06-22 08:56:39', NULL, 0, 5);

-- --------------------------------------------------------

--
-- Table structure for table `notifikasi_pusat`
--

CREATE TABLE `notifikasi_pusat` (
  `id` int NOT NULL,
  `id_laporan` int DEFAULT NULL,
  `waktu` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `bukti` varchar(500) DEFAULT NULL,
  `sudah_dibaca` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `notifikasi_pusat`
--

INSERT INTO `notifikasi_pusat` (`id`, `id_laporan`, `waktu`, `bukti`, `sudah_dibaca`) VALUES
(132, 282, '2026-06-18 02:03:10', NULL, 0),
(133, 283, '2026-06-18 02:03:25', NULL, 0),
(134, 284, '2026-06-18 02:03:38', NULL, 0),
(135, 285, '2026-06-18 02:03:43', NULL, 0),
(136, 286, '2026-06-18 02:03:48', NULL, 0),
(137, 287, '2026-06-18 02:03:55', NULL, 0),
(138, 288, '2026-06-18 02:19:43', NULL, 0),
(139, 289, '2026-06-18 02:19:48', NULL, 0),
(140, 290, '2026-06-18 02:19:53', NULL, 0),
(141, 291, '2026-06-22 08:07:11', NULL, 0),
(142, 292, '2026-06-22 08:07:16', NULL, 0),
(143, 293, '2026-06-22 08:07:21', NULL, 0),
(144, 294, '2026-06-22 08:07:26', NULL, 0),
(145, 295, '2026-06-22 08:07:31', NULL, 0),
(146, 296, '2026-06-22 08:13:32', NULL, 0),
(147, 297, '2026-06-22 08:17:14', NULL, 0),
(148, 298, '2026-06-22 08:17:48', NULL, 0),
(149, 299, '2026-06-22 08:26:33', NULL, 0),
(150, 300, '2026-06-22 08:26:38', NULL, 0),
(151, 301, '2026-06-22 08:26:43', NULL, 0),
(152, 302, '2026-06-22 08:52:02', NULL, 0),
(153, 303, '2026-06-22 08:52:19', NULL, 0),
(154, 304, '2026-06-22 08:52:21', NULL, 0),
(155, 305, '2026-06-22 08:52:26', NULL, 0),
(156, 306, '2026-06-22 08:52:31', NULL, 0),
(157, 307, '2026-06-22 08:52:46', NULL, 0),
(158, 308, '2026-06-22 08:52:51', NULL, 0),
(159, 309, '2026-06-22 08:55:14', NULL, 0),
(160, 310, '2026-06-22 08:55:19', NULL, 0),
(161, 311, '2026-06-22 08:56:34', NULL, 0),
(162, 312, '2026-06-22 08:56:39', NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `petugas_minimarket`
--

CREATE TABLE `petugas_minimarket` (
  `id` int NOT NULL,
  `nama` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kata_sandi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_toko` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'Indomaret Pusat',
  `alamat` text COLLATE utf8mb4_unicode_ci,
  `lintang` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bujur` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dibuat_pada` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `telegram_id` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `petugas_minimarket`
--

INSERT INTO `petugas_minimarket` (`id`, `nama`, `email`, `kata_sandi`, `nama_toko`, `alamat`, `lintang`, `bujur`, `dibuat_pada`, `telegram_id`) VALUES
(1, 'Bowo', 'petugas@minimarket.com', 'scrypt:32768:8:1$ky2HaPgPbP1vRq2g$4953440936e35b61a88bc956621fcc31b092cf1ce45655cd9d47709a7e09b0bf100b64e6b29158878e7d5af22cdc1a321f7744d762c1f321268abf527099ad29', 'Rumah susu ', 'Mlirip, Mojokerto, East Java, Java, 61317, Indonesia', '-7.445220', '112.449131', '2026-04-07 00:40:35', '2058298411'),
(4, 'ferry', 'toko12@gmail.com', 'scrypt:32768:8:1$GY42KCK8jC78CUOz$e13120479f69b8218e048a02fc2359e8a671339b9df3dfa509eb5ade397962e29dd296c6fb2b4510deb75bd7648c3135f5722b10c39b63bbdd4d043e914fcce3', 'rumah susu', 'Sebani, Tarik, Sidoarjo, East Java, Java, 61352, Indonesia', '-7.440167', '112.498901', '2026-05-11 11:51:45', '2058298411'),
(5, 'Rehan', 'a@gmail.com', 'scrypt:32768:8:1$zDu43s6mbtTqkr73$8cdfd424631ac6318b83798f5699af355da79f6d12a402b574e45e3993aa754c16605bc06ef94260e87ba06d0857fe408a9f223fd0e595126d452ce620dbdd83', 'Rehan Store', 'Tarik, Sidoarjo, Jawa Timur, Indonesia', '-7.461815', '112.525034', '2026-06-22 08:49:17', '987967180');

-- --------------------------------------------------------

--
-- Table structure for table `pusat_keamanan`
--

CREATE TABLE `pusat_keamanan` (
  `id` int NOT NULL,
  `nama` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kata_sandi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dibuat_pada` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pusat_keamanan`
--

INSERT INTO `pusat_keamanan` (`id`, `nama`, `email`, `kata_sandi`, `dibuat_pada`) VALUES
(2, 'Admin Keamanan', 'PusatKeamanan12@gmail.com', 'scrypt:32768:8:1$LbNpv2g7cSudqbXm$fc741adae89bcecd13aed9d5daefb9d9c5bbb65fa30af7933295d42cec91475008a24e61a294f0cbc25617f8a280e2a6161768c55add5e7cf6ecc0f77edc1f26', '2026-04-07 00:40:35');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `deteksi`
--
ALTER TABLE `deteksi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `camera_id` (`id_kamera`),
  ADD KEY `fk_deteksi_petugas` (`id_petugas`);

--
-- Indexes for table `kamera`
--
ALTER TABLE `kamera`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `laporan_keamanan`
--
ALTER TABLE `laporan_keamanan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_deteksi` (`id_deteksi`),
  ADD KEY `id_petugas` (`id_petugas`),
  ADD KEY `fk_laporan_kamera` (`id_kamera`);

--
-- Indexes for table `notifikasi`
--
ALTER TABLE `notifikasi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `detection_id` (`id_deteksi`),
  ADD KEY `fk_notifikasi_petugas` (`id_petugas`);

--
-- Indexes for table `notifikasi_pusat`
--
ALTER TABLE `notifikasi_pusat`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_laporan` (`id_laporan`);

--
-- Indexes for table `petugas_minimarket`
--
ALTER TABLE `petugas_minimarket`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `pusat_keamanan`
--
ALTER TABLE `pusat_keamanan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `deteksi`
--
ALTER TABLE `deteksi`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=509;

--
-- AUTO_INCREMENT for table `kamera`
--
ALTER TABLE `kamera`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `laporan_keamanan`
--
ALTER TABLE `laporan_keamanan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=313;

--
-- AUTO_INCREMENT for table `notifikasi`
--
ALTER TABLE `notifikasi`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=509;

--
-- AUTO_INCREMENT for table `notifikasi_pusat`
--
ALTER TABLE `notifikasi_pusat`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=163;

--
-- AUTO_INCREMENT for table `petugas_minimarket`
--
ALTER TABLE `petugas_minimarket`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `pusat_keamanan`
--
ALTER TABLE `pusat_keamanan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `deteksi`
--
ALTER TABLE `deteksi`
  ADD CONSTRAINT `deteksi_ibfk_1` FOREIGN KEY (`id_kamera`) REFERENCES `kamera` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_deteksi_petugas` FOREIGN KEY (`id_petugas`) REFERENCES `petugas_minimarket` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `laporan_keamanan`
--
ALTER TABLE `laporan_keamanan`
  ADD CONSTRAINT `fk_laporan_kamera` FOREIGN KEY (`id_kamera`) REFERENCES `kamera` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `laporan_keamanan_ibfk_1` FOREIGN KEY (`id_deteksi`) REFERENCES `deteksi` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `laporan_keamanan_ibfk_2` FOREIGN KEY (`id_petugas`) REFERENCES `petugas_minimarket` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `notifikasi`
--
ALTER TABLE `notifikasi`
  ADD CONSTRAINT `fk_notifikasi_petugas` FOREIGN KEY (`id_petugas`) REFERENCES `petugas_minimarket` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `notifikasi_ibfk_1` FOREIGN KEY (`id_deteksi`) REFERENCES `deteksi` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `notifikasi_ibfk_2` FOREIGN KEY (`id_petugas`) REFERENCES `petugas_minimarket` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notifikasi_pusat`
--
ALTER TABLE `notifikasi_pusat`
  ADD CONSTRAINT `notifikasi_pusat_ibfk_1` FOREIGN KEY (`id_laporan`) REFERENCES `laporan_keamanan` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
