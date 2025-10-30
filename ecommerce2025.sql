-- -------------------------------------------------------------
-- TablePlus 6.6.8(632)
--
-- https://tableplus.com/
--
-- Database: ecommerce2025
-- Generation Time: 2025-10-13 16:25:14.2980
-- -------------------------------------------------------------


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


DROP TABLE IF EXISTS `cache`;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `categories`;
CREATE TABLE `categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `coupons`;
CREATE TABLE `coupons` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned DEFAULT NULL,
  `code` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `type` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `value` decimal(10,2) NOT NULL,
  `min_order_value` decimal(12,2) DEFAULT NULL,
  `max_discount_value` decimal(12,2) DEFAULT NULL,
  `max_uses` int unsigned DEFAULT NULL,
  `used` int unsigned DEFAULT '0',
  `expires_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`),
  KEY `fk_coupons_user_id` (`user_id`),
  CONSTRAINT `fk_coupons_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `job_batches`;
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
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `jobs`;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `order_items`;
CREATE TABLE `order_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint unsigned NOT NULL,
  `product_id` bigint unsigned NOT NULL,
  `quantity` int NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_items_order_id_foreign` (`order_id`),
  KEY `order_items_product_id_foreign` (`product_id`),
  CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=75 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'processing',
  `payment_method` enum('COD','online') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'COD',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `shipping_status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'not_shipped',
  `order_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_price` decimal(15,2) NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `orders_user_id_foreign` (`user_id`),
  CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=68 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `products`;
CREATE TABLE `products` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `quantity` int NOT NULL DEFAULT '0',
  `price` decimal(12,2) NOT NULL,
  `features` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `products_category_id_foreign` (`category_id`),
  CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `sessions`;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `subscribers`;
CREATE TABLE `subscribers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  `points` int DEFAULT '0',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `wishlists`;
CREATE TABLE `wishlists` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `product_id` bigint unsigned NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `wishlists_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `wishlists_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'DIOR', '2025-09-08 06:45:07', '2025-09-08 06:45:07'),
(2, 'Túi xách công sở', '2025-09-15 08:42:06', '2025-09-15 08:42:06'),
(3, 'Túi đeo chéo', '2025-09-15 08:42:06', '2025-09-15 08:42:06'),
(4, 'Túi xách tay', '2025-09-15 08:42:06', '2025-09-15 08:42:06'),
(5, 'Túi tote', '2025-09-15 08:42:06', '2025-09-15 08:42:06'),
(6, 'Túi clutch', '2025-09-15 08:42:06', '2025-09-15 08:42:06');

INSERT INTO `coupons` (`id`, `user_id`, `code`, `type`, `value`, `min_order_value`, `max_discount_value`, `max_uses`, `used`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, NULL, '1234567', 'percent', 12.00, NULL, NULL, 3, 2, '2025-09-18 13:34:00', '2025-09-15 06:35:20', '2025-09-18 09:10:02'),
(2, NULL, '123', 'percent', 15.00, NULL, NULL, 1, 1, '2025-09-19 13:50:00', '2025-09-15 06:50:15', '2025-09-15 06:50:27'),
(3, NULL, '09', 'percent', 90.00, NULL, NULL, 1, 1, '2025-09-21 14:53:00', '2025-09-15 07:53:42', '2025-09-15 07:53:47'),
(4, 3, 'VOUCHER_68CBB4E45D8D5', 'voucher', 70000.00, NULL, NULL, 1, 1, '2026-03-18 14:29:40', '2025-09-18 14:29:40', '2025-09-18 15:04:13'),
(5, 3, 'points_earned_47', 'points_marker', 0.00, NULL, NULL, 1, 1, '2035-09-18 14:46:00', '2025-09-18 14:46:00', '2025-09-18 14:46:00'),
(6, 3, 'VOUCHER_68CBB8C34F7C3', 'voucher', 10000.00, NULL, NULL, 1, 1, '2026-03-18 14:46:11', '2025-09-18 14:46:11', '2025-09-18 16:10:17'),
(7, 3, 'points_earned_48', 'points_marker', 0.00, NULL, NULL, 1, 1, '2035-09-18 14:47:19', '2025-09-18 14:47:19', '2025-09-18 14:47:19'),
(8, 3, 'VOUCHER_68CBBA6CC0E3E', 'voucher', 60000.00, NULL, NULL, 1, 1, '2026-03-18 14:53:16', '2025-09-18 14:53:16', '2025-09-18 16:06:22'),
(9, 3, 'points_earned_49', 'points_marker', 0.00, NULL, NULL, 1, 1, '2035-09-18 14:58:26', '2025-09-18 14:58:26', '2025-09-18 14:58:26'),
(10, 3, 'points_earned_50', 'points_marker', 0.00, NULL, NULL, 1, 1, '2035-09-18 15:00:02', '2025-09-18 15:00:02', '2025-09-18 15:00:02'),
(11, 3, 'points_earned_51', 'points_marker', 0.00, NULL, NULL, 1, 1, '2035-09-18 15:03:45', '2025-09-18 15:03:45', '2025-09-18 15:03:45'),
(12, 3, 'points_earned_52', 'points_marker', 0.00, NULL, NULL, 1, 1, '2035-09-18 15:53:39', '2025-09-18 15:53:39', '2025-09-18 15:53:39'),
(13, 3, 'VOUCHER_68CBCB73C3195', 'voucher', 10000.00, NULL, NULL, 1, 1, '2026-03-18 16:05:55', '2025-09-18 16:05:55', '2025-09-18 16:06:09'),
(14, 3, 'points_earned_56', 'points_marker', 0.00, NULL, NULL, 1, 1, '2035-09-23 08:08:16', '2025-09-23 08:08:16', '2025-09-23 08:08:16'),
(15, NULL, '099', 'percent', 90.00, NULL, NULL, 9, 0, '2025-09-28 08:53:00', '2025-09-23 08:53:33', '2025-09-23 08:56:19'),
(16, 3, 'points_earned_58', 'points_marker', 0.00, NULL, NULL, 1, 1, '2035-09-23 08:55:51', '2025-09-23 08:55:51', '2025-09-23 08:55:51'),
(17, 3, 'VOUCHER_68D1FE3810218', 'voucher', 10000.00, NULL, NULL, 1, 0, '2026-03-23 08:56:08', '2025-09-23 08:56:08', '2025-09-23 08:58:31'),
(18, 3, 'points_earned_60', 'points_marker', 0.00, NULL, NULL, 1, 1, '2035-09-23 08:58:46', '2025-09-23 08:58:46', '2025-09-23 08:58:46'),
(19, 3, 'points_earned_61', 'points_marker', 0.00, NULL, NULL, 1, 1, '2035-09-23 09:22:58', '2025-09-23 09:22:58', '2025-09-23 09:22:58'),
(20, 3, 'points_earned_62', 'points_marker', 0.00, NULL, NULL, 1, 1, '2035-09-23 09:50:11', '2025-09-23 09:50:11', '2025-09-23 09:50:11'),
(21, NULL, '011', 'percent', 50.00, NULL, NULL, 9, 0, '2025-09-30 10:04:00', '2025-09-23 10:04:24', '2025-09-23 10:12:28'),
(22, 3, 'VOUCHER_68D20FBA4D465', 'voucher', 10000.00, NULL, NULL, 1, 0, '2026-03-23 10:10:50', '2025-09-23 10:10:50', '2025-09-23 10:10:50');

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_08_24_050636_create_categories_table', 1),
(5, '2025_08_24_055603_create_products_table', 1),
(6, '2025_08_25_015151_create_orders_table', 1),
(7, '2025_08_25_015152_create_order_items_table', 1);

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `price`, `created_at`, `updated_at`) VALUES
(18, 18, 1, 1, 100000.00, '2025-09-10 07:10:44', '2025-09-10 07:10:44'),
(19, 19, 1, 1, 100000.00, '2025-09-10 07:12:51', '2025-09-10 07:12:51'),
(20, 20, 1, 1, 100000.00, '2025-09-10 07:13:24', '2025-09-10 07:13:24'),
(25, 25, 1, 2, 100000.00, '2025-09-10 07:51:11', '2025-09-10 07:51:11'),
(26, 26, 10, 1, 650000.00, '2025-09-15 01:52:14', '2025-09-15 01:52:14'),
(27, 27, 11, 1, 790000.00, '2025-09-15 02:01:38', '2025-09-15 02:01:38'),
(28, 28, 2, 1, 950000.00, '2025-09-15 02:04:00', '2025-09-15 02:04:00'),
(29, 28, 9, 1, 1350000.00, '2025-09-15 02:04:00', '2025-09-15 02:04:00'),
(30, 29, 10, 1, 650000.00, '2025-09-15 06:01:45', '2025-09-15 06:01:45'),
(31, 30, 10, 1, 650000.00, '2025-09-15 06:36:31', '2025-09-15 06:36:31'),
(32, 30, 2, 1, 950000.00, '2025-09-15 06:36:31', '2025-09-15 06:36:31'),
(33, 31, 4, 1, 450000.00, '2025-09-15 06:44:45', '2025-09-15 06:44:45'),
(34, 31, 2, 1, 950000.00, '2025-09-15 06:44:45', '2025-09-15 06:44:45'),
(35, 32, 11, 1, 790000.00, '2025-09-15 06:49:27', '2025-09-15 06:49:27'),
(36, 32, 2, 1, 950000.00, '2025-09-15 06:49:27', '2025-09-15 06:49:27'),
(37, 33, 10, 1, 650000.00, '2025-09-15 06:50:35', '2025-09-15 06:50:35'),
(38, 34, 3, 1, 1250000.00, '2025-09-15 07:53:57', '2025-09-15 07:53:57'),
(39, 35, 4, 2, 450000.00, '2025-09-16 01:13:53', '2025-09-16 01:13:53'),
(40, 36, 10, 1, 650000.00, '2025-09-16 08:29:32', '2025-09-16 08:29:32'),
(41, 37, 10, 1, 650000.00, '2025-09-16 08:45:39', '2025-09-16 08:45:39'),
(42, 38, 3, 1, 1250000.00, '2025-09-16 09:25:11', '2025-09-16 09:25:11'),
(43, 39, 4, 1, 450000.00, '2025-09-16 09:30:47', '2025-09-16 09:30:47'),
(44, 40, 11, 1, 790000.00, '2025-09-18 09:10:10', '2025-09-18 09:10:10'),
(45, 41, 2, 1, 950000.00, '2025-09-18 09:15:00', '2025-09-18 09:15:00'),
(46, 42, 3, 1, 1250000.00, '2025-09-18 14:25:40', '2025-09-18 14:25:40'),
(47, 43, 3, 5, 1250000.00, '2025-09-18 14:26:22', '2025-09-18 14:26:22'),
(48, 44, 2, 1, 950000.00, '2025-09-18 14:31:14', '2025-09-18 14:31:14'),
(49, 45, 11, 1, 790000.00, '2025-09-18 14:41:07', '2025-09-18 14:41:07'),
(50, 46, 5, 1, 350000.00, '2025-09-18 14:43:05', '2025-09-18 14:43:05'),
(51, 47, 4, 1, 450000.00, '2025-09-18 14:45:55', '2025-09-18 14:45:55'),
(52, 48, 6, 6, 890000.00, '2025-09-18 14:47:02', '2025-09-18 14:47:02'),
(53, 49, 4, 1, 450000.00, '2025-09-18 14:58:19', '2025-09-18 14:58:19'),
(54, 50, 5, 1, 350000.00, '2025-09-18 14:59:52', '2025-09-18 14:59:52'),
(55, 51, 5, 1, 350000.00, '2025-09-18 15:03:31', '2025-09-18 15:03:31'),
(56, 52, 4, 1, 450000.00, '2025-09-18 15:05:54', '2025-09-18 15:05:54'),
(57, 53, 9, 1, 1350000.00, '2025-09-18 08:57:15', '2025-09-18 08:57:15'),
(58, 54, 5, 1, 350000.00, '2025-09-18 08:57:49', '2025-09-18 08:57:49'),
(59, 55, 9, 1, 1350000.00, '2025-09-18 08:58:49', '2025-09-18 08:58:49'),
(60, 56, 4, 1, 450000.00, '2025-09-18 16:12:07', '2025-09-18 16:12:07'),
(61, 57, 3, 1, 1250000.00, '2025-09-23 08:09:02', '2025-09-23 08:09:02'),
(62, 58, 10, 1, 650000.00, '2025-09-23 08:53:56', '2025-09-23 08:53:56'),
(63, 59, 9, 1, 1350000.00, '2025-09-23 08:56:31', '2025-09-23 08:56:31'),
(64, 60, 11, 100, 790000.00, '2025-09-23 08:58:40', '2025-09-23 08:58:40'),
(65, 61, 2, 1, 950000.00, '2025-09-23 09:21:23', '2025-09-23 09:21:23'),
(66, 62, 2, 1, 950000.00, '2025-09-23 09:49:24', '2025-09-23 09:49:24'),
(67, 62, 6, 1, 890000.00, '2025-09-23 09:49:24', '2025-09-23 09:49:24'),
(68, 63, 10, 2, 650000.00, '2025-09-23 10:12:34', '2025-09-23 10:12:34'),
(69, 64, 2, 1, 950000.00, '2025-09-26 09:26:32', '2025-09-26 09:26:32'),
(70, 64, 4, 1, 450000.00, '2025-09-26 09:26:32', '2025-09-26 09:26:32'),
(71, 64, 9, 1, 1350000.00, '2025-09-26 09:26:32', '2025-09-26 09:26:32'),
(72, 65, 4, 1, 450000.00, '2025-09-26 09:26:57', '2025-09-26 09:26:57'),
(73, 66, 4, 1, 450000.00, '2025-09-26 09:29:42', '2025-09-26 09:29:42'),
(74, 67, 10, 1, 650000.00, '2025-10-13 16:23:38', '2025-10-13 16:23:38');

INSERT INTO `orders` (`id`, `user_id`, `total`, `status`, `payment_method`, `created_at`, `updated_at`, `shipping_status`, `order_code`, `total_price`, `name`, `address`, `phone`) VALUES
(18, 3, NULL, 'cod_ordered', 'COD', '2025-09-10 07:10:44', '2025-09-23 09:26:29', 'shipping', 'TEST123456', 100000.00, 'DAT', 'HANOI', '0987654321'),
(19, 3, NULL, 'cod_ordered', 'COD', '2025-09-10 07:12:51', '2025-09-18 10:12:07', 'packaged', NULL, 100000.00, 'THANH', 'HANOI', '0987654321'),
(20, 3, NULL, 'paid_momo', 'online', '2025-09-10 07:13:24', '2025-09-10 07:42:46', 'packaged', NULL, 100000.00, 'YẾN BẠ', 'HANOI', '0987654321'),
(25, 3, NULL, 'cod_ordered', 'COD', '2025-09-10 07:51:11', '2025-09-15 01:30:31', 'completed', NULL, 200000.00, 'DAT', 'HN', '0987654321'),
(26, 3, NULL, 'Thanh toán MoMo không thành công', 'online', '2025-09-15 01:52:14', '2025-09-15 01:52:26', 'not_shipped', NULL, 650000.00, 'VIET ANH', 'HN', '0987654321'),
(27, 3, NULL, 'paid_momo', 'online', '2025-09-15 02:01:38', '2025-09-15 02:22:27', 'completed', NULL, 790000.00, 'HN2', 'HN', '0987654321'),
(28, 3, NULL, 'cod_ordered', 'COD', '2025-09-15 02:04:00', '2025-09-15 02:22:24', 'completed', NULL, 2300000.00, 'DAT', 'HN', '0123456789'),
(29, 3, NULL, 'paid_momo', 'online', '2025-09-15 06:01:45', '2025-09-15 06:08:17', 'not_shipped', NULL, 650000.00, 'DAT', 'HN', '0987654321'),
(30, 4, NULL, 'cod_ordered', 'COD', '2025-09-15 06:36:31', '2025-09-15 06:36:31', 'not_shipped', NULL, 1600000.00, 'DAT', 'HN', '09854321'),
(31, 4, NULL, 'cod_ordered', 'COD', '2025-09-15 06:44:45', '2025-09-15 06:44:59', 'completed', NULL, 1400000.00, 'HN', 'HN', '0987654321'),
(32, 4, NULL, 'cod_ordered', 'COD', '2025-09-15 06:49:27', '2025-09-15 06:49:27', 'not_shipped', NULL, 1531200.00, 'DAT', 'HN', '0987654321'),
(33, 4, NULL, 'cod_ordered', 'COD', '2025-09-15 06:50:35', '2025-09-15 07:55:04', 'shipping', NULL, 552500.00, 'DAT', 'HN', '0987654321'),
(34, 6, NULL, 'paid_momo', 'online', '2025-09-15 07:53:57', '2025-09-15 07:54:54', 'shipping', NULL, 125000.00, 'dat', 'hn', '0987654321'),
(35, 3, NULL, 'cod_ordered', 'COD', '2025-09-16 01:13:53', '2025-09-16 01:13:53', 'not_shipped', NULL, 792000.00, 'DAT', 'HN', '0987654321'),
(36, 3, NULL, 'cod_ordered', 'COD', '2025-09-16 08:29:32', '2025-09-16 08:29:32', 'not_shipped', NULL, 650000.00, 'DAT', 'HN', '0987654321'),
(37, 3, NULL, 'paid_momo', 'online', '2025-09-16 08:45:39', '2025-09-18 10:12:16', 'packaged', NULL, 650000.00, 'DTA', 'HN', '0987654321'),
(38, 7, NULL, 'Thanh toán MoMo không thành công', 'online', '2025-09-16 09:25:11', '2025-09-16 09:25:25', 'not_shipped', NULL, 1100000.00, 'DAT', 'HN', '0987654321'),
(39, 7, NULL, 'Thanh toán MoMo không thành công', 'online', '2025-09-16 09:30:47', '2025-09-16 09:31:01', 'not_shipped', NULL, 396000.00, 'ádfg', 'hn', '0987654321'),
(40, 3, NULL, 'Thanh toán MoMo không thành công', 'online', '2025-09-18 09:10:10', '2025-09-18 10:36:56', 'packaged', NULL, 695200.00, 'DAT', 'HN', '098765432'),
(41, 3, NULL, 'Thanh toán MoMo không thành công', 'online', '2025-09-18 09:15:00', '2025-09-18 16:04:48', 'packaged', 'GY9R3BB6', 836000.00, 'DAT', 'HN', '0987654321'),
(42, 3, NULL, 'cod_ordered', 'COD', '2025-09-18 14:25:40', '2025-09-18 14:25:40', 'not_shipped', NULL, 1250000.00, 'DAT', 'HN', '098765432'),
(43, 3, NULL, 'cod_ordered', 'COD', '2025-09-18 14:26:22', '2025-09-18 14:26:22', 'not_shipped', NULL, 6250000.00, 'Dt', 'hn', '0987654321'),
(44, 3, NULL, 'cod_ordered', 'COD', '2025-09-18 14:31:14', '2025-09-18 14:31:14', 'not_shipped', NULL, 880000.00, 'DAT', 'HN', '098765432'),
(45, 3, NULL, 'cod_ordered', 'COD', '2025-09-18 14:41:07', '2025-09-18 14:42:39', 'completed', NULL, 790000.00, 'HN', 'HN', '09765321'),
(46, 3, NULL, 'cod_ordered', 'COD', '2025-09-18 14:43:05', '2025-09-18 14:43:11', 'completed', NULL, 350000.00, 'DT1', 'HN', '0987654321'),
(47, 3, NULL, 'cod_ordered', 'COD', '2025-09-18 14:45:55', '2025-09-18 14:46:00', 'completed', NULL, 450000.00, 'DAT', 'HN', '0987654321'),
(48, 3, NULL, 'cod_ordered', 'COD', '2025-09-18 14:47:02', '2025-09-18 14:47:19', 'completed', NULL, 5270000.00, 'DAT`', 'HN', '0987654321'),
(49, 3, NULL, 'cod_ordered', 'COD', '2025-09-18 14:58:19', '2025-09-18 14:58:26', 'completed', NULL, 450000.00, 'HN', 'HN', '0987654321'),
(50, 3, NULL, 'cod_ordered', 'COD', '2025-09-18 14:59:52', '2025-09-18 15:00:02', 'completed', NULL, 280000.00, 'HN', 'HN', '0987654321'),
(51, 3, NULL, 'cod_ordered', 'COD', '2025-09-18 15:03:31', '2025-09-18 15:03:45', 'completed', NULL, 350000.00, 'HN', 'HN', '0987654321'),
(52, 3, NULL, 'cod_ordered', 'COD', '2025-09-18 15:05:54', '2025-09-18 15:53:39', 'completed', '', 450000.00, 'HN', 'HN', '098765432'),
(53, 3, NULL, 'Thanh toán MoMo không thành công', 'online', '2025-09-18 08:57:15', '2025-09-18 08:57:25', 'not_shipped', NULL, 1350000.00, 'HN', 'HN', '09876521'),
(54, 3, NULL, 'Thanh toán MoMo không thành công', 'online', '2025-09-18 08:57:49', '2025-09-18 08:57:54', 'not_shipped', NULL, 350000.00, 'HN', 'HN', '09876521'),
(55, 3, NULL, 'Thanh toán MoMo không thành công', 'online', '2025-09-18 08:58:49', '2025-09-18 08:58:59', 'not_shipped', '', 1350000.00, 'HN', 'HN', '098765321'),
(56, 3, NULL, 'cod_ordered', 'COD', '2025-09-18 16:12:07', '2025-09-23 08:08:16', 'completed', '', 440000.00, 'DAT', 'HJ', '0987654321'),
(57, 3, NULL, 'Chờ thanh toán', 'online', '2025-09-23 08:09:02', '2025-09-23 08:56:55', 'not_shipped', NULL, 1250000.00, 'DAT', 'HN', '09876321'),
(58, 3, NULL, 'cod_ordered', 'COD', '2025-09-23 08:53:56', '2025-09-23 08:55:51', 'completed', NULL, 65000.00, 'DAT', 'HN', '0987654321'),
(59, 3, NULL, 'cod_ordered', 'COD', '2025-09-23 08:56:31', '2025-09-23 09:25:13', 'cancelled', NULL, 1340000.00, 'HVHG', 'ỴH', '0987654321'),
(60, 3, NULL, 'cod_ordered', 'COD', '2025-09-23 08:58:40', '2025-09-23 08:58:46', 'completed', NULL, 79000000.00, 'DAT', 'HN', '0987654321'),
(61, 3, NULL, 'cod_ordered', 'COD', '2025-09-23 09:21:23', '2025-09-23 09:40:42', 'completed', '5ENLKKHD', 950000.00, 'DAT', 'HN', '0987654321'),
(62, 3, NULL, 'cod_ordered', 'COD', '2025-09-23 09:49:24', '2025-09-23 09:50:11', 'completed', NULL, 1840000.00, 'DAT', 'HN', '0987654321'),
(63, 3, NULL, 'Thanh toán MoMo không thành công', 'online', '2025-09-23 10:12:34', '2025-09-23 10:12:47', 'not_shipped', NULL, 1300000.00, 'dat', 'hn', '098765432'),
(64, 3, NULL, 'cod_ordered', 'COD', '2025-09-26 09:26:32', '2025-09-26 09:26:32', 'not_shipped', NULL, 2750000.00, 'VŨ VĂN TRƯỜNG', 'HÀ NỘI', '0987654321'),
(65, 3, NULL, 'paid_momo', 'online', '2025-09-26 09:26:57', '2025-09-26 09:29:15', 'not_shipped', NULL, 450000.00, 'VŨ VĂN TRƯỜNG', 'HÀ NỘI', '0987654321'),
(66, 3, NULL, 'paid_momo', 'online', '2025-09-26 09:29:42', '2025-09-26 09:30:14', 'not_shipped', NULL, 450000.00, 'HN', 'HN', '0987654321'),
(67, 3, NULL, 'Thanh toán MoMo không thành công', 'online', '2025-10-13 16:23:38', '2025-10-13 16:23:58', 'not_shipped', NULL, 650000.00, 'Dat', 'HN', '0987654322');

INSERT INTO `products` (`id`, `name`, `description`, `quantity`, `price`, `features`, `image`, `category_id`, `created_at`, `updated_at`) VALUES
(1, 'TÚI DIOR HỒNG', 'Hàng tồn kho', 983, 100000.00, 'Da cá sấu', 'products/QgFMrpeP7JODpQuIBcsykqmuPR5DwLzR1zfLgBas.png', 1, '2025-09-08 06:45:55', '2025-09-10 07:51:11'),
(2, 'Túi Công Sở Da Trơn', 'Túi xách da PU cao cấp, phù hợp môi trường văn phòng.', 1, 950000.00, 'Kích thước 28x20cm, 2 ngăn chính, quai cứng', 'products/G1e5KWSU9qqN13cZjzMmMLKORtbTSgR46srOtcm4.png', 1, '2025-09-15 08:42:06', '2025-09-26 09:26:32'),
(3, 'Túi Công Sở Đựng Laptop', 'Thiết kế hiện đại, đựng vừa laptop 14 inch.', 999, 1250000.00, 'Chống sốc, nhiều ngăn tiện lợi', 'products/vfBw6LZALQpfN0MVXEyXEv41GOLcWL8YEsFINMcc.png', 1, '2025-09-15 08:42:06', '2025-09-23 08:09:02'),
(4, 'Túi Đeo Chéo Mini', 'Nhỏ gọn, tiện dụng khi đi chơi.', 4, 450000.00, 'Dây đeo điều chỉnh, chất liệu da tổng hợp', 'products/eUCyD7qxUI2pfngOx1K84RZadxbeOcZe9fTrxKLK.png', 2, '2025-09-15 08:42:06', '2025-09-26 09:29:42'),
(5, 'Túi Đeo Chéo Canvas', 'Túi vải canvas trẻ trung, phong cách Hàn Quốc.', 8, 350000.00, 'Có nhiều màu sắc, khóa kéo bền', 'products/oledUOq3pTlIPCK6TaSH97uQzNkIEtwOl1wv7fqY.png', 2, '2025-09-15 08:42:06', '2025-09-18 08:57:49'),
(6, 'Túi Xách Tay Da Trơn', 'Phong cách sang trọng, phù hợp dạo phố.', 2, 890000.00, 'Da mềm, quai xách gọn gàng', 'products/baYeQOaY2QDAHks9P0oUnCjzJQoL6LnqAaCey6rV.png', 3, '2025-09-15 08:42:06', '2025-09-23 09:49:24'),
(7, 'Túi Xách Tay Khóa Vàng', 'Điểm nhấn khóa kim loại mạ vàng.', 7, 1150000.00, 'Nhiều ngăn nhỏ bên trong', 'products/nBkvozK7elcQM0vD94AsNjEvhZlhhoVuTjitJzl8.png', 3, '2025-09-15 08:42:06', '2025-09-15 01:48:30'),
(8, 'Túi Tote Vải Canvas', 'Dùng đi học, đi làm, dung tích lớn.', 20, 250000.00, 'Chịu tải tốt, giặt được', 'products/AqQ1wkS991De9gNpibpZ0eNtzHTMslyq8eYnb3VS.png', 4, '2025-09-15 08:42:06', '2025-09-15 01:49:00'),
(9, 'Túi Tote Da Cao Cấp', 'Túi tote da phù hợp phong cách tối giản.', 0, 1350000.00, 'Kích thước 35x30cm', 'products/HiSlYzY1zFcnekm4vknnzywr9RxuVGQMwK3o6PNk.png', 4, '2025-09-15 08:42:06', '2025-09-26 09:26:32'),
(10, 'Túi Clutch Dự Tiệc', 'Nhỏ gọn, sang trọng, phù hợp dự tiệc.', 996, 650000.00, 'Đính đá lấp lánh', 'products/7d0S6WxyRIGK7lItkCHhSCex6RcNnf7buC5LJt3G.png', 5, '2025-09-15 08:42:06', '2025-10-13 16:23:38'),
(11, 'Túi Clutch Da Bò', 'Thiết kế tối giản, phù hợp cả nam và nữ.', 900, 790000.00, 'Da thật 100%', 'products/M5IyHx97z3Xpbbg8MfjfrJ43tQiFtKQ0tP4LIXc3.png', 5, '2025-09-15 08:42:06', '2025-09-23 08:58:40');

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('AO8S60b6YKIOoPrIlaSMCRkkaRIsQF1o8rI4mbEV', 3, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiOFExc2t2YW14TXpaVG43ZjNnTEw5c1hadThWNzdhanBydm92TkJEZCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly9sYXJfdmQxLnRlc3QvdXNlci9jYXJ0Ijt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6Mzt9', 1760347438),
('EUTl2kMh7g3GG2w6KYm8XpKQA8xSZ4UQrXEIpSJZ', 2, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiTG5meW9aaFVQdG1yOUVuRzVxMTByYkJwRk5aN1FyRXpUWFpwb21lSSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly9sYXJfdmQxLnRlc3QvYWRtaW4vcmVwb3J0cy9jaGFydHMiO31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToyO30=', 1758854480);

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `points`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Test User', 'test@example.com', '2025-09-08 06:32:53', '$2y$12$NEMdjfUo6QXPMM8r70UnOuIFpC3ibjfR8sSamHwtTIl6hthVmLv/e', 'admin', 0, 'nQqqHggVWl', '2025-09-08 06:32:53', '2025-09-08 06:43:30'),
(2, 'ADMIN', 'admin@example.com', '2025-09-08 13:34:16', '$2y$12$jOSp7Mwgmznfs2eWovN4ZeqrqGjs7Q15cQaWquUUXJ2vskUe8XlOW', 'admin', 0, NULL, '2025-09-08 06:33:56', '2025-09-08 06:33:56'),
(3, 'KH1', 'kh1@example.com', '2025-09-08 13:44:23', '$2y$12$6pr0wS4Goa1V7aDyKLDDoeVfm9Gk78qELbGLyg9A1ghOM4ZDeFU82', 'user', 80925, NULL, '2025-09-08 06:44:06', '2025-09-23 10:10:50'),
(4, 'TEST', 'powajix896@kwifa.com', '2025-09-15 06:09:35', '$2y$12$Zn8ou2WGh23Ck2CJUyRUUu1jjrMhsRoesw2PY8fsLmU/HokMzzeZi', 'user', 0, NULL, '2025-09-15 06:08:51', '2025-09-15 06:09:35'),
(5, 'TEST02', 'togefi5083@ishense.com', '2025-09-15 06:59:44', '$2y$12$vffLqV3WQiwaxPjCr7ri3uk7H2WV.9eV3CC61I3GlsxU0q/p2/J1G', 'user', 0, NULL, '2025-09-15 06:59:23', '2025-09-15 06:59:44'),
(6, 'TEST03', 'cotar91996@kwifa.com', '2025-09-15 07:40:01', '$2y$12$sHVHer3JQ71.4swM.fj8F.vAncec0I/PRBrVjg7lxXkL0OGwXTDnG', 'user', 0, NULL, '2025-09-15 07:39:41', '2025-09-15 07:40:01'),
(7, 'TEST', 'wayiwo1343@ishense.com', '2025-09-16 09:24:25', '$2y$12$FAXVV/9VtKG08vDkHlFkH.En7aWHPefXSmavPM2twEIuOOs10OPDq', 'user', 0, NULL, '2025-09-16 09:24:05', '2025-09-16 09:24:25'),
(8, 'TEST', 'sipeki8214@kwifa.com', NULL, '$2y$12$eflqmo7lL8FkMEAzHSxiMOE1ikKd0eHrQHY9JQsHz5e8PdSt34KS6', 'user', 0, NULL, '2025-09-16 09:47:12', '2025-09-16 09:47:12');

INSERT INTO `wishlists` (`id`, `user_id`, `product_id`, `created_at`, `updated_at`) VALUES
(3, 3, 10, '2025-09-18 15:42:23', '2025-09-18 15:42:23'),
(4, 3, 4, '2025-09-18 15:43:31', '2025-09-18 15:43:31'),
(5, 2, 4, '2025-09-18 16:48:36', '2025-09-18 16:48:36'),
(6, 3, 2, '2025-09-23 08:47:24', '2025-09-23 08:47:24');



/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;