-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 04, 2026 at 07:11 AM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `abcd`
--

-- --------------------------------------------------------

--
-- Table structure for table `account_overview_tiles`
--

CREATE TABLE `account_overview_tiles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(120) NOT NULL,
  `description` varchar(500) NOT NULL DEFAULT '',
  `link_path` varchar(500) NOT NULL,
  `icon_key` varchar(40) NOT NULL DEFAULT 'package',
  `image_url` varchar(1000) DEFAULT NULL,
  `tile_key` varchar(40) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `account_overview_tiles`
--

INSERT INTO `account_overview_tiles` (`id`, `title`, `description`, `link_path`, `icon_key`, `image_url`, `tile_key`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'My Orders', 'View, modify and track orders', '/account/orders', 'package', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794996990/qelmora/account-tiles/e5xibnri2rmdodonqahi.png', 'orders', 0, 1, '2026-11-18 10:14:03', '2026-11-18 10:15:26'),
(2, 'My Addresses', 'Edit, add or remove addresses', '/account/addresses', 'map-pin', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794997178/qelmora/account-tiles/jigpaeilknz8svp1lusk.png', 'addresses', 1, 1, '2026-11-18 10:14:03', '2026-11-18 10:19:02'),
(3, 'My Profile', 'Edit personal info and account details', '/account/profile', 'user', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794997221/qelmora/account-tiles/wtyrdustzg3osnrrpn4j.png', 'profile', 2, 1, '2026-11-18 10:14:03', '2026-11-18 10:19:16'),
(4, 'Help & Support', 'Reach out to us', '/contact', 'headphones', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794997193/qelmora/account-tiles/bzajxw9m0owo9tvphfxp.png', 'help', 3, 1, '2026-11-18 10:14:03', '2026-11-18 10:19:02'),
(5, 'Our Story', 'The QELMORA chapter', '/about', 'book-open', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794997200/qelmora/account-tiles/odmgb3fogj5f29h1ikzf.png', 'story', 4, 1, '2026-11-18 10:14:03', '2026-11-18 10:19:02'),
(6, 'Nowhere Else', 'Exclusive collections', '/collections', 'sparkles', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794997206/qelmora/account-tiles/vjff3idjapzgvkfkegnj.png', 'collections', 5, 1, '2026-11-18 10:14:03', '2026-11-18 10:19:02');

-- --------------------------------------------------------

--
-- Table structure for table `addresses`
--

CREATE TABLE `addresses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `full_name` varchar(120) NOT NULL,
  `phone` varchar(25) NOT NULL,
  `line1` varchar(255) NOT NULL,
  `line2` varchar(255) DEFAULT NULL,
  `city` varchar(100) NOT NULL,
  `state` varchar(100) NOT NULL,
  `postal_code` varchar(12) NOT NULL,
  `country` varchar(80) NOT NULL DEFAULT 'India',
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `addresses`
--

INSERT INTO `addresses` (`id`, `user_id`, `full_name`, `phone`, `line1`, `line2`, `city`, `state`, `postal_code`, `country`, `is_default`, `created_at`, `updated_at`) VALUES
(1, 1, 'test', '09870605594', 'house no 74', NULL, 'modinagar', 'Uttar Pradesh', '201201', 'India', 1, '2026-11-14 07:13:05', '2026-11-14 07:13:05'),
(2, 2, 'test', '09870605594', 'house no 74', NULL, 'modinagar', 'Uttar Pradesh', '201201', 'India', 1, '2026-11-24 10:18:33', '2026-11-24 10:18:33'),
(3, 2, 'test', '9870605594', 'house no 742', NULL, 'modinagar', 'Uttar Pradesh', '201201', 'India', 0, '2026-11-24 10:19:57', '2026-11-24 10:19:57');

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `coupon_code` varchar(40) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `carts`
--

INSERT INTO `carts` (`id`, `user_id`, `coupon_code`, `updated_at`) VALUES
(1, 1, NULL, '2026-11-16 07:40:02'),
(2, 2, NULL, '2026-11-18 11:03:57');

-- --------------------------------------------------------

--
-- Table structure for table `cart_items`
--

CREATE TABLE `cart_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `cart_id` bigint(20) UNSIGNED NOT NULL,
  `variant_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(120) NOT NULL,
  `description` text DEFAULT NULL,
  `image_url` varchar(1000) DEFAULT NULL,
  `media_type` enum('image','video') NOT NULL DEFAULT 'image',
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `image_url`, `media_type`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Men', 'men', 'Tailored silhouettes and elevated essentials for men.', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794999227/qelmora/categories/gqmc3wbahheg88aea8n9.png', 'image', 1, 1, '2026-11-14 07:12:26', '2026-11-18 10:52:41'),
(2, 'Women', 'women', 'Refined pieces with quiet confidence.', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794999239/qelmora/categories/jjkwhcfwollhplzjkqtr.png', 'image', 2, 1, '2026-11-14 07:12:26', '2026-11-18 10:52:53'),
(3, 'New Arrivals', 'new-arrivals', 'The latest drops from QELMORA.', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794999230/qelmora/categories/ibbrncby5bfdupxdafib.png', 'image', 0, 1, '2026-11-14 07:12:26', '2026-11-18 10:52:44');

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(120) NOT NULL,
  `email` varchar(190) NOT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(40) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `discount_type` enum('percent','fixed') NOT NULL,
  `discount_value` decimal(10,2) NOT NULL,
  `min_order_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `max_discount_amount` decimal(10,2) DEFAULT NULL,
  `usage_limit` int(10) UNSIGNED DEFAULT NULL,
  `used_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `starts_at` datetime DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `homepage_banners`
--

CREATE TABLE `homepage_banners` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(180) NOT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `cta_label` varchar(80) DEFAULT NULL,
  `cta_link` varchar(500) DEFAULT NULL,
  `resource_type` enum('image','video') NOT NULL DEFAULT 'image',
  `secure_url` varchar(1000) NOT NULL,
  `public_id` varchar(255) DEFAULT NULL,
  `mobile_resource_type` enum('image','video') DEFAULT NULL,
  `mobile_secure_url` varchar(1000) DEFAULT NULL,
  `mobile_public_id` varchar(255) DEFAULT NULL,
  `placement` enum('hero','promo','collection','announcement','shop_men','shop_women','shop_new_arrivals','shop_trending_men','shop_trending_women','home_shop_by_category','page_nowhere_else') NOT NULL DEFAULT 'hero',
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `homepage_banners`
--

INSERT INTO `homepage_banners` (`id`, `title`, `subtitle`, `cta_label`, `cta_link`, `resource_type`, `secure_url`, `public_id`, `mobile_resource_type`, `mobile_secure_url`, `mobile_public_id`, `placement`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
(5, 'QELOMORA', NULL, NULL, NULL, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795001418/qelmora/banners/csnqw9bglg1totme9scj.png', 'qelmora/banners/csnqw9bglg1totme9scj', 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794642221/qelmora/banners/rusq9tqka97c1croq1xh.png', 'qelmora/banners/rusq9tqka97c1croq1xh', 'hero', 0, 1, '2026-11-14 07:40:10', '2026-11-18 11:29:12'),
(6, '12000', NULL, NULL, 'a', 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794642566/qelmora/offers/quqlaevcei1sbcriuoj2.png', 'qelmora/offers/quqlaevcei1sbcriuoj2', NULL, NULL, NULL, 'shop_men', 0, 1, '2026-11-14 07:48:33', '2026-11-14 07:48:33'),
(7, '.', NULL, NULL, NULL, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794642812/qelmora/offers/rtewxa0ddcjnmlulwusf.png', 'qelmora/offers/rtewxa0ddcjnmlulwusf', NULL, NULL, NULL, 'shop_women', 0, 1, '2026-11-14 07:52:35', '2026-11-14 07:52:35'),
(8, '.', NULL, NULL, NULL, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794642938/qelmora/offers/dbkjrus1fcsdhggrjrt9.png', 'qelmora/offers/dbkjrus1fcsdhggrjrt9', NULL, NULL, NULL, 'shop_women', 0, 1, '2026-11-14 07:54:36', '2026-11-14 07:54:36'),
(9, '.', NULL, NULL, NULL, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794643195/qelmora/offers/eokoifipmaybou5fl5zn.png', 'qelmora/offers/eokoifipmaybou5fl5zn', NULL, NULL, NULL, 'shop_women', 0, 1, '2026-11-14 07:58:53', '2026-11-14 07:58:53'),
(10, '.', NULL, NULL, NULL, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794643204/qelmora/offers/rfnhl3kxkt0dmobb6rlh.png', 'qelmora/offers/rfnhl3kxkt0dmobb6rlh', NULL, NULL, NULL, 'shop_women', 3, 1, '2026-11-14 07:59:02', '2026-11-14 07:59:02'),
(11, '.', NULL, NULL, NULL, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794643384/qelmora/offers/upxaztiefhxpwsyq0ohj.png', 'qelmora/offers/upxaztiefhxpwsyq0ohj', NULL, NULL, NULL, 'shop_men', 0, 1, '2026-11-14 08:02:02', '2026-11-14 08:02:02'),
(14, '1200', NULL, NULL, NULL, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794903576/qelmora/offers/zgesjxj0sxxaoh9tzxxh.png', 'qelmora/offers/zgesjxj0sxxaoh9tzxxh', NULL, NULL, NULL, 'page_nowhere_else', 0, 1, '2026-11-17 08:18:37', '2026-11-17 08:18:37'),
(15, 'LIMITED', NULL, NULL, NULL, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794903665/qelmora/offers/lo3yibzi2vu9jejseznm.png', 'qelmora/offers/lo3yibzi2vu9jejseznm', NULL, NULL, NULL, 'page_nowhere_else', 1, 1, '2026-11-17 08:20:03', '2026-11-17 08:20:03'),
(16, 'TRENDING', NULL, NULL, NULL, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794904011/qelmora/offers/rtbwwuqp1nwycazobtpb.png', 'qelmora/offers/rtbwwuqp1nwycazobtpb', NULL, NULL, NULL, 'shop_trending_women', 0, 1, '2026-11-17 08:25:55', '2026-11-17 08:25:55'),
(17, 'TRENDING', NULL, NULL, NULL, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794904025/qelmora/offers/lz5ho3y65thnfs9xr0vc.png', 'qelmora/offers/lz5ho3y65thnfs9xr0vc', NULL, NULL, NULL, 'shop_trending_women', 1, 1, '2026-11-17 08:26:03', '2026-11-17 08:26:03'),
(18, 'TRENDING', NULL, NULL, NULL, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794904035/qelmora/offers/x1d9thncg8yo9curabtx.png', 'qelmora/offers/x1d9thncg8yo9curabtx', NULL, NULL, NULL, 'shop_trending_women', 2, 1, '2026-11-17 08:26:13', '2026-11-17 08:26:13'),
(19, 'TRENDING', NULL, NULL, NULL, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794904044/qelmora/offers/vuxlqf4ijmqbgrmxy0oz.png', 'qelmora/offers/vuxlqf4ijmqbgrmxy0oz', NULL, NULL, NULL, 'shop_trending_women', 3, 1, '2026-11-17 08:26:22', '2026-11-17 08:26:22'),
(20, 'MENS COMFORT & ATTRACTIVE', NULL, NULL, NULL, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794904130/qelmora/offers/tthg0mkaxj05496uhvwb.png', 'qelmora/offers/tthg0mkaxj05496uhvwb', NULL, NULL, NULL, 'shop_trending_men', 0, 1, '2026-11-17 08:27:54', '2026-11-17 08:27:54'),
(21, 'TRENDING', NULL, NULL, NULL, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794904151/qelmora/offers/uombwuzy1z4gdslia59m.png', 'qelmora/offers/uombwuzy1z4gdslia59m', NULL, NULL, NULL, 'shop_trending_men', 1, 1, '2026-11-17 08:28:10', '2026-11-17 08:28:10'),
(22, 'VALUABLE', NULL, NULL, NULL, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794904163/qelmora/offers/d01tqpe3cit6gkgxqioi.png', 'qelmora/offers/d01tqpe3cit6gkgxqioi', NULL, NULL, NULL, 'shop_trending_men', 2, 1, '2026-11-17 08:28:21', '2026-11-17 08:28:21'),
(24, 'LIMITED', NULL, NULL, NULL, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794904208/qelmora/offers/rodvdhnxqyxocchy0u7o.png', 'qelmora/offers/rodvdhnxqyxocchy0u7o', NULL, NULL, NULL, 'shop_trending_men', 4, 1, '2026-11-17 08:29:04', '2026-11-17 08:29:04'),
(25, 'PROMO', 'PROMO', '1500', NULL, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795254150/qelmora/banners/ejda6vpr2nqh106ordzv.png', 'qelmora/banners/ejda6vpr2nqh106ordzv', NULL, NULL, NULL, 'promo', 0, 1, '2026-11-17 08:32:16', '2026-11-21 09:41:22'),
(26, 'COLLECTION LIMITED', NULL, NULL, NULL, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794904672/qelmora/banners/obq87vswplcbjdjdhy05.png', 'qelmora/banners/obq87vswplcbjdjdhy05', NULL, NULL, NULL, 'collection', 0, 1, '2026-11-17 08:37:01', '2026-11-17 08:37:01'),
(27, 'a', NULL, NULL, NULL, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794998074/qelmora/offers/yzgb6mr6ktw4wrhkyfck.png', 'qelmora/offers/yzgb6mr6ktw4wrhkyfck', NULL, NULL, NULL, 'home_shop_by_category', 0, 1, '2026-11-18 10:33:33', '2026-11-18 10:33:33'),
(28, 'a', NULL, NULL, NULL, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794998086/qelmora/offers/nldzvutzyqrfrosdqgox.png', 'qelmora/offers/nldzvutzyqrfrosdqgox', NULL, NULL, NULL, 'home_shop_by_category', 1, 1, '2026-11-18 10:33:41', '2026-11-18 10:33:41');

-- --------------------------------------------------------

--
-- Table structure for table `instagram_posts`
--

CREATE TABLE `instagram_posts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `secure_url` varchar(1000) NOT NULL,
  `public_id` varchar(255) NOT NULL,
  `resource_type` enum('image','video') NOT NULL DEFAULT 'image',
  `link_url` varchar(500) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `instagram_posts`
--

INSERT INTO `instagram_posts` (`id`, `secure_url`, `public_id`, `resource_type`, `link_url`, `sort_order`, `is_active`, `created_at`) VALUES
(1, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794815557/qelmora/instagram/dihjqh4jjbdokvb9p2km.png', 'qelmora/instagram/dihjqh4jjbdokvb9p2km', 'image', NULL, 0, 1, '2026-11-16 07:51:32'),
(2, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795253568/qelmora/instagram/jcx9ltwlrzmvyevinf6y.png', 'qelmora/instagram/jcx9ltwlrzmvyevinf6y', 'image', NULL, 1, 1, '2026-11-21 09:31:40'),
(3, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795253575/qelmora/instagram/m9lxavrnjd1rzns0xfge.png', 'qelmora/instagram/m9lxavrnjd1rzns0xfge', 'image', NULL, 2, 1, '2026-11-21 09:31:47'),
(4, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795253580/qelmora/instagram/tzpwptkzdyeyfdczwnf8.png', 'qelmora/instagram/tzpwptkzdyeyfdczwnf8', 'image', NULL, 3, 1, '2026-11-21 09:31:53'),
(5, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795253586/qelmora/instagram/vcimnzfpxzuync1ojcqv.png', 'qelmora/instagram/vcimnzfpxzuync1ojcqv', 'image', NULL, 4, 1, '2026-11-21 09:31:59'),
(6, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795253592/qelmora/instagram/xj0muh7tk40ln1oae0qz.png', 'qelmora/instagram/xj0muh7tk40ln1oae0qz', 'image', NULL, 5, 1, '2026-11-21 09:32:05'),
(7, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795253600/qelmora/instagram/yyuflaqsqelrnbdd4udd.png', 'qelmora/instagram/yyuflaqsqelrnbdd4udd', 'image', NULL, 6, 1, '2026-11-21 09:32:12'),
(8, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795253614/qelmora/instagram/oudbrczrydwbecmc2thp.png', 'qelmora/instagram/oudbrczrydwbecmc2thp', 'image', NULL, 7, 1, '2026-11-21 09:32:26'),
(9, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795253627/qelmora/instagram/j3ewgd8nebfkydoieb4g.png', 'qelmora/instagram/j3ewgd8nebfkydoieb4g', 'image', NULL, 8, 1, '2026-11-21 09:32:39'),
(10, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795253635/qelmora/instagram/kyjci4iowelyiwgb6isb.png', 'qelmora/instagram/kyjci4iowelyiwgb6isb', 'image', NULL, 9, 1, '2026-11-21 09:32:47');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_number` varchar(40) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `address_snapshot` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`address_snapshot`)),
  `subtotal` decimal(10,2) NOT NULL,
  `shipping_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `discount_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `coupon_code` varchar(40) DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `payment_method` enum('cod','online') NOT NULL,
  `payment_status` enum('pending','paid','failed','refunded') NOT NULL DEFAULT 'pending',
  `order_status` enum('placed','confirmed','packed','shipped','delivered','cancelled') NOT NULL DEFAULT 'placed',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `order_number`, `user_id`, `address_snapshot`, `subtotal`, `shipping_amount`, `discount_amount`, `coupon_code`, `total_amount`, `payment_method`, `payment_status`, `order_status`, `created_at`, `updated_at`) VALUES
(1, 'QEL-1794814812500-811', 1, '{\"full_name\":\"test\",\"phone\":\"09870605594\",\"line1\":\"house no 74\",\"line2\":null,\"city\":\"modinagar\",\"state\":\"Uttar Pradesh\",\"postal_code\":\"201201\",\"country\":\"India\"}', 1999.00, 0.00, 0.00, NULL, 1999.00, 'online', 'pending', 'placed', '2026-11-16 07:40:12', '2026-11-18 10:43:05'),
(2, 'QEL-1795250025509-771', 1, '{\"full_name\":\"test\",\"phone\":\"09870605594\",\"line1\":\"house no 74\",\"line2\":null,\"city\":\"modinagar\",\"state\":\"Uttar Pradesh\",\"postal_code\":\"201201\",\"country\":\"India\"}', 5495.00, 0.00, 0.00, NULL, 5495.00, 'cod', 'pending', 'placed', '2026-11-21 08:33:45', '2026-11-21 08:33:45'),
(3, 'QEL-1795250048804-318', 1, '{\"full_name\":\"test\",\"phone\":\"09870605594\",\"line1\":\"house no 74\",\"line2\":null,\"city\":\"modinagar\",\"state\":\"Uttar Pradesh\",\"postal_code\":\"201201\",\"country\":\"India\"}', 999.00, 0.00, 0.00, NULL, 999.00, 'online', 'pending', 'placed', '2026-11-21 08:34:08', '2026-11-21 08:34:08'),
(4, 'QEL-1795515604139-929', 2, '{\"full_name\":\"test\",\"phone\":\"9870605594\",\"line1\":\"house no 742\",\"line2\":null,\"city\":\"modinagar\",\"state\":\"Uttar Pradesh\",\"postal_code\":\"201201\",\"country\":\"India\"}', 1999.00, 0.00, 0.00, NULL, 1999.00, 'online', 'paid', 'delivered', '2026-11-24 10:20:04', '2026-11-24 10:26:08');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `variant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_name` varchar(180) NOT NULL,
  `sku` varchar(100) NOT NULL,
  `size` varchar(30) NOT NULL,
  `color` varchar(60) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `variant_id`, `product_name`, `sku`, `size`, `color`, `unit_price`, `quantity`) VALUES
(1, 1, NULL, 'QUELMORA SPECIAL EDITION', 'QUELMORASPECIALEDITION-L-BLAC', 'L', 'Black', 1999.00, 1),
(2, 2, 42, 'PEACH HOODIE', 'PEACHHOODIE-S-BLAC', 'S', 'Black', 1099.00, 3),
(3, 2, 43, 'PEACH HOODIE', 'PEACHHOODIE-L-BLAC', 'L', 'Black', 1099.00, 2),
(4, 3, 34, 'PLAIN T-SHIRT', 'PLAINTSHIRT-L-BLAC', 'L', 'Black', 999.00, 1),
(5, 4, 54, 'DR-DOOM NOWWHERE T-SHIRT', 'QEL-M-BLK', 'M', 'Black', 1999.00, 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `token_hash` varchar(64) NOT NULL,
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `provider` varchar(40) NOT NULL,
  `provider_order_id` varchar(150) DEFAULT NULL,
  `provider_payment_id` varchar(150) DEFAULT NULL,
  `idempotency_key` varchar(64) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `currency` varchar(8) NOT NULL DEFAULT 'INR',
  `status` enum('created','authorized','captured','failed','refunded') NOT NULL DEFAULT 'created',
  `signature_verified` tinyint(1) NOT NULL DEFAULT 0,
  `raw_response` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`raw_response`)),
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `order_id`, `provider`, `provider_order_id`, `provider_payment_id`, `idempotency_key`, `amount`, `currency`, `status`, `signature_verified`, `raw_response`, `created_at`, `updated_at`) VALUES
(1, 1, 'razorpay', 'order_U0lfdvJODuZcV6', NULL, NULL, 1999.00, 'INR', 'created', 0, '{\"amount\":199900,\"amount_due\":199900,\"amount_paid\":0,\"attempts\":0,\"created_at\":1794814877,\"currency\":\"INR\",\"entity\":\"order\",\"id\":\"order_U0lfdvJODuZcV6\",\"notes\":{\"qelmora_order_id\":\"1\"},\"offer_id\":null,\"receipt\":\"QEL-1794814812500-811\",\"status\":\"created\"}', '2026-11-16 07:40:12', '2026-11-16 07:40:12'),
(2, 3, 'razorpay', 'order_U2lGHLU1Y8w88k', NULL, NULL, 999.00, 'INR', 'created', 0, '{\"amount\":99900,\"amount_due\":99900,\"amount_paid\":0,\"attempts\":0,\"created_at\":1795250117,\"currency\":\"INR\",\"entity\":\"order\",\"id\":\"order_U2lGHLU1Y8w88k\",\"notes\":{\"qelmora_order_id\":\"3\"},\"offer_id\":null,\"receipt\":\"QEL-1795250048804-318\",\"status\":\"created\"}', '2026-11-21 08:34:09', '2026-11-21 08:34:09'),
(3, 4, 'razorpay', 'order_U3yfYcGhoudrjh', 'pay_U3yg0Y9QHYfurA', NULL, 1999.00, 'INR', 'captured', 1, '{\"amount\":199900,\"amount_due\":199900,\"amount_paid\":0,\"attempts\":0,\"created_at\":1795515674,\"currency\":\"INR\",\"entity\":\"order\",\"id\":\"order_U3yfYcGhoudrjh\",\"notes\":{\"qelmora_order_id\":\"4\"},\"offer_id\":null,\"receipt\":\"QEL-1795515604139-929\",\"status\":\"created\"}', '2026-11-24 10:20:04', '2026-11-24 10:20:47');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(180) NOT NULL,
  `slug` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `compare_at_price` decimal(10,2) DEFAULT NULL,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `is_new_arrival` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `price`, `compare_at_price`, `is_featured`, `is_new_arrival`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 2, 'PANDA HOODIE', 'panda-hoodie', 'PANDA HOODIE', 2500.00, 3199.00, 1, 1, 1, '2026-11-16 05:44:06', '2026-11-16 05:44:06'),
(2, 2, 'PANDA HOODIE YELLOW', 'panda-hoodie-yellow', 'PANDA HOODIE YELLOW', 1300.00, 1999.00, 1, 1, 1, '2026-11-16 05:46:09', '2026-11-16 05:46:09'),
(3, 2, 'BLACK HOODIE', 'black-hoodie', 'BLACK HOODIE', 1999.00, 2999.00, 1, 1, 1, '2026-11-16 05:48:37', '2026-11-16 05:48:37'),
(4, 2, 'POSITIVE WIBE HOODIE', 'positive-wibe-hoodie', 'POSITIVE WIBE HOODIE', 1999.00, 3999.00, 0, 1, 1, '2026-11-16 05:51:23', '2026-11-16 05:51:23'),
(5, 2, 'BLUE HOODIE', 'blue-hoodie', 'BLUE HOODIE', 1999.00, 2999.00, 1, 1, 1, '2026-11-16 05:53:42', '2026-11-16 05:53:42'),
(6, 1, 'BLACK PANTHER T-SHIRT', 'black-panther-t-shirt', 'BLACK PANTHER T-SHIRT', 1999.00, 2499.00, 1, 1, 1, '2026-11-16 07:34:51', '2026-11-16 07:34:51'),
(7, 1, 'MICKY-MOUSE HODDIE', 'micky-mouse-hoddie', 'MICKY-MOUSE HODDIE', 1999.00, 2999.00, 1, 1, 1, '2026-11-16 07:35:29', '2026-11-16 07:35:29'),
(8, 1, 'DUDE COOL T-SHIRT', 'dude-cool-t-shirt', 'DUDE COOL T-SHIRT', 2099.00, 2999.00, 1, 1, 1, '2026-11-16 07:36:24', '2026-11-16 07:36:24'),
(9, 1, 'PLAIN T-SHIRT', 'plain-t-shirt', 'PLAIN T-SHIRT', 999.00, 1999.00, 1, 1, 1, '2026-11-16 07:37:01', '2026-11-16 07:37:01'),
(11, 1, 'PEACH HOODIE', 'peach-hoodie', 'PEACH HOODIE', 1099.00, 1499.00, 1, 1, 1, '2026-11-16 07:38:32', '2026-11-16 07:38:32'),
(12, 1, 'QUELMORA SPECIAL EDITION', 'quelmora-special-edition', 'QUELMORA SPECIAL EDITION', 1999.00, 2099.00, 1, 1, 1, '2026-11-16 07:39:23', '2026-11-16 07:42:01'),
(13, 1, 'DR-DOOM NOWWHERE T-SHIRT', 'dr-doom-nowwhere-t-shirt', '', 1999.00, 2999.00, 1, 1, 1, '2026-11-23 08:44:30', '2026-11-23 08:44:30'),
(21, 2, 'PetalPop Doodle Tee', 'petalpop-doodle-oversized-tshirt', 'A stylish oversized pink T-shirt featuring playful doodle artwork, positive typography and vibrant pink splash details. Perfect for a cute, relaxed and trendy streetwear look.', 999.00, 1499.00, 0, 1, 1, '2026-12-02 05:58:13', '2026-12-02 05:58:13'),
(22, 2, 'Dragon Drift Oversized T-Shirt', 'dragon-drift-oversized-t-shirt', 'Make a bold statement with the Dragon Drift Oversized T-Shirt. Featuring an intricate red and grey dragon graphic, vintage acid-wash finish and relaxed streetwear silhouette, this tee brings an edgy yet premium look to everyday fashion.\n\nDesigned with a comfortable oversized fit, drop shoulders and durable detailing, it\'s perfect for casual outings and modern streetwear styling.', 1999.00, 2499.00, 1, 1, 1, '2026-12-02 06:02:58', '2026-12-02 06:02:58'),
(23, 2, 'Pastel Vibe Oversized T-Shirt', 'pastel-vibe-oversized-t-shirt', 'Bring positive energy to your everyday style with the Pastel Vibe Oversized T-Shirt. Designed in a beautiful pastel-yellow shade, this trendy tee features playful navy-blue doodle graphics, including a crown, smiley face, flowers, stars, headphones and feel-good typography.\n\nIts relaxed oversized silhouette and drop-shoulder sleeves create a comfortable streetwear look. Perfect for college, casual outings and everyday styling.', 1299.00, 1699.00, 1, 1, 1, '2026-12-02 06:10:56', '2026-12-02 06:10:56'),
(24, 1, 'QELMORA Social Introvert Oversized T-Shirt', 'qelmora-social-introvert-oversized-t-shirt', 'Express your personality with the QELMORA Social Introvert Oversized T-Shirt. Featuring bold graffiti-inspired typography in vibrant neon green and black, this statement tee celebrates individuality and personal space.\n\nThe back showcases a large SOCIAL INTROVERT graphic with a personality-inspired message, while the front features a small matching chest logo. Its relaxed oversized silhouette delivers effortless streetwear style and everyday comfort.\n\nColor: Orange\nFit:Oversized / Drop Shoulder\nFabric:Premium Cotton\nGSM:240 GSM (suggested)\nNeck: Ribbed Crew Neck\nFront: Small Social Introvert Logo\nBack: Large Graffiti Typography', 999.00, 1999.00, 1, 1, 1, '2026-12-02 07:33:43', '2026-12-02 07:33:43'),
(27, 1, 'SOCIAL Intro-Vert T-Shirt', 'social-intro-vert-t-shirt', 'Express your personality with the QELMORA Social Introvert Oversized T-Shirt. Featuring bold graffiti-inspired typography in vibrant neon green and black, this statement tee celebrates individuality and personal space.\n\nThe back showcases a large SOCIAL INTROVERT graphic with a personality-inspired message, while the front features a small matching chest logo. Its relaxed oversized silhouette delivers effortless streetwear style and everyday comfort.', 999.00, 1999.00, 1, 1, 1, '2026-12-02 07:35:42', '2026-12-02 07:35:42'),
(28, 1, 'Arctic Breeze Marble Running T-Shirt', 'arctic-breeze-marble-running-t-shirt', 'Upgrade your activewear collection with the Arctic Breeze Marble Running T-Shirt. Featuring a premium white and icy-blue marble pattern with subtle abstract crack detailing, this T-shirt delivers a modern athletic look. Designed with a comfortable round neckline, relaxed fit, and stylish signature-inspired chest graphic, it combines everyday comfort with sporty sophistication. Perfect for running, workouts, outdoor activities, and casual streetwear styling', 1499.00, 1999.00, 1, 1, 1, '2026-12-04 05:44:19', '2026-12-04 05:44:19'),
(29, 1, 'Dark Knight Vengeance Graphic T-Shirt', 'dark-knight-vengeance-graphic-t-shirt', 'Make a bold statement with the Dark Knight Vengeance Graphic T-Shirt. Featuring a striking red and black superhero-inspired graphic print on a premium white base, this T-shirt brings a powerful streetwear aesthetic. Designed with a classic round neckline, comfortable short sleeves, and a stylish regular fit, it is perfect for casual outings, bike rides, and everyday styling. A must-have piece for graphic tee lovers.', 1299.00, 1699.00, 1, 1, 1, '2026-12-04 05:45:15', '2026-12-04 05:45:15'),
(30, 1, 'Starboy Golden Lightning Graphic T-Shirt', 'starboy-golden-lightning-graphic-t-shirt', 'Elevate your everyday style with the Starboy Golden Lightning Graphic T-Shirt. Featuring a bold STAR BOY typography print with a striking golden lightning bolt and modern pixel-inspired detailing, this T-shirt delivers a premium streetwear look. Crafted for comfort with a classic round neckline, short sleeves, and a versatile regular fit. Perfect for casual outings, hangouts, and effortless everyday styling.', 999.00, 1499.00, 1, 1, 1, '2026-12-04 05:46:37', '2026-12-04 05:46:37'),
(31, 1, 'Essential Black Classic Oversized T-Shirt', 'essential-black-classic-oversized-t-shirt', 'Keep your style effortlessly minimal with the Essential Black Classic T-Shirt. Featuring a clean, solid-black design with no prints or graphics, this T-shirt delivers a timeless and versatile streetwear look. Designed with a classic round neckline, relaxed oversized fit, and comfortable short sleeves, it is perfect for everyday wear, casual outings, and effortless styling.', 999.00, 1499.00, 1, 1, 1, '2026-12-04 05:47:57', '2026-12-04 05:47:57'),
(32, 1, 'Tropical Bloom Floral Oversized T-Shirt', 'tropical-bloom-floral-oversized-t-shirt', 'Step up your streetwear game with the Tropical Bloom Floral Oversized T-Shirt. Featuring a bold artistic floral print in vibrant shades of green, beige, rust orange, and pink against a classic black base, this T-shirt delivers a unique contemporary look. Designed with a comfortable round neckline, relaxed oversized fit, and premium all-over graphic detailing. Perfect for casual outings, summer styling, and everyday streetwear fashion.', 1199.00, 1499.00, 1, 1, 1, '2026-12-04 05:49:21', '2026-12-04 05:49:21'),
(33, 1, 'Doctor Doom Supreme Graphic Oversized T-Shirt', 'doctor-doom-supreme-graphic-oversized-t-shirt', 'Make a bold streetwear statement with the Doctor Doom Supreme Graphic Oversized T-Shirt. Featuring a striking superhero-inspired Doctor Doom illustration with vibrant neon-lime typography and deep forest-green artwork on a crisp white base. Designed with a classic round neckline, relaxed oversized fit, and comfortable short sleeves, this T-shirt brings a powerful graphic aesthetic to your everyday wardrobe. Perfect for casual outings, streetwear styling, and graphic tee lovers.', 999.00, 1299.00, 1, 1, 1, '2026-12-04 05:50:11', '2026-12-04 05:50:11'),
(34, 1, 'Blush Pink Essential Oversized T-Shirt', 'blush-pink-essential-oversized-t-shirt', 'Add a touch of effortless elegance to your wardrobe with the Blush Pink Essential Oversized T-Shirt. Featuring a clean, solid pastel pink design with a minimal signature-style sleeve label, this T-shirt delivers a fresh and premium streetwear look. Designed with a classic round neckline, relaxed oversized fit, and drop-shoulder styling for maximum comfort. Perfect for casual outings, everyday wear, and modern streetwear fashion.', 999.00, 1399.00, 0, 1, 1, '2026-12-04 05:51:17', '2026-12-04 05:51:17'),
(35, 1, 'Squid Game 456 Graphic Oversized T-Shirt', 'squid-game-456-graphic-oversized-t-shirt', 'Level up your streetwear collection with the Squid Game 456 Graphic Oversized T-Shirt. Featuring iconic Squid Game-inspired character graphics, bold typography, and vibrant hot-pink and black detailing on a premium white base. The unique front artwork showcases the show\'s signature symbols and characters, creating a standout streetwear aesthetic. Designed with a classic round neckline, relaxed oversized fit, and drop shoulders for all-day comfort. Perfect for anime and series lovers, casual outings, and modern streetwear styling.', 999.00, 1499.00, 0, 1, 1, '2026-12-04 05:52:13', '2026-12-04 05:52:13'),
(36, 1, 'Kickoff Football Graphic Oversized T-Shirt', 'kickoff-football-graphic-oversized-t-shirt', 'Bring sporty energy to your everyday style with the Kickoff Football Graphic Oversized T-Shirt. Featuring bold golden-yellow KICKOFF typography, a classic football graphic, and stylish star detailing, this T-shirt creates a statement-making athletic streetwear look. Designed with a comfortable round neckline, relaxed oversized fit, and drop shoulders for effortless comfort. Perfect for football lovers, casual outings, and everyday streetwear styling.', 999.00, 1499.00, 0, 1, 1, '2026-12-04 05:53:10', '2026-12-04 05:53:10'),
(37, 1, 'Doctor Doom Crimson Logo Oversized T-Shirt', 'doctor-doom-crimson-logo-oversized-t-shirt', 'Stand out with the Doctor Doom Crimson Logo Oversized T-Shirt. Featuring bold red DOCTOR DOOM typography with an intricate golden emblem at the center, this T-shirt delivers a powerful superhero-inspired streetwear look. Designed with a premium yellow base, classic round neckline, relaxed oversized fit, and drop shoulders for all-day comfort. Perfect for casual outings, streetwear styling, and superhero graphic tee lovers.', 999.00, 1999.00, 1, 1, 1, '2026-12-04 05:54:23', '2026-12-04 05:54:23'),
(38, 2, 'Rooted in Luck Floral Graphic Oversized T-Shirt', 'rooted-in-luck-floral-graphic-oversized-t-shirt', 'Bring nature-inspired charm to your streetwear collection with the Rooted in Luck Floral Graphic Oversized T-Shirt. Featuring a vibrant neon-green potted plant illustration with elegant white typography and earthy brown detailing, this T-shirt creates a fresh and aesthetic look. Designed with a classic round neckline, relaxed oversized fit, and drop shoulders for all-day comfort. Perfect for casual outings, everyday styling, and nature-inspired fashion lovers.', 999.00, 1499.00, 1, 1, 1, '2026-12-04 06:05:25', '2026-12-04 06:05:25'),
(39, 2, 'Rooted in Luck Pink Floral Graphic Oversized T-Shirt', 'rooted-in-luck-pink-floral-graphic-oversized-t-shirt', 'Add a fresh and playful touch to your wardrobe with the Rooted in Luck Pink Floral Graphic Oversized T-Shirt. Featuring a vibrant neon-green potted plant illustration with stylish black typography and earthy brown detailing, this T-shirt creates a trendy and nature-inspired aesthetic. Designed with a classic round neckline, relaxed oversized fit, and drop shoulders for all-day comfort. Perfect for casual outings, everyday wear, and modern streetwear styling.', 1099.00, 1999.00, 1, 1, 1, '2026-12-04 06:07:01', '2026-12-04 06:07:01'),
(40, 2, 'One of a Kind Heart Puzzle Graphic Oversized T-Shirt', 'one-of-a-kind-heart-puzzle-graphic-oversized-t-shirt', 'Express your individuality with the One of a Kind Heart Puzzle Graphic Oversized T-Shirt. Featuring a beautifully illustrated heart made of interconnected puzzle pieces with elegant handwritten typography, this T-shirt represents uniqueness and individuality. Designed with a soft pastel yellow base, classic round neckline, relaxed oversized fit, and drop shoulders for a comfortable and trendy look. Perfect for casual outings, everyday wear, and aesthetic streetwear styling.', 1299.00, 1999.00, 1, 1, 1, '2026-12-04 06:08:12', '2026-12-04 06:08:12'),
(41, 2, 'One Of A Kind Heart Graphic Oversized T-Shirt', 'one-of-a-kind-heart-graphic-oversized-t-shirt', 'Add a touch of creativity to your everyday style with the One Of A Kind Heart Graphic Oversized T-Shirt. Featuring a unique puzzle-heart illustration with elegant typography, this tee brings a minimal yet expressive streetwear vibe. Crafted for all-day comfort with a relaxed oversized fit, it pairs effortlessly with jeans, cargos, and sneakers.', 1199.00, 1799.00, 1, 1, 1, '2026-12-04 06:09:32', '2026-12-04 06:09:32');

-- --------------------------------------------------------

--
-- Table structure for table `product_categories`
--

CREATE TABLE `product_categories` (
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product_categories`
--

INSERT INTO `product_categories` (`product_id`, `category_id`) VALUES
(1, 2),
(2, 2),
(3, 2),
(4, 2),
(5, 2),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(11, 1),
(12, 1),
(13, 1),
(21, 2),
(22, 2),
(23, 2),
(24, 1),
(27, 1),
(28, 1),
(29, 1),
(30, 1),
(31, 1),
(32, 1),
(33, 1),
(34, 1),
(35, 1),
(36, 1),
(37, 1),
(38, 2),
(39, 2),
(40, 2),
(41, 2);

-- --------------------------------------------------------

--
-- Table structure for table `product_media`
--

CREATE TABLE `product_media` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `resource_type` enum('image','video') NOT NULL DEFAULT 'image',
  `secure_url` varchar(1000) NOT NULL,
  `public_id` varchar(255) NOT NULL,
  `alt_text` varchar(255) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product_media`
--

INSERT INTO `product_media` (`id`, `product_id`, `resource_type`, `secure_url`, `public_id`, `alt_text`, `sort_order`, `created_at`) VALUES
(3, 1, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794807830/qelmora/products/rcg0ooxaaar4xiiohv7g.png', 'qelmora/products/rcg0ooxaaar4xiiohv7g', NULL, 0, '2026-11-16 05:44:54'),
(4, 1, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794807863/qelmora/products/nzioqbt7xavlviopuiyj.png', 'qelmora/products/nzioqbt7xavlviopuiyj', NULL, 1, '2026-11-16 05:44:54'),
(5, 2, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794808015/qelmora/products/jk9louldclufccm1ek9a.png', 'qelmora/products/jk9louldclufccm1ek9a', NULL, 0, '2026-11-16 05:46:09'),
(6, 2, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794808019/qelmora/products/vgvlvibmmpboemwfm9jc.png', 'qelmora/products/vgvlvibmmpboemwfm9jc', NULL, 1, '2026-11-16 05:46:09'),
(7, 3, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794808169/qelmora/products/e0yqmelanwignpmuaaif.png', 'qelmora/products/e0yqmelanwignpmuaaif', NULL, 0, '2026-11-16 05:48:37'),
(8, 3, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794808172/qelmora/products/owues3zvqj45tko7qu1g.png', 'qelmora/products/owues3zvqj45tko7qu1g', NULL, 1, '2026-11-16 05:48:37'),
(11, 4, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794808365/qelmora/products/uhk9mkeryohnnlsfkvtl.png', 'qelmora/products/uhk9mkeryohnnlsfkvtl', NULL, 0, '2026-11-16 05:51:47'),
(12, 4, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794808369/qelmora/products/hsmfb8cjza1omdzlhzgh.png', 'qelmora/products/hsmfb8cjza1omdzlhzgh', NULL, 1, '2026-11-16 05:51:47'),
(15, 5, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794808513/qelmora/products/tgdgy2mgumi3c6xbhd3x.png', 'qelmora/products/tgdgy2mgumi3c6xbhd3x', NULL, 0, '2026-11-16 05:54:13'),
(16, 5, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794808516/qelmora/products/nz4kmfpp9myqzt0i7bax.png', 'qelmora/products/nz4kmfpp9myqzt0i7bax', NULL, 1, '2026-11-16 05:54:13'),
(17, 6, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794814532/qelmora/products/klxfhpfoocss30uduha3.png', 'qelmora/products/klxfhpfoocss30uduha3', NULL, 0, '2026-11-16 07:34:51'),
(18, 6, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794814533/qelmora/products/t8fjz6kdxztkdi9lpne6.png', 'qelmora/products/t8fjz6kdxztkdi9lpne6', NULL, 1, '2026-11-16 07:34:51'),
(19, 7, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794814566/qelmora/products/ytmcczqkk7o4reaf88fo.png', 'qelmora/products/ytmcczqkk7o4reaf88fo', NULL, 0, '2026-11-16 07:35:29'),
(20, 7, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794814571/qelmora/products/ljftcnjrdqi017g2clio.png', 'qelmora/products/ljftcnjrdqi017g2clio', NULL, 1, '2026-11-16 07:35:29'),
(21, 7, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794814573/qelmora/products/kwtmzfypm5inn8yfxwfg.png', 'qelmora/products/kwtmzfypm5inn8yfxwfg', NULL, 2, '2026-11-16 07:35:29'),
(22, 8, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794814617/qelmora/products/pzrfnenpj50eybqdhevp.png', 'qelmora/products/pzrfnenpj50eybqdhevp', NULL, 0, '2026-11-16 07:36:24'),
(23, 8, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794814621/qelmora/products/ijeo9vua7aogg4xf6rth.png', 'qelmora/products/ijeo9vua7aogg4xf6rth', NULL, 1, '2026-11-16 07:36:24'),
(24, 9, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794814659/qelmora/products/pq7srizo6ozsucangkwl.png', 'qelmora/products/pq7srizo6ozsucangkwl', NULL, 0, '2026-11-16 07:37:01'),
(25, 9, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794814662/qelmora/products/lxccp8pz4rq4q6boaw9j.png', 'qelmora/products/lxccp8pz4rq4q6boaw9j', NULL, 1, '2026-11-16 07:37:01'),
(30, 11, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794814741/qelmora/products/u5xwrooam8onwu9ifyjv.png', 'qelmora/products/u5xwrooam8onwu9ifyjv', NULL, 0, '2026-11-16 07:40:48'),
(31, 11, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794814746/qelmora/products/vkcwph7yi7xyjtnywyut.png', 'qelmora/products/vkcwph7yi7xyjtnywyut', NULL, 1, '2026-11-16 07:40:48'),
(36, 12, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794814797/qelmora/products/v8zvh28ltrciyvwtvza5.png', 'qelmora/products/v8zvh28ltrciyvwtvza5', NULL, 0, '2026-11-16 07:44:50'),
(37, 12, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794814799/qelmora/products/bx2ya1znnkunkwnb1usb.png', 'qelmora/products/bx2ya1znnkunkwnb1usb', NULL, 1, '2026-11-16 07:44:50'),
(39, 13, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795423484/qelmora/products/glludjpqgimpbxsldsdf.png', 'qelmora/products/glludjpqgimpbxsldsdf', NULL, 0, '2026-11-23 08:45:29'),
(40, 13, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795423577/qelmora/products/sro53dvglh2lzis2aiu4.png', 'qelmora/products/sro53dvglh2lzis2aiu4', NULL, 1, '2026-11-23 08:45:29'),
(41, 13, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795423588/qelmora/products/yacsiovtc8slspxelydc.png', 'qelmora/products/yacsiovtc8slspxelydc', NULL, 2, '2026-11-23 08:45:29'),
(63, 21, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796191147/qelmora/products/tyo1lxl91z7wb4uldrzg.png', 'qelmora/products/tyo1lxl91z7wb4uldrzg', NULL, 0, '2026-12-02 05:58:13'),
(64, 21, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796191149/qelmora/products/dpwheognensiagvucfhs.png', 'qelmora/products/dpwheognensiagvucfhs', NULL, 1, '2026-12-02 05:58:13'),
(65, 21, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796191150/qelmora/products/ig5sgehmghew247yryex.png', 'qelmora/products/ig5sgehmghew247yryex', NULL, 2, '2026-12-02 05:58:13'),
(66, 22, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796191390/qelmora/products/ho6bqf5svpons25grhnf.png', 'qelmora/products/ho6bqf5svpons25grhnf', NULL, 0, '2026-12-02 06:02:58'),
(67, 22, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796191394/qelmora/products/dychgbdfp96pbk63kqsi.png', 'qelmora/products/dychgbdfp96pbk63kqsi', NULL, 1, '2026-12-02 06:02:58'),
(68, 22, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796191396/qelmora/products/odgaqyk46btarzrmbomn.png', 'qelmora/products/odgaqyk46btarzrmbomn', NULL, 2, '2026-12-02 06:02:58'),
(69, 22, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796191412/qelmora/products/qzfcxuckvpohk9ua7bhl.png', 'qelmora/products/qzfcxuckvpohk9ua7bhl', NULL, 3, '2026-12-02 06:02:58'),
(70, 23, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796191914/qelmora/products/aak9ryihyz0knvc8rnp5.png', 'qelmora/products/aak9ryihyz0knvc8rnp5', NULL, 0, '2026-12-02 06:10:56'),
(71, 23, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796191919/qelmora/products/lsxbbav4v5udypekjuro.png', 'qelmora/products/lsxbbav4v5udypekjuro', NULL, 1, '2026-12-02 06:10:56'),
(72, 23, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796191921/qelmora/products/n2fvlguuc25wrhccmnvb.png', 'qelmora/products/n2fvlguuc25wrhccmnvb', NULL, 2, '2026-12-02 06:10:56'),
(73, 23, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796191923/qelmora/products/dvxslcdgbajub5z5sxie.png', 'qelmora/products/dvxslcdgbajub5z5sxie', NULL, 3, '2026-12-02 06:10:56'),
(74, 24, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796196876/qelmora/products/fye3pafdd34adifrpylp.png', 'qelmora/products/fye3pafdd34adifrpylp', NULL, 0, '2026-12-02 07:33:43'),
(75, 24, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796196880/qelmora/products/k7dr7oylkxr4wmfp2jx8.png', 'qelmora/products/k7dr7oylkxr4wmfp2jx8', NULL, 1, '2026-12-02 07:33:43'),
(76, 24, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796196883/qelmora/products/rmocgmzdgu0nankyfgdq.png', 'qelmora/products/rmocgmzdgu0nankyfgdq', NULL, 2, '2026-12-02 07:33:43'),
(81, 27, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796196965/qelmora/products/gpebgwovawgwh3njtm4p.png', 'qelmora/products/gpebgwovawgwh3njtm4p', NULL, 0, '2026-12-02 07:35:42'),
(82, 27, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796196968/qelmora/products/c5bthyhnp4l7ytefq7mg.png', 'qelmora/products/c5bthyhnp4l7ytefq7mg', NULL, 1, '2026-12-02 07:35:42'),
(83, 27, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796196970/qelmora/products/sqire9bltpy5nwuenmvu.png', 'qelmora/products/sqire9bltpy5nwuenmvu', NULL, 2, '2026-12-02 07:35:42'),
(84, 27, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796196973/qelmora/products/qb9ezawcwkoa5odvak7p.png', 'qelmora/products/qb9ezawcwkoa5odvak7p', NULL, 3, '2026-12-02 07:35:42'),
(85, 28, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796363083/qelmora/products/hqoswsdfez8lzmtdrxev.png', 'qelmora/products/hqoswsdfez8lzmtdrxev', NULL, 0, '2026-12-04 05:44:19'),
(86, 28, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796363087/qelmora/products/kcuzh7nraklnd0tfiabr.png', 'qelmora/products/kcuzh7nraklnd0tfiabr', NULL, 1, '2026-12-04 05:44:19'),
(87, 29, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796363156/qelmora/products/kx6ottxfailkvmibifzr.png', 'qelmora/products/kx6ottxfailkvmibifzr', NULL, 0, '2026-12-04 05:45:15'),
(88, 29, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796363159/qelmora/products/vqdyst9lzs7hhkm5yijk.png', 'qelmora/products/vqdyst9lzs7hhkm5yijk', NULL, 1, '2026-12-04 05:45:15'),
(89, 29, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796363162/qelmora/products/vcekzwx7zirh32zbjvtf.png', 'qelmora/products/vcekzwx7zirh32zbjvtf', NULL, 2, '2026-12-04 05:45:15'),
(90, 30, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796363206/qelmora/products/jeqqzfmmsnezuq7pysnq.png', 'qelmora/products/jeqqzfmmsnezuq7pysnq', NULL, 0, '2026-12-04 05:46:37'),
(91, 30, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796363213/qelmora/products/ehn8052wmrjo0wufyb2i.png', 'qelmora/products/ehn8052wmrjo0wufyb2i', NULL, 1, '2026-12-04 05:46:37'),
(92, 30, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796363228/qelmora/products/joqvqamiokesld16ndq1.png', 'qelmora/products/joqvqamiokesld16ndq1', NULL, 2, '2026-12-04 05:46:37'),
(93, 31, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796363296/qelmora/products/yp1ccbblfpwzn9ugqs6u.png', 'qelmora/products/yp1ccbblfpwzn9ugqs6u', NULL, 0, '2026-12-04 05:47:57'),
(94, 31, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796363306/qelmora/products/leqmblgzydlfwybtljce.png', 'qelmora/products/leqmblgzydlfwybtljce', NULL, 1, '2026-12-04 05:47:57'),
(95, 32, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796363386/qelmora/products/dw0d4bblobvt4f3gjd5b.png', 'qelmora/products/dw0d4bblobvt4f3gjd5b', NULL, 0, '2026-12-04 05:49:21'),
(96, 32, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796363391/qelmora/products/zqoc6bgjfyybaugrw9k5.png', 'qelmora/products/zqoc6bgjfyybaugrw9k5', NULL, 1, '2026-12-04 05:49:21'),
(97, 34, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796363530/qelmora/products/vrpodo7o9cmo91ibdgs6.png', 'qelmora/products/vrpodo7o9cmo91ibdgs6', NULL, 0, '2026-12-04 05:51:17'),
(98, 34, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796363535/qelmora/products/aphxmdzhaflc2r92efkt.png', 'qelmora/products/aphxmdzhaflc2r92efkt', NULL, 1, '2026-12-04 05:51:17'),
(99, 34, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796363539/qelmora/products/csivpc9pbksy4obct7gf.png', 'qelmora/products/csivpc9pbksy4obct7gf', NULL, 2, '2026-12-04 05:51:17'),
(100, 35, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796363584/qelmora/products/io8xhhie30hmn0nven89.png', 'qelmora/products/io8xhhie30hmn0nven89', NULL, 0, '2026-12-04 05:52:13'),
(101, 35, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796363590/qelmora/products/zkcloir0ryfjqflwr0oe.png', 'qelmora/products/zkcloir0ryfjqflwr0oe', NULL, 1, '2026-12-04 05:52:13'),
(102, 36, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796363651/qelmora/products/jxpdhzql8r0lxwottskc.png', 'qelmora/products/jxpdhzql8r0lxwottskc', NULL, 0, '2026-12-04 05:53:10'),
(103, 36, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796363654/qelmora/products/mulguaszwkcdgtcblz4b.png', 'qelmora/products/mulguaszwkcdgtcblz4b', NULL, 1, '2026-12-04 05:53:10'),
(104, 37, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796363725/qelmora/products/lwvipgv8lox2xhnyqujx.png', 'qelmora/products/lwvipgv8lox2xhnyqujx', NULL, 0, '2026-12-04 05:54:23'),
(105, 37, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796363729/qelmora/products/fpxsglkqcqwbkv1yhv3k.png', 'qelmora/products/fpxsglkqcqwbkv1yhv3k', NULL, 1, '2026-12-04 05:54:23'),
(106, 33, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796363827/qelmora/products/pjm48pmohqfjenqs96iv.png', 'qelmora/products/pjm48pmohqfjenqs96iv', NULL, 0, '2026-12-04 05:56:12'),
(107, 33, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796363837/qelmora/products/owr6yktevmfvfr7r6yg6.png', 'qelmora/products/owr6yktevmfvfr7r6yg6', NULL, 1, '2026-12-04 05:56:12'),
(108, 33, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796363842/qelmora/products/hedg7qx3pzuhnkbrj0cs.png', 'qelmora/products/hedg7qx3pzuhnkbrj0cs', NULL, 2, '2026-12-04 05:56:12'),
(109, 38, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796364389/qelmora/products/uwhd5wue7az4b5xpxylp.png', 'qelmora/products/uwhd5wue7az4b5xpxylp', NULL, 0, '2026-12-04 06:05:25'),
(110, 38, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796364392/qelmora/products/efbkfjmd1evusdjtoghu.png', 'qelmora/products/efbkfjmd1evusdjtoghu', NULL, 1, '2026-12-04 06:05:25'),
(111, 38, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796364393/qelmora/products/r7vckln3umrltzgnsyfj.png', 'qelmora/products/r7vckln3umrltzgnsyfj', NULL, 2, '2026-12-04 06:05:25'),
(112, 39, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796364463/qelmora/products/curuilcc42brmw42o0ik.png', 'qelmora/products/curuilcc42brmw42o0ik', NULL, 0, '2026-12-04 06:07:01'),
(113, 39, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796364466/qelmora/products/mnzkhxpn9slzlrsypfuc.png', 'qelmora/products/mnzkhxpn9slzlrsypfuc', NULL, 1, '2026-12-04 06:07:01'),
(114, 39, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796364492/qelmora/products/ama7icqwrtev9d89udlx.png', 'qelmora/products/ama7icqwrtev9d89udlx', NULL, 2, '2026-12-04 06:07:01'),
(115, 40, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796364555/qelmora/products/vxfp7knqym9hassyfeci.png', 'qelmora/products/vxfp7knqym9hassyfeci', NULL, 0, '2026-12-04 06:08:12'),
(116, 40, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796364558/qelmora/products/vspkeyb2fk0iokrdno9p.png', 'qelmora/products/vspkeyb2fk0iokrdno9p', NULL, 1, '2026-12-04 06:08:12'),
(117, 40, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796364561/qelmora/products/ldxjzexzw5tlwygyo2pr.png', 'qelmora/products/ldxjzexzw5tlwygyo2pr', NULL, 2, '2026-12-04 06:08:12'),
(118, 41, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796364633/qelmora/products/ejoi3nxr5zfyjp99twwz.png', 'qelmora/products/ejoi3nxr5zfyjp99twwz', NULL, 0, '2026-12-04 06:09:32'),
(119, 41, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796364636/qelmora/products/qeft2fered06zgbsduvn.png', 'qelmora/products/qeft2fered06zgbsduvn', NULL, 1, '2026-12-04 06:09:32'),
(120, 41, 'image', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1796364639/qelmora/products/hd44pc97xwfhibuwaj9i.png', 'qelmora/products/hd44pc97xwfhibuwaj9i', NULL, 2, '2026-12-04 06:09:32');

-- --------------------------------------------------------

--
-- Table structure for table `product_variants`
--

CREATE TABLE `product_variants` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `sku` varchar(100) NOT NULL,
  `size` varchar(30) NOT NULL,
  `color` varchar(60) NOT NULL,
  `stock` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `price_override` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product_variants`
--

INSERT INTO `product_variants` (`id`, `product_id`, `sku`, `size`, `color`, `stock`, `price_override`, `created_at`, `updated_at`) VALUES
(4, 1, 'PANDAHOODIE-M-WHI', 'M', 'White', 10, NULL, '2026-11-16 05:44:54', '2026-11-16 05:44:54'),
(5, 1, 'PANDAHOODIE-S-WHI', 'S', 'White', 10, NULL, '2026-11-16 05:44:54', '2026-11-16 05:44:54'),
(6, 1, 'PANDAHOODIE-L-WHI', 'L', 'White', 10, NULL, '2026-11-16 05:44:54', '2026-11-16 05:44:54'),
(7, 2, 'PANDAHOODIEYELLOW-M-LY', 'M', 'LIGHT YELLOW', 10, NULL, '2026-11-16 05:46:09', '2026-11-16 05:46:09'),
(8, 3, 'BLACKHOODIE-M-BLAC', 'M', 'Black', 10, NULL, '2026-11-16 05:48:37', '2026-11-16 05:48:37'),
(9, 3, 'BLACKHOODIE-L-BLAC', 'L', 'Black', 10, NULL, '2026-11-16 05:48:37', '2026-11-16 05:48:37'),
(10, 3, 'BLACKHOODIE-S-BLAC', 'S', 'Black', 10, NULL, '2026-11-16 05:48:37', '2026-11-16 05:48:37'),
(14, 4, 'POSITIVEWIBEHOODIE-M-BLAC', 'M', 'Black', 10, NULL, '2026-11-16 05:51:47', '2026-11-16 05:51:47'),
(15, 4, 'POSITIVEWIBEHOODIE-L-BLAC', 'L', 'Black', 10, NULL, '2026-11-16 05:51:47', '2026-11-16 05:51:47'),
(16, 4, 'POSITIVEWIBEHOODIE-S-BLAC', 'S', 'Black', 10, NULL, '2026-11-16 05:51:47', '2026-11-16 05:51:47'),
(20, 5, 'BLUEHOODIE-M-LB', 'M', 'LIGHT BLUE', 10, NULL, '2026-11-16 05:54:13', '2026-11-16 05:54:13'),
(21, 5, 'BLUEHOODIE-S-LB', 'S', 'LIGHT BLUE', 10, NULL, '2026-11-16 05:54:13', '2026-11-16 05:54:13'),
(22, 5, 'BLUEHOODIE-L-LB', 'L', 'LIGHT BLUE', 10, NULL, '2026-11-16 05:54:13', '2026-11-16 05:54:13'),
(23, 6, 'BLACKPANTHERTSHIRT-M-BLAC', 'M', 'Black', 10, NULL, '2026-11-16 07:34:51', '2026-11-16 07:34:51'),
(24, 6, 'BLACKPANTHERTSHIRT-S-BLAC', 'S', 'Black', 10, NULL, '2026-11-16 07:34:51', '2026-11-16 07:34:51'),
(25, 6, 'BLACKPANTHERTSHIRT-L-BLAC', 'L', 'Black', 10, NULL, '2026-11-16 07:34:51', '2026-11-16 07:34:51'),
(26, 7, 'MICKYMOUSEHODDIE-M-BLAC', 'M', 'Black', 10, NULL, '2026-11-16 07:35:29', '2026-11-16 07:35:29'),
(27, 7, 'MICKYMOUSEHODDIE-L-BLAC', 'L', 'Black', 10, NULL, '2026-11-16 07:35:29', '2026-11-16 07:35:29'),
(28, 7, 'MICKYMOUSEHODDIE-S-BLAC', 'S', 'Black', 10, NULL, '2026-11-16 07:35:29', '2026-11-16 07:35:29'),
(29, 8, 'DUDECOOLTSHIRT-M-BLAC', 'M', 'Black', 10, NULL, '2026-11-16 07:36:24', '2026-11-16 07:36:24'),
(30, 8, 'DUDECOOLTSHIRT-L-BLAC', 'L', 'Black', 10, NULL, '2026-11-16 07:36:24', '2026-11-16 07:36:24'),
(31, 8, 'DUDECOOLTSHIRT-S-BLAC', 'S', 'Black', 10, NULL, '2026-11-16 07:36:24', '2026-11-16 07:36:24'),
(32, 9, 'PLAINTSHIRT-M-BLAC', 'M', 'Black', 10, NULL, '2026-11-16 07:37:01', '2026-11-16 07:37:01'),
(33, 9, 'PLAINTSHIRT-S-BLAC', 'S', 'Black', 10, NULL, '2026-11-16 07:37:01', '2026-11-16 07:37:01'),
(34, 9, 'PLAINTSHIRT-L-BLAC', 'L', 'Black', 9, NULL, '2026-11-16 07:37:01', '2026-11-21 08:34:08'),
(41, 11, 'PEACHHOODIE-M-BLAC', 'M', 'Black', 10, NULL, '2026-11-16 07:40:48', '2026-11-16 07:40:48'),
(42, 11, 'PEACHHOODIE-S-BLAC', 'S', 'Black', 7, NULL, '2026-11-16 07:40:48', '2026-11-21 08:33:45'),
(43, 11, 'PEACHHOODIE-L-BLAC', 'L', 'Black', 8, NULL, '2026-11-16 07:40:48', '2026-11-21 08:33:45'),
(50, 12, 'QUELMORASPECIALEDITION-M-BLAC', 'M', 'Black', 10, NULL, '2026-11-16 07:44:50', '2026-11-16 07:44:50'),
(51, 12, 'QUELMORASPECIALEDITION-S-BLAC', 'S', 'Black', 10, NULL, '2026-11-16 07:44:50', '2026-11-16 07:44:50'),
(52, 12, 'QUELMORASPECIALEDITION-L-BLAC', 'L', 'Black', 9, NULL, '2026-11-16 07:44:50', '2026-11-16 07:44:50'),
(54, 13, 'QEL-M-BLK', 'M', 'Black', 9, NULL, '2026-11-23 08:45:29', '2026-11-24 10:20:04'),
(62, 21, 'PETALPOPDOODLEOVERSIZEDT-M-BLAC', 'M', 'Black', 10, NULL, '2026-12-02 05:58:13', '2026-12-02 05:58:13'),
(63, 22, 'DRAGONDRIFTOVERSIZEDTSHI-M-BLAC', 'M', 'Black', 10, NULL, '2026-12-02 06:02:58', '2026-12-02 06:02:58'),
(64, 23, 'PASTELVIBEOVERSIZEDTSHIR-M-BLAC', 'M', 'Black', 10, NULL, '2026-12-02 06:10:56', '2026-12-02 06:10:56'),
(65, 24, 'QELMORASOCIALINTROVERTOV-M-BLAC', 'M', 'Black', 10, NULL, '2026-12-02 07:33:43', '2026-12-02 07:33:43'),
(67, 27, 'SOCIALINTROVERTTSHIRT-M-BLAC', 'M', 'Black', 10, NULL, '2026-12-02 07:35:42', '2026-12-02 07:35:42'),
(68, 28, 'ARCTICBREEZEMARBLERUNNIN-M-BLAC', 'M', 'Black', 10, NULL, '2026-12-04 05:44:19', '2026-12-04 05:44:19'),
(69, 29, 'DARKKNIGHTVENGEANCEGRAPH-M-BLAC', 'M', 'Black', 10, NULL, '2026-12-04 05:45:15', '2026-12-04 05:45:15'),
(70, 30, 'STARBOYGOLDENLIGHTNINGGR-M-BLAC', 'M', 'Black', 10, NULL, '2026-12-04 05:46:37', '2026-12-04 05:46:37'),
(71, 31, 'ESSENTIALBLACKCLASSICOVE-M-BLAC', 'M', 'Black', 10, NULL, '2026-12-04 05:47:57', '2026-12-04 05:47:57'),
(72, 32, 'TROPICALBLOOMFLORALOVERS-M-BLAC', 'M', 'Black', 10, NULL, '2026-12-04 05:49:21', '2026-12-04 05:49:21'),
(74, 34, 'BLUSHPINKESSENTIALOVERSI-M-BLAC', 'M', 'Black', 10, NULL, '2026-12-04 05:51:17', '2026-12-04 05:51:17'),
(75, 35, 'SQUIDGAME456GRAPHICOVERS-M-BLAC', 'M', 'Black', 10, NULL, '2026-12-04 05:52:13', '2026-12-04 05:52:13'),
(76, 36, 'KICKOFFFOOTBALLGRAPHICOV-M-BLAC', 'M', 'Black', 10, NULL, '2026-12-04 05:53:10', '2026-12-04 05:53:10'),
(77, 37, 'DOCTORDOOMCRIMSONLOGOOVE-M-BLAC', 'M', 'Black', 10, NULL, '2026-12-04 05:54:23', '2026-12-04 05:54:23'),
(78, 33, 'DOCTORDOOMSUPREMEGRAPHIC-M-BLAC', 'M', 'Black', 10, NULL, '2026-12-04 05:56:12', '2026-12-04 05:56:12'),
(79, 38, 'ROOTEDINLUCKFLORALGRAPHI-M-BLAC', 'M', 'Black', 10, NULL, '2026-12-04 06:05:25', '2026-12-04 06:05:25'),
(80, 39, 'ROOTEDINLUCKPINKFLORALGR-M-BLAC', 'M', 'Black', 10, NULL, '2026-12-04 06:07:01', '2026-12-04 06:07:01'),
(81, 40, 'ONEOFAKINDHEARTPUZZLEGRA-M-BLAC', 'M', 'Black', 10, NULL, '2026-12-04 06:08:12', '2026-12-04 06:08:12'),
(82, 41, 'ONEOFAKINDHEARTGRAPHICOV-M-BLAC', 'M', 'Black', 10, NULL, '2026-12-04 06:09:32', '2026-12-04 06:09:32');

-- --------------------------------------------------------

--
-- Table structure for table `signup_email_otps`
--

CREATE TABLE `signup_email_otps` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(190) NOT NULL,
  `name` varchar(120) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `otp_hash` varchar(64) NOT NULL,
  `expires_at` datetime NOT NULL,
  `attempts` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `phone` varchar(25) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `signup_email_otps`
--

INSERT INTO `signup_email_otps` (`id`, `email`, `name`, `password_hash`, `otp_hash`, `expires_at`, `attempts`, `created_at`, `phone`) VALUES
(2, 'dynaclean011@gmail.com', 'Ashutosh choudhary', '$2a$12$Vn8xPCKOan4l8uLuYcwOaOX7i0yUt.iSzYjboamzSTrjpD/wt7Xvi', 'baee7ee9353fac4868d88efe001092c225f139abd636b21fceca8b0f638f588b', '2026-11-24 11:12:08', 0, '2026-11-24 05:25:16', '9870605594');

-- --------------------------------------------------------

--
-- Table structure for table `site_sections`
--

CREATE TABLE `site_sections` (
  `section_key` varchar(40) NOT NULL,
  `eyebrow` varchar(120) NOT NULL DEFAULT '',
  `headline` text NOT NULL,
  `body` text DEFAULT NULL,
  `cta_label` varchar(80) DEFAULT NULL,
  `cta_link` varchar(500) DEFAULT NULL,
  `image_url` varchar(1000) DEFAULT NULL,
  `media_type` enum('image','video') NOT NULL DEFAULT 'image',
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `dark_image_url` varchar(1000) DEFAULT NULL,
  `dark_media_type` enum('image','video') NOT NULL DEFAULT 'image'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `site_sections`
--

INSERT INTO `site_sections` (`section_key`, `eyebrow`, `headline`, `body`, `cta_label`, `cta_link`, `image_url`, `media_type`, `updated_at`, `dark_image_url`, `dark_media_type`) VALUES
('about', 'About us', 'The QELMORA edit', 'Founded on the belief that luxury is restraint, QELMORA designs modular wardrobes for people who travel light and dress with intent. We partner with mills in Gujarat and Tamil Nadu, finish in small batches, and release only what we would wear ourselves.', NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794903540/qelmora/pages/cuaktpsubukvr2r4c4ah.png', 'image', '2026-11-17 08:17:57', NULL, 'image'),
('about_band', 'About', 'About page background', 'Full-width background on /about. Story image stays in About editor below.', NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795419480/qelmora/about-band/wogedpww89wdmtpmniqi.png', 'image', '2026-11-23 07:36:53', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795419478/qelmora/about-band/zr2ejisinapshiqkmm8x.png', 'image'),
('account_hero', 'Account', 'Profile header background', 'Wide lifestyle image behind the hello card on /account.', NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794996755/qelmora/account/nqnawm6gpu1doebtjq7n.png', 'image', '2026-11-18 10:11:31', NULL, 'image'),
('brand_story', 'Brand story', 'QELMORA began with a refusal — to chase trends, to shout, to compromise on the stitch.', 'We make fewer pieces, with better fiber, for people who treat clothing as identity, not ornament. Every release is a chapter — yours to wear in.', 'Read the full story', '/about', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794815545/qelmora/brand/p53szhqfwpbbr4hr4jls.png', 'image', '2026-11-16 07:51:22', NULL, 'image'),
('brand_story_band', 'Brand story', 'Brand story band background', 'Background for the homepage brand story section.', NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795251096/qelmora/brand-story/thjvnq65u6kkx3gkynz0.png', 'image', '2026-11-23 05:04:31', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795410338/qelmora/brand-story/krjt1ym0dwfcet8hi3iu.png', 'image'),
('contact', 'Contact', 'Client care', 'Mon–Sat, 10am–7pm IST\nBandra Kurla Complex, Mumbai, India', 'Fill the form or email us on', 'hello@qelmora.com', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794903553/qelmora/pages/prrgt2uebo8qbsishsem.png', 'image', '2026-11-17 08:18:11', NULL, 'image'),
('contact_band', 'Contact', 'Contact page background', 'Full-width background on /contact. Sidebar image stays in Contact editor below.', NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795419485/qelmora/contact-band/hjt67hdc6kbulgyphzbr.png', 'image', '2026-11-23 07:37:00', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795419488/qelmora/contact-band/zjsapbsjms4bjpa8jma1.png', 'image'),
('featured_collection_band', 'Featured collection', 'Featured collection band background', 'Background for the homepage featured collection section.', NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795253495/qelmora/featured/obmqjuzisg66htuqffq8.png', 'image', '2026-11-23 05:04:21', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795410328/qelmora/featured/roogjf43doqdwae5jq4z.png', 'image'),
('home_men_new_arrivals_band', 'New arrivals', 'Homepage — men\'s new arrivals', 'Background behind the Men\'s grid in Just landed / New arrivals on the homepage.', NULL, NULL, NULL, 'image', '2026-11-23 08:26:07', NULL, 'image'),
('home_women_new_arrivals_band', 'New arrivals', 'Homepage — women\'s new arrivals', 'Background behind the Women\'s grid in Just landed / New arrivals on the homepage.', NULL, NULL, NULL, 'image', '2026-11-23 08:26:07', NULL, 'image'),
('instagram', '@qelmora on Instagram', 'Instagram', NULL, NULL, 'https://instagram.com', NULL, 'image', '2026-11-14 07:12:26', NULL, 'image'),
('instagram_band', 'Instagram', 'Instagram band background', 'Background for the homepage Instagram feed section above the newsletter.', NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795254821/qelmora/instagram/goystmpxwfkbs4akvvb4.png', 'image', '2026-11-23 05:04:36', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795410343/qelmora/instagram/xfdlewppujypqptdrtbi.png', 'image'),
('just_landed_band', 'Just landed', 'Just landed strip background', 'Slim homepage band behind the “Just landed” eyebrow only (above New arrivals).', NULL, NULL, NULL, 'image', '2026-11-23 08:24:54', NULL, 'image'),
('login_banner', 'Join the edit', 'ALL EYES ON YOU', NULL, NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1794815534/qelmora/auth/n14eyqqwkvwvm8bobpep.png', 'image', '2026-11-16 07:51:12', NULL, 'image'),
('login_form_band', 'Login', 'Login form area background', 'Background behind the sign-in / register form column on /login and /register.', NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795422087/qelmora/login-form/ku1raiochvkyga1ohcqu.png', 'image', '2026-11-23 08:20:25', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795422088/qelmora/login-form/benpnemkhwvi4n5ujqyo.png', 'image'),
('login_page_band', 'Auth', 'Login page background', 'Full-page background behind /login, /register, and forgot-password. Side panel image stays in Login banner editor.', NULL, NULL, NULL, 'image', '2026-11-23 08:19:41', NULL, 'image'),
('newsletter_band', 'Newsletter', 'Newsletter band background', 'Background for the “Join the inner circle” band directly above the footer.', NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795250902/qelmora/newsletter/dgxjhgfvo3l2gqrwicu5.png', 'image', '2026-11-23 05:04:41', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795410347/qelmora/newsletter/zzauiuxdtqx7bc0jtbkz.png', 'image'),
('new_arrivals_band', 'New arrivals', 'New arrivals band background', 'Background behind the new arrivals block (Men & Women grids). Products are still from Admin → Products (new arrival).', NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795409773/qelmora/new-arrivals/zmnzuu6wufnicbv5krwb.png', 'image', '2026-11-23 07:20:08', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795418474/qelmora/new-arrivals/lzod8kcrrropkxbczeh3.png', 'image'),
('nowhere_else_band', 'Nowhere Else', 'Nowhere Else page background', 'Background behind /collections (Nowhere Else). Tiles still come from Admin → Nowhere Else.', NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795419429/qelmora/nowhere-else/awv9tclzdrnrklnfxqc0.png', 'image', '2026-11-23 07:36:02', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795419425/qelmora/nowhere-else/zpzic26qsu2xvdnxevvf.png', 'image'),
('promo_band', 'Promo', 'Limited offer promo band background', 'Full-width background behind the homepage limited offer promo strip. Photo/video in the card still comes from Admin → Banners (promo).', NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795409634/qelmora/promo-band/yfb4lc3i7lmfxpq2axnu.png', 'image', '2026-11-23 05:04:26', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795410333/qelmora/promo-band/ahw5zlijpwvqz8vfhoyq.png', 'image'),
('shop_by_category_band', 'Shop by category', 'Shop by category band background', 'Background behind the Shop by category block. Men/Women (or custom) tiles still come from Admin → Home shop by category.', NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795409704/qelmora/shop-by-category/wlnabut0dybisgrmr7zz.png', 'image', '2026-11-23 07:20:29', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795418496/qelmora/shop-by-category/gqsddehenasflier7uf1.png', 'image'),
('shop_men_best_sellers_band', 'Shop sections', 'Men — Best sellers', 'Best sellers block on /shop/men', NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795419132/qelmora/shop-men-best_sellers/crkcfoa94lcuxwn9dbwv.png', 'image', '2026-11-23 07:31:05', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795419128/qelmora/shop-men-best_sellers/r1yico7m0gg0jakti5xh.png', 'image'),
('shop_men_collection_band', 'Shop sections', 'Men — Shop the edit / Collection', 'Shop the edit block on /shop/men', NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795419072/qelmora/shop-men-collection/qw8pzhufpnzo9fp1cqmx.png', 'image', '2026-11-23 07:30:26', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795419093/qelmora/shop-men-collection/og0de0pou4wxjlpa0g0u.png', 'image'),
('shop_men_just_landed_band', 'Shop sections', 'Men\'s shop — Just landed strip', '“Just landed” eyebrow band on /shop/men (above New arrivals)', NULL, NULL, NULL, 'image', '2026-11-23 08:24:54', NULL, 'image'),
('shop_men_new_arrivals_band', 'Shop sections', 'Men — Just landed / New arrivals', 'Just landed block on /shop/men', NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795419113/qelmora/shop-men-new_arrivals/vt2qeednaiojth5oyxxs.png', 'image', '2026-11-23 07:30:45', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795419109/qelmora/shop-men-new_arrivals/vwdxb5ldi7aokclyjeq3.png', 'image'),
('shop_men_offers_band', 'Shop offers', 'Men\'s shop offers band background', 'Background behind the offer carousel on /shop/men. Offer slides still come from Admin → Shop offers.', NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795418666/qelmora/shop-offers-men/uryewziendtr6gmbxlpp.png', 'image', '2026-11-23 07:23:22', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795418668/qelmora/shop-offers-men/xwnqpm7udg3ukm8efjpw.png', 'image'),
('shop_men_products_band', 'Shop products', 'Men\'s shop products band background', 'Background behind the collection, new arrivals, trending, and best sellers on /shop/men. Products still come from Admin → Products.', NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795418792/qelmora/shop-products-men/htzqhqo4tkuumrqx9b9p.png', 'image', '2026-11-23 07:25:33', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795418799/qelmora/shop-products-men/xlmyx7ksjkpcklys77mt.png', 'image'),
('shop_men_trending_band', 'Shop sections', 'Men — Trending categories', 'Trending categories on /shop/men', NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795419119/qelmora/shop-men-trending/ik4dqrf3d8c9olskyifw.png', 'image', '2026-11-23 07:30:55', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795419122/qelmora/shop-men-trending/k9auw3yelcl6klxdthtt.png', 'image'),
('shop_women_best_sellers_band', 'Shop sections', 'Women — Best sellers', 'Best sellers block on /shop/women', NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795419179/qelmora/shop-women-best_sellers/hrtuww6lkeh4cth8zraa.png', 'image', '2026-11-23 07:31:52', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795419175/qelmora/shop-women-best_sellers/qvdhhtodpbnxkkekjhuy.png', 'image'),
('shop_women_collection_band', 'Shop sections', 'Women — Shop the edit / Collection', 'Shop the edit block on /shop/women', NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795419143/qelmora/shop-women-collection/bcwbkwfk9vqxxuaf1cf4.png', 'image', '2026-11-23 07:33:27', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795419275/qelmora/shop-women-collection/stxasktycpzni5uszni1.png', 'image'),
('shop_women_just_landed_band', 'Shop sections', 'Women\'s shop — Just landed strip', '“Just landed” eyebrow band on /shop/women (above New arrivals)', NULL, NULL, NULL, 'image', '2026-11-23 08:24:54', NULL, 'image'),
('shop_women_new_arrivals_band', 'Shop sections', 'Women — Just landed / New arrivals', 'Just landed block on /shop/women', NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795419153/qelmora/shop-women-new_arrivals/mpxyqh2jpzhauawtptxb.png', 'image', '2026-11-23 07:31:26', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795419149/qelmora/shop-women-new_arrivals/pzalh6rovkn2wh1sadpw.png', 'image'),
('shop_women_offers_band', 'Shop offers', 'Women\'s shop offers band background', 'Background behind the offer carousel on /shop/women. Offer slides still come from Admin → Shop offers.', NULL, NULL, NULL, 'image', '2026-11-23 07:22:39', NULL, 'image'),
('shop_women_products_band', 'Shop products', 'Women\'s shop products band background', 'Background behind the collection, new arrivals, trending, and best sellers on /shop/women. Products still come from Admin → Products.', NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795418919/qelmora/shop-products-women/xh2d2i8gyyplsqllmotc.png', 'image', '2026-11-23 07:27:36', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795418922/qelmora/shop-products-women/o3pptgxpqd97epohplis.png', 'image'),
('shop_women_trending_band', 'Shop sections', 'Women\'s shop — trending section', 'Trending categories on /shop/women', NULL, NULL, NULL, 'image', '2026-11-23 07:29:21', NULL, 'image'),
('site_footer', 'Footer', 'Site footer background', 'Optional full-width background image for the storefront footer.', NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795410358/qelmora/footer/tonmzb7qxbxdqq7wwiog.png', 'image', '2026-11-23 05:04:52', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795410352/qelmora/footer/ng3e5oap0xuzkxz3onho.png', 'image'),
('site_header_band', 'Header', 'Site header background', 'Background behind the sticky top navigation (after scroll on homepage; always on inner pages). Homepage hero overlay at top stays transparent.', NULL, NULL, 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795423027/qelmora/site-header/m6x59grqkkdl7iz7brjo.png', 'image', '2026-11-23 08:36:02', 'https://res.cloudinary.com/fkgd2lwv/image/upload/v1795423029/qelmora/site-header/hb2s2zhi7uqhy544j3wu.png', 'image');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(120) NOT NULL,
  `email` varchar(190) NOT NULL,
  `phone` varchar(25) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('customer','admin') NOT NULL DEFAULT 'customer',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `email_verified_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `password_hash`, `role`, `is_active`, `email_verified_at`, `created_at`, `updated_at`) VALUES
(1, 'test', 'test@gmail.com', '+919870605594', '$2a$12$JRqy6zmANJa.8ug9WIJlYuZmzIEm0nVuBijy9tXumcC6MuCvBjTTm', 'admin', 1, NULL, '2026-11-14 07:12:57', '2026-11-14 07:13:40'),
(2, 'test', 'test2@gmail.com', '+919870605594', '$2a$12$PCtuDIvPyyo3EwZ.tMed.u5USoXMc9BaN40HYNRqxktuFCp4CD7be', 'customer', 1, NULL, '2026-11-14 07:13:17', '2026-11-14 07:13:19');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `account_overview_tiles`
--
ALTER TABLE `account_overview_tiles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_account_tiles_active_sort` (`is_active`,`sort_order`);

--
-- Indexes for table `addresses`
--
ALTER TABLE `addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_address_user` (`user_id`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_cart_variant` (`cart_id`,`variant_id`),
  ADD KEY `fk_cart_item_variant` (`variant_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `idx_categories_active_sort` (`is_active`,`sort_order`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_contact_created` (`created_at`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `idx_coupons_code_active` (`code`,`is_active`);

--
-- Indexes for table `homepage_banners`
--
ALTER TABLE `homepage_banners`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_banners_placement` (`placement`,`is_active`,`sort_order`);

--
-- Indexes for table `instagram_posts`
--
ALTER TABLE `instagram_posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_instagram_active_sort` (`is_active`,`sort_order`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_number` (`order_number`),
  ADD KEY `idx_order_user_created` (`user_id`,`created_at`),
  ADD KEY `idx_order_status` (`order_status`),
  ADD KEY `idx_order_payment_status` (`payment_status`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_order_item_order` (`order_id`),
  ADD KEY `fk_order_item_variant` (`variant_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_reset_token` (`token_hash`),
  ADD KEY `idx_reset_user_expires` (`user_id`,`expires_at`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_payment_order` (`order_id`),
  ADD KEY `idx_payments_provider_order` (`provider_order_id`),
  ADD KEY `idx_payments_provider_payment` (`provider_payment_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `idx_products_active_created` (`is_active`,`created_at`),
  ADD KEY `idx_products_category` (`category_id`),
  ADD KEY `idx_products_featured` (`is_featured`,`is_active`),
  ADD KEY `idx_products_new_arrival` (`is_new_arrival`,`is_active`);

--
-- Indexes for table `product_categories`
--
ALTER TABLE `product_categories`
  ADD PRIMARY KEY (`product_id`,`category_id`),
  ADD KEY `idx_pc_category` (`category_id`);

--
-- Indexes for table `product_media`
--
ALTER TABLE `product_media`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_media_product_sort` (`product_id`,`sort_order`);

--
-- Indexes for table `product_variants`
--
ALTER TABLE `product_variants`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sku` (`sku`),
  ADD KEY `idx_variant_product` (`product_id`),
  ADD KEY `idx_variant_stock` (`stock`);

--
-- Indexes for table `signup_email_otps`
--
ALTER TABLE `signup_email_otps`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_signup_email` (`email`),
  ADD KEY `idx_signup_otp_expires` (`expires_at`);

--
-- Indexes for table `site_sections`
--
ALTER TABLE `site_sections`
  ADD PRIMARY KEY (`section_key`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_users_role` (`role`),
  ADD KEY `idx_users_active` (`is_active`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `account_overview_tiles`
--
ALTER TABLE `account_overview_tiles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `addresses`
--
ALTER TABLE `addresses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `homepage_banners`
--
ALTER TABLE `homepage_banners`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `instagram_posts`
--
ALTER TABLE `instagram_posts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `product_media`
--
ALTER TABLE `product_media`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=121;

--
-- AUTO_INCREMENT for table `product_variants`
--
ALTER TABLE `product_variants`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=83;

--
-- AUTO_INCREMENT for table `signup_email_otps`
--
ALTER TABLE `signup_email_otps`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `addresses`
--
ALTER TABLE `addresses`
  ADD CONSTRAINT `fk_address_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `fk_cart_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `fk_cart_item_cart` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_cart_item_variant` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_order_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `fk_order_item_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_order_item_variant` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD CONSTRAINT `fk_reset_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `fk_payment_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_products_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `product_categories`
--
ALTER TABLE `product_categories`
  ADD CONSTRAINT `fk_pc_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_pc_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_media`
--
ALTER TABLE `product_media`
  ADD CONSTRAINT `fk_media_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_variants`
--
ALTER TABLE `product_variants`
  ADD CONSTRAINT `fk_variant_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
