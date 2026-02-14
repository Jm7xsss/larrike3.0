-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Feb 14, 2026 at 02:36 AM
-- Server version: 11.8.3-MariaDB-log
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `u161089622_larrike_bd`
--

-- --------------------------------------------------------

--
-- Table structure for table `sessoes`
--

CREATE TABLE `sessoes` (
  `id` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `token` varchar(128) NOT NULL,
  `expires_at` datetime NOT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessoes`
--

INSERT INTO `sessoes` (`id`, `cliente_id`, `token`, `expires_at`, `criado_em`) VALUES
(2, 1, 'cc6bbfc28f8833895a68d090ed65c9a8729efd49ad8bc80e285e12ee8a77344c', '2026-02-20 20:22:55', '2026-02-13 20:22:55'),
(3, 1, '7c4ac8ea9ae5ec1287037e16b1075d8da98da66aadc375516d8e49fefb6cc80f', '2026-02-20 22:34:03', '2026-02-13 22:34:03'),
(5, 1, '77aea808725b5b735f5bd6779c0051c14c8eb9722a329f8ad907b5252facd85f', '2026-02-21 01:24:53', '2026-02-14 01:24:53'),
(6, 1, '6c4fd3b6a13fb1f4cb174f32fdcd28aef10b8d24b9e3bd3f61658235804d048a', '2026-02-21 02:05:30', '2026-02-14 02:05:30');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `sessoes`
--
ALTER TABLE `sessoes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token` (`token`),
  ADD KEY `cliente_id` (`cliente_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `sessoes`
--
ALTER TABLE `sessoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `sessoes`
--
ALTER TABLE `sessoes`
  ADD CONSTRAINT `sessoes_cliente` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
