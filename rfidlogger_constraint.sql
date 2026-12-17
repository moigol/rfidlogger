-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 12, 2025 at 07:30 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `rfidlogger`
--

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

CREATE TABLE `items` (
  `id` int(11) NOT NULL,
  `tag_id` varchar(100) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `date_added` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `items`
--

INSERT INTO `items` (`id`, `tag_id`, `name`, `description`, `date_added`) VALUES
(1, 'd21dccab', 'Allen Wrench', 'Allen wrench full set', '2025-09-10 16:17:39'),
(2, 'c3bf7839', 'Caliper', 'Battery operated', '2025-09-10 16:17:45');

-- --------------------------------------------------------

--
-- Table structure for table `logs`
--

CREATE TABLE `logs` (
  `id` int(11) NOT NULL,
  `type` enum('In','Out') NOT NULL DEFAULT 'In',
  `scanner_id` int(11) DEFAULT NULL,
  `tag_id` varchar(100) NOT NULL,
  `date_time` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `logs`
--

INSERT INTO `logs` (`id`, `type`, `scanner_id`, `tag_id`, `date_time`) VALUES
(1, 'In', 1, 'd21dccab', '2025-09-11 20:12:15'),
(2, 'In', 1, 'd21dccab', '2025-09-11 20:48:40'),
(3, 'In', 1, 'd21dccab', '2025-09-11 20:49:33'),
(4, 'In', 1, '95b2d9bc', '2025-09-11 23:24:11'),
(5, 'In', 1, '95b2d9bc', '2025-09-11 23:25:18'),
(6, 'In', 1, 'a5503947', '2025-09-11 23:26:11'),
(7, 'In', 1, '025f603e344000', '2025-09-11 23:26:48'),
(8, 'In', 1, 'c3bf7839', '2025-09-11 23:27:15'),
(9, 'In', 1, 'd21dccab', '2025-09-11 23:27:20');

-- --------------------------------------------------------

--
-- Table structure for table `rfid_tags`
--

CREATE TABLE `rfid_tags` (
  `id` int(11) NOT NULL,
  `tag_id` varchar(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `date_added` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rfid_tags`
--

INSERT INTO `rfid_tags` (`id`, `tag_id`, `name`, `description`, `date_added`) VALUES
(1, 'd21dccab', 'Key Fob', 'Key Chain tag', '2025-09-10 16:09:42'),
(2, 'c3bf7839', 'White Card', 'Plain white card which is printable.', '2025-09-10 16:09:58'),
(3, 'a5503947', 'Simpliciti VISA', 'VISA PLATINUM CC', '2025-09-12 04:56:56'),
(4, '95b2d9bc', 'Simpliciti MASTERCARD', 'MASTERCARD CC', '2025-09-12 04:57:36'),
(5, '025f603e344000', 'Simpliciti REWARDS', 'REWARDS VISA PLATINUM', '2025-09-12 04:58:42');

-- --------------------------------------------------------

--
-- Table structure for table `scanners`
--

CREATE TABLE `scanners` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `date_added` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `scanners`
--

INSERT INTO `scanners` (`id`, `name`, `description`, `date_added`) VALUES
(1, 'IC-RFID-0001', 'Location 1', '2025-09-10 14:49:46'),
(2, 'IC-RFID-0002', 'Location 2', '2025-09-10 16:04:38'),
(3, 'IC-RFID-0003', 'Location 3', '2025-09-10 16:05:26'),
(4, 'IC-RFID-0004', 'Location 4', '2025-09-10 16:07:28'),
(5, 'IC-RFID-0005', 'Location 5', '2025-09-10 16:07:34');

-- --------------------------------------------------------

--
-- Table structure for table `tags`
--

CREATE TABLE `tags` (
  `id` int(11) NOT NULL,
  `scanner_id` int(11) DEFAULT NULL,
  `tag_id` varchar(100) NOT NULL,
  `description` longtext DEFAULT NULL,
  `date_time` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tags`
--

INSERT INTO `tags` (`id`, `scanner_id`, `tag_id`, `description`, `date_time`) VALUES
(2, 1, '025f603e344000', NULL, '2025-09-11 20:30:39'),
(3, 1, '95b2d9bc', NULL, '2025-09-11 22:03:16'),
(4, 1, '95b2d9bc', NULL, '2025-09-11 22:04:22'),
(5, 1, '025f603e344000', NULL, '2025-09-11 22:04:32'),
(6, 1, '025f603e344000', NULL, '2025-09-11 22:06:56'),
(7, 1, '95b2d9bc', NULL, '2025-09-11 22:07:02'),
(8, 1, '95b2d9bc', NULL, '2025-09-11 22:09:24'),
(9, 1, '025f603e344000', NULL, '2025-09-11 22:09:28'),
(10, 1, '95b2d9bc', NULL, '2025-09-11 22:10:15'),
(11, 1, '026f202216a000', NULL, '2025-09-11 22:10:45'),
(12, 1, 'a5503947', NULL, '2025-09-11 22:10:56'),
(13, 1, '025f603e344000', NULL, '2025-09-11 22:11:20'),
(14, 1, '025f603e344000', NULL, '2025-09-11 22:11:24'),
(15, 1, '025f603e344000', NULL, '2025-09-11 22:11:28'),
(16, 1, '025f603e344000', NULL, '2025-09-11 22:11:33'),
(17, 1, '025f603e344000', NULL, '2025-09-11 22:14:06'),
(18, 1, '025f603e344000', NULL, '2025-09-11 22:14:12'),
(19, 1, '026f202216a000', NULL, '2025-09-11 22:14:19'),
(20, 1, '026f202216a000', NULL, '2025-09-11 22:14:57'),
(21, 1, '025f603e344000', NULL, '2025-09-11 22:15:05'),
(22, 1, '026f202216a000', NULL, '2025-09-11 22:15:39'),
(23, 1, '95b2d9bc', NULL, '2025-09-11 22:16:00'),
(24, 1, '95b2d9bc', NULL, '2025-09-11 22:16:22'),
(25, 1, '025f603e344000', NULL, '2025-09-11 22:28:10'),
(26, 1, '025f603e344000', NULL, '2025-09-11 22:28:48'),
(27, 1, '95b2d9bc', NULL, '2025-09-11 22:28:54'),
(28, 1, 'a5503947', NULL, '2025-09-11 22:29:17'),
(29, 1, 'a5503947', NULL, '2025-09-11 22:56:24'),
(30, 1, '95b2d9bc', NULL, '2025-09-11 22:57:08'),
(31, 1, '025f603e344000', NULL, '2025-09-11 22:58:15');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `logs`
--
ALTER TABLE `logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tag_id` (`tag_id`);

--
-- Indexes for table `rfid_tags`
--
ALTER TABLE `rfid_tags`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tag_id` (`tag_id`);

--
-- Indexes for table `scanners`
--
ALTER TABLE `scanners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `items`
--
ALTER TABLE `items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `logs`
--
ALTER TABLE `logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `rfid_tags`
--
ALTER TABLE `rfid_tags`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `scanners`
--
ALTER TABLE `scanners`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tags`
--
ALTER TABLE `tags`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `logs`
--
ALTER TABLE `logs`
  ADD CONSTRAINT `logs_ibfk_1` FOREIGN KEY (`tag_id`) REFERENCES `rfid_tags` (`tag_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
