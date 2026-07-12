-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jul 12, 2026 at 04:37 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_parkease`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` bigint UNSIGNED NOT NULL,
  `reservation_id` bigint UNSIGNED DEFAULT NULL,
  `petugas_id` bigint UNSIGNED NOT NULL,
  `action` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `reservation_id`, `petugas_id`, `action`, `created_at`, `updated_at`) VALUES
(1, 31, 2, 'Check-In: R 1FQ 2Q', '2026-05-13 07:47:41', '2026-05-13 07:47:41'),
(2, 31, 2, 'Check-Out: R 1FQ 2Q', '2026-05-13 07:48:06', '2026-05-13 07:48:06'),
(3, 32, 2, 'Check-In: R 1627 AB', '2026-05-13 08:01:01', '2026-05-13 08:01:01'),
(4, 32, 2, 'Check-Out: R 1627 AB', '2026-05-13 08:01:25', '2026-05-13 08:01:25'),
(5, 33, 2, 'Check-In: R 4324 AB', '2026-05-13 08:34:52', '2026-05-13 08:34:52'),
(6, 33, 2, 'Check-Out: R 4324 AB', '2026-05-13 08:35:02', '2026-05-13 08:35:02'),
(7, 39, 2, 'Check-In: R 4324 AB', '2026-06-13 03:31:37', '2026-06-13 03:31:37'),
(8, 40, 2, 'Check-In: R 4324 AB', '2026-06-13 03:43:53', '2026-06-13 03:43:53'),
(9, 41, 2, 'Check-In: R 4324 AB', '2026-06-13 04:19:51', '2026-06-13 04:19:51'),
(10, 41, 2, 'Check-Out: R 4324 AB', '2026-06-13 04:23:21', '2026-06-13 04:23:21'),
(11, 44, 2, 'Check-In: R 4324 AB', '2026-06-15 00:48:12', '2026-06-15 00:48:12'),
(12, 44, 2, 'Check-Out: R 4324 AB', '2026-06-15 00:48:31', '2026-06-15 00:48:31'),
(13, 46, 2, 'Check-In: R 4324 AB', '2026-06-24 00:25:34', '2026-06-24 00:25:34'),
(14, 46, 2, 'Check-Out: R 4324 AB', '2026-06-24 00:25:53', '2026-06-24 00:25:53');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('petugas@parkease.com|127.0.0.1', 'i:1;', 1778683333),
('petugas@parkease.com|127.0.0.1:timer', 'i:1778683333;', 1778683333),
('petugas4@parkease.com|192.168.18.12', 'i:1;', 1778686149),
('petugas4@parkease.com|192.168.18.12:timer', 'i:1778686149;', 1778686149),
('petugas8@parkease.com|192.168.18.12', 'i:1;', 1778686136),
('petugas8@parkease.com|192.168.18.12:timer', 'i:1778686136;', 1778686136),
('superadmin@parkease.com|192.168.18.12', 'i:1;', 1778684587),
('superadmin@parkease.com|192.168.18.12:timer', 'i:1778684587;', 1778684587),
('superadmin1@parkease.com|192.168.18.12', 'i:1;', 1778684598),
('superadmin1@parkease.com|192.168.18.12:timer', 'i:1778684598;', 1778684598);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_05_13_134619_create_parking_areas_table', 1),
(5, '2026_05_13_134620_create_parking_slots_table', 1),
(6, '2026_05_13_134621_create_reservations_table', 1),
(7, '2026_05_13_134622_create_activity_logs_table', 1),
(8, '2026_06_13_091420_add_profile_photo_to_users_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `parking_areas`
--

CREATE TABLE `parking_areas` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_slots` int NOT NULL,
  `price_per_hour_motor` int NOT NULL DEFAULT '3000',
  `price_per_hour_mobil` int NOT NULL DEFAULT '5000',
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `parking_areas`
--

INSERT INTO `parking_areas` (`id`, `name`, `location`, `address`, `total_slots`, `price_per_hour_motor`, `price_per_hour_mobil`, `status`, `image`, `created_at`, `updated_at`) VALUES
(1, 'Stasiun Purwokerto', 'Purwokerto Barat', 'Jl. Stasiun Purwokerto, Kober', 20, 3000, 5000, 1, NULL, '2026-05-13 07:32:19', '2026-05-13 07:32:19'),
(2, 'Moro Grosir & Retail', 'Purwokerto Timur', 'Jl. Perintis Kemerdekaan', 20, 3000, 5000, 1, NULL, '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(3, 'Rita Supermall', 'Purwokerto Selatan', 'Jl. Jend. Sudirman', 20, 3000, 5000, 0, NULL, '2026-05-13 07:32:20', '2026-05-13 08:06:37'),
(5, 'ubsi', 'rgeggg', 'gegegege', 1000, 3000, 5000, 0, 'parking_areas/ezEuJHEsiiPR3TEvA6PY0Q82cz8cG4XDfP9l5Axs.jpg', '2026-05-13 08:26:32', '2026-06-13 04:21:41');

-- --------------------------------------------------------

--
-- Table structure for table `parking_slots`
--

CREATE TABLE `parking_slots` (
  `id` bigint UNSIGNED NOT NULL,
  `area_id` bigint UNSIGNED NOT NULL,
  `slot_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `vehicle_type` enum('motor','mobil') COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'tersedia',
  `floor` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `parking_slots`
--

INSERT INTO `parking_slots` (`id`, `area_id`, `slot_code`, `vehicle_type`, `status`, `floor`, `created_at`, `updated_at`) VALUES
(1, 1, 'MBL-001', 'mobil', 'terisi', 'Lantai 1', '2026-05-13 07:32:19', '2026-06-13 03:43:53'),
(2, 1, 'MBL-002', 'mobil', 'reservasi', 'Lantai 1', '2026-05-13 07:32:19', '2026-06-24 00:22:31'),
(3, 1, 'MBL-003', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:19', '2026-06-15 00:48:31'),
(4, 1, 'MBL-004', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:19', '2026-06-24 00:25:53'),
(5, 1, 'MBL-005', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:19', '2026-06-13 03:37:39'),
(6, 1, 'MBL-006', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:19', '2026-05-13 07:32:19'),
(7, 1, 'MBL-007', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:19', '2026-05-13 07:32:19'),
(8, 1, 'MBL-008', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:19', '2026-05-13 07:32:19'),
(9, 1, 'MBL-009', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:19', '2026-05-13 07:32:19'),
(10, 1, 'MBL-010', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:19', '2026-05-13 07:32:19'),
(11, 1, 'MBL-011', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:19', '2026-05-13 07:32:19'),
(12, 1, 'MBL-012', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:19', '2026-05-13 07:32:19'),
(13, 1, 'MBL-013', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:19', '2026-05-13 07:32:19'),
(14, 1, 'MBL-014', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:19', '2026-05-13 07:32:19'),
(15, 1, 'MBL-015', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:19', '2026-05-13 07:32:19'),
(16, 1, 'MTR-016', 'motor', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(17, 1, 'MTR-017', 'motor', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(18, 1, 'MTR-018', 'motor', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(19, 1, 'MTR-019', 'motor', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-06-13 03:37:39'),
(20, 1, 'MTR-020', 'motor', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(21, 2, 'MBL-001', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(22, 2, 'MBL-002', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 08:01:25'),
(23, 2, 'MBL-003', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(24, 2, 'MBL-004', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-06-23 23:46:24'),
(25, 2, 'MBL-005', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(26, 2, 'MBL-006', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(27, 2, 'MBL-007', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(28, 2, 'MBL-008', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(29, 2, 'MBL-009', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(30, 2, 'MBL-010', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(31, 2, 'MBL-011', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(32, 2, 'MBL-012', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(33, 2, 'MBL-013', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(34, 2, 'MBL-014', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(35, 2, 'MBL-015', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(36, 2, 'MTR-016', 'motor', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(37, 2, 'MTR-017', 'motor', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(38, 2, 'MTR-018', 'motor', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(39, 2, 'MTR-019', 'motor', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(40, 2, 'MTR-020', 'motor', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(41, 3, 'MBL-001', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(42, 3, 'MBL-002', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(43, 3, 'MBL-003', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-06-13 03:37:39'),
(44, 3, 'MBL-004', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(45, 3, 'MBL-005', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(46, 3, 'MBL-006', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(47, 3, 'MBL-007', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(48, 3, 'MBL-008', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(49, 3, 'MBL-009', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(50, 3, 'MBL-010', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(51, 3, 'MBL-011', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(52, 3, 'MBL-012', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(53, 3, 'MBL-013', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(54, 3, 'MBL-014', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(55, 3, 'MBL-015', 'mobil', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(56, 3, 'MTR-016', 'motor', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(57, 3, 'MTR-017', 'motor', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:48:06'),
(58, 3, 'MTR-018', 'motor', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(59, 3, 'MTR-019', 'motor', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(60, 3, 'MTR-020', 'motor', 'tersedia', 'Lantai 1', '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(61, 5, 'MBL-001', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(62, 5, 'MBL-002', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(63, 5, 'MBL-003', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(64, 5, 'MBL-004', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(65, 5, 'MBL-005', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:35:02'),
(66, 5, 'MBL-006', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(67, 5, 'MBL-007', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(68, 5, 'MBL-008', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(69, 5, 'MBL-009', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(70, 5, 'MBL-010', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(71, 5, 'MBL-011', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(72, 5, 'MBL-012', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(73, 5, 'MBL-013', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(74, 5, 'MBL-014', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(75, 5, 'MBL-015', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(76, 5, 'MBL-016', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(77, 5, 'MBL-017', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(78, 5, 'MBL-018', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(79, 5, 'MBL-019', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(80, 5, 'MBL-020', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(81, 5, 'MBL-021', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(82, 5, 'MBL-022', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(83, 5, 'MBL-023', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(84, 5, 'MBL-024', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(85, 5, 'MBL-025', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(86, 5, 'MBL-026', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(87, 5, 'MBL-027', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(88, 5, 'MBL-028', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(89, 5, 'MBL-029', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(90, 5, 'MBL-030', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(91, 5, 'MBL-031', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(92, 5, 'MBL-032', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(93, 5, 'MBL-033', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(94, 5, 'MBL-034', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(95, 5, 'MBL-035', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(96, 5, 'MBL-036', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(97, 5, 'MBL-037', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(98, 5, 'MBL-038', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(99, 5, 'MBL-039', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(100, 5, 'MBL-040', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(101, 5, 'MBL-041', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(102, 5, 'MBL-042', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(103, 5, 'MBL-043', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(104, 5, 'MBL-044', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(105, 5, 'MBL-045', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(106, 5, 'MBL-046', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(107, 5, 'MBL-047', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(108, 5, 'MBL-048', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(109, 5, 'MBL-049', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(110, 5, 'MBL-050', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(111, 5, 'MBL-051', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(112, 5, 'MBL-052', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(113, 5, 'MBL-053', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(114, 5, 'MBL-054', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(115, 5, 'MBL-055', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(116, 5, 'MBL-056', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(117, 5, 'MBL-057', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(118, 5, 'MBL-058', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(119, 5, 'MBL-059', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(120, 5, 'MBL-060', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(121, 5, 'MBL-061', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(122, 5, 'MBL-062', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(123, 5, 'MBL-063', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(124, 5, 'MBL-064', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(125, 5, 'MBL-065', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(126, 5, 'MBL-066', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(127, 5, 'MBL-067', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(128, 5, 'MBL-068', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(129, 5, 'MBL-069', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(130, 5, 'MBL-070', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(131, 5, 'MBL-071', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(132, 5, 'MBL-072', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(133, 5, 'MBL-073', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(134, 5, 'MBL-074', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(135, 5, 'MBL-075', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(136, 5, 'MBL-076', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(137, 5, 'MBL-077', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(138, 5, 'MBL-078', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(139, 5, 'MBL-079', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(140, 5, 'MBL-080', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(141, 5, 'MBL-081', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(142, 5, 'MBL-082', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(143, 5, 'MBL-083', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(144, 5, 'MBL-084', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(145, 5, 'MBL-085', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(146, 5, 'MBL-086', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(147, 5, 'MBL-087', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(148, 5, 'MBL-088', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(149, 5, 'MBL-089', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(150, 5, 'MBL-090', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(151, 5, 'MBL-091', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(152, 5, 'MBL-092', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(153, 5, 'MBL-093', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(154, 5, 'MBL-094', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(155, 5, 'MBL-095', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(156, 5, 'MBL-096', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(157, 5, 'MBL-097', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(158, 5, 'MBL-098', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(159, 5, 'MBL-099', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(160, 5, 'MBL-100', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(161, 5, 'MBL-101', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(162, 5, 'MBL-102', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(163, 5, 'MBL-103', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(164, 5, 'MBL-104', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(165, 5, 'MBL-105', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(166, 5, 'MBL-106', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(167, 5, 'MBL-107', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(168, 5, 'MBL-108', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(169, 5, 'MBL-109', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(170, 5, 'MBL-110', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(171, 5, 'MBL-111', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(172, 5, 'MBL-112', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(173, 5, 'MBL-113', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(174, 5, 'MBL-114', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(175, 5, 'MBL-115', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(176, 5, 'MBL-116', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(177, 5, 'MBL-117', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(178, 5, 'MBL-118', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(179, 5, 'MBL-119', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(180, 5, 'MBL-120', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(181, 5, 'MBL-121', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(182, 5, 'MBL-122', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(183, 5, 'MBL-123', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(184, 5, 'MBL-124', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(185, 5, 'MBL-125', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(186, 5, 'MBL-126', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(187, 5, 'MBL-127', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(188, 5, 'MBL-128', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(189, 5, 'MBL-129', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(190, 5, 'MBL-130', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(191, 5, 'MBL-131', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(192, 5, 'MBL-132', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(193, 5, 'MBL-133', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(194, 5, 'MBL-134', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(195, 5, 'MBL-135', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(196, 5, 'MBL-136', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(197, 5, 'MBL-137', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(198, 5, 'MBL-138', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(199, 5, 'MBL-139', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(200, 5, 'MBL-140', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(201, 5, 'MBL-141', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(202, 5, 'MBL-142', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(203, 5, 'MBL-143', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(204, 5, 'MBL-144', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(205, 5, 'MBL-145', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(206, 5, 'MBL-146', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(207, 5, 'MBL-147', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(208, 5, 'MBL-148', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(209, 5, 'MBL-149', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(210, 5, 'MBL-150', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(211, 5, 'MBL-151', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(212, 5, 'MBL-152', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(213, 5, 'MBL-153', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(214, 5, 'MBL-154', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(215, 5, 'MBL-155', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(216, 5, 'MBL-156', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(217, 5, 'MBL-157', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(218, 5, 'MBL-158', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(219, 5, 'MBL-159', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(220, 5, 'MBL-160', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(221, 5, 'MBL-161', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(222, 5, 'MBL-162', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(223, 5, 'MBL-163', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(224, 5, 'MBL-164', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(225, 5, 'MBL-165', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(226, 5, 'MBL-166', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(227, 5, 'MBL-167', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(228, 5, 'MBL-168', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(229, 5, 'MBL-169', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(230, 5, 'MBL-170', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(231, 5, 'MBL-171', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(232, 5, 'MBL-172', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(233, 5, 'MBL-173', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(234, 5, 'MBL-174', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(235, 5, 'MBL-175', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(236, 5, 'MBL-176', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(237, 5, 'MBL-177', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(238, 5, 'MBL-178', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(239, 5, 'MBL-179', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(240, 5, 'MBL-180', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(241, 5, 'MBL-181', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(242, 5, 'MBL-182', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:32', '2026-05-13 08:26:32'),
(243, 5, 'MBL-183', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(244, 5, 'MBL-184', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(245, 5, 'MBL-185', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(246, 5, 'MBL-186', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(247, 5, 'MBL-187', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(248, 5, 'MBL-188', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(249, 5, 'MBL-189', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(250, 5, 'MBL-190', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(251, 5, 'MBL-191', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(252, 5, 'MBL-192', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(253, 5, 'MBL-193', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(254, 5, 'MBL-194', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(255, 5, 'MBL-195', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(256, 5, 'MBL-196', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(257, 5, 'MBL-197', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(258, 5, 'MBL-198', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(259, 5, 'MBL-199', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(260, 5, 'MBL-200', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(261, 5, 'MBL-201', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(262, 5, 'MBL-202', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(263, 5, 'MBL-203', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(264, 5, 'MBL-204', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(265, 5, 'MBL-205', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(266, 5, 'MBL-206', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(267, 5, 'MBL-207', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(268, 5, 'MBL-208', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(269, 5, 'MBL-209', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(270, 5, 'MBL-210', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(271, 5, 'MBL-211', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(272, 5, 'MBL-212', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(273, 5, 'MBL-213', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(274, 5, 'MBL-214', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(275, 5, 'MBL-215', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(276, 5, 'MBL-216', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(277, 5, 'MBL-217', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(278, 5, 'MBL-218', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(279, 5, 'MBL-219', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(280, 5, 'MBL-220', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(281, 5, 'MBL-221', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(282, 5, 'MBL-222', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(283, 5, 'MBL-223', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(284, 5, 'MBL-224', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(285, 5, 'MBL-225', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(286, 5, 'MBL-226', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(287, 5, 'MBL-227', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(288, 5, 'MBL-228', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(289, 5, 'MBL-229', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(290, 5, 'MBL-230', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(291, 5, 'MBL-231', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(292, 5, 'MBL-232', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(293, 5, 'MBL-233', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(294, 5, 'MBL-234', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(295, 5, 'MBL-235', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(296, 5, 'MBL-236', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(297, 5, 'MBL-237', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(298, 5, 'MBL-238', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(299, 5, 'MBL-239', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(300, 5, 'MBL-240', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(301, 5, 'MBL-241', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(302, 5, 'MBL-242', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(303, 5, 'MBL-243', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(304, 5, 'MBL-244', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(305, 5, 'MBL-245', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(306, 5, 'MBL-246', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(307, 5, 'MBL-247', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(308, 5, 'MBL-248', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(309, 5, 'MBL-249', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(310, 5, 'MBL-250', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(311, 5, 'MBL-251', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(312, 5, 'MBL-252', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(313, 5, 'MBL-253', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(314, 5, 'MBL-254', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(315, 5, 'MBL-255', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(316, 5, 'MBL-256', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(317, 5, 'MBL-257', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(318, 5, 'MBL-258', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(319, 5, 'MBL-259', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(320, 5, 'MBL-260', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(321, 5, 'MBL-261', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(322, 5, 'MBL-262', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(323, 5, 'MBL-263', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(324, 5, 'MBL-264', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(325, 5, 'MBL-265', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(326, 5, 'MBL-266', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(327, 5, 'MBL-267', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(328, 5, 'MBL-268', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(329, 5, 'MBL-269', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(330, 5, 'MBL-270', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(331, 5, 'MBL-271', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(332, 5, 'MBL-272', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(333, 5, 'MBL-273', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(334, 5, 'MBL-274', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(335, 5, 'MBL-275', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(336, 5, 'MBL-276', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(337, 5, 'MBL-277', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(338, 5, 'MBL-278', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(339, 5, 'MBL-279', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(340, 5, 'MBL-280', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(341, 5, 'MBL-281', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(342, 5, 'MBL-282', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(343, 5, 'MBL-283', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(344, 5, 'MBL-284', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(345, 5, 'MBL-285', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(346, 5, 'MBL-286', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(347, 5, 'MBL-287', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(348, 5, 'MBL-288', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(349, 5, 'MBL-289', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(350, 5, 'MBL-290', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(351, 5, 'MBL-291', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(352, 5, 'MBL-292', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(353, 5, 'MBL-293', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(354, 5, 'MBL-294', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(355, 5, 'MBL-295', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(356, 5, 'MBL-296', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(357, 5, 'MBL-297', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(358, 5, 'MBL-298', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(359, 5, 'MBL-299', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(360, 5, 'MBL-300', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(361, 5, 'MBL-301', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(362, 5, 'MBL-302', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(363, 5, 'MBL-303', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(364, 5, 'MBL-304', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(365, 5, 'MBL-305', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(366, 5, 'MBL-306', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(367, 5, 'MBL-307', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(368, 5, 'MBL-308', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(369, 5, 'MBL-309', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(370, 5, 'MBL-310', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(371, 5, 'MBL-311', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(372, 5, 'MBL-312', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(373, 5, 'MBL-313', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(374, 5, 'MBL-314', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(375, 5, 'MBL-315', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(376, 5, 'MBL-316', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(377, 5, 'MBL-317', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(378, 5, 'MBL-318', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(379, 5, 'MBL-319', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(380, 5, 'MBL-320', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(381, 5, 'MBL-321', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(382, 5, 'MBL-322', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(383, 5, 'MBL-323', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(384, 5, 'MBL-324', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(385, 5, 'MBL-325', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(386, 5, 'MBL-326', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(387, 5, 'MBL-327', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(388, 5, 'MBL-328', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(389, 5, 'MBL-329', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(390, 5, 'MBL-330', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(391, 5, 'MBL-331', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(392, 5, 'MBL-332', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(393, 5, 'MBL-333', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(394, 5, 'MBL-334', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(395, 5, 'MBL-335', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(396, 5, 'MBL-336', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(397, 5, 'MBL-337', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(398, 5, 'MBL-338', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(399, 5, 'MBL-339', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(400, 5, 'MBL-340', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(401, 5, 'MBL-341', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(402, 5, 'MBL-342', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(403, 5, 'MBL-343', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(404, 5, 'MBL-344', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(405, 5, 'MBL-345', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(406, 5, 'MBL-346', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(407, 5, 'MBL-347', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(408, 5, 'MBL-348', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(409, 5, 'MBL-349', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(410, 5, 'MBL-350', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(411, 5, 'MBL-351', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(412, 5, 'MBL-352', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(413, 5, 'MBL-353', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(414, 5, 'MBL-354', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(415, 5, 'MBL-355', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(416, 5, 'MBL-356', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(417, 5, 'MBL-357', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(418, 5, 'MBL-358', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(419, 5, 'MBL-359', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(420, 5, 'MBL-360', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(421, 5, 'MBL-361', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(422, 5, 'MBL-362', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(423, 5, 'MBL-363', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(424, 5, 'MBL-364', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(425, 5, 'MBL-365', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(426, 5, 'MBL-366', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(427, 5, 'MBL-367', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(428, 5, 'MBL-368', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(429, 5, 'MBL-369', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(430, 5, 'MBL-370', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(431, 5, 'MBL-371', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(432, 5, 'MBL-372', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(433, 5, 'MBL-373', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(434, 5, 'MBL-374', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(435, 5, 'MBL-375', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(436, 5, 'MBL-376', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(437, 5, 'MBL-377', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(438, 5, 'MBL-378', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(439, 5, 'MBL-379', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(440, 5, 'MBL-380', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(441, 5, 'MBL-381', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(442, 5, 'MBL-382', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(443, 5, 'MBL-383', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(444, 5, 'MBL-384', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(445, 5, 'MBL-385', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(446, 5, 'MBL-386', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(447, 5, 'MBL-387', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(448, 5, 'MBL-388', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(449, 5, 'MBL-389', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(450, 5, 'MBL-390', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:33', '2026-05-13 08:26:33'),
(451, 5, 'MBL-391', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(452, 5, 'MBL-392', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(453, 5, 'MBL-393', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(454, 5, 'MBL-394', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(455, 5, 'MBL-395', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(456, 5, 'MBL-396', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(457, 5, 'MBL-397', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(458, 5, 'MBL-398', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(459, 5, 'MBL-399', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(460, 5, 'MBL-400', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(461, 5, 'MBL-401', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(462, 5, 'MBL-402', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(463, 5, 'MBL-403', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(464, 5, 'MBL-404', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(465, 5, 'MBL-405', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(466, 5, 'MBL-406', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(467, 5, 'MBL-407', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(468, 5, 'MBL-408', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(469, 5, 'MBL-409', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(470, 5, 'MBL-410', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(471, 5, 'MBL-411', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(472, 5, 'MBL-412', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(473, 5, 'MBL-413', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(474, 5, 'MBL-414', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(475, 5, 'MBL-415', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(476, 5, 'MBL-416', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(477, 5, 'MBL-417', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(478, 5, 'MBL-418', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(479, 5, 'MBL-419', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(480, 5, 'MBL-420', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(481, 5, 'MBL-421', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(482, 5, 'MBL-422', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(483, 5, 'MBL-423', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(484, 5, 'MBL-424', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(485, 5, 'MBL-425', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(486, 5, 'MBL-426', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(487, 5, 'MBL-427', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(488, 5, 'MBL-428', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(489, 5, 'MBL-429', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(490, 5, 'MBL-430', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(491, 5, 'MBL-431', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(492, 5, 'MBL-432', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34');
INSERT INTO `parking_slots` (`id`, `area_id`, `slot_code`, `vehicle_type`, `status`, `floor`, `created_at`, `updated_at`) VALUES
(493, 5, 'MBL-433', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(494, 5, 'MBL-434', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(495, 5, 'MBL-435', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(496, 5, 'MBL-436', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(497, 5, 'MBL-437', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(498, 5, 'MBL-438', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(499, 5, 'MBL-439', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(500, 5, 'MBL-440', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(501, 5, 'MBL-441', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(502, 5, 'MBL-442', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(503, 5, 'MBL-443', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(504, 5, 'MBL-444', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(505, 5, 'MBL-445', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(506, 5, 'MBL-446', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(507, 5, 'MBL-447', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(508, 5, 'MBL-448', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(509, 5, 'MBL-449', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(510, 5, 'MBL-450', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(511, 5, 'MBL-451', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(512, 5, 'MBL-452', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(513, 5, 'MBL-453', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(514, 5, 'MBL-454', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(515, 5, 'MBL-455', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(516, 5, 'MBL-456', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(517, 5, 'MBL-457', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(518, 5, 'MBL-458', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(519, 5, 'MBL-459', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(520, 5, 'MBL-460', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(521, 5, 'MBL-461', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(522, 5, 'MBL-462', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(523, 5, 'MBL-463', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(524, 5, 'MBL-464', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(525, 5, 'MBL-465', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(526, 5, 'MBL-466', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(527, 5, 'MBL-467', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(528, 5, 'MBL-468', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(529, 5, 'MBL-469', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(530, 5, 'MBL-470', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(531, 5, 'MBL-471', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(532, 5, 'MBL-472', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(533, 5, 'MBL-473', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(534, 5, 'MBL-474', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(535, 5, 'MBL-475', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(536, 5, 'MBL-476', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(537, 5, 'MBL-477', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(538, 5, 'MBL-478', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(539, 5, 'MBL-479', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(540, 5, 'MBL-480', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(541, 5, 'MBL-481', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(542, 5, 'MBL-482', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(543, 5, 'MBL-483', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(544, 5, 'MBL-484', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(545, 5, 'MBL-485', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(546, 5, 'MBL-486', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(547, 5, 'MBL-487', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(548, 5, 'MBL-488', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(549, 5, 'MBL-489', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(550, 5, 'MBL-490', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(551, 5, 'MBL-491', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(552, 5, 'MBL-492', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(553, 5, 'MBL-493', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(554, 5, 'MBL-494', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(555, 5, 'MBL-495', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(556, 5, 'MBL-496', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(557, 5, 'MBL-497', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(558, 5, 'MBL-498', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(559, 5, 'MBL-499', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(560, 5, 'MBL-500', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(561, 5, 'MBL-501', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(562, 5, 'MBL-502', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(563, 5, 'MBL-503', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(564, 5, 'MBL-504', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(565, 5, 'MBL-505', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(566, 5, 'MBL-506', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(567, 5, 'MBL-507', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(568, 5, 'MBL-508', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(569, 5, 'MBL-509', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(570, 5, 'MBL-510', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(571, 5, 'MBL-511', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(572, 5, 'MBL-512', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(573, 5, 'MBL-513', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(574, 5, 'MBL-514', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(575, 5, 'MBL-515', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(576, 5, 'MBL-516', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(577, 5, 'MBL-517', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(578, 5, 'MBL-518', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(579, 5, 'MBL-519', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(580, 5, 'MBL-520', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(581, 5, 'MBL-521', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(582, 5, 'MBL-522', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(583, 5, 'MBL-523', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(584, 5, 'MBL-524', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(585, 5, 'MBL-525', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(586, 5, 'MBL-526', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(587, 5, 'MBL-527', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(588, 5, 'MBL-528', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(589, 5, 'MBL-529', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(590, 5, 'MBL-530', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(591, 5, 'MBL-531', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(592, 5, 'MBL-532', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(593, 5, 'MBL-533', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(594, 5, 'MBL-534', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(595, 5, 'MBL-535', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(596, 5, 'MBL-536', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(597, 5, 'MBL-537', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(598, 5, 'MBL-538', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(599, 5, 'MBL-539', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(600, 5, 'MBL-540', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(601, 5, 'MBL-541', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(602, 5, 'MBL-542', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(603, 5, 'MBL-543', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(604, 5, 'MBL-544', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(605, 5, 'MBL-545', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(606, 5, 'MBL-546', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(607, 5, 'MBL-547', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(608, 5, 'MBL-548', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(609, 5, 'MBL-549', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(610, 5, 'MBL-550', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(611, 5, 'MBL-551', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(612, 5, 'MBL-552', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(613, 5, 'MBL-553', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(614, 5, 'MBL-554', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(615, 5, 'MBL-555', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(616, 5, 'MBL-556', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(617, 5, 'MBL-557', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(618, 5, 'MBL-558', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(619, 5, 'MBL-559', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(620, 5, 'MBL-560', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(621, 5, 'MBL-561', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(622, 5, 'MBL-562', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(623, 5, 'MBL-563', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(624, 5, 'MBL-564', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(625, 5, 'MBL-565', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(626, 5, 'MBL-566', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(627, 5, 'MBL-567', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(628, 5, 'MBL-568', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(629, 5, 'MBL-569', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(630, 5, 'MBL-570', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(631, 5, 'MBL-571', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(632, 5, 'MBL-572', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(633, 5, 'MBL-573', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(634, 5, 'MBL-574', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(635, 5, 'MBL-575', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(636, 5, 'MBL-576', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(637, 5, 'MBL-577', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(638, 5, 'MBL-578', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(639, 5, 'MBL-579', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(640, 5, 'MBL-580', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(641, 5, 'MBL-581', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(642, 5, 'MBL-582', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(643, 5, 'MBL-583', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(644, 5, 'MBL-584', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(645, 5, 'MBL-585', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(646, 5, 'MBL-586', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(647, 5, 'MBL-587', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(648, 5, 'MBL-588', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(649, 5, 'MBL-589', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(650, 5, 'MBL-590', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(651, 5, 'MBL-591', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(652, 5, 'MBL-592', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(653, 5, 'MBL-593', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(654, 5, 'MBL-594', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(655, 5, 'MBL-595', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(656, 5, 'MBL-596', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(657, 5, 'MBL-597', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(658, 5, 'MBL-598', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(659, 5, 'MBL-599', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(660, 5, 'MBL-600', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(661, 5, 'MBL-601', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(662, 5, 'MBL-602', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(663, 5, 'MBL-603', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(664, 5, 'MBL-604', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(665, 5, 'MBL-605', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:34', '2026-05-13 08:26:34'),
(666, 5, 'MBL-606', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(667, 5, 'MBL-607', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(668, 5, 'MBL-608', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(669, 5, 'MBL-609', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(670, 5, 'MBL-610', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(671, 5, 'MBL-611', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(672, 5, 'MBL-612', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(673, 5, 'MBL-613', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(674, 5, 'MBL-614', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(675, 5, 'MBL-615', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(676, 5, 'MBL-616', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(677, 5, 'MBL-617', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(678, 5, 'MBL-618', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(679, 5, 'MBL-619', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(680, 5, 'MBL-620', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(681, 5, 'MBL-621', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(682, 5, 'MBL-622', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(683, 5, 'MBL-623', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(684, 5, 'MBL-624', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(685, 5, 'MBL-625', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(686, 5, 'MBL-626', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(687, 5, 'MBL-627', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(688, 5, 'MBL-628', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(689, 5, 'MBL-629', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(690, 5, 'MBL-630', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(691, 5, 'MBL-631', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(692, 5, 'MBL-632', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(693, 5, 'MBL-633', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(694, 5, 'MBL-634', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(695, 5, 'MBL-635', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(696, 5, 'MBL-636', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(697, 5, 'MBL-637', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(698, 5, 'MBL-638', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(699, 5, 'MBL-639', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(700, 5, 'MBL-640', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(701, 5, 'MBL-641', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(702, 5, 'MBL-642', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(703, 5, 'MBL-643', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(704, 5, 'MBL-644', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(705, 5, 'MBL-645', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(706, 5, 'MBL-646', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(707, 5, 'MBL-647', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(708, 5, 'MBL-648', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(709, 5, 'MBL-649', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(710, 5, 'MBL-650', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(711, 5, 'MBL-651', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(712, 5, 'MBL-652', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(713, 5, 'MBL-653', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(714, 5, 'MBL-654', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(715, 5, 'MBL-655', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(716, 5, 'MBL-656', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(717, 5, 'MBL-657', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(718, 5, 'MBL-658', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(719, 5, 'MBL-659', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(720, 5, 'MBL-660', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(721, 5, 'MBL-661', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(722, 5, 'MBL-662', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(723, 5, 'MBL-663', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(724, 5, 'MBL-664', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(725, 5, 'MBL-665', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(726, 5, 'MBL-666', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(727, 5, 'MBL-667', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(728, 5, 'MBL-668', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(729, 5, 'MBL-669', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(730, 5, 'MBL-670', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(731, 5, 'MBL-671', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(732, 5, 'MBL-672', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(733, 5, 'MBL-673', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(734, 5, 'MBL-674', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(735, 5, 'MBL-675', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(736, 5, 'MBL-676', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(737, 5, 'MBL-677', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(738, 5, 'MBL-678', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(739, 5, 'MBL-679', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(740, 5, 'MBL-680', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(741, 5, 'MBL-681', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(742, 5, 'MBL-682', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(743, 5, 'MBL-683', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(744, 5, 'MBL-684', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(745, 5, 'MBL-685', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(746, 5, 'MBL-686', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(747, 5, 'MBL-687', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(748, 5, 'MBL-688', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(749, 5, 'MBL-689', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(750, 5, 'MBL-690', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(751, 5, 'MBL-691', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(752, 5, 'MBL-692', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(753, 5, 'MBL-693', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(754, 5, 'MBL-694', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(755, 5, 'MBL-695', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(756, 5, 'MBL-696', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(757, 5, 'MBL-697', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(758, 5, 'MBL-698', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(759, 5, 'MBL-699', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(760, 5, 'MBL-700', 'mobil', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(761, 5, 'MTR-701', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(762, 5, 'MTR-702', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(763, 5, 'MTR-703', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(764, 5, 'MTR-704', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(765, 5, 'MTR-705', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(766, 5, 'MTR-706', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(767, 5, 'MTR-707', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(768, 5, 'MTR-708', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(769, 5, 'MTR-709', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(770, 5, 'MTR-710', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(771, 5, 'MTR-711', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(772, 5, 'MTR-712', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(773, 5, 'MTR-713', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(774, 5, 'MTR-714', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(775, 5, 'MTR-715', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(776, 5, 'MTR-716', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(777, 5, 'MTR-717', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(778, 5, 'MTR-718', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(779, 5, 'MTR-719', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(780, 5, 'MTR-720', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(781, 5, 'MTR-721', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(782, 5, 'MTR-722', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(783, 5, 'MTR-723', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(784, 5, 'MTR-724', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(785, 5, 'MTR-725', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(786, 5, 'MTR-726', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(787, 5, 'MTR-727', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(788, 5, 'MTR-728', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(789, 5, 'MTR-729', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(790, 5, 'MTR-730', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(791, 5, 'MTR-731', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(792, 5, 'MTR-732', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(793, 5, 'MTR-733', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(794, 5, 'MTR-734', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(795, 5, 'MTR-735', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(796, 5, 'MTR-736', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(797, 5, 'MTR-737', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(798, 5, 'MTR-738', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(799, 5, 'MTR-739', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(800, 5, 'MTR-740', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(801, 5, 'MTR-741', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(802, 5, 'MTR-742', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(803, 5, 'MTR-743', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(804, 5, 'MTR-744', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(805, 5, 'MTR-745', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(806, 5, 'MTR-746', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(807, 5, 'MTR-747', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(808, 5, 'MTR-748', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(809, 5, 'MTR-749', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(810, 5, 'MTR-750', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(811, 5, 'MTR-751', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(812, 5, 'MTR-752', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(813, 5, 'MTR-753', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(814, 5, 'MTR-754', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(815, 5, 'MTR-755', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(816, 5, 'MTR-756', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(817, 5, 'MTR-757', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(818, 5, 'MTR-758', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(819, 5, 'MTR-759', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(820, 5, 'MTR-760', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(821, 5, 'MTR-761', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(822, 5, 'MTR-762', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(823, 5, 'MTR-763', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(824, 5, 'MTR-764', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(825, 5, 'MTR-765', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(826, 5, 'MTR-766', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(827, 5, 'MTR-767', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(828, 5, 'MTR-768', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(829, 5, 'MTR-769', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(830, 5, 'MTR-770', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(831, 5, 'MTR-771', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(832, 5, 'MTR-772', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(833, 5, 'MTR-773', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(834, 5, 'MTR-774', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(835, 5, 'MTR-775', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(836, 5, 'MTR-776', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(837, 5, 'MTR-777', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(838, 5, 'MTR-778', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(839, 5, 'MTR-779', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(840, 5, 'MTR-780', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(841, 5, 'MTR-781', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(842, 5, 'MTR-782', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(843, 5, 'MTR-783', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(844, 5, 'MTR-784', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(845, 5, 'MTR-785', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(846, 5, 'MTR-786', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(847, 5, 'MTR-787', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(848, 5, 'MTR-788', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(849, 5, 'MTR-789', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(850, 5, 'MTR-790', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(851, 5, 'MTR-791', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(852, 5, 'MTR-792', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(853, 5, 'MTR-793', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(854, 5, 'MTR-794', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(855, 5, 'MTR-795', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(856, 5, 'MTR-796', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(857, 5, 'MTR-797', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(858, 5, 'MTR-798', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(859, 5, 'MTR-799', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(860, 5, 'MTR-800', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(861, 5, 'MTR-801', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(862, 5, 'MTR-802', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(863, 5, 'MTR-803', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(864, 5, 'MTR-804', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(865, 5, 'MTR-805', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(866, 5, 'MTR-806', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(867, 5, 'MTR-807', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(868, 5, 'MTR-808', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(869, 5, 'MTR-809', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(870, 5, 'MTR-810', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(871, 5, 'MTR-811', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(872, 5, 'MTR-812', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(873, 5, 'MTR-813', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(874, 5, 'MTR-814', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(875, 5, 'MTR-815', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(876, 5, 'MTR-816', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(877, 5, 'MTR-817', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(878, 5, 'MTR-818', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(879, 5, 'MTR-819', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(880, 5, 'MTR-820', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(881, 5, 'MTR-821', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(882, 5, 'MTR-822', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:35', '2026-05-13 08:26:35'),
(883, 5, 'MTR-823', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(884, 5, 'MTR-824', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(885, 5, 'MTR-825', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(886, 5, 'MTR-826', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(887, 5, 'MTR-827', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(888, 5, 'MTR-828', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(889, 5, 'MTR-829', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(890, 5, 'MTR-830', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(891, 5, 'MTR-831', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(892, 5, 'MTR-832', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(893, 5, 'MTR-833', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(894, 5, 'MTR-834', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(895, 5, 'MTR-835', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(896, 5, 'MTR-836', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(897, 5, 'MTR-837', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(898, 5, 'MTR-838', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(899, 5, 'MTR-839', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(900, 5, 'MTR-840', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(901, 5, 'MTR-841', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(902, 5, 'MTR-842', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(903, 5, 'MTR-843', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(904, 5, 'MTR-844', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(905, 5, 'MTR-845', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(906, 5, 'MTR-846', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(907, 5, 'MTR-847', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(908, 5, 'MTR-848', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(909, 5, 'MTR-849', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(910, 5, 'MTR-850', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(911, 5, 'MTR-851', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(912, 5, 'MTR-852', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(913, 5, 'MTR-853', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(914, 5, 'MTR-854', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(915, 5, 'MTR-855', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(916, 5, 'MTR-856', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(917, 5, 'MTR-857', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(918, 5, 'MTR-858', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(919, 5, 'MTR-859', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(920, 5, 'MTR-860', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(921, 5, 'MTR-861', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(922, 5, 'MTR-862', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(923, 5, 'MTR-863', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(924, 5, 'MTR-864', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(925, 5, 'MTR-865', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(926, 5, 'MTR-866', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(927, 5, 'MTR-867', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(928, 5, 'MTR-868', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(929, 5, 'MTR-869', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(930, 5, 'MTR-870', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(931, 5, 'MTR-871', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(932, 5, 'MTR-872', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(933, 5, 'MTR-873', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(934, 5, 'MTR-874', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(935, 5, 'MTR-875', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(936, 5, 'MTR-876', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(937, 5, 'MTR-877', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(938, 5, 'MTR-878', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(939, 5, 'MTR-879', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(940, 5, 'MTR-880', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(941, 5, 'MTR-881', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(942, 5, 'MTR-882', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(943, 5, 'MTR-883', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(944, 5, 'MTR-884', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(945, 5, 'MTR-885', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(946, 5, 'MTR-886', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(947, 5, 'MTR-887', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(948, 5, 'MTR-888', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(949, 5, 'MTR-889', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(950, 5, 'MTR-890', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(951, 5, 'MTR-891', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(952, 5, 'MTR-892', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(953, 5, 'MTR-893', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(954, 5, 'MTR-894', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(955, 5, 'MTR-895', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(956, 5, 'MTR-896', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(957, 5, 'MTR-897', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(958, 5, 'MTR-898', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(959, 5, 'MTR-899', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(960, 5, 'MTR-900', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(961, 5, 'MTR-901', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(962, 5, 'MTR-902', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(963, 5, 'MTR-903', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(964, 5, 'MTR-904', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(965, 5, 'MTR-905', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(966, 5, 'MTR-906', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(967, 5, 'MTR-907', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(968, 5, 'MTR-908', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(969, 5, 'MTR-909', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(970, 5, 'MTR-910', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(971, 5, 'MTR-911', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(972, 5, 'MTR-912', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(973, 5, 'MTR-913', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(974, 5, 'MTR-914', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(975, 5, 'MTR-915', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(976, 5, 'MTR-916', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(977, 5, 'MTR-917', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(978, 5, 'MTR-918', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(979, 5, 'MTR-919', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(980, 5, 'MTR-920', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36');
INSERT INTO `parking_slots` (`id`, `area_id`, `slot_code`, `vehicle_type`, `status`, `floor`, `created_at`, `updated_at`) VALUES
(981, 5, 'MTR-921', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(982, 5, 'MTR-922', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(983, 5, 'MTR-923', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(984, 5, 'MTR-924', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(985, 5, 'MTR-925', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(986, 5, 'MTR-926', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(987, 5, 'MTR-927', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(988, 5, 'MTR-928', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(989, 5, 'MTR-929', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(990, 5, 'MTR-930', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(991, 5, 'MTR-931', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(992, 5, 'MTR-932', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(993, 5, 'MTR-933', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(994, 5, 'MTR-934', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(995, 5, 'MTR-935', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(996, 5, 'MTR-936', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(997, 5, 'MTR-937', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(998, 5, 'MTR-938', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(999, 5, 'MTR-939', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1000, 5, 'MTR-940', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1001, 5, 'MTR-941', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1002, 5, 'MTR-942', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1003, 5, 'MTR-943', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1004, 5, 'MTR-944', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1005, 5, 'MTR-945', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1006, 5, 'MTR-946', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1007, 5, 'MTR-947', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1008, 5, 'MTR-948', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1009, 5, 'MTR-949', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1010, 5, 'MTR-950', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1011, 5, 'MTR-951', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1012, 5, 'MTR-952', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1013, 5, 'MTR-953', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1014, 5, 'MTR-954', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1015, 5, 'MTR-955', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1016, 5, 'MTR-956', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1017, 5, 'MTR-957', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1018, 5, 'MTR-958', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1019, 5, 'MTR-959', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1020, 5, 'MTR-960', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1021, 5, 'MTR-961', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1022, 5, 'MTR-962', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1023, 5, 'MTR-963', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1024, 5, 'MTR-964', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1025, 5, 'MTR-965', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1026, 5, 'MTR-966', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1027, 5, 'MTR-967', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1028, 5, 'MTR-968', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1029, 5, 'MTR-969', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1030, 5, 'MTR-970', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1031, 5, 'MTR-971', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1032, 5, 'MTR-972', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1033, 5, 'MTR-973', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1034, 5, 'MTR-974', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1035, 5, 'MTR-975', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1036, 5, 'MTR-976', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1037, 5, 'MTR-977', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1038, 5, 'MTR-978', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1039, 5, 'MTR-979', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1040, 5, 'MTR-980', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1041, 5, 'MTR-981', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1042, 5, 'MTR-982', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1043, 5, 'MTR-983', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1044, 5, 'MTR-984', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1045, 5, 'MTR-985', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1046, 5, 'MTR-986', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1047, 5, 'MTR-987', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1048, 5, 'MTR-988', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1049, 5, 'MTR-989', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1050, 5, 'MTR-990', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1051, 5, 'MTR-991', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1052, 5, 'MTR-992', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1053, 5, 'MTR-993', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1054, 5, 'MTR-994', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1055, 5, 'MTR-995', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1056, 5, 'MTR-996', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1057, 5, 'MTR-997', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1058, 5, 'MTR-998', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1059, 5, 'MTR-999', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36'),
(1060, 5, 'MTR-1000', 'motor', 'tersedia', 'Lantai Utama', '2026-05-13 08:26:36', '2026-05-13 08:26:36');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reservations`
--

CREATE TABLE `reservations` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `slot_id` bigint UNSIGNED NOT NULL,
  `booking_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `plate_number` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `vehicle_type` enum('motor','mobil') COLLATE utf8mb4_unicode_ci NOT NULL,
  `check_in_time` datetime NOT NULL,
  `check_out_time` datetime NOT NULL,
  `actual_check_in` datetime DEFAULT NULL,
  `actual_check_out` datetime DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `total_cost` int DEFAULT NULL,
  `qr_code_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reservations`
--

INSERT INTO `reservations` (`id`, `user_id`, `slot_id`, `booking_code`, `plate_number`, `vehicle_type`, `check_in_time`, `check_out_time`, `actual_check_in`, `actual_check_out`, `status`, `total_cost`, `qr_code_path`, `created_at`, `updated_at`) VALUES
(1, 11, 48, 'BKG-5PUWX1', 'R 3037 AB', 'mobil', '2026-05-13 16:32:20', '2026-05-13 17:32:20', NULL, NULL, 'cancelled', NULL, NULL, '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(2, 8, 52, 'BKG-8ZR5OT', 'R 1765 AB', 'mobil', '2026-05-13 11:32:20', '2026-05-13 16:32:20', NULL, NULL, 'cancelled', NULL, NULL, '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(3, 10, 22, 'BKG-RWVMNO', 'R 2616 AB', 'mobil', '2026-05-14 11:32:20', '2026-05-14 13:32:20', NULL, NULL, 'pending', NULL, NULL, '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(4, 12, 4, 'BKG-AAHZHN', 'R 9469 AB', 'mobil', '2026-05-13 09:32:20', '2026-05-13 11:32:20', NULL, NULL, 'cancelled', NULL, NULL, '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(5, 9, 31, 'BKG-NUG6SM', 'R 8398 AB', 'mobil', '2026-05-13 22:32:20', '2026-05-14 01:32:20', NULL, NULL, 'cancelled', NULL, NULL, '2026-05-13 07:32:20', '2026-06-13 03:37:38'),
(6, 6, 13, 'BKG-YHFXNZ', 'R 1627 AB', 'mobil', '2026-05-13 02:32:20', '2026-05-13 03:32:20', '2026-05-13 02:32:20', NULL, 'active', NULL, NULL, '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(7, 9, 6, 'BKG-OZGMWA', 'R 8398 AB', 'mobil', '2026-05-14 06:32:20', '2026-05-14 09:32:20', '2026-05-14 06:32:20', '2026-05-14 09:32:20', 'completed', 15000, NULL, '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(8, 11, 20, 'BKG-YEBQFR', 'R 3037 AB', 'motor', '2026-05-12 20:32:20', '2026-05-13 00:32:20', '2026-05-12 20:32:20', '2026-05-13 00:32:20', 'completed', 12000, NULL, '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(9, 13, 60, 'BKG-MO3U7H', 'R 6680 AB', 'motor', '2026-05-14 09:32:20', '2026-05-14 11:32:20', '2026-05-14 09:32:20', NULL, 'active', NULL, NULL, '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(10, 12, 20, 'BKG-096OLT', 'R 9469 AB', 'motor', '2026-05-12 14:32:20', '2026-05-12 19:32:20', NULL, NULL, 'pending', NULL, NULL, '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(11, 7, 36, 'BKG-O6WNIK', 'R 8500 AB', 'motor', '2026-05-13 06:32:20', '2026-05-13 08:32:20', '2026-05-13 06:32:20', '2026-05-13 08:32:20', 'completed', 6000, NULL, '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(12, 10, 42, 'BKG-CNZF7M', 'R 2616 AB', 'mobil', '2026-05-14 09:32:20', '2026-05-14 11:32:20', NULL, NULL, 'pending', NULL, NULL, '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(13, 11, 30, 'BKG-YJCVNL', 'R 3037 AB', 'mobil', '2026-05-12 14:32:20', '2026-05-12 17:32:20', NULL, NULL, 'cancelled', NULL, NULL, '2026-05-13 07:32:20', '2026-06-13 03:37:38'),
(14, 9, 10, 'BKG-QBORNH', 'R 8398 AB', 'mobil', '2026-05-13 00:32:20', '2026-05-13 05:32:20', NULL, NULL, 'cancelled', NULL, NULL, '2026-05-13 07:32:20', '2026-06-13 03:37:38'),
(15, 7, 30, 'BKG-WBVFNO', 'R 8500 AB', 'mobil', '2026-05-13 00:32:20', '2026-05-13 05:32:20', NULL, NULL, 'cancelled', NULL, NULL, '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(16, 12, 51, 'BKG-XIDGKS', 'R 9469 AB', 'mobil', '2026-05-14 00:32:20', '2026-05-14 02:32:20', '2026-05-14 00:32:20', NULL, 'active', NULL, NULL, '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(17, 8, 22, 'BKG-PMEW88', 'R 1765 AB', 'mobil', '2026-05-13 09:32:20', '2026-05-13 10:32:20', '2026-05-13 09:32:20', '2026-05-13 10:32:20', 'completed', 5000, NULL, '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(18, 11, 58, 'BKG-BVPJ2H', 'R 3037 AB', 'motor', '2026-05-13 01:32:20', '2026-05-13 05:32:20', NULL, NULL, 'cancelled', NULL, NULL, '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(19, 12, 52, 'BKG-VVON4J', 'R 9469 AB', 'mobil', '2026-05-14 13:32:20', '2026-05-14 14:32:20', '2026-05-14 13:32:20', NULL, 'active', NULL, NULL, '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(20, 5, 43, 'BKG-MFXJ3G', 'R 4324 AB', 'mobil', '2026-05-14 09:32:20', '2026-05-14 14:32:20', NULL, NULL, 'cancelled', NULL, NULL, '2026-05-13 07:32:20', '2026-06-13 03:37:39'),
(21, 13, 28, 'BKG-KQYD4U', 'R 6680 AB', 'mobil', '2026-05-13 00:32:20', '2026-05-13 02:32:20', '2026-05-13 00:32:20', '2026-05-13 02:32:20', 'completed', 10000, NULL, '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(22, 13, 29, 'BKG-PBVILU', 'R 6680 AB', 'mobil', '2026-05-14 07:32:20', '2026-05-14 09:32:20', '2026-05-14 07:32:20', '2026-05-14 09:32:20', 'completed', 10000, NULL, '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(23, 8, 59, 'BKG-YJSRHR', 'R 1765 AB', 'motor', '2026-05-12 14:32:20', '2026-05-12 18:32:20', NULL, NULL, 'cancelled', NULL, NULL, '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(24, 13, 19, 'BKG-PBUOWO', 'R 6680 AB', 'motor', '2026-05-13 02:32:20', '2026-05-13 06:32:20', NULL, NULL, 'pending', NULL, NULL, '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(25, 7, 22, 'BKG-CUZD2A', 'R 8500 AB', 'mobil', '2026-05-14 02:32:20', '2026-05-14 05:32:20', NULL, NULL, 'cancelled', NULL, NULL, '2026-05-13 07:32:20', '2026-06-13 03:37:39'),
(26, 10, 23, 'BKG-1G2HKM', 'R 2616 AB', 'mobil', '2026-05-14 09:32:20', '2026-05-14 11:32:20', NULL, NULL, 'cancelled', NULL, NULL, '2026-05-13 07:32:20', '2026-06-13 03:37:39'),
(27, 10, 40, 'BKG-YOPNGI', 'R 2616 AB', 'motor', '2026-05-12 14:32:20', '2026-05-12 19:32:20', NULL, NULL, 'cancelled', NULL, NULL, '2026-05-13 07:32:20', '2026-06-13 03:37:39'),
(28, 5, 16, 'BKG-LYPXCX', 'R 4324 AB', 'motor', '2026-05-12 19:32:20', '2026-05-12 23:32:20', '2026-05-12 19:32:20', '2026-05-12 23:32:20', 'completed', 12000, NULL, '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(29, 12, 8, 'BKG-5PSJPN', 'R 9469 AB', 'mobil', '2026-05-13 18:32:20', '2026-05-13 21:32:20', NULL, NULL, 'cancelled', NULL, NULL, '2026-05-13 07:32:20', '2026-06-13 03:37:39'),
(30, 5, 24, 'BKG-RILRRW', 'R 4324 AB', 'mobil', '2026-05-12 19:32:20', '2026-05-13 00:32:20', NULL, NULL, 'cancelled', NULL, NULL, '2026-05-13 07:32:20', '2026-05-13 07:32:20'),
(31, 5, 57, 'BKG-L5HZ0BY7', 'R 1FQ 2Q', 'motor', '2026-05-22 22:34:00', '2026-05-23 03:34:00', '2026-05-13 14:47:41', '2026-05-13 14:48:06', 'completed', 3000, 'qrcodes/BKG-L5HZ0BY7.svg', '2026-05-13 07:38:16', '2026-05-13 07:48:06'),
(32, 6, 22, 'BKG-E5XIGNDL', 'R 1627 AB', 'mobil', '2026-05-13 22:00:00', '2026-05-14 22:00:00', '2026-05-13 15:01:01', '2026-05-13 15:01:25', 'completed', 5000, 'qrcodes/BKG-E5XIGNDL.svg', '2026-05-13 08:00:47', '2026-05-13 08:01:25'),
(33, 5, 65, 'BKG-M2EX5QX3', 'R 4324 AB', 'mobil', '2026-05-13 22:28:00', '2026-05-13 23:28:00', '2026-05-13 15:34:52', '2026-05-13 15:35:02', 'completed', 5000, 'qrcodes/BKG-M2EX5QX3.svg', '2026-05-13 08:28:44', '2026-05-13 08:35:02'),
(34, 5, 2, 'BKG-WWEBBK25', 'R 4324 AB', 'mobil', '2026-06-13 16:30:00', '2026-06-13 17:30:00', NULL, NULL, 'cancelled', 5000, 'qrcodes/BKG-WWEBBK25.svg', '2026-06-13 02:30:13', '2026-06-13 03:37:39'),
(35, 5, 3, 'BKG-ALMALZXV', 'R 4324 AB', 'mobil', '2026-06-13 16:42:00', '2026-06-13 17:42:00', NULL, NULL, 'cancelled', 5000, 'qrcodes/BKG-ALMALZXV.svg', '2026-06-13 02:42:46', '2026-06-13 03:37:39'),
(36, 5, 4, 'BKG-FKTWW8QT', 'R 4324 AB', 'mobil', '2026-06-13 16:46:00', '2026-06-13 17:46:00', NULL, NULL, 'cancelled', 5000, 'qrcodes/BKG-FKTWW8QT.svg', '2026-06-13 02:46:25', '2026-06-13 03:37:39'),
(37, 5, 5, 'BKG-BKPKJNPJ', 'R 4324 AB', 'mobil', '2026-06-13 16:52:00', '2026-06-13 17:52:00', NULL, NULL, 'cancelled', 5000, 'qrcodes/BKG-BKPKJNPJ.svg', '2026-06-13 02:52:48', '2026-06-13 03:37:39'),
(38, 5, 19, 'BKG-PNKVBJMV', 'R 4324 AB', 'motor', '2026-06-13 16:53:00', '2026-06-13 17:53:00', NULL, NULL, 'cancelled', 3000, 'qrcodes/BKG-PNKVBJMV.svg', '2026-06-13 02:53:36', '2026-06-13 03:37:39'),
(39, 5, 43, 'BKG-ZJINQDPN', 'R 4324 AB', 'mobil', '2026-06-13 17:28:00', '2026-06-13 18:28:00', '2026-06-13 10:31:37', NULL, 'active', 5000, 'qrcodes/BKG-ZJINQDPN.svg', '2026-06-13 03:28:26', '2026-06-13 03:31:37'),
(40, 5, 1, 'BKG-E3VYKSNC', 'R 4324 AB', 'mobil', '2026-06-13 17:37:00', '2026-06-13 18:37:00', '2026-06-13 10:43:53', NULL, 'active', 5000, 'qrcodes/BKG-E3VYKSNC.svg', '2026-06-13 03:38:08', '2026-06-13 03:43:53'),
(41, 5, 2, 'BKG-U5X157IW', 'R 4324 AB', 'mobil', '2026-06-13 20:16:00', '2026-06-13 22:16:00', '2026-06-13 11:19:51', '2026-06-13 11:23:21', 'completed', 5000, 'qrcodes/BKG-U5X157IW.svg', '2026-06-13 04:16:33', '2026-06-13 04:23:21'),
(42, 5, 24, 'BKG-LRXOUFPR', 'R 4324 AB', 'mobil', '2026-06-14 15:35:00', '2026-06-14 16:35:00', NULL, NULL, 'cancelled', 5000, 'qrcodes/BKG-LRXOUFPR.svg', '2026-06-14 01:36:01', '2026-06-23 23:46:24'),
(43, 5, 2, 'BKG-TPTLI9IH', 'R 4324 AB', 'mobil', '2026-06-15 14:04:00', '2026-06-15 15:04:00', NULL, NULL, 'cancelled', 5000, 'qrcodes/BKG-TPTLI9IH.svg', '2026-06-15 00:04:20', '2026-06-23 23:46:18'),
(44, 5, 3, 'BKG-LEA2WKQ5', 'R 4324 AB', 'mobil', '2026-06-15 14:45:00', '2026-06-15 15:45:00', '2026-06-15 07:48:12', '2026-06-15 07:48:31', 'completed', 5000, 'qrcodes/BKG-LEA2WKQ5.svg', '2026-06-15 00:45:30', '2026-06-15 00:48:31'),
(45, 5, 2, 'BKG-8ORV6JON', 'R 4324 AB', 'mobil', '2026-06-24 14:22:00', '2026-06-24 15:22:00', NULL, NULL, 'confirmed', 5000, 'qrcodes/BKG-8ORV6JON.svg', '2026-06-24 00:22:31', '2026-06-24 00:22:31'),
(46, 5, 4, 'BKG-9QTVZCIC', 'R 4324 AB', 'mobil', '2026-06-24 14:22:00', '2026-06-24 15:22:00', '2026-06-24 07:25:34', '2026-06-24 07:25:53', 'completed', 5000, 'qrcodes/BKG-9QTVZCIC.svg', '2026-06-24 00:22:40', '2026-06-24 00:25:53');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('fOZRU1Qbml7yhSuZ4wF0cTk9Rp2n6eX78SYcJSrt', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiOFcxYVhsRmFENUM3SGxkZ3FaOFl2dVluNjZJUEdlMEd6Y0pTdGFiMSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1782284805),
('XUzMbi0crCF951WHmpfZu811WbH3dZId8Rr2Zyu1', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiUEhqRFFPcTRncVdsMFNLTXg1NmR3WkFKY1dGZUtYZlNVMU5NQ3FvUCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9sb2dzIjt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTt9', 1782286047);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','petugas','user') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_kendaraan` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `profile_photo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status_aktif` tinyint(1) NOT NULL DEFAULT '1',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `phone`, `no_kendaraan`, `profile_photo`, `status_aktif`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin', 'admin@parkease.com', NULL, '$2y$12$lnRF/eFO7cudrfuWhkyxquiqQOtT8cO.UpHLAR/9c/kngN64yk8O6', 'admin', NULL, NULL, NULL, 1, NULL, '2026-05-13 07:32:12', '2026-05-13 07:32:12'),
(2, 'Petugas 1', 'petugas1@parkease.com', NULL, '$2y$12$LBkUyMFBEFByZi4Lp5L7bOEvbiJldcwPZUAMriKLrREMnxlVwO43e', 'petugas', NULL, NULL, NULL, 1, NULL, '2026-05-13 07:32:13', '2026-05-13 07:32:13'),
(3, 'Petugas 2', 'petugas2@parkease.com', NULL, '$2y$12$5aFqczqWjLbf/cd/n5fw.OZWdTgyRVlJyMFfvGAfV3uOD020pu.IG', 'petugas', NULL, NULL, NULL, 1, NULL, '2026-05-13 07:32:13', '2026-05-13 07:32:13'),
(4, 'Petugas 3', 'petugas3@parkease.com', NULL, '$2y$12$iFA85s2IpN1R5vZ21q5ZdOsxmjh24r6EtipURiiHoMxMKxb3SW7J2', 'petugas', NULL, NULL, NULL, 1, NULL, '2026-05-13 07:32:14', '2026-05-13 07:32:14'),
(5, 'Azizi', 'user1@parkease.com', NULL, '$2y$12$OzyYmaqFnEaQtWQEodZ9TOU83jf8NmLyLYXo5XKqb8tAgEnomYHmG', 'user', '0888888889', 'R 4324 AB', 'profiles/m11DAs1p0E4WoNKFyJZCZDL2Zsz7LpZ0gC1zRxN1.jpg', 1, NULL, '2026-05-13 07:32:15', '2026-06-13 02:30:00'),
(6, 'User Driver 2', 'user2@parkease.com', NULL, '$2y$12$g3y6ce2A8B.oEZcKr3hiC.lRI..KZ55dBpUDSHuyXeaL6KmPL2EUi', 'user', NULL, 'R 1627 AB', NULL, 1, NULL, '2026-05-13 07:32:15', '2026-05-13 07:32:15'),
(7, 'User Driver 3', 'user3@parkease.com', NULL, '$2y$12$eam/BSrZ2C/u3QYQTsSVbuZGmVOudTurOzqhrmtrTrFBly65fGzA2', 'user', NULL, 'R 8500 AB', NULL, 1, NULL, '2026-05-13 07:32:16', '2026-05-13 07:32:16'),
(8, 'User Driver 4', 'user4@parkease.com', NULL, '$2y$12$lwtVVMCTezPpWyrTVZbPi.B4fD/6mBy/NrcxN9LPix6yVDOVbatWK', 'user', NULL, 'R 1765 AB', NULL, 1, NULL, '2026-05-13 07:32:16', '2026-05-13 07:32:16'),
(9, 'User Driver 5', 'user5@parkease.com', NULL, '$2y$12$BJlq4WrnnvEz0U8.e3Pt2uPoFDAY2t1FC5hxJEkW7vok0U//sa2Da', 'user', NULL, 'R 8398 AB', NULL, 1, NULL, '2026-05-13 07:32:17', '2026-05-13 07:32:17'),
(10, 'User Driver 6', 'user6@parkease.com', NULL, '$2y$12$8Bu52cwURsU5b.bp8NAyme2o22B15IATU73tB7wY2zQttXKbvq9Be', 'user', NULL, 'R 2616 AB', NULL, 1, NULL, '2026-05-13 07:32:17', '2026-05-13 07:32:17'),
(11, 'User Driver 7', 'user7@parkease.com', NULL, '$2y$12$qH7irEy/90QwNxkMDm7GnucGXivTK.QfRJwi8r.Ot/c0/VwpYCb8e', 'user', NULL, 'R 3037 AB', NULL, 1, NULL, '2026-05-13 07:32:18', '2026-05-13 07:32:18'),
(12, 'User Driver 8', 'user8@parkease.com', NULL, '$2y$12$kTdI5zE5KdnpQgOFZ.glxetdn7jVDRf4NMA9zXtdgGdgJpUYpRo4O', 'user', NULL, 'R 9469 AB', NULL, 1, NULL, '2026-05-13 07:32:18', '2026-05-13 07:32:18'),
(13, 'User Driver 9', 'user9@parkease.com', NULL, '$2y$12$FxWf3WlLztZ6AmGN37.0je2wi2rJs7h6UnMmrUOtI4YQarv1T/CRG', 'user', NULL, 'R 6680 AB', NULL, 1, NULL, '2026-05-13 07:32:19', '2026-05-13 07:32:19'),
(14, 'User Driver 10', 'user10@parkease.com', NULL, '$2y$12$pfzsP0tEwx0ldWCSg4zxkeCwYY5OzwTqLh6mGSiQ0jh8Ycf1o1duC', 'user', NULL, 'R 1590 AB', NULL, 1, NULL, '2026-05-13 07:32:19', '2026-05-13 07:32:19');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `activity_logs_reservation_id_foreign` (`reservation_id`),
  ADD KEY `activity_logs_petugas_id_foreign` (`petugas_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `parking_areas`
--
ALTER TABLE `parking_areas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `parking_slots`
--
ALTER TABLE `parking_slots`
  ADD PRIMARY KEY (`id`),
  ADD KEY `parking_slots_area_id_foreign` (`area_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `reservations`
--
ALTER TABLE `reservations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `reservations_booking_code_unique` (`booking_code`),
  ADD KEY `reservations_user_id_foreign` (`user_id`),
  ADD KEY `reservations_slot_id_foreign` (`slot_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `parking_areas`
--
ALTER TABLE `parking_areas`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `parking_slots`
--
ALTER TABLE `parking_slots`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1061;

--
-- AUTO_INCREMENT for table `reservations`
--
ALTER TABLE `reservations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_petugas_id_foreign` FOREIGN KEY (`petugas_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `activity_logs_reservation_id_foreign` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `parking_slots`
--
ALTER TABLE `parking_slots`
  ADD CONSTRAINT `parking_slots_area_id_foreign` FOREIGN KEY (`area_id`) REFERENCES `parking_areas` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reservations`
--
ALTER TABLE `reservations`
  ADD CONSTRAINT `reservations_slot_id_foreign` FOREIGN KEY (`slot_id`) REFERENCES `parking_slots` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reservations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
