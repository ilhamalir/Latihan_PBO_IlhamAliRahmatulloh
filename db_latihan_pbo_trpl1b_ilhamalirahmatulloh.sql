-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 17, 2026 at 01:46 PM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_latihan_pbo_trpl1b_ilhamalirahmatulloh`
--

-- --------------------------------------------------------

--
-- Table structure for table `tabel_tiket`
--

CREATE TABLE `tabel_tiket` (
  `id_tiket` int NOT NULL,
  `nama_film` varchar(100) DEFAULT NULL,
  `jadwal_tayang` datetime DEFAULT NULL,
  `jumlah_kursi` int DEFAULT NULL,
  `harga_dasar_tiket` double DEFAULT NULL,
  `jenis_studio` enum('Regular','IMAX','Velvet') DEFAULT NULL,
  `tipe_audio` varchar(50) DEFAULT NULL,
  `lokasi_baris` varchar(20) DEFAULT NULL,
  `kacamata_3d_id` varchar(50) DEFAULT NULL,
  `efek_gerak_fitur` varchar(100) DEFAULT NULL,
  `bantal_selimut_pack` varchar(100) DEFAULT NULL,
  `layanan_butler` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tabel_tiket`
--

INSERT INTO `tabel_tiket` (`id_tiket`, `nama_film`, `jadwal_tayang`, `jumlah_kursi`, `harga_dasar_tiket`, `jenis_studio`, `tipe_audio`, `lokasi_baris`, `kacamata_3d_id`, `efek_gerak_fitur`, `bantal_selimut_pack`, `layanan_butler`) VALUES
(1, 'Avengers Endgame', '2026-06-20 13:00:00', 2, 50000, 'Regular', 'Dolby Digital', 'B5', NULL, NULL, NULL, NULL),
(2, 'Spider-Man No Way Home', '2026-06-20 16:00:00', 3, 50000, 'Regular', 'Dolby Atmos', 'C7', NULL, NULL, NULL, NULL),
(3, 'Avatar The Way of Water', '2026-06-21 14:00:00', 2, 75000, 'IMAX', NULL, NULL, '3D001', 'Getaran Kursi', NULL, NULL),
(4, 'Jurassic World Dominion', '2026-06-21 18:00:00', 4, 75000, 'IMAX', NULL, NULL, '3D002', 'Getaran dan Angin', NULL, NULL),
(5, 'Titanic', '2026-06-22 19:00:00', 2, 100000, 'Velvet', NULL, NULL, NULL, NULL, 'Premium Pack', 'Personal Butler'),
(6, 'Interstellar', '2026-06-22 21:00:00', 3, 100000, 'Velvet', NULL, NULL, NULL, NULL, 'Luxury Pack', 'VIP Butler'),
(7, 'Doctor Strange Multiverse of Madness', '2026-06-23 13:00:00', 2, 50000, 'Regular', 'Dolby Digital', 'A3', NULL, NULL, NULL, NULL),
(8, 'Black Panther Wakanda Forever', '2026-06-23 15:00:00', 4, 50000, 'Regular', 'Dolby Atmos', 'B4', NULL, NULL, NULL, NULL),
(9, 'The Batman', '2026-06-23 18:00:00', 3, 50000, 'Regular', 'Dolby Digital', 'C6', NULL, NULL, NULL, NULL),
(10, 'John Wick Chapter 4', '2026-06-24 14:00:00', 2, 50000, 'Regular', 'Dolby Atmos', 'D2', NULL, NULL, NULL, NULL),
(11, 'Top Gun Maverick', '2026-06-24 20:00:00', 5, 50000, 'Regular', 'Dolby Digital', 'E1', NULL, NULL, NULL, NULL),
(12, 'Transformers Rise of the Beasts', '2026-06-25 13:00:00', 2, 75000, 'IMAX', NULL, NULL, '3D003', 'Getaran Kursi', NULL, NULL),
(13, 'Aquaman and the Lost Kingdom', '2026-06-25 16:00:00', 3, 75000, 'IMAX', NULL, NULL, '3D004', 'Getaran dan Angin', NULL, NULL),
(14, 'Dune Part Two', '2026-06-25 19:00:00', 4, 75000, 'IMAX', NULL, NULL, '3D005', 'Getaran dan Cahaya', NULL, NULL),
(15, 'Godzilla x Kong The New Empire', '2026-06-26 14:00:00', 2, 75000, 'IMAX', NULL, NULL, '3D006', 'Efek Asap', NULL, NULL),
(16, 'Mission Impossible Dead Reckoning', '2026-06-26 20:00:00', 3, 75000, 'IMAX', NULL, NULL, '3D007', 'Getaran Penuh', NULL, NULL),
(17, 'La La Land', '2026-06-27 15:00:00', 2, 100000, 'Velvet', NULL, NULL, NULL, NULL, 'Premium Pack', 'Personal Butler'),
(18, 'Inception', '2026-06-27 19:00:00', 3, 100000, 'Velvet', NULL, NULL, NULL, NULL, 'Luxury Pack', 'VIP Butler'),
(19, 'The Greatest Showman', '2026-06-28 14:00:00', 2, 100000, 'Velvet', NULL, NULL, NULL, NULL, 'Premium Pack', 'Personal Butler'),
(20, 'Frozen II', '2026-06-28 18:00:00', 4, 100000, 'Velvet', NULL, NULL, NULL, NULL, 'Luxury Pack', 'VIP Butler');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tabel_tiket`
--
ALTER TABLE `tabel_tiket`
  ADD PRIMARY KEY (`id_tiket`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tabel_tiket`
--
ALTER TABLE `tabel_tiket`
  MODIFY `id_tiket` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
