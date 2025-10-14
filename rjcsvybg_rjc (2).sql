-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Oct 14, 2025 at 04:22 PM
-- Server version: 11.4.8-MariaDB-cll-lve-log
-- PHP Version: 8.3.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `rjcsvybg_rjc`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `full_name_en` varchar(255) DEFAULT NULL,
  `full_name_ar` varchar(255) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `gender` enum('male','female','other','unspecified') DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `language` enum('en','ar') DEFAULT 'en',
  `profile_picture` varchar(255) DEFAULT NULL,
  `last_login` datetime DEFAULT NULL,
  `last_login_ip` varbinary(16) DEFAULT NULL,
  `last_login_ua` varchar(255) DEFAULT NULL,
  `last_logout` datetime DEFAULT NULL,
  `timezone` varchar(50) DEFAULT 'Asia/Riyadh',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `admin_password_resets`
--

CREATE TABLE `admin_password_resets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `admin_id` int(11) NOT NULL,
  `token_hash` char(64) NOT NULL,
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `comment_events`
--

CREATE TABLE `comment_events` (
  `id` int(10) UNSIGNED NOT NULL,
  `comment_id` int(10) UNSIGNED DEFAULT NULL,
  `equipment_id` int(11) NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `status_snapshot` varchar(16) DEFAULT NULL,
  `event_type` enum('created','updated','deleted') NOT NULL,
  `timestamp` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `company_contacts`
--

CREATE TABLE `company_contacts` (
  `id` int(10) UNSIGNED NOT NULL,
  `customer_id` int(10) UNSIGNED NOT NULL,
  `full_name_en` varchar(255) NOT NULL,
  `full_name_ar` varchar(255) NOT NULL,
  `position_en` varchar(255) DEFAULT NULL,
  `position_ar` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `profile_picture` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contact_forms`
--

CREATE TABLE `contact_forms` (
  `id` int(11) UNSIGNED NOT NULL,
  `title_en` varchar(255) NOT NULL,
  `title_ar` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `send_to_email` varchar(255) DEFAULT NULL,
  `welcome_message_en` text DEFAULT NULL,
  `welcome_message_ar` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contact_form_fields`
--

CREATE TABLE `contact_form_fields` (
  `id` int(11) UNSIGNED NOT NULL,
  `contact_form_id` int(11) UNSIGNED NOT NULL,
  `label_en` varchar(255) NOT NULL,
  `label_ar` varchar(255) NOT NULL,
  `type` enum('text','email','tel','textarea','select','date','time','datetime-local','number','file','url','password','checkbox','radio','hidden','color') NOT NULL DEFAULT 'text',
  `placeholder_en` varchar(255) DEFAULT NULL,
  `placeholder_ar` varchar(255) DEFAULT NULL,
  `required` tinyint(1) DEFAULT 0,
  `options` text DEFAULT NULL,
  `width` enum('col-md-12','col-md-6') NOT NULL DEFAULT 'col-md-12',
  `sort_order` int(11) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contact_form_submissions`
--

CREATE TABLE `contact_form_submissions` (
  `id` int(10) UNSIGNED NOT NULL,
  `contact_form_id` int(10) UNSIGNED NOT NULL,
  `submitted_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`submitted_data`)),
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `coupon_redemptions`
--

CREATE TABLE `coupon_redemptions` (
  `id` int(10) UNSIGNED NOT NULL,
  `coupon_id` int(10) UNSIGNED NOT NULL,
  `customer_id` int(10) UNSIGNED DEFAULT NULL,
  `quotation_id` int(10) UNSIGNED DEFAULT NULL,
  `order_id` int(10) UNSIGNED DEFAULT NULL,
  `amount_discounted` decimal(12,2) NOT NULL DEFAULT 0.00,
  `used_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `currencies`
--

CREATE TABLE `currencies` (
  `id` int(10) UNSIGNED NOT NULL,
  `code` varchar(10) NOT NULL,
  `symbol` varchar(10) NOT NULL,
  `name_en` varchar(100) DEFAULT NULL,
  `name_ar` varchar(100) DEFAULT NULL,
  `exchange_rate` decimal(15,6) NOT NULL DEFAULT 1.000000,
  `is_default` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` int(10) UNSIGNED NOT NULL,
  `company_name_en` varchar(255) NOT NULL,
  `company_name_ar` varchar(255) NOT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `building_number` varchar(50) DEFAULT NULL,
  `additional_number` varchar(50) DEFAULT NULL,
  `street_name_en` varchar(255) DEFAULT NULL,
  `street_name_ar` varchar(255) DEFAULT NULL,
  `district_en` varchar(255) DEFAULT NULL,
  `district_ar` varchar(255) DEFAULT NULL,
  `city_en` varchar(255) DEFAULT NULL,
  `city_ar` varchar(255) DEFAULT NULL,
  `postal_code` varchar(20) DEFAULT NULL,
  `country` varchar(10) DEFAULT NULL,
  `commercial_registration` varchar(100) DEFAULT NULL,
  `tax_number` varchar(100) DEFAULT NULL,
  `logo_url` varchar(255) DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `customer_activity_log`
--

CREATE TABLE `customer_activity_log` (
  `id` int(10) UNSIGNED NOT NULL,
  `customer_id` int(10) UNSIGNED NOT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `field_name` varchar(100) NOT NULL,
  `field_name_en` varchar(255) DEFAULT NULL,
  `field_name_ar` varchar(255) DEFAULT NULL,
  `old_value` text DEFAULT NULL,
  `new_value` text DEFAULT NULL,
  `action_type` enum('create','update','delete','upload') NOT NULL DEFAULT 'update',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `customer_equipment`
--

CREATE TABLE `customer_equipment` (
  `id` int(10) UNSIGNED NOT NULL,
  `customer_id` int(10) UNSIGNED NOT NULL,
  `equipment_name` varchar(255) NOT NULL,
  `engine_type` enum('electric','diesel','lpg','petrol','dual','manual') NOT NULL DEFAULT 'electric',
  `brand` varchar(100) DEFAULT NULL,
  `model` varchar(100) DEFAULT NULL,
  `serial_number` varchar(100) DEFAULT NULL,
  `manufacture_year` year(4) DEFAULT NULL,
  `working_hours` int(11) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `delivery_notes`
--

CREATE TABLE `delivery_notes` (
  `id` int(10) UNSIGNED NOT NULL,
  `dn_number` varchar(50) NOT NULL,
  `order_id` int(10) UNSIGNED NOT NULL,
  `customer_id` int(10) UNSIGNED NOT NULL,
  `contact_id` int(10) UNSIGNED DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `delivery_date` date DEFAULT NULL,
  `delivered_by` varchar(255) DEFAULT NULL,
  `received_by` varchar(255) DEFAULT NULL,
  `receiver_signature` varchar(255) DEFAULT NULL,
  `delivery_status` enum('pending','partial','completed','rejected') DEFAULT 'pending',
  `notes` text DEFAULT NULL,
  `notes_ar` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `delivery_note_items`
--

CREATE TABLE `delivery_note_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `delivery_note_id` int(10) UNSIGNED NOT NULL,
  `order_item_id` int(10) UNSIGNED DEFAULT NULL,
  `equipment_id` int(11) DEFAULT NULL,
  `description_en` varchar(255) DEFAULT NULL,
  `description_ar` varchar(255) DEFAULT NULL,
  `quantity_delivered` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `fleet_number` varchar(50) DEFAULT NULL,
  `serial_number` varchar(50) DEFAULT NULL,
  `model_number` varchar(50) DEFAULT NULL,
  `delivery_condition` enum('new','used','refurbished','damaged') DEFAULT 'used',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `document_counters`
--

CREATE TABLE `document_counters` (
  `id` int(10) UNSIGNED NOT NULL,
  `doc_type` varchar(50) NOT NULL,
  `prefix` varchar(20) DEFAULT NULL,
  `current_number` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `email_settings`
--

CREATE TABLE `email_settings` (
  `id` int(10) UNSIGNED NOT NULL,
  `smtp_host` varchar(255) NOT NULL,
  `smtp_port` int(11) NOT NULL DEFAULT 587,
  `smtp_username` varchar(255) NOT NULL,
  `smtp_password` varchar(255) NOT NULL,
  `smtp_encryption` enum('tls','ssl','none') DEFAULT 'tls',
  `from_email` varchar(255) NOT NULL,
  `from_name` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `email_settings`
--

INSERT INTO `email_settings` (`id`, `smtp_host`, `smtp_port`, `smtp_username`, `smtp_password`, `smtp_encryption`, `from_email`, `from_name`, `is_active`, `updated_at`) VALUES
(1, 'rjc.sa', 465, 'info@rjc.sa', 'Jor200310614@', 'ssl', 'no-reply@rjc.sa', 'Rakaz Al Joudah General Contracting', 1, '2025-09-29 09:51:36');

-- --------------------------------------------------------

--
-- Table structure for table `email_verifications`
--

CREATE TABLE `email_verifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `token_hash` char(64) NOT NULL,
  `sent_to_email` varchar(190) NOT NULL,
  `expires_at` datetime NOT NULL,
  `verified_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `equipment_brands`
--

CREATE TABLE `equipment_brands` (
  `id` int(11) NOT NULL,
  `name_en` varchar(255) NOT NULL,
  `name_ar` varchar(255) NOT NULL,
  `description_en` mediumtext DEFAULT NULL,
  `description_ar` mediumtext DEFAULT NULL,
  `slug` varchar(255) NOT NULL,
  `logo_url` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `meta_title_en` varchar(255) DEFAULT NULL,
  `meta_title_ar` varchar(255) DEFAULT NULL,
  `meta_description_en` text DEFAULT NULL,
  `meta_description_ar` text DEFAULT NULL,
  `meta_keywords_en` varchar(512) DEFAULT NULL,
  `meta_keywords_ar` varchar(512) DEFAULT NULL,
  `og_image_url` varchar(255) DEFAULT NULL,
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `equipment_categories`
--

CREATE TABLE `equipment_categories` (
  `id` int(11) NOT NULL,
  `name_en` varchar(255) NOT NULL,
  `name_ar` varchar(255) NOT NULL,
  `description_en` mediumtext DEFAULT NULL,
  `description_ar` mediumtext DEFAULT NULL,
  `slug` varchar(255) NOT NULL,
  `logo_url` varchar(255) DEFAULT NULL,
  `meta_title_en` varchar(255) DEFAULT NULL,
  `meta_title_ar` varchar(255) DEFAULT NULL,
  `meta_description_en` varchar(255) DEFAULT NULL,
  `meta_description_ar` varchar(255) DEFAULT NULL,
  `meta_keywords_en` varchar(512) DEFAULT NULL,
  `meta_keywords_ar` varchar(512) DEFAULT NULL,
  `og_image_url` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `updated_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `equipment_comments`
--

CREATE TABLE `equipment_comments` (
  `id` int(10) UNSIGNED NOT NULL,
  `equipment_id` int(11) NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `comment_text` text NOT NULL,
  `lang` enum('en','ar') DEFAULT 'en',
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'approved',
  `ip` varbinary(16) DEFAULT NULL,
  `ua` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `equipment_files`
--

CREATE TABLE `equipment_files` (
  `id` int(11) NOT NULL,
  `equipment_id` int(11) NOT NULL,
  `file_url` varchar(255) NOT NULL,
  `label_en` varchar(255) DEFAULT NULL,
  `label_ar` varchar(255) DEFAULT NULL,
  `file_type` enum('catalog','manual','datasheet') DEFAULT 'datasheet',
  `sort_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `equipment_filter_attributes`
--

CREATE TABLE `equipment_filter_attributes` (
  `id` int(11) NOT NULL,
  `name_en` varchar(255) NOT NULL,
  `name_ar` varchar(255) NOT NULL,
  `attribute_type` enum('text','number','range','select','checkbox') NOT NULL DEFAULT 'text',
  `is_global` tinyint(1) DEFAULT 0,
  `sort_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `equipment_filter_options`
--

CREATE TABLE `equipment_filter_options` (
  `id` int(11) NOT NULL,
  `attribute_id` int(11) NOT NULL,
  `value_en` varchar(255) NOT NULL,
  `value_ar` varchar(255) NOT NULL,
  `sort_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `equipment_images`
--

CREATE TABLE `equipment_images` (
  `id` int(11) NOT NULL,
  `equipment_id` int(11) NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `is_main` tinyint(1) DEFAULT 0,
  `sort_order` int(11) DEFAULT 0,
  `alt_en` varchar(255) DEFAULT NULL,
  `alt_ar` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `equipment_items`
--

CREATE TABLE `equipment_items` (
  `id` int(11) NOT NULL,
  `title_en` varchar(255) NOT NULL,
  `title_ar` varchar(255) NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `category_id` int(11) NOT NULL,
  `brand_id` int(11) DEFAULT NULL,
  `short_description_en` text DEFAULT NULL,
  `short_description_ar` text DEFAULT NULL,
  `full_description_en` text DEFAULT NULL,
  `full_description_ar` text DEFAULT NULL,
  `is_featured` tinyint(1) DEFAULT 0,
  `status` enum('draft','published','archived') DEFAULT 'published',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `purpose` enum('rent','sale','both') NOT NULL DEFAULT 'rent',
  `stock_quantity` int(11) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `rental_rate` decimal(10,2) DEFAULT NULL,
  `views_count` int(11) DEFAULT 0,
  `video_url` varchar(255) DEFAULT NULL,
  `motor_type` varchar(50) DEFAULT NULL,
  `forklift_type` varchar(100) DEFAULT NULL,
  `meta_title_en` varchar(255) DEFAULT NULL,
  `meta_title_ar` varchar(255) DEFAULT NULL,
  `meta_description_en` text DEFAULT NULL,
  `meta_description_ar` text DEFAULT NULL,
  `meta_keywords` text DEFAULT NULL,
  `meta_keywords_ar` text DEFAULT NULL,
  `sales_person_id` int(11) DEFAULT NULL,
  `jl_sku` varchar(100) DEFAULT NULL,
  `jl_mpn` varchar(100) DEFAULT NULL,
  `jl_gtin` varchar(50) DEFAULT NULL,
  `jl_identifier_exists` tinyint(1) NOT NULL DEFAULT 1,
  `jl_model` varchar(255) DEFAULT NULL,
  `jl_item_group_id` varchar(100) DEFAULT NULL,
  `jl_google_category` varchar(255) DEFAULT NULL,
  `jl_condition` varchar(100) DEFAULT NULL,
  `jl_availability` varchar(100) DEFAULT NULL,
  `jl_color_en` varchar(100) DEFAULT NULL,
  `jl_color_ar` varchar(100) DEFAULT NULL,
  `jl_material_en` varchar(100) DEFAULT NULL,
  `jl_material_ar` varchar(100) DEFAULT NULL,
  `jl_size` varchar(100) DEFAULT NULL,
  `jl_pattern` varchar(100) DEFAULT NULL,
  `jl_product_url` varchar(255) DEFAULT NULL,
  `jl_weight_value` decimal(10,2) DEFAULT NULL,
  `jl_weight_unit` char(3) DEFAULT NULL,
  `jl_height_value` decimal(10,2) DEFAULT NULL,
  `jl_height_unit` char(3) DEFAULT NULL,
  `jl_width_value` decimal(10,2) DEFAULT NULL,
  `jl_width_unit` char(3) DEFAULT NULL,
  `jl_depth_value` decimal(10,2) DEFAULT NULL,
  `jl_depth_unit` char(3) DEFAULT NULL,
  `jl_price_currency` char(3) DEFAULT 'SAR',
  `jl_price_valid_until` date DEFAULT NULL,
  `jl_sale_price_start` datetime DEFAULT NULL,
  `jl_sale_price_end` datetime DEFAULT NULL,
  `jl_rental_unit` varchar(20) DEFAULT NULL,
  `jl_ship_country` char(2) DEFAULT NULL,
  `jl_ship_region_en` varchar(255) DEFAULT NULL,
  `jl_ship_region_ar` varchar(255) DEFAULT NULL,
  `jl_ship_service` varchar(50) DEFAULT NULL,
  `jl_ship_cost` decimal(10,2) DEFAULT NULL,
  `jl_handling_min` int(11) DEFAULT NULL,
  `jl_handling_max` int(11) DEFAULT NULL,
  `jl_transit_min` int(11) DEFAULT NULL,
  `jl_transit_max` int(11) DEFAULT NULL,
  `jl_tax_country` char(2) DEFAULT NULL,
  `jl_tax_rate` decimal(5,2) DEFAULT NULL,
  `jl_returns_accepted` tinyint(1) DEFAULT NULL,
  `jl_return_country` char(2) DEFAULT NULL,
  `jl_return_method` varchar(20) DEFAULT NULL,
  `jl_return_fees` varchar(30) DEFAULT NULL,
  `jl_return_days` int(11) DEFAULT NULL,
  `jl_rating_value` decimal(3,1) DEFAULT NULL,
  `jl_best_rating` decimal(3,1) DEFAULT NULL,
  `jl_worst_rating` decimal(3,1) DEFAULT NULL,
  `jl_review_count` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `equipment_ratings`
--

CREATE TABLE `equipment_ratings` (
  `id` int(10) UNSIGNED NOT NULL,
  `equipment_id` int(11) NOT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `rating` tinyint(3) UNSIGNED NOT NULL,
  `ip` varbinary(16) DEFAULT NULL,
  `ua` varchar(255) DEFAULT NULL,
  `session_token` char(64) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `equipment_specifications`
--

CREATE TABLE `equipment_specifications` (
  `id` int(11) NOT NULL,
  `equipment_id` int(11) NOT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `label_en` varchar(255) NOT NULL,
  `label_ar` varchar(255) NOT NULL,
  `value_en` varchar(255) DEFAULT NULL,
  `value_ar` varchar(255) DEFAULT NULL,
  `sort_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `equipment_timesheets`
--

CREATE TABLE `equipment_timesheets` (
  `id` int(10) UNSIGNED NOT NULL,
  `project_id` int(10) UNSIGNED NOT NULL,
  `equipment_id` int(10) UNSIGNED NOT NULL,
  `timesheet_date` date NOT NULL,
  `day_name` varchar(10) DEFAULT NULL,
  `day_status` enum('WD','OFF','BD') NOT NULL DEFAULT 'WD',
  `working_hours` decimal(5,2) DEFAULT 0.00,
  `overtime_hours` decimal(5,2) DEFAULT 0.00,
  `breakdown_hours` decimal(5,2) DEFAULT 0.00,
  `total_hours` decimal(5,2) GENERATED ALWAYS AS (`working_hours` + `overtime_hours`) STORED,
  `notes` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `files`
--

CREATE TABLE `files` (
  `id` int(10) UNSIGNED NOT NULL,
  `related_type` varchar(50) NOT NULL,
  `related_id` int(10) UNSIGNED NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `file_size` bigint(20) UNSIGNED DEFAULT NULL,
  `file_type` varchar(20) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `visibility` enum('public','private') NOT NULL DEFAULT 'public',
  `uploaded_by` int(11) DEFAULT NULL,
  `uploaded_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `frontend_pages`
--

CREATE TABLE `frontend_pages` (
  `id` int(11) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `menu_type` varchar(50) DEFAULT NULL,
  `menu_order` int(11) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `title_en` varchar(255) DEFAULT NULL,
  `title_ar` varchar(255) DEFAULT NULL,
  `content_en` mediumtext DEFAULT NULL,
  `content_ar` mediumtext DEFAULT NULL,
  `seo_title_en` varchar(255) DEFAULT NULL,
  `seo_title_ar` varchar(255) DEFAULT NULL,
  `seo_description_en` text DEFAULT NULL,
  `seo_description_ar` text DEFAULT NULL,
  `seo_keywords_en` text DEFAULT NULL,
  `seo_keywords_ar` text DEFAULT NULL,
  `page_image` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `full_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `login_otps`
--

CREATE TABLE `login_otps` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_type` enum('user','admin') NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `phone` varchar(32) NOT NULL,
  `otp_hash` varchar(255) NOT NULL,
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `ip` varchar(45) DEFAULT NULL,
  `ua` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `media_library`
--

CREATE TABLE `media_library` (
  `id` int(10) UNSIGNED NOT NULL,
  `original_name` varchar(255) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_ext` varchar(16) NOT NULL,
  `mime_type` varchar(127) NOT NULL,
  `size_bytes` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `is_image` tinyint(1) NOT NULL DEFAULT 0,
  `width` int(10) UNSIGNED DEFAULT NULL,
  `height` int(10) UNSIGNED DEFAULT NULL,
  `alt_en` varchar(255) DEFAULT NULL,
  `alt_ar` varchar(255) DEFAULT NULL,
  `title_en` varchar(255) DEFAULT NULL,
  `title_ar` varchar(255) DEFAULT NULL,
  `uploaded_by` int(11) DEFAULT NULL,
  `folder_path` varchar(255) NOT NULL DEFAULT '',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `icon` varchar(50) NOT NULL DEFAULT 'bell',
  `type` enum('info','success','warning','danger') NOT NULL DEFAULT 'info',
  `title` varchar(255) NOT NULL,
  `title_ar` varchar(255) DEFAULT NULL,
  `message` text NOT NULL,
  `message_ar` text DEFAULT NULL,
  `link` varchar(500) DEFAULT '#',
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ;

--
-- Triggers `notifications`
--
DELIMITER $$
CREATE TRIGGER `trg_notif_after_insert` AFTER INSERT ON `notifications` FOR EACH ROW BEGIN
  -- Only create a push event for real end-users
  IF NEW.user_id IS NOT NULL THEN
    INSERT INTO notification_events (user_id, action, payload_json)
    VALUES (NEW.user_id, 'created', JSON_OBJECT('ids', JSON_ARRAY(NEW.id)));
  END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `notification_events`
--

CREATE TABLE `notification_events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `action` varchar(32) NOT NULL,
  `payload_json` longtext DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_number` varchar(50) DEFAULT NULL,
  `order_type` enum('sale','rental') NOT NULL,
  `quotation_id` int(10) UNSIGNED DEFAULT NULL,
  `customer_id` int(10) UNSIGNED NOT NULL,
  `contact_id` int(10) UNSIGNED DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `order_date` date NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `rental_type` enum('Daily','Weekly','Monthly','Yearly') DEFAULT NULL,
  `status` enum('draft','active','completed','cancelled') DEFAULT 'draft',
  `payment_terms` varchar(255) DEFAULT NULL,
  `payment_terms_ar` varchar(255) DEFAULT NULL,
  `delivery_terms` varchar(255) DEFAULT NULL,
  `delivery_terms_ar` varchar(255) DEFAULT NULL,
  `warranty` varchar(255) DEFAULT NULL,
  `warranty_ar` varchar(255) DEFAULT NULL,
  `currency_id` int(10) UNSIGNED DEFAULT NULL,
  `po_number` varchar(100) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `notes_ar` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_discounts`
--

CREATE TABLE `order_discounts` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_id` int(10) UNSIGNED NOT NULL,
  `order_item_id` int(10) UNSIGNED DEFAULT NULL,
  `promotion_id` int(10) UNSIGNED DEFAULT NULL,
  `coupon_id` int(10) UNSIGNED DEFAULT NULL,
  `discount_amount` decimal(12,2) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_id` int(10) UNSIGNED NOT NULL,
  `equipment_id` int(11) DEFAULT NULL,
  `description_en` varchar(255) DEFAULT NULL,
  `description_ar` varchar(255) DEFAULT NULL,
  `unit_price` decimal(10,2) DEFAULT 0.00,
  `quantity` int(10) UNSIGNED DEFAULT 1,
  `delivered_quantity` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `duration` int(10) UNSIGNED DEFAULT NULL,
  `discount` decimal(10,2) DEFAULT 0.00,
  `vat_id` int(10) UNSIGNED DEFAULT NULL,
  `total_price` decimal(10,2) DEFAULT 0.00,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `page_visits`
--

CREATE TABLE `page_visits` (
  `id` int(11) NOT NULL,
  `full_path` varchar(512) NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `visit_date` datetime DEFAULT current_timestamp(),
  `referer` varchar(512) DEFAULT NULL,
  `ref_type` enum('direct','internal','search','social','external') DEFAULT 'direct',
  `country` varchar(100) DEFAULT NULL,
  `region` varchar(100) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `token_hash` char(64) NOT NULL,
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pm_contracts`
--

CREATE TABLE `pm_contracts` (
  `id` int(10) UNSIGNED NOT NULL,
  `contract_number` varchar(50) NOT NULL,
  `pm_quotation_id` int(10) UNSIGNED DEFAULT NULL,
  `customer_id` int(10) UNSIGNED NOT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `service_interval` enum('monthly','quarterly','bi_annual','annual') DEFAULT 'annual',
  `duration_months` int(10) UNSIGNED NOT NULL DEFAULT 12,
  `currency_id` int(10) UNSIGNED DEFAULT NULL,
  `grand_total` decimal(12,2) DEFAULT 0.00,
  `status` enum('active','completed','cancelled') DEFAULT 'active',
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pm_contract_items`
--

CREATE TABLE `pm_contract_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `pm_contract_id` int(10) UNSIGNED NOT NULL,
  `equipment_id` int(10) UNSIGNED DEFAULT NULL,
  `unit_price` decimal(12,2) DEFAULT 0.00,
  `quantity` decimal(10,2) DEFAULT 1.00,
  `discount` decimal(10,2) DEFAULT 0.00,
  `vat_id` int(10) UNSIGNED DEFAULT NULL,
  `total_visits` int(10) UNSIGNED DEFAULT 0,
  `completed_visits` int(10) UNSIGNED DEFAULT 0,
  `total_price` decimal(12,2) GENERATED ALWAYS AS (`quantity` * `unit_price` - `discount`) STORED,
  `sort_order` int(10) UNSIGNED DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pm_quotations`
--

CREATE TABLE `pm_quotations` (
  `id` int(10) UNSIGNED NOT NULL,
  `quotation_number` varchar(50) DEFAULT NULL,
  `version` int(11) NOT NULL DEFAULT 0,
  `quotation_date` date NOT NULL,
  `valid_until` date DEFAULT NULL,
  `customer_id` int(10) UNSIGNED NOT NULL,
  `contact_id` int(10) UNSIGNED DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `project_id` int(10) UNSIGNED DEFAULT NULL,
  `equipment_id` int(11) DEFAULT NULL,
  `service_interval` enum('monthly','quarterly','bi_annual','annual') DEFAULT 'monthly',
  `duration_months` int(10) UNSIGNED DEFAULT 12,
  `payment_terms` varchar(255) DEFAULT NULL,
  `payment_terms_ar` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `notes_ar` text DEFAULT NULL,
  `terms_text` text DEFAULT NULL,
  `terms_text_ar` text DEFAULT NULL,
  `terms_file` varchar(255) DEFAULT NULL,
  `total_amount` decimal(12,2) DEFAULT 0.00,
  `currency_id` int(10) UNSIGNED DEFAULT NULL,
  `status` enum('draft','sent','approved','converted','rejected') DEFAULT 'draft',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pm_quotation_items`
--

CREATE TABLE `pm_quotation_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `pm_quotation_id` int(10) UNSIGNED NOT NULL,
  `equipment_id` int(10) UNSIGNED DEFAULT NULL,
  `unit_price` decimal(10,2) DEFAULT 0.00,
  `quantity` int(10) UNSIGNED DEFAULT 1,
  `discount` decimal(10,2) DEFAULT 0.00,
  `vat_id` int(10) UNSIGNED DEFAULT NULL,
  `total_price` decimal(10,2) DEFAULT 0.00,
  `sort_order` int(10) UNSIGNED DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pm_work_orders`
--

CREATE TABLE `pm_work_orders` (
  `id` int(10) UNSIGNED NOT NULL,
  `work_order_number` varchar(50) NOT NULL,
  `pm_contract_id` int(10) UNSIGNED NOT NULL,
  `customer_id` int(10) UNSIGNED NOT NULL,
  `site_id` int(10) UNSIGNED DEFAULT NULL,
  `period_year` smallint(5) UNSIGNED NOT NULL,
  `period_month` tinyint(3) UNSIGNED NOT NULL,
  `scheduled_date` date NOT NULL,
  `due_date` date DEFAULT NULL,
  `status` enum('draft','scheduled','in_progress','completed','cancelled') NOT NULL DEFAULT 'scheduled',
  `technician_id` int(10) UNSIGNED DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pm_work_order_items`
--

CREATE TABLE `pm_work_order_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `work_order_id` int(10) UNSIGNED NOT NULL,
  `pm_contract_item_id` int(10) UNSIGNED NOT NULL,
  `equipment_id` int(10) UNSIGNED NOT NULL,
  `working_hours` int(10) UNSIGNED DEFAULT NULL,
  `planned_visit_no` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `item_status` enum('planned','in_progress','completed','bd','no_access','suspended','rescheduled','cancelled') NOT NULL DEFAULT 'planned',
  `included_in_visit` tinyint(1) NOT NULL DEFAULT 1,
  `exclude_reason` varchar(255) DEFAULT NULL,
  `reschedule_to_date` date DEFAULT NULL,
  `reschedule_reason` varchar(255) DEFAULT NULL,
  `labor_minutes` int(10) UNSIGNED DEFAULT 0,
  `labor_cost` decimal(10,2) DEFAULT 0.00,
  `parts_cost` decimal(10,2) DEFAULT 0.00,
  `other_cost` decimal(10,2) DEFAULT 0.00,
  `total_cost` decimal(10,2) GENERATED ALWAYS AS (`labor_cost` + `parts_cost` + `other_cost`) STORED,
  `completed_by` int(10) UNSIGNED DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `po_status_history`
--

CREATE TABLE `po_status_history` (
  `id` int(10) UNSIGNED NOT NULL,
  `po_id` int(10) UNSIGNED NOT NULL,
  `status` enum('draft','sent','acknowledged','partially_received','completed','cancelled') NOT NULL,
  `notes` text DEFAULT NULL,
  `changed_by` int(11) DEFAULT NULL,
  `changed_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

CREATE TABLE `projects` (
  `id` int(10) UNSIGNED NOT NULL,
  `project_number` varchar(50) DEFAULT NULL,
  `order_id` int(10) UNSIGNED DEFAULT NULL,
  `customer_id` int(10) UNSIGNED DEFAULT NULL,
  `project_name` varchar(255) NOT NULL,
  `location` varchar(255) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `status` enum('active','on_hold','completed','cancelled') DEFAULT 'active',
  `notes` text DEFAULT NULL,
  `notes_ar` text DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_assignments`
--

CREATE TABLE `project_assignments` (
  `id` int(10) UNSIGNED NOT NULL,
  `project_id` int(10) UNSIGNED NOT NULL,
  `equipment_id` int(11) DEFAULT NULL,
  `fleet_number` varchar(100) DEFAULT NULL,
  `order_item_id` int(10) UNSIGNED DEFAULT NULL,
  `assigned_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_expenses`
--

CREATE TABLE `project_expenses` (
  `id` int(10) UNSIGNED NOT NULL,
  `project_id` int(10) UNSIGNED NOT NULL,
  `po_id` int(10) UNSIGNED DEFAULT NULL,
  `expense_type` varchar(100) NOT NULL,
  `amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `currency_id` int(10) UNSIGNED NOT NULL,
  `expense_date` date NOT NULL,
  `invoice_file` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `notes_ar` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `approved_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `assignment_id` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `promotions`
--

CREATE TABLE `promotions` (
  `id` int(10) UNSIGNED NOT NULL,
  `name_en` varchar(255) NOT NULL,
  `name_ar` varchar(255) DEFAULT NULL,
  `promo_type` enum('percent','amount') NOT NULL,
  `value` decimal(12,2) NOT NULL,
  `apply_to` enum('sale','rental','both') NOT NULL DEFAULT 'both',
  `per_item` tinyint(1) NOT NULL DEFAULT 1,
  `min_qty` decimal(10,2) DEFAULT NULL,
  `min_subtotal` decimal(12,2) DEFAULT NULL,
  `max_discount` decimal(12,2) DEFAULT NULL,
  `stackable` tinyint(1) NOT NULL DEFAULT 0,
  `priority` smallint(5) UNSIGNED NOT NULL DEFAULT 100,
  `auto_apply` tinyint(1) NOT NULL DEFAULT 1,
  `usage_limit_total` int(10) UNSIGNED DEFAULT NULL,
  `usage_limit_per_customer` int(10) UNSIGNED DEFAULT NULL,
  `starts_at` datetime DEFAULT NULL,
  `ends_at` datetime DEFAULT NULL,
  `status` enum('draft','active','paused','expired') NOT NULL DEFAULT 'active',
  `notes` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

-- --------------------------------------------------------

--
-- Table structure for table `promotion_coupons`
--

CREATE TABLE `promotion_coupons` (
  `id` int(10) UNSIGNED NOT NULL,
  `promotion_id` int(10) UNSIGNED NOT NULL,
  `code` varchar(64) NOT NULL,
  `usage_limit_total` int(10) UNSIGNED DEFAULT NULL,
  `usage_limit_per_customer` int(10) UNSIGNED DEFAULT NULL,
  `starts_at` datetime DEFAULT NULL,
  `ends_at` datetime DEFAULT NULL,
  `status` enum('active','paused','expired') NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_orders`
--

CREATE TABLE `purchase_orders` (
  `id` int(10) UNSIGNED NOT NULL,
  `po_number` varchar(50) NOT NULL,
  `reference_number` varchar(50) DEFAULT NULL,
  `rfq_id` int(10) UNSIGNED DEFAULT NULL,
  `supplier_id` int(10) UNSIGNED NOT NULL,
  `contact_id` int(10) UNSIGNED DEFAULT NULL,
  `project_id` int(10) UNSIGNED DEFAULT NULL,
  `po_date` date NOT NULL,
  `expected_delivery_date` date DEFAULT NULL,
  `currency_id` int(10) UNSIGNED NOT NULL,
  `delivery_location` varchar(255) DEFAULT NULL,
  `delivery_location_ar` varchar(255) DEFAULT NULL,
  `delivery_terms` text DEFAULT NULL,
  `delivery_terms_ar` text DEFAULT NULL,
  `payment_terms` text DEFAULT NULL,
  `payment_terms_ar` text DEFAULT NULL,
  `status` enum('draft','sent','acknowledged','partially_received','completed','cancelled') DEFAULT 'draft',
  `notes` text DEFAULT NULL,
  `notes_ar` text DEFAULT NULL,
  `terms_conditions` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `approved_by` int(11) DEFAULT NULL,
  `approved_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_order_items`
--

CREATE TABLE `purchase_order_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `po_id` int(10) UNSIGNED NOT NULL,
  `rfq_item_id` int(10) UNSIGNED DEFAULT NULL,
  `equipment_id` int(11) DEFAULT NULL,
  `description_en` text DEFAULT NULL,
  `description_ar` text DEFAULT NULL,
  `quantity` decimal(10,2) NOT NULL,
  `delivered_quantity` decimal(10,2) DEFAULT 0.00,
  `uom` varchar(50) DEFAULT NULL,
  `uom_ar` varchar(100) DEFAULT NULL,
  `unit_price` decimal(12,2) NOT NULL,
  `discount` decimal(10,2) DEFAULT 0.00,
  `vat_id` int(10) UNSIGNED DEFAULT NULL,
  `line_total` decimal(12,2) GENERATED ALWAYS AS (`quantity` * `unit_price` - `discount`) STORED,
  `required_date` date DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `purpose` enum('rent','buy','unspecified') DEFAULT 'unspecified',
  `rental_type` enum('Daily','Weekly','Monthly','Yearly') DEFAULT NULL,
  `duration` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quotations`
--

CREATE TABLE `quotations` (
  `id` int(10) UNSIGNED NOT NULL,
  `quotation_number` varchar(50) DEFAULT NULL,
  `version` int(11) NOT NULL DEFAULT 0,
  `offer_type` enum('sale','rental') NOT NULL,
  `rental_type` enum('Daily','Weekly','Monthly','Yearly') DEFAULT NULL,
  `quotation_date` date NOT NULL,
  `valid_until` date DEFAULT NULL,
  `customer_id` int(10) UNSIGNED NOT NULL,
  `contact_id` int(10) UNSIGNED DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `payment_terms` varchar(255) DEFAULT NULL,
  `payment_terms_ar` varchar(255) DEFAULT NULL,
  `delivery_terms` varchar(255) DEFAULT NULL,
  `delivery_terms_ar` varchar(255) DEFAULT NULL,
  `warranty` varchar(255) DEFAULT NULL,
  `warranty_ar` text DEFAULT NULL,
  `terms_text` text DEFAULT NULL,
  `terms_text_ar` text DEFAULT NULL,
  `terms_file` varchar(255) DEFAULT NULL,
  `currency_id` int(10) UNSIGNED DEFAULT NULL,
  `status` enum('draft','sent','approved','rejected') DEFAULT 'draft',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quotation_discounts`
--

CREATE TABLE `quotation_discounts` (
  `id` int(10) UNSIGNED NOT NULL,
  `quotation_id` int(10) UNSIGNED NOT NULL,
  `quotation_item_id` int(10) UNSIGNED DEFAULT NULL,
  `promotion_id` int(10) UNSIGNED DEFAULT NULL,
  `coupon_id` int(10) UNSIGNED DEFAULT NULL,
  `discount_amount` decimal(12,2) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quotation_items`
--

CREATE TABLE `quotation_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `quotation_id` int(10) UNSIGNED NOT NULL,
  `equipment_id` int(11) DEFAULT NULL,
  `description_en` varchar(255) DEFAULT NULL,
  `description_ar` varchar(255) DEFAULT NULL,
  `unit_en` varchar(100) DEFAULT NULL,
  `unit_ar` varchar(100) DEFAULT NULL,
  `delivery_time_en` varchar(255) DEFAULT NULL,
  `delivery_time_ar` varchar(255) DEFAULT NULL,
  `unit_price` decimal(10,2) DEFAULT 0.00,
  `quantity` int(10) UNSIGNED DEFAULT 1,
  `duration` int(10) UNSIGNED DEFAULT NULL,
  `discount` decimal(10,2) DEFAULT 0.00,
  `vat_id` int(10) UNSIGNED DEFAULT NULL,
  `total_price` decimal(10,2) DEFAULT 0.00,
  `sort_order` int(10) UNSIGNED DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `quotation_items`
--

INSERT INTO `quotation_items` (`id`, `quotation_id`, `equipment_id`, `description_en`, `description_ar`, `unit_en`, `unit_ar`, `delivery_time_en`, `delivery_time_ar`, `unit_price`, `quantity`, `duration`, `discount`, `vat_id`, `total_price`, `sort_order`, `created_at`, `updated_at`) VALUES
(67, 20, 35, 'LGMG Electric Scissor Lift Model: S1212E', '', 'Month/Unit', '', '2-3 Days', '', 5450.00, 4, 1, 0.00, 1, 25070.00, 0, '2025-07-10 10:26:37', '2025-07-10 10:26:37'),
(68, 20, NULL, 'Operator', '', 'Month/Person', '', '2-3 Days', '', 6500.00, 5, 1, 0.00, 1, 37375.00, 1, '2025-07-10 10:26:37', '2025-07-10 10:26:37'),
(69, 20, 36, 'LGMG Articulating Boom Lift (Diesel)  Model: T22J', '', 'Month/Unit', '', '2-3 Days', '', 12000.00, 1, 1, 0.00, 1, 13800.00, 2, '2025-07-10 10:26:37', '2025-07-10 10:26:37'),
(70, 20, NULL, 'Scissor Lift Transportations ( Two Ways)', '', 'Trip', '', '2-3 Days', '', 1500.00, 2, 1, 0.00, 1, 3450.00, 3, '2025-07-10 10:26:37', '2025-07-10 10:26:37'),
(71, 20, NULL, 'Boom Lift Transportations (Two Ways)', '', 'Trip', '', '2-3 Days', '', 1500.00, 2, 1, 0.00, 1, 3450.00, 4, '2025-07-10 10:26:37', '2025-07-10 10:26:37'),
(75, 21, NULL, '10 Meter Electrical Scissor Lift', 'تأجير رافعة مقصية كهربائية بارتفاع ١٠ أمتار', 'Unit/Month', 'وحدة/شهر', '2 Days', '', 4500.00, 2, 1, 0.00, 1, 10350.00, 0, '2025-07-14 05:17:19', '2025-07-14 05:17:19'),
(76, 21, NULL, 'Transportation', 'النقل', 'Trip', '', '2 Days', '', 1250.00, 2, 1, 0.00, 1, 2875.00, 1, '2025-07-14 05:17:19', '2025-07-14 05:17:19'),
(77, 22, 17, 'Rental Scissor Lifts', 'ايجار رافعة مقصية', NULL, 'وحدة/شهر', '', '', 3200.00, 10, 1, 0.00, 1, 36800.00, 0, '2025-07-16 07:18:41', '2025-07-16 07:18:41'),
(78, 22, NULL, 'Transportation', 'النقل', NULL, 'رحلة', '', '', 2000.00, 10, 1, 0.00, 1, 23000.00, 1, '2025-07-16 07:18:41', '2025-07-16 07:18:41'),
(81, 23, 34, 'Rental Genie GS-2632 Scissor Lift', 'إيجار رافعة مقصية Genie GS-2632', '', 'وحدة/شهر', '2 Days', '2 يوم', 4000.00, 2, 1, 0.00, 1, 9200.00, 0, '2025-07-16 19:49:03', '2025-07-16 19:49:03'),
(82, 23, NULL, 'Transportation', 'النقل', 'Trip', 'رحلة', '2 Days', '2 يوم', 750.00, 2, 1, 0.00, 1, 1725.00, 1, '2025-07-16 19:49:03', '2025-07-16 19:49:03'),
(85, 24, NULL, 'Rental Reach Trucks Lifting Height: 8000 mm', 'إيجار رافعة ريتش ترك بارتفاع 8000 ملم', 'Unit/Month', 'وحدة/شهر', '7-10 ايام', '', 8000.00, 7, 12, 0.00, 1, 772800.00, 1, '2025-07-17 08:52:20', '2025-07-17 08:52:20'),
(86, 24, NULL, 'Rental Reach Trucks Lifting Height: 6,500 mm', 'إيجار رافعة ريتش ترك بارتفاع 6500 ملم', 'Unit/Month', '', '7-10 Days', '7-10 أيام', 7500.00, 3, 12, 0.00, 1, 310500.00, 0, '2025-07-17 08:52:20', '2025-07-17 08:52:20'),
(91, 25, 31, 'Rental Scissor Lifts 8m Working Height', 'تأجير رافعة مقصية 8 متر', 'Unit/Month', 'وحدة/شهر', '2-3 Days', '2-3 أيام', 3200.00, 4, 1, 0.00, 1, 14720.00, 0, '2025-07-24 06:55:45', '2025-07-24 06:55:45'),
(92, 25, NULL, 'One time Mobilization & Demobilization charges for above units', 'رسوم النقل والسحب للمعدات المذكورة اعلاه', 'Trip', 'رحلة', '2-3 Days', '2-3 ايام', 2000.00, 4, 1, 0.00, 1, 9200.00, 1, '2025-07-24 06:55:45', '2025-07-24 06:55:45'),
(98, 27, 39, 'Rental Genie GS-3246 Scissor Lift ', 'تأجير رافعة مقصية جيني 3246', 'Unit/Month', 'وحدة/شهر', 'Ex-Stock', 'فوري', 5000.00, 1, 1, 0.00, 1, 5750.00, 0, '2025-07-30 06:30:30', '2025-07-30 06:30:30'),
(99, 27, NULL, 'Transportation (Pullout only)', 'نقل (عودة فقط)', '', 'رحلة', '-', '-', 750.00, 1, 1, 0.00, 1, 862.50, 1, '2025-07-30 06:30:30', '2025-07-30 06:30:30'),
(104, 28, 40, 'Rental Zoomlion Scissor Lift ZS0607E', 'تأجير رافعة مقصية زووم ليون ZS0607E', 'Unit/Month', 'وحدة/شهر', '2-3 Days', '2-3 أيام', 3200.00, 2, 1, 0.00, 1, 7360.00, 0, '2025-08-03 13:58:10', '2025-08-03 13:58:10'),
(105, 28, NULL, 'Transportations', 'نقل', 'Trip', 'رحلة', '2-3 Days', '2-3 أيام', 1000.00, 2, 1, 0.00, 1, 2300.00, 1, '2025-08-03 13:58:10', '2025-08-03 13:58:10'),
(109, 29, 39, 'Rental Siccsor Lift GS3246 (For the period: 07/08/2025 - 06/09/2025)', 'ايجار سيزرلف GS3246 (G32ES130 - 31 - 32 -33)', 'Unit/Month', 'وحدة/شهر', 'EX-STOCK', 'متوفر', 4500.00, 4, 1, 0.00, 1, 20700.00, 0, '2025-08-11 04:36:25', '2025-08-11 04:36:25'),
(119, 30, NULL, 'Rental Electric Forklifts TOYOTA FBE20', 'إيجار رافعات شوكية كهربائية نوع تويوتا FBE20', '', 'وحدة/شهر', '4 Weeks', '4 أسابيع', 5500.00, 11, 12, 0.00, 1, 834900.00, 1, '2025-08-18 03:55:55', '2025-08-18 03:55:55'),
(120, 30, NULL, 'Rental Reach Truck TOYOTA BT RRE160', 'إيجار ريتش ترك نوع تويوتا بي تي RRE160', '', 'وحدة/شهر', '4 Weeks', '4 أسابيع', 6500.00, 1, 12, 0.00, 1, 89700.00, 0, '2025-08-18 03:55:55', '2025-08-18 03:55:55'),
(121, 30, 18, 'Rental Pallet Stacker TOYOTA BT SPE160', 'إيجار تويوتا ستاكر BT SPE160', '', '', '4 Weeks', 'أربع أسابيع', 3500.00, 4, 12, 0.00, 1, 193200.00, 2, '2025-08-18 03:55:55', '2025-08-18 03:55:55'),
(122, 26, 17, 'Rental Scissor Lifts', 'ايجار رافعة مقصية', 'Unit/Month', 'وحدة/شهر', 'ex-stock', '', 3200.00, 10, 2, 0.00, 1, 73600.00, 0, '2025-08-19 05:51:14', '2025-08-19 05:51:14'),
(126, 31, 41, 'HANGCHA SCISSOR LIFT 14 m', '', 'Unit', '', '3-4 Weeks', '', 73500.00, 1, NULL, 0.00, 1, 84525.00, 0, '2025-08-24 05:59:09', '2025-08-24 05:59:09'),
(130, 34, 39, 'Rental Siccsor Lift GS3246 (For the period: 07/08/2025 - 06/09/2025)', 'ايجار سيزرلف GS3246 (G32ES130 - 31 - 32 -33)', 'Unit/Month', 'وحدة/شهر', 'EX-STOCK', 'متوفر', 4500.00, 4, 1, 0.00, 1, 20700.00, 0, '2025-08-26 05:43:24', '2025-08-26 05:43:24'),
(134, 35, NULL, 'Rental Scissor Lift Model: LGMG S0812-2 Work height max: 10 m', '', 'Month/Unit', '', '2 Days', '', 3500.00, 2, 9, 0.00, 1, 72450.00, 0, '2025-09-08 05:05:56', '2025-09-08 05:05:56'),
(135, 35, NULL, 'Rental Articulating Boom Lift Model: AR14J Max working height 16 m', '', 'Month/Unit', '', '2 Days', '', 8000.00, 2, 9, 0.00, 1, 165600.00, 1, '2025-09-08 05:05:56', '2025-09-08 05:05:56'),
(140, 36, 39, 'Rental 2 Units Scissor Lift (For the period: 01/09/2025 30/09/2025)', '', 'Unit/Month', '', 'Ex-Stock', '', 4500.00, 2, 1, 0.00, 1, 10350.00, 0, '2025-09-10 07:00:39', '2025-09-10 07:00:39'),
(147, 37, 39, 'Rental Siccsor Lift GS3246 (For the period: 08/09/2025 - 07/10/2025)', '', 'Unit/Month', 'وحدة/شهر', 'EX-STOCK', 'متوفر', 4500.00, 4, 1, 0.00, 1, 20700.00, 0, '2025-09-11 04:08:20', '2025-09-11 04:08:20'),
(148, 33, 39, 'Rental 2 Units Scissor Lift (For the period: 18/08/2025 16/09/2025)', '', 'Unit/Month', '', 'Ex-Stock', '', 4500.00, 2, 1, 0.00, 1, 10350.00, 0, '2025-09-11 04:14:09', '2025-09-11 04:14:09'),
(151, 39, 17, 'MONTHLY RENTAL ZOOMLION ZS0607E ELECTRIC SCISSOR LIFT', 'إيجار شهري زووم ليون سيزرلفت كهربائي موديل ZS0607E', 'UNIT/MONTH', 'وحدة/شهر', '1-2 DAYS', '1-2 أيام', 3300.00, 1, 1, 0.00, 1, 3795.00, 0, '2025-10-04 14:16:24', '2025-10-04 14:16:24'),
(152, 39, NULL, 'ROUND-TRIP TRANSPORTATION', 'أجور نقل ذهاب وإياب', 'TRIP', 'رحلة', '1-2 DAYS', '1-2 ايام', 500.00, 2, 1, 0.00, 1, 1150.00, 1, '2025-10-04 14:16:24', '2025-10-04 14:16:24'),
(153, 40, 17, 'MONTHLY RENTAL ZOOMLION ZS0607E ELECTRIC SCISSOR LIFT', 'إيجار شهري زووم ليون سيزرلفت كهربائي موديل ZS0607E', 'UNIT/WEEK', 'وحدة/شهر', '1-2 DAYS', '1-2 أيام', 1250.00, 1, 1, 0.00, 1, 1437.50, 0, '2025-10-05 13:30:37', '2025-10-05 13:30:37'),
(154, 40, NULL, 'ROUND-TRIP TRANSPORTATION', 'أجور نقل ذهاب وإياب', 'TRIP', 'رحلة', '1-2 DAYS', '1-2 ايام', 500.00, 2, 1, 0.00, 1, 1150.00, 1, '2025-10-05 13:30:37', '2025-10-05 13:30:37'),
(155, 41, 17, 'MONTHLY RENTAL ZOOMLION ZS0607E ELECTRIC SCISSOR LIFT', 'إيجار شهري زووم ليون سيزرلفت كهربائي موديل ZS0607E', 'UNIT/WEEK', 'وحدة/شهر', '1-2 DAYS', '1-2 أيام', 1250.00, 1, 1, 0.00, 1, 1437.50, 0, '2025-10-05 14:46:12', '2025-10-05 14:46:12'),
(173, 43, 57, 'HANGCHA 3 Ton Diesel Forklift', 'هنغشا ديزل فوركلفت 3 طن', 'Unit', 'وحدة', '1-2 Weeks', '1-2 أسابيع', 64500.00, 1, NULL, 0.00, 1, 74175.00, 0, '2025-10-07 21:33:34', '2025-10-07 21:33:34'),
(174, 42, 55, 'Rental Scissor Lift Dingli JCPT1612AC (16m)', '', 'Unit/Month', '', '2-3 Days', '', 5500.00, 1, 3, 0.00, 1, 18975.00, 3, '2025-10-08 01:23:51', '2025-10-08 01:23:51'),
(175, 42, 39, 'Rental Scissor Lift Genie GS-3246 (12m)', '', 'Unit/Month', '', '2-3 Days', '', 4250.00, 1, 3, 0.00, 1, 14662.50, 1, '2025-10-08 01:23:51', '2025-10-08 01:23:51'),
(176, 42, 40, 'Rental Scissor Lift Zoomlion ZS0607E (8m)', '', 'Unit/Month', '', '2-3 Days', '', 3200.00, 1, 3, 0.00, 1, 11040.00, 2, '2025-10-08 01:23:51', '2025-10-08 01:23:51'),
(177, 42, 56, 'Rental Diesel Forklift XCMG FD35T (3m)', '', 'Unit/Month', '', '2-3 Days', '', 4750.00, 1, 3, 0.00, 1, 16387.50, 0, '2025-10-08 01:23:51', '2025-10-08 01:23:51'),
(186, 45, NULL, 'Rental Electric Scissor Lift 8m Working Height', '', 'Day/Month', '', '1 Day', '', 1000.00, 1, 1, 0.00, 1, 1150.00, 1, '2025-10-12 16:46:24', '2025-10-12 16:46:24'),
(188, 46, 41, 'HANGCHA® 140XEN Electric Scissor Lift', '', 'Unit', '', '1 Week', '', 65000.00, 1, NULL, 0.00, 1, 74750.00, 1, '2025-10-14 11:04:52', '2025-10-14 11:04:52');

-- --------------------------------------------------------

--
-- Table structure for table `quotation_settings`
--

CREATE TABLE `quotation_settings` (
  `id` int(10) UNSIGNED NOT NULL,
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `repair_quotations`
--

CREATE TABLE `repair_quotations` (
  `id` int(10) UNSIGNED NOT NULL,
  `rq_number` varchar(50) NOT NULL,
  `version` int(11) NOT NULL DEFAULT 0,
  `quotation_date` date NOT NULL,
  `valid_until` date DEFAULT NULL,
  `customer_id` int(10) UNSIGNED NOT NULL,
  `contact_id` int(10) UNSIGNED DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `project_id` int(10) UNSIGNED DEFAULT NULL,
  `equipment_id` int(10) UNSIGNED DEFAULT NULL,
  `diagnosis` text DEFAULT NULL,
  `diagnosis_ar` text DEFAULT NULL,
  `payment_terms` varchar(255) DEFAULT NULL,
  `payment_terms_ar` varchar(255) DEFAULT NULL,
  `delivery_terms` varchar(255) DEFAULT NULL,
  `delivery_terms_ar` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `notes_ar` text DEFAULT NULL,
  `terms_text` text DEFAULT NULL,
  `terms_text_ar` text DEFAULT NULL,
  `terms_file` varchar(255) DEFAULT NULL,
  `currency_id` int(10) UNSIGNED DEFAULT NULL,
  `status` enum('draft','sent','approved','converted','rejected') DEFAULT 'draft',
  `po_number` varchar(100) DEFAULT NULL COMMENT 'Customer PO number',
  `total_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `repair_quotation_items`
--

CREATE TABLE `repair_quotation_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `repair_quotation_id` int(10) UNSIGNED NOT NULL,
  `description_en` varchar(255) DEFAULT NULL,
  `description_ar` varchar(255) DEFAULT NULL,
  `unit_en` varchar(100) DEFAULT NULL,
  `unit_ar` varchar(100) DEFAULT NULL,
  `quantity` decimal(10,2) NOT NULL DEFAULT 1.00,
  `unit_price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `discount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `vat_id` int(10) UNSIGNED DEFAULT NULL,
  `vat_percent_snapshot` decimal(5,2) DEFAULT NULL,
  `delivery_time_en` varchar(255) DEFAULT NULL,
  `delivery_time_ar` varchar(255) DEFAULT NULL,
  `line_subtotal` decimal(12,2) GENERATED ALWAYS AS (greatest(round(`quantity` * `unit_price` - `discount`,2),0.00)) STORED,
  `line_total` decimal(12,2) GENERATED ALWAYS AS (round(`line_subtotal` + case when `vat_percent_snapshot` is null then 0.00 else round(`line_subtotal` * (`vat_percent_snapshot` / 100),2) end,2)) STORED,
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `repair_work_orders`
--

CREATE TABLE `repair_work_orders` (
  `id` int(10) UNSIGNED NOT NULL,
  `work_order_number` varchar(50) NOT NULL,
  `repair_quotation_id` int(10) UNSIGNED NOT NULL,
  `customer_id` int(10) UNSIGNED NOT NULL,
  `equipment_id` int(10) UNSIGNED DEFAULT NULL,
  `scheduled_date` date NOT NULL,
  `due_date` date DEFAULT NULL,
  `status` enum('draft','scheduled','in_progress','completed','cancelled') NOT NULL DEFAULT 'scheduled',
  `technician_id` int(11) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `repair_work_order_items`
--

CREATE TABLE `repair_work_order_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `work_order_id` int(10) UNSIGNED NOT NULL,
  `repair_quotation_item_id` int(10) UNSIGNED DEFAULT NULL,
  `equipment_id` int(10) UNSIGNED DEFAULT NULL,
  `description_en` varchar(255) DEFAULT NULL,
  `description_ar` varchar(255) DEFAULT NULL,
  `quantity` decimal(10,2) NOT NULL DEFAULT 1.00,
  `labor_hours` decimal(5,2) NOT NULL DEFAULT 0.00,
  `labor_cost` decimal(10,2) NOT NULL DEFAULT 0.00,
  `parts_cost` decimal(10,2) NOT NULL DEFAULT 0.00,
  `other_cost` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total_cost` decimal(10,2) GENERATED ALWAYS AS (`labor_cost` + `parts_cost` + `other_cost`) STORED,
  `item_status` enum('planned','in_progress','completed','bd','no_access','suspended','rescheduled','cancelled') NOT NULL DEFAULT 'planned',
  `completed_by` int(11) DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rfqs`
--

CREATE TABLE `rfqs` (
  `id` int(10) UNSIGNED NOT NULL,
  `rfq_number` varchar(50) NOT NULL,
  `supplier_id` int(10) UNSIGNED NOT NULL,
  `contact_id` int(10) UNSIGNED DEFAULT NULL,
  `project_id` int(10) UNSIGNED DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `rfq_date` date NOT NULL,
  `response_deadline` date DEFAULT NULL,
  `currency_id` int(10) UNSIGNED DEFAULT NULL,
  `delivery_location` varchar(255) DEFAULT NULL,
  `status` enum('draft','sent','quoted','cancelled','closed') DEFAULT 'draft',
  `notes` text DEFAULT NULL,
  `notes_ar` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rfq_items`
--

CREATE TABLE `rfq_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `rfq_id` int(10) UNSIGNED NOT NULL,
  `equipment_id` int(11) DEFAULT NULL,
  `description_en` varchar(255) DEFAULT NULL,
  `description_ar` varchar(255) DEFAULT NULL,
  `quantity` int(10) UNSIGNED DEFAULT 1,
  `uom` varchar(50) DEFAULT NULL,
  `required_date` date DEFAULT NULL,
  `purpose` enum('rent','buy','unspecified') DEFAULT 'unspecified',
  `rental_type` enum('Daily','Weekly','Monthly','Yearly') DEFAULT NULL,
  `duration` int(10) UNSIGNED DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `notes_ar` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rfq_items`
--

INSERT INTO `rfq_items` (`id`, `rfq_id`, `equipment_id`, `description_en`, `description_ar`, `quantity`, `uom`, `required_date`, `purpose`, `rental_type`, `duration`, `notes`, `notes_ar`, `created_at`) VALUES
(2, 1, NULL, 'Used Electric Forklift 1.5T', 'رافعة كهربائية مستعملة حمولة 1.5 طن', 1, 'UNIT', '2025-08-13', 'buy', 'Daily', NULL, NULL, NULL, '2025-07-13 08:54:28'),
(4, 2, 16, 'Rental Scissor Lift 10m working hieght', 'استإجار سيزرلفت 10 متر', 1, 'Unit', '2025-07-20', 'rent', 'Daily', 1, NULL, NULL, '2025-07-13 09:12:04'),
(10, 3, NULL, 'Rental Forklift', 'إيجار فوركلفت', 1, 'Unit/Month', '2025-07-28', 'rent', 'Monthly', 1, NULL, NULL, '2025-07-13 18:47:33'),
(11, 3, 35, 'Scissor Lift 12 m', 'سيزرلفت 12 متر', 1, 'Unit/Month', '2025-07-20', 'rent', 'Monthly', 2, NULL, NULL, '2025-07-13 18:47:33'),
(12, 4, NULL, '10 Meter Electrical Scissor Lift', '', 1, 'Unit/Month', NULL, 'rent', 'Monthly', 1, NULL, NULL, '2025-07-13 19:07:38'),
(13, 4, NULL, '12 Meter Electrical Scissor Lift', '', 1, 'Unit/Month', NULL, 'rent', 'Monthly', 1, NULL, NULL, '2025-07-13 19:07:38'),
(14, 4, NULL, '14 Meter Electrical Scissor Lift', '', 1, 'Unit/Month', NULL, 'rent', 'Monthly', 1, NULL, NULL, '2025-07-13 19:07:38'),
(15, 5, NULL, '10 Meter Electrical Scissor Lift', '10 متر سيزرلفت كهربائية', 2, 'Unit/Month', '2025-07-16', 'rent', 'Monthly', 1, NULL, NULL, '2025-07-15 13:44:24'),
(17, 6, 34, 'Rental Genie GS-2632 Scissor Lift', 'إيجار رافعة مقصية جيني GS-2632', 2, 'Unit/Month', '2025-06-30', 'rent', 'Monthly', 1, NULL, NULL, '2025-07-16 20:08:59'),
(20, 7, NULL, 'Rental Diesel Generator 400kVA', 'ايجار مولد ديزل بقدرة 400kVA', 3, 'وحدة/شهر', '2025-08-01', 'rent', 'Monthly', 1, NULL, NULL, '2025-07-20 07:16:24'),
(21, 7, NULL, 'Supply Of Diesel', 'توريد ديزل', 20000, 'Litre', '2025-08-01', 'buy', 'Daily', NULL, NULL, NULL, '2025-07-20 07:16:24'),
(22, 8, 17, 'Monthly Rental Zoomlion ZS0607HD Scissor Lift', 'إستإجار شهري سيزرلفت زوم ليون ZS0607HD', 2, 'Unit/Month', '2025-08-05', 'rent', 'Monthly', 1, NULL, NULL, '2025-08-04 05:37:24'),
(25, 9, NULL, '1 month rental Scissor Lift platform 14 mtr', '', 2, 'unit', '0000-00-00', 'rent', 'Monthly', 1, NULL, NULL, '2025-09-24 04:41:11'),
(26, 9, NULL, '1 week rental Scissor Lift platform 14 mtr', '', 2, 'unit', '0000-00-00', 'rent', 'Weekly', 1, NULL, NULL, '2025-09-24 04:41:11'),
(27, 10, NULL, 'Rental Scissor Lift 12m Working Height', '', 1, 'unit/month', '2025-10-01', 'rent', 'Monthly', 5, NULL, NULL, '2025-09-24 04:54:36'),
(28, 10, NULL, 'Rental Scissor Lift 15m Working Height', '', 1, 'unit/month', '2025-10-01', 'rent', 'Monthly', 5, NULL, NULL, '2025-09-24 04:54:36');

-- --------------------------------------------------------

--
-- Table structure for table `showroom_settings`
--

CREATE TABLE `showroom_settings` (
  `id` int(11) NOT NULL,
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `slides`
--

CREATE TABLE `slides` (
  `id` int(10) UNSIGNED NOT NULL,
  `title_en` varchar(255) DEFAULT NULL,
  `title_ar` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `animation_type` varchar(20) DEFAULT 'fade',
  `loop` tinyint(1) DEFAULT 1,
  `autoplay` tinyint(1) DEFAULT 1,
  `show_arrows` tinyint(1) NOT NULL DEFAULT 1,
  `show_bullets` tinyint(1) NOT NULL DEFAULT 1,
  `arrow_style` varchar(50) DEFAULT 'default',
  `arrow_color` varchar(50) DEFAULT 'orange',
  `bullet_style` varchar(50) DEFAULT 'circle',
  `bullet_color` varchar(50) DEFAULT 'orange',
  `device_type` enum('desktop','mobile','both') NOT NULL DEFAULT 'both'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `slide_images`
--

CREATE TABLE `slide_images` (
  `id` int(10) UNSIGNED NOT NULL,
  `slide_id` int(10) UNSIGNED NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `title_en` text DEFAULT NULL,
  `title_ar` text DEFAULT NULL,
  `subtitle_en` text DEFAULT NULL,
  `subtitle_ar` text DEFAULT NULL,
  `link_url` varchar(255) DEFAULT NULL,
  `background_color` varchar(255) DEFAULT '#000000',
  `text_alignment` enum('left','center','right') DEFAULT 'center',
  `sort_order` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `duration` int(11) DEFAULT 5
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` int(10) UNSIGNED NOT NULL,
  `company_name_en` varchar(255) NOT NULL,
  `company_name_ar` varchar(255) NOT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `building_number` varchar(50) DEFAULT NULL,
  `additional_number` varchar(50) DEFAULT NULL,
  `street_name_en` varchar(255) DEFAULT NULL,
  `street_name_ar` varchar(255) DEFAULT NULL,
  `district_en` varchar(255) DEFAULT NULL,
  `district_ar` varchar(255) DEFAULT NULL,
  `city_en` varchar(255) DEFAULT NULL,
  `city_ar` varchar(255) DEFAULT NULL,
  `postal_code` varchar(20) DEFAULT NULL,
  `country` varchar(10) DEFAULT NULL,
  `commercial_registration` varchar(100) DEFAULT NULL,
  `tax_number` varchar(100) DEFAULT NULL,
  `logo_url` varchar(255) DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `supplier_contacts`
--

CREATE TABLE `supplier_contacts` (
  `id` int(10) UNSIGNED NOT NULL,
  `supplier_id` int(10) UNSIGNED NOT NULL,
  `full_name_en` varchar(255) NOT NULL,
  `full_name_ar` varchar(255) NOT NULL,
  `position_en` varchar(255) DEFAULT NULL,
  `position_ar` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `profile_picture` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `system_settings`
--

CREATE TABLE `system_settings` (
  `id` int(10) UNSIGNED NOT NULL,
  `site_name` varchar(255) DEFAULT 'جودة الرافعات',
  `website_url` varchar(255) DEFAULT NULL,
  `default_language` varchar(10) DEFAULT 'ar',
  `timezone` varchar(64) DEFAULT 'Asia/Riyadh',
  `favicon_path` varchar(255) DEFAULT '/assets/images/favicon.ico',
  `logo_dark_path` varchar(255) DEFAULT '/assets/images/logo-dark.png',
  `logo_light_path` varchar(255) DEFAULT '/assets/images/logo-light.png',
  `dashboard_welcome` text DEFAULT 'مرحبًا بك في لوحة تحكم جودة الرافعات',
  `show_stats_cards` tinyint(1) DEFAULT 1,
  `google_analytics_code` text DEFAULT NULL,
  `google_search_console_code` text DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `site_name_ar` varchar(255) DEFAULT NULL,
  `dashboard_welcome_ar` text DEFAULT NULL,
  `contact_email` varchar(255) DEFAULT NULL,
  `contact_phone` varchar(50) DEFAULT NULL,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_title_ar` varchar(255) DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `meta_keywords` text DEFAULT NULL,
  `facebook_link` varchar(255) DEFAULT NULL,
  `instagram_link` varchar(255) DEFAULT NULL,
  `x_link` varchar(255) DEFAULT NULL,
  `linkedin_link` varchar(255) DEFAULT NULL,
  `whatsapp_link` varchar(255) DEFAULT NULL,
  `youtube_link` varchar(255) DEFAULT NULL,
  `location_map_link` varchar(512) DEFAULT NULL,
  `meta_description_ar` text DEFAULT NULL,
  `meta_keywords_ar` text DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `cr` varchar(100) DEFAULT NULL,
  `vat` varchar(100) DEFAULT NULL,
  `address_ar` varchar(255) DEFAULT NULL,
  `google_maps_api_key` varchar(255) DEFAULT NULL,
  `google_maps_map_id` varchar(255) DEFAULT NULL,
  `map_marker_title` varchar(255) DEFAULT NULL,
  `map_marker_icon` varchar(500) DEFAULT NULL,
  `map_location` varchar(100) DEFAULT NULL,
  `map_zoom` tinyint(4) DEFAULT 15,
  `map_style` enum('roadmap','satellite') DEFAULT 'roadmap',
  `site_maintenance` tinyint(1) DEFAULT 0,
  `recaptcha_site_key` varchar(255) DEFAULT NULL,
  `recaptcha_secret_key` varchar(255) DEFAULT NULL,
  `recaptcha_version` enum('v2','v3') DEFAULT 'v3',
  `recaptcha_enabled` tinyint(1) DEFAULT 0,
  `indexnow_key` varchar(255) DEFAULT NULL,
  `sitemap_url_en` varchar(500) DEFAULT NULL,
  `sitemap_url_ar` varchar(500) DEFAULT NULL,
  `theme_name` varchar(100) DEFAULT 'light_blue',
  `consent_enabled` tinyint(1) NOT NULL DEFAULT 0,
  `consent_strategy` enum('basic','advanced') NOT NULL DEFAULT 'advanced',
  `consent_region_eu_only` tinyint(1) NOT NULL DEFAULT 0,
  `use_gtm` tinyint(1) NOT NULL DEFAULT 0,
  `gtm_container_id` varchar(32) DEFAULT NULL,
  `ga_measurement_id` varchar(32) DEFAULT NULL,
  `consent_default_ad_storage` enum('denied','granted') NOT NULL DEFAULT 'denied',
  `consent_default_analytics_storage` enum('denied','granted') NOT NULL DEFAULT 'denied',
  `consent_default_ad_user_data` enum('denied','granted') NOT NULL DEFAULT 'denied',
  `consent_default_ad_personalization` enum('denied','granted') NOT NULL DEFAULT 'denied',
  `consent_default_functionality_storage` enum('denied','granted') NOT NULL DEFAULT 'granted',
  `consent_default_security_storage` enum('denied','granted') NOT NULL DEFAULT 'granted'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `system_settings`
--

INSERT INTO `system_settings` (`id`, `site_name`, `website_url`, `default_language`, `timezone`, `favicon_path`, `logo_dark_path`, `logo_light_path`, `dashboard_welcome`, `show_stats_cards`, `google_analytics_code`, `google_search_console_code`, `updated_at`, `site_name_ar`, `dashboard_welcome_ar`, `contact_email`, `contact_phone`, `meta_title`, `meta_title_ar`, `meta_description`, `meta_keywords`, `facebook_link`, `instagram_link`, `x_link`, `linkedin_link`, `whatsapp_link`, `youtube_link`, `location_map_link`, `meta_description_ar`, `meta_keywords_ar`, `address`, `cr`, `vat`, `address_ar`, `google_maps_api_key`, `google_maps_map_id`, `map_marker_title`, `map_marker_icon`, `map_location`, `map_zoom`, `map_style`, `site_maintenance`, `recaptcha_site_key`, `recaptcha_secret_key`, `recaptcha_version`, `recaptcha_enabled`, `indexnow_key`, `sitemap_url_en`, `sitemap_url_ar`, `theme_name`, `consent_enabled`, `consent_strategy`, `consent_region_eu_only`, `use_gtm`, `gtm_container_id`, `ga_measurement_id`, `consent_default_ad_storage`, `consent_default_analytics_storage`, `consent_default_ad_user_data`, `consent_default_ad_personalization`, `consent_default_functionality_storage`, `consent_default_security_storage`) VALUES
(1, 'Rakaz Al Joudah General Contracting (RJGC)', 'https://www.rjc.sa', 'en', 'Asia/Riyadh', '/uploads/settings/68cfcbf901cbe.png', '/uploads/settings/68a6dd7805cd5.svg', '/uploads/settings/68a6dd7805ebf.png', '<p style=\"direction: ltr; \">Hi <b>Admin!</b></p><p style=\"direction: ltr; \">Welcome to your Dashboard</p>', 0, '<!-- Google tag (gtag.js) -->\r\n<script async src=\"https://www.googletagmanager.com/gtag/js?id=G-D5DJN53R9Q\"></script>\r\n<script>\r\n  window.dataLayer = window.dataLayer || [];\r\n  function gtag(){dataLayer.push(arguments);}\r\n  gtag(\'js\', new Date());\r\n\r\n  gtag(\'config\', \'G-D5DJN53R9Q\');\r\n</script>', '', '2025-09-29 09:51:36', 'ركاز الجودة للمقاولات العامة', '<p>هلا <b>يا مدير!</b></p>\r\n<p>مرحبا في <b>لوحة تحكمك</b></p>', 'info@rjc.sa', '+966533000674', 'Scissor Lift, Telehandler & Crane Rental in Saudi Arabia | Rakaz Al Joudah (RJGC)', 'تأجير وبيع رافعات مقصية وتيليسكوب ورافعات في السعودية | ركاز الجودة (RJGC)', 'Rakaz Al Joudah General Contracting (RJGC) provides scissor lifts, telehandlers, and cranes for rental and sales across Saudi Arabia. Trusted partner for major projects in Riyadh, Jeddah, and Dammam.', 'Rakaz Al Joudah General Contracting, RJGC, scissor lift rental Saudi Arabia, scissor lifts for sale Riyadh, scissor lift hire Jeddah, buy scissor lifts Saudi Arabia, telehandler rental Saudi Arabia, telehandlers for sale Riyadh, telehandler hire Jeddah, used telehandlers Saudi Arabia, crane rental Saudi Arabia, mobile crane rental Riyadh, tower crane hire Jeddah, cranes for sale Saudi Arabia, heavy equipment rental Saudi Arabia, construction equipment rental KSA, aerial work platforms Saudi Arabia, man lift rental Saudi Arabia, boom lift rental Saudi Arabia, forklift and lifting equipment Saudi Arabia', 'https://www.facebook.com/RakazJoudah', 'https://www.instagram.com/rjc_ksa', 'https://x.com/RakazJoudah', '', 'https://wa.me/966551137857', 'https://www.youtube.com/@rjc-sa', 'https://g.co/kgs/MznWpBn', 'شركة ركاز الجودة للمقاولات العامة (RJC) تقدم خدمات تأجير وبيع الرافعات المقصية، التلسكوبية والرافعات في السعودية. شريك موثوق للمشاريع الكبرى في الرياض، جدة، والدمام.', 'ركاز الجودة للمقاولات العامة، سيزرلف، سيزر لفت، مان لفت, RJGC, تأجير رافعات مقصية السعودية, رافعات مقصية للبيع الرياض, استئجار رافعة مقصية جدة, شراء رافعات مقصية السعودية, تأجير تلسكوب هاندلر السعودية, تلسكوبات للبيع الرياض, استئجار تلسكوب جدة, تلسكوبات مستعملة السعودية, تأجير رافعات السعودية, تأجير رافعات متحركة الرياض, استئجار رافعات برجية جدة, رافعات للبيع السعودية, تأجير معدات ثقيلة السعودية, تأجير معدات بناء السعودية, تأجير منصات عمل مرتفعة السعودية, تأجير مان لفت السعودية, تأجير بوم لفت السعودية, معدات رفع السعودية, بيع وتأجير رافعات في المملكة', '7279 Al Khubar Street\r\n5207 Al Khubar Al Janubiyah Dist.\r\nAl Khobar 34622\r\nSaudi Arabia', '2050175808', '301143888700003', 'شارع الخبر\r\nحي الخبر الجنوبية\r\nالخبر 34622\r\nالمملكة العربية السعودية', 'AIzaSyB33mo-PFiI70Hd4hp6HA0y-ki3TEDcHMI', 'ee16a923ff7ee14e6ceeea18', 'ركاز الجودة للمقاولات العامة | RJC', 'https://rjc.sa/uploads/media/ezgif-11c780bb6dd326.png', '26.270072,50.2072336', 20, 'roadmap', 0, '6Le_ZLkrAAAAAI7ohTwEA8at50-xrRfes6xFeXKg', '6Le_ZLkrAAAAAFqGZn6Y_yE1QyGkXVXfIS_X4-lO', 'v3', 1, '42663a48cdad428886e27814bcabbab9', 'https://rjc.sa/sitemap.xml.php?lang=en', 'https://rjc.sa/sitemap.xml.php?lang=ar', 'rjc', 1, 'basic', 0, 0, 'GTM-KGXCGQ53', 'G-D5DJN53R9Q', 'granted', 'granted', 'granted', 'granted', 'granted', 'granted');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `customer_id` int(10) UNSIGNED DEFAULT NULL,
  `contact_id` int(10) UNSIGNED DEFAULT NULL,
  `email` varchar(190) NOT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name_en` varchar(255) DEFAULT NULL,
  `full_name_ar` varchar(255) DEFAULT NULL,
  `status` enum('pending','active','suspended','deleted') NOT NULL DEFAULT 'pending',
  `language` enum('en','ar') DEFAULT 'ar',
  `email_verified_at` datetime DEFAULT NULL,
  `phone_verified_at` datetime DEFAULT NULL,
  `twofa_type` enum('none','totp','sms') NOT NULL DEFAULT 'none',
  `twofa_secret` varchar(255) DEFAULT NULL,
  `last_login_at` datetime DEFAULT NULL,
  `last_login_ip` varbinary(16) DEFAULT NULL,
  `last_login_ua` varchar(255) DEFAULT NULL,
  `registered_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_activities`
--

CREATE TABLE `user_activities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `action` varchar(64) NOT NULL,
  `details` longtext DEFAULT NULL,
  `ip_address` varbinary(16) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ;

-- --------------------------------------------------------

--
-- Table structure for table `user_login_attempts`
--

CREATE TABLE `user_login_attempts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(190) NOT NULL,
  `ip` varbinary(16) DEFAULT NULL,
  `succeeded` tinyint(1) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_sessions`
--

CREATE TABLE `user_sessions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `session_id` char(64) NOT NULL,
  `ip` varbinary(16) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `login_at` datetime NOT NULL DEFAULT current_timestamp(),
  `last_seen_at` datetime NOT NULL DEFAULT current_timestamp(),
  `expires_at` datetime DEFAULT NULL,
  `revoked_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_settings`
--

CREATE TABLE `user_settings` (
  `id` int(10) UNSIGNED NOT NULL,
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_settings`
--

INSERT INTO `user_settings` (`id`, `setting_key`, `setting_value`, `updated_at`) VALUES
(1, 'users_registration_enabled', '1', '2025-09-30 12:37:31'),
(2, 'users_login_enabled', '1', '2025-09-30 12:37:31'),
(3, 'users_email_verification_required', '1', '2025-09-30 12:37:31'),
(4, 'users_force_2fa', '0', '2025-09-30 12:37:31'),
(5, 'users_allow_password_reset', '1', '2025-09-30 12:37:31'),
(6, 'users_password_min_length', '8', '2025-09-30 12:37:31'),
(7, 'users_max_login_attempts', '2', '2025-09-30 12:37:31'),
(8, 'users_lockout_minutes', '15', '2025-09-30 12:37:31'),
(9, 'users_login_throttle_seconds', '2', '2025-09-30 12:37:31'),
(10, 'users_session_timeout_minutes', '1440', '2025-09-30 12:37:31');

-- --------------------------------------------------------

--
-- Table structure for table `vat_rates`
--

CREATE TABLE `vat_rates` (
  `id` int(10) UNSIGNED NOT NULL,
  `name_en` varchar(100) DEFAULT NULL,
  `name_ar` varchar(100) DEFAULT NULL,
  `percentage` decimal(5,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `vat_rates`
--

INSERT INTO `vat_rates` (`id`, `name_en`, `name_ar`, `percentage`) VALUES
(1, '%VAT 15', 'ضرية 15%', 15.00),
(2, 'VAT 0%', 'ضريبة 0%', 0.00),
(3, 'VAT 5%', 'ضريبة 5%', 5.00);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_active_promotions`
-- (See below for the actual view)
--
CREATE TABLE `v_active_promotions` (
`id` int(10) unsigned
,`name_en` varchar(255)
,`name_ar` varchar(255)
,`promo_type` enum('percent','amount')
,`value` decimal(12,2)
,`apply_to` enum('sale','rental','both')
,`per_item` tinyint(1)
,`min_qty` decimal(10,2)
,`min_subtotal` decimal(12,2)
,`max_discount` decimal(12,2)
,`stackable` tinyint(1)
,`priority` smallint(5) unsigned
,`auto_apply` tinyint(1)
,`usage_limit_total` int(10) unsigned
,`usage_limit_per_customer` int(10) unsigned
,`starts_at` datetime
,`ends_at` datetime
,`status` enum('draft','active','paused','expired')
,`notes` text
,`created_at` datetime
,`updated_at` datetime
);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `admin_password_resets`
--
ALTER TABLE `admin_password_resets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token_hash` (`token_hash`),
  ADD KEY `idx_apr_admin_exp` (`admin_id`,`expires_at`);

--
-- Indexes for table `comment_events`
--
ALTER TABLE `comment_events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ce_comment` (`comment_id`),
  ADD KEY `idx_ce_timestamp` (`timestamp`),
  ADD KEY `idx_comment_events_eq_id` (`equipment_id`,`id`),
  ADD KEY `idx_ce_eq_id` (`equipment_id`,`id`),
  ADD KEY `idx_ce_uid` (`user_id`),
  ADD KEY `idx_ce_type_id` (`event_type`,`id`);

--
-- Indexes for table `company_contacts`
--
ALTER TABLE `company_contacts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_customer_id` (`customer_id`);

--
-- Indexes for table `contact_forms`
--
ALTER TABLE `contact_forms`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `contact_form_fields`
--
ALTER TABLE `contact_form_fields`
  ADD PRIMARY KEY (`id`),
  ADD KEY `contact_form_id` (`contact_form_id`),
  ADD KEY `idx_cff_form_sort` (`contact_form_id`,`sort_order`);

--
-- Indexes for table `contact_form_submissions`
--
ALTER TABLE `contact_form_submissions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `contact_form_id` (`contact_form_id`),
  ADD KEY `idx_cfs_form_read_time` (`contact_form_id`,`is_read`,`submitted_at`);

--
-- Indexes for table `coupon_redemptions`
--
ALTER TABLE `coupon_redemptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_coupon` (`coupon_id`),
  ADD KEY `idx_customer` (`customer_id`),
  ADD KEY `idx_doc` (`quotation_id`,`order_id`),
  ADD KEY `fk_cr_order` (`order_id`);

--
-- Indexes for table `currencies`
--
ALTER TABLE `currencies`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_code` (`code`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_customer_admin` (`admin_id`);

--
-- Indexes for table `customer_activity_log`
--
ALTER TABLE `customer_activity_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_customer_id` (`customer_id`),
  ADD KEY `idx_admin_id` (`admin_id`);

--
-- Indexes for table `customer_equipment`
--
ALTER TABLE `customer_equipment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Indexes for table `delivery_notes`
--
ALTER TABLE `delivery_notes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_dn_order` (`order_id`),
  ADD KEY `fk_dn_customer` (`customer_id`),
  ADD KEY `fk_dn_contact` (`contact_id`),
  ADD KEY `fk_dn_admin` (`admin_id`);

--
-- Indexes for table `delivery_note_items`
--
ALTER TABLE `delivery_note_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_delivery_note_id` (`delivery_note_id`),
  ADD KEY `idx_order_item_id` (`order_item_id`),
  ADD KEY `idx_equipment_id` (`equipment_id`),
  ADD KEY `idx_fleet_number` (`fleet_number`),
  ADD KEY `idx_serial_number` (`serial_number`);

--
-- Indexes for table `document_counters`
--
ALTER TABLE `document_counters`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_doc_type` (`doc_type`);

--
-- Indexes for table `email_settings`
--
ALTER TABLE `email_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `email_verifications`
--
ALTER TABLE `email_verifications`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_ev_token` (`token_hash`),
  ADD KEY `idx_ev_user` (`user_id`,`expires_at`);

--
-- Indexes for table `equipment_brands`
--
ALTER TABLE `equipment_brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `equipment_categories`
--
ALTER TABLE `equipment_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `equipment_comments`
--
ALTER TABLE `equipment_comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ec_equipment_status` (`equipment_id`,`status`),
  ADD KEY `idx_ec_user` (`user_id`);

--
-- Indexes for table `equipment_files`
--
ALTER TABLE `equipment_files`
  ADD PRIMARY KEY (`id`),
  ADD KEY `equipment_id` (`equipment_id`);

--
-- Indexes for table `equipment_filter_attributes`
--
ALTER TABLE `equipment_filter_attributes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `equipment_filter_options`
--
ALTER TABLE `equipment_filter_options`
  ADD PRIMARY KEY (`id`),
  ADD KEY `attribute_id` (`attribute_id`);

--
-- Indexes for table `equipment_images`
--
ALTER TABLE `equipment_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `equipment_id` (`equipment_id`);

--
-- Indexes for table `equipment_items`
--
ALTER TABLE `equipment_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `brand_id` (`brand_id`),
  ADD KEY `fk_equipment_sales_admin` (`sales_person_id`),
  ADD KEY `idx_equipment_jl_sku` (`jl_sku`),
  ADD KEY `idx_equipment_jl_mpn` (`jl_mpn`),
  ADD KEY `idx_equipment_jl_gtin` (`jl_gtin`),
  ADD KEY `idx_equipment_jl_item_group_id` (`jl_item_group_id`);

--
-- Indexes for table `equipment_ratings`
--
ALTER TABLE `equipment_ratings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_er_equipment_ip` (`equipment_id`,`ip`),
  ADD UNIQUE KEY `uq_eq_user` (`equipment_id`,`user_id`),
  ADD UNIQUE KEY `uq_eq_sid` (`equipment_id`,`session_token`),
  ADD KEY `idx_er_equipment` (`equipment_id`),
  ADD KEY `idx_er_user` (`user_id`);

--
-- Indexes for table `equipment_specifications`
--
ALTER TABLE `equipment_specifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `equipment_id` (`equipment_id`);

--
-- Indexes for table `equipment_timesheets`
--
ALTER TABLE `equipment_timesheets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_timesheet` (`project_id`,`equipment_id`,`timesheet_date`),
  ADD KEY `fk_timesheets_equipment` (`equipment_id`);

--
-- Indexes for table `files`
--
ALTER TABLE `files`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_related` (`related_type`,`related_id`),
  ADD KEY `idx_uploaded_by` (`uploaded_by`);

--
-- Indexes for table `frontend_pages`
--
ALTER TABLE `frontend_pages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD UNIQUE KEY `full_path` (`full_path`),
  ADD UNIQUE KEY `full_path_2` (`full_path`),
  ADD KEY `parent_id` (`parent_id`);

--
-- Indexes for table `login_otps`
--
ALTER TABLE `login_otps`
  ADD PRIMARY KEY (`id`),
  ADD KEY `k_phone` (`phone`),
  ADD KEY `k_user` (`user_type`,`user_id`),
  ADD KEY `k_expires` (`expires_at`);

--
-- Indexes for table `media_library`
--
ALTER TABLE `media_library`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_folder_file` (`folder_path`,`file_name`),
  ADD KEY `idx_created_at` (`created_at`),
  ADD KEY `idx_is_image` (`is_image`),
  ADD KEY `idx_mime_type` (`mime_type`),
  ADD KEY `idx_original_name` (`original_name`),
  ADD KEY `idx_folder_path` (`folder_path`),
  ADD KEY `fk_media_uploaded_by` (`uploaded_by`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_notifications_admin` (`admin_id`),
  ADD KEY `idx_notifications_admin` (`admin_id`),
  ADD KEY `idx_notifications_created` (`admin_id`,`created_at`),
  ADD KEY `idx_notifications_unread` (`admin_id`,`is_read`),
  ADD KEY `idx_notifications_user` (`user_id`),
  ADD KEY `idx_notifications_user_created` (`user_id`,`created_at`),
  ADD KEY `idx_notifications_user_unread` (`user_id`,`is_read`);

--
-- Indexes for table `notification_events`
--
ALTER TABLE `notification_events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_created` (`user_id`,`created_at`),
  ADD KEY `idx_notification_events_admin_id` (`admin_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_number` (`order_number`),
  ADD KEY `fk_orders_customer` (`customer_id`),
  ADD KEY `fk_orders_contact` (`contact_id`),
  ADD KEY `fk_orders_admin` (`admin_id`),
  ADD KEY `fk_orders_currency` (`currency_id`),
  ADD KEY `fk_orders_quotation` (`quotation_id`);

--
-- Indexes for table `order_discounts`
--
ALTER TABLE `order_discounts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_o` (`order_id`),
  ADD KEY `idx_oi` (`order_item_id`),
  ADD KEY `fk_od_p` (`promotion_id`),
  ADD KEY `fk_od_c` (`coupon_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_order_items_order` (`order_id`),
  ADD KEY `fk_order_items_equipment` (`equipment_id`),
  ADD KEY `fk_order_items_vat` (`vat_id`);

--
-- Indexes for table `page_visits`
--
ALTER TABLE `page_visits`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ip_address` (`ip_address`),
  ADD KEY `fk_page_visits_path` (`full_path`),
  ADD KEY `idx_page_visits_path` (`full_path`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_pr_token` (`token_hash`),
  ADD KEY `idx_pr_user` (`user_id`,`expires_at`);

--
-- Indexes for table `pm_contracts`
--
ALTER TABLE `pm_contracts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `contract_number` (`contract_number`),
  ADD KEY `fk_pmc_customer` (`customer_id`),
  ADD KEY `fk_pmc_admin` (`admin_id`),
  ADD KEY `fk_pmc_currency` (`currency_id`),
  ADD KEY `fk_pmc_quotation` (`pm_quotation_id`);

--
-- Indexes for table `pm_contract_items`
--
ALTER TABLE `pm_contract_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_pmci_contract` (`pm_contract_id`),
  ADD KEY `fk_pmci_equipment` (`equipment_id`),
  ADD KEY `fk_pmci_vat` (`vat_id`);

--
-- Indexes for table `pm_quotations`
--
ALTER TABLE `pm_quotations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_pmq_customer` (`customer_id`),
  ADD KEY `fk_pmq_contact` (`contact_id`),
  ADD KEY `fk_pmq_admin` (`admin_id`),
  ADD KEY `fk_pmq_created_by` (`created_by`),
  ADD KEY `fk_pmq_project` (`project_id`),
  ADD KEY `fk_pmq_equipment` (`equipment_id`),
  ADD KEY `fk_pmq_currency` (`currency_id`);

--
-- Indexes for table `pm_quotation_items`
--
ALTER TABLE `pm_quotation_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_pmqi_quotation` (`pm_quotation_id`),
  ADD KEY `fk_pmqi_vat` (`vat_id`),
  ADD KEY `fk_pm_equipment` (`equipment_id`);

--
-- Indexes for table `pm_work_orders`
--
ALTER TABLE `pm_work_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_wo_number` (`work_order_number`),
  ADD UNIQUE KEY `uniq_period_per_contract` (`pm_contract_id`,`period_year`,`period_month`),
  ADD UNIQUE KEY `uniq_period_per_contract_site` (`pm_contract_id`,`period_year`,`period_month`,`site_id`),
  ADD KEY `idx_contract` (`pm_contract_id`),
  ADD KEY `idx_customer` (`customer_id`);

--
-- Indexes for table `pm_work_order_items`
--
ALTER TABLE `pm_work_order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_work_order` (`work_order_id`),
  ADD KEY `idx_contract_item` (`pm_contract_item_id`),
  ADD KEY `idx_equipment` (`equipment_id`);

--
-- Indexes for table `po_status_history`
--
ALTER TABLE `po_status_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `po_id` (`po_id`),
  ADD KEY `changed_by` (`changed_by`);

--
-- Indexes for table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `project_number` (`project_number`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `fk_projects_admin` (`admin_id`);

--
-- Indexes for table `project_assignments`
--
ALTER TABLE `project_assignments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_project_id` (`project_id`),
  ADD KEY `idx_equipment_id` (`equipment_id`),
  ADD KEY `idx_order_item_id` (`order_item_id`);

--
-- Indexes for table `project_expenses`
--
ALTER TABLE `project_expenses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `po_id` (`po_id`),
  ADD KEY `currency_id` (`currency_id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `approved_by` (`approved_by`),
  ADD KEY `fk_expense_assignment` (`assignment_id`);

--
-- Indexes for table `promotions`
--
ALTER TABLE `promotions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_status_time` (`status`,`starts_at`,`ends_at`);

--
-- Indexes for table `promotion_coupons`
--
ALTER TABLE `promotion_coupons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_code` (`code`),
  ADD KEY `idx_promo` (`promotion_id`);

--
-- Indexes for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `po_number` (`po_number`),
  ADD KEY `rfq_id` (`rfq_id`),
  ADD KEY `supplier_id` (`supplier_id`),
  ADD KEY `contact_id` (`contact_id`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `currency_id` (`currency_id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `approved_by` (`approved_by`);

--
-- Indexes for table `purchase_order_items`
--
ALTER TABLE `purchase_order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `po_id` (`po_id`),
  ADD KEY `rfq_item_id` (`rfq_item_id`),
  ADD KEY `equipment_id` (`equipment_id`),
  ADD KEY `vat_id` (`vat_id`);

--
-- Indexes for table `quotations`
--
ALTER TABLE `quotations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_quotations_customer` (`customer_id`),
  ADD KEY `fk_quotations_contact` (`contact_id`),
  ADD KEY `fk_quotations_admin` (`admin_id`),
  ADD KEY `fk_quotations_created_by` (`created_by`),
  ADD KEY `fk_quotations_currency` (`currency_id`);

--
-- Indexes for table `quotation_discounts`
--
ALTER TABLE `quotation_discounts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_q` (`quotation_id`),
  ADD KEY `idx_qi` (`quotation_item_id`),
  ADD KEY `fk_qd_p` (`promotion_id`),
  ADD KEY `fk_qd_c` (`coupon_id`);

--
-- Indexes for table `quotation_items`
--
ALTER TABLE `quotation_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_qi_quotation` (`quotation_id`),
  ADD KEY `fk_qi_equipment` (`equipment_id`),
  ADD KEY `fk_qi_vat` (`vat_id`);

--
-- Indexes for table `quotation_settings`
--
ALTER TABLE `quotation_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_setting_key` (`setting_key`);

--
-- Indexes for table `repair_quotations`
--
ALTER TABLE `repair_quotations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_rq_number_version` (`rq_number`,`version`),
  ADD KEY `fk_rq_customer` (`customer_id`),
  ADD KEY `fk_rq_contact` (`contact_id`),
  ADD KEY `fk_rq_admin` (`admin_id`),
  ADD KEY `fk_rq_created_by` (`created_by`),
  ADD KEY `fk_rq_project` (`project_id`),
  ADD KEY `fk_rq_currency` (`currency_id`),
  ADD KEY `fk_rq_equipment` (`equipment_id`),
  ADD KEY `idx_rq_status_date` (`status`,`quotation_date`),
  ADD KEY `idx_repair_quotations_po_number` (`po_number`);

--
-- Indexes for table `repair_quotation_items`
--
ALTER TABLE `repair_quotation_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_rqi_rq` (`repair_quotation_id`),
  ADD KEY `fk_rqi_vat` (`vat_id`),
  ADD KEY `idx_rqi_rq_sort` (`repair_quotation_id`,`sort_order`);

--
-- Indexes for table `repair_work_orders`
--
ALTER TABLE `repair_work_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_rwo_number` (`work_order_number`),
  ADD KEY `idx_rwo_quotation` (`repair_quotation_id`),
  ADD KEY `idx_rwo_customer` (`customer_id`),
  ADD KEY `idx_rwo_equipment` (`equipment_id`),
  ADD KEY `idx_rwo_status_date` (`status`,`scheduled_date`),
  ADD KEY `idx_rwo_technician` (`technician_id`),
  ADD KEY `idx_rwo_created_by` (`created_by`);

--
-- Indexes for table `repair_work_order_items`
--
ALTER TABLE `repair_work_order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_rwoi_work_order` (`work_order_id`),
  ADD KEY `idx_rwoi_rq_item` (`repair_quotation_item_id`),
  ADD KEY `idx_rwoi_equipment` (`equipment_id`),
  ADD KEY `idx_rwoi_status` (`item_status`),
  ADD KEY `idx_rwoi_completed_by` (`completed_by`);

--
-- Indexes for table `rfqs`
--
ALTER TABLE `rfqs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `rfq_number` (`rfq_number`),
  ADD KEY `supplier_id` (`supplier_id`),
  ADD KEY `contact_id` (`contact_id`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `admin_id` (`admin_id`),
  ADD KEY `currency_id` (`currency_id`);

--
-- Indexes for table `rfq_items`
--
ALTER TABLE `rfq_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `rfq_id` (`rfq_id`),
  ADD KEY `equipment_id` (`equipment_id`);

--
-- Indexes for table `showroom_settings`
--
ALTER TABLE `showroom_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_key` (`setting_key`);

--
-- Indexes for table `slides`
--
ALTER TABLE `slides`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `slide_images`
--
ALTER TABLE `slide_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `slide_id` (`slide_id`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_supplier_admin` (`admin_id`);

--
-- Indexes for table `supplier_contacts`
--
ALTER TABLE `supplier_contacts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_supplier_id` (`supplier_id`);

--
-- Indexes for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_users_email` (`email`),
  ADD UNIQUE KEY `uq_users_phone` (`phone`),
  ADD KEY `idx_users_customer` (`customer_id`),
  ADD KEY `idx_users_contact` (`contact_id`);

--
-- Indexes for table `user_activities`
--
ALTER TABLE `user_activities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_created` (`user_id`,`created_at`);

--
-- Indexes for table `user_login_attempts`
--
ALTER TABLE `user_login_attempts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ula_email_time` (`email`,`created_at`),
  ADD KEY `idx_ula_ip_time` (`ip`,`created_at`);

--
-- Indexes for table `user_sessions`
--
ALTER TABLE `user_sessions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_session_id` (`session_id`),
  ADD KEY `idx_us_user` (`user_id`),
  ADD KEY `idx_us_last_seen` (`last_seen_at`),
  ADD KEY `idx_sessions_user` (`user_id`),
  ADD KEY `idx_sessions_last_seen` (`last_seen_at`);

--
-- Indexes for table `user_settings`
--
ALTER TABLE `user_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_user_setting_key` (`setting_key`);

--
-- Indexes for table `vat_rates`
--
ALTER TABLE `vat_rates`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `admin_password_resets`
--
ALTER TABLE `admin_password_resets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `comment_events`
--
ALTER TABLE `comment_events`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `company_contacts`
--
ALTER TABLE `company_contacts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `contact_forms`
--
ALTER TABLE `contact_forms`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `contact_form_fields`
--
ALTER TABLE `contact_form_fields`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `contact_form_submissions`
--
ALTER TABLE `contact_form_submissions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `coupon_redemptions`
--
ALTER TABLE `coupon_redemptions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `currencies`
--
ALTER TABLE `currencies`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `customer_activity_log`
--
ALTER TABLE `customer_activity_log`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `customer_equipment`
--
ALTER TABLE `customer_equipment`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `delivery_notes`
--
ALTER TABLE `delivery_notes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `delivery_note_items`
--
ALTER TABLE `delivery_note_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `document_counters`
--
ALTER TABLE `document_counters`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `email_settings`
--
ALTER TABLE `email_settings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `email_verifications`
--
ALTER TABLE `email_verifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `equipment_brands`
--
ALTER TABLE `equipment_brands`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `equipment_categories`
--
ALTER TABLE `equipment_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `equipment_comments`
--
ALTER TABLE `equipment_comments`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `equipment_files`
--
ALTER TABLE `equipment_files`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `equipment_filter_attributes`
--
ALTER TABLE `equipment_filter_attributes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `equipment_filter_options`
--
ALTER TABLE `equipment_filter_options`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `equipment_images`
--
ALTER TABLE `equipment_images`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `equipment_items`
--
ALTER TABLE `equipment_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `equipment_ratings`
--
ALTER TABLE `equipment_ratings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `equipment_specifications`
--
ALTER TABLE `equipment_specifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `equipment_timesheets`
--
ALTER TABLE `equipment_timesheets`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `files`
--
ALTER TABLE `files`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `frontend_pages`
--
ALTER TABLE `frontend_pages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `login_otps`
--
ALTER TABLE `login_otps`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `media_library`
--
ALTER TABLE `media_library`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notification_events`
--
ALTER TABLE `notification_events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `order_discounts`
--
ALTER TABLE `order_discounts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `page_visits`
--
ALTER TABLE `page_visits`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pm_contracts`
--
ALTER TABLE `pm_contracts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pm_contract_items`
--
ALTER TABLE `pm_contract_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pm_quotations`
--
ALTER TABLE `pm_quotations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pm_quotation_items`
--
ALTER TABLE `pm_quotation_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pm_work_orders`
--
ALTER TABLE `pm_work_orders`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pm_work_order_items`
--
ALTER TABLE `pm_work_order_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `po_status_history`
--
ALTER TABLE `po_status_history`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `projects`
--
ALTER TABLE `projects`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `project_assignments`
--
ALTER TABLE `project_assignments`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `project_expenses`
--
ALTER TABLE `project_expenses`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `promotions`
--
ALTER TABLE `promotions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `promotion_coupons`
--
ALTER TABLE `promotion_coupons`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchase_order_items`
--
ALTER TABLE `purchase_order_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `quotations`
--
ALTER TABLE `quotations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `quotation_discounts`
--
ALTER TABLE `quotation_discounts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `quotation_items`
--
ALTER TABLE `quotation_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=189;

--
-- AUTO_INCREMENT for table `quotation_settings`
--
ALTER TABLE `quotation_settings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `repair_quotations`
--
ALTER TABLE `repair_quotations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `repair_quotation_items`
--
ALTER TABLE `repair_quotation_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `repair_work_orders`
--
ALTER TABLE `repair_work_orders`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `repair_work_order_items`
--
ALTER TABLE `repair_work_order_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rfqs`
--
ALTER TABLE `rfqs`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rfq_items`
--
ALTER TABLE `rfq_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `showroom_settings`
--
ALTER TABLE `showroom_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `slides`
--
ALTER TABLE `slides`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `slide_images`
--
ALTER TABLE `slide_images`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `supplier_contacts`
--
ALTER TABLE `supplier_contacts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `system_settings`
--
ALTER TABLE `system_settings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_activities`
--
ALTER TABLE `user_activities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_login_attempts`
--
ALTER TABLE `user_login_attempts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_sessions`
--
ALTER TABLE `user_sessions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_settings`
--
ALTER TABLE `user_settings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=611;

--
-- AUTO_INCREMENT for table `vat_rates`
--
ALTER TABLE `vat_rates`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

-- --------------------------------------------------------

--
-- Structure for view `v_active_promotions`
--
DROP TABLE IF EXISTS `v_active_promotions`;

CREATE ALGORITHM=UNDEFINED DEFINER=`rjcsvybg`@`localhost` SQL SECURITY DEFINER VIEW `v_active_promotions`  AS SELECT `promotions`.`id` AS `id`, `promotions`.`name_en` AS `name_en`, `promotions`.`name_ar` AS `name_ar`, `promotions`.`promo_type` AS `promo_type`, `promotions`.`value` AS `value`, `promotions`.`apply_to` AS `apply_to`, `promotions`.`per_item` AS `per_item`, `promotions`.`min_qty` AS `min_qty`, `promotions`.`min_subtotal` AS `min_subtotal`, `promotions`.`max_discount` AS `max_discount`, `promotions`.`stackable` AS `stackable`, `promotions`.`priority` AS `priority`, `promotions`.`auto_apply` AS `auto_apply`, `promotions`.`usage_limit_total` AS `usage_limit_total`, `promotions`.`usage_limit_per_customer` AS `usage_limit_per_customer`, `promotions`.`starts_at` AS `starts_at`, `promotions`.`ends_at` AS `ends_at`, `promotions`.`status` AS `status`, `promotions`.`notes` AS `notes`, `promotions`.`created_at` AS `created_at`, `promotions`.`updated_at` AS `updated_at` FROM `promotions` WHERE `promotions`.`status` = 'active' AND (`promotions`.`starts_at` is null OR `promotions`.`starts_at` <= current_timestamp()) AND (`promotions`.`ends_at` is null OR `promotions`.`ends_at` >= current_timestamp()) ;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admin_password_resets`
--
ALTER TABLE `admin_password_resets`
  ADD CONSTRAINT `fk_apr_admin` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `company_contacts`
--
ALTER TABLE `company_contacts`
  ADD CONSTRAINT `fk_contact_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `contact_form_fields`
--
ALTER TABLE `contact_form_fields`
  ADD CONSTRAINT `fk_cff_form` FOREIGN KEY (`contact_form_id`) REFERENCES `contact_forms` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `contact_form_submissions`
--
ALTER TABLE `contact_form_submissions`
  ADD CONSTRAINT `contact_form_submissions_ibfk_1` FOREIGN KEY (`contact_form_id`) REFERENCES `contact_forms` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `coupon_redemptions`
--
ALTER TABLE `coupon_redemptions`
  ADD CONSTRAINT `fk_cr_coupon` FOREIGN KEY (`coupon_id`) REFERENCES `promotion_coupons` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_cr_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_cr_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_cr_quotation` FOREIGN KEY (`quotation_id`) REFERENCES `quotations` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `customers`
--
ALTER TABLE `customers`
  ADD CONSTRAINT `fk_customer_admin` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `customer_activity_log`
--
ALTER TABLE `customer_activity_log`
  ADD CONSTRAINT `fk_log_admin` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_log_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `customer_equipment`
--
ALTER TABLE `customer_equipment`
  ADD CONSTRAINT `customer_equipment_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `delivery_notes`
--
ALTER TABLE `delivery_notes`
  ADD CONSTRAINT `fk_dn_admin` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_dn_contact` FOREIGN KEY (`contact_id`) REFERENCES `company_contacts` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_dn_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_dn_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `delivery_note_items`
--
ALTER TABLE `delivery_note_items`
  ADD CONSTRAINT `fk_dni_equipment` FOREIGN KEY (`equipment_id`) REFERENCES `equipment_items` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_dni_note` FOREIGN KEY (`delivery_note_id`) REFERENCES `delivery_notes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_dni_order_item` FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `email_verifications`
--
ALTER TABLE `email_verifications`
  ADD CONSTRAINT `fk_ev_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `equipment_comments`
--
ALTER TABLE `equipment_comments`
  ADD CONSTRAINT `fk_ec_equipment` FOREIGN KEY (`equipment_id`) REFERENCES `equipment_items` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_ec_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `equipment_files`
--
ALTER TABLE `equipment_files`
  ADD CONSTRAINT `equipment_files_ibfk_1` FOREIGN KEY (`equipment_id`) REFERENCES `equipment_items` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `equipment_filter_options`
--
ALTER TABLE `equipment_filter_options`
  ADD CONSTRAINT `fk_filter_options` FOREIGN KEY (`attribute_id`) REFERENCES `equipment_filter_attributes` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `equipment_images`
--
ALTER TABLE `equipment_images`
  ADD CONSTRAINT `equipment_images_ibfk_1` FOREIGN KEY (`equipment_id`) REFERENCES `equipment_items` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `equipment_items`
--
ALTER TABLE `equipment_items`
  ADD CONSTRAINT `equipment_items_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `equipment_categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `equipment_items_ibfk_2` FOREIGN KEY (`brand_id`) REFERENCES `equipment_brands` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_equipment_sales_admin` FOREIGN KEY (`sales_person_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `equipment_ratings`
--
ALTER TABLE `equipment_ratings`
  ADD CONSTRAINT `fk_er_equipment` FOREIGN KEY (`equipment_id`) REFERENCES `equipment_items` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_er_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `equipment_specifications`
--
ALTER TABLE `equipment_specifications`
  ADD CONSTRAINT `equipment_specifications_ibfk_1` FOREIGN KEY (`equipment_id`) REFERENCES `equipment_items` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `media_library`
--
ALTER TABLE `media_library`
  ADD CONSTRAINT `fk_media_uploaded_by` FOREIGN KEY (`uploaded_by`) REFERENCES `admins` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `fk_notif_admin_id` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_notif_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_orders_admin` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_orders_contact` FOREIGN KEY (`contact_id`) REFERENCES `company_contacts` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_orders_currency` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_orders_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_orders_quotation` FOREIGN KEY (`quotation_id`) REFERENCES `quotations` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`quotation_id`) REFERENCES `quotations` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_ibfk_3` FOREIGN KEY (`contact_id`) REFERENCES `company_contacts` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `orders_ibfk_4` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `order_discounts`
--
ALTER TABLE `order_discounts`
  ADD CONSTRAINT `fk_od_c` FOREIGN KEY (`coupon_id`) REFERENCES `promotion_coupons` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_od_o` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_od_oi` FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_od_p` FOREIGN KEY (`promotion_id`) REFERENCES `promotions` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `fk_order_items_equipment` FOREIGN KEY (`equipment_id`) REFERENCES `equipment_items` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_order_items_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_order_items_vat` FOREIGN KEY (`vat_id`) REFERENCES `vat_rates` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`equipment_id`) REFERENCES `equipment_items` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `order_items_ibfk_3` FOREIGN KEY (`vat_id`) REFERENCES `vat_rates` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD CONSTRAINT `fk_pr_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pm_contracts`
--
ALTER TABLE `pm_contracts`
  ADD CONSTRAINT `fk_pmc_admin` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_pmc_currency` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_pmc_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_pmc_quotation` FOREIGN KEY (`pm_quotation_id`) REFERENCES `pm_quotations` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `pm_contract_items`
--
ALTER TABLE `pm_contract_items`
  ADD CONSTRAINT `fk_pmci_contract` FOREIGN KEY (`pm_contract_id`) REFERENCES `pm_contracts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_pmci_equipment` FOREIGN KEY (`equipment_id`) REFERENCES `customer_equipment` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_pmci_vat` FOREIGN KEY (`vat_id`) REFERENCES `vat_rates` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `pm_quotations`
--
ALTER TABLE `pm_quotations`
  ADD CONSTRAINT `fk_pmq_admin` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_pmq_contact` FOREIGN KEY (`contact_id`) REFERENCES `company_contacts` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_pmq_created_by` FOREIGN KEY (`created_by`) REFERENCES `admins` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_pmq_currency` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_pmq_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_pmq_equipment` FOREIGN KEY (`equipment_id`) REFERENCES `equipment_items` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_pmq_project` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `pm_quotation_items`
--
ALTER TABLE `pm_quotation_items`
  ADD CONSTRAINT `fk_pm_equipment` FOREIGN KEY (`equipment_id`) REFERENCES `customer_equipment` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pmqi_quotation` FOREIGN KEY (`pm_quotation_id`) REFERENCES `pm_quotations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_pmqi_vat` FOREIGN KEY (`vat_id`) REFERENCES `vat_rates` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `pm_work_orders`
--
ALTER TABLE `pm_work_orders`
  ADD CONSTRAINT `fk_pmwos_contract` FOREIGN KEY (`pm_contract_id`) REFERENCES `pm_contracts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_pmwos_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pm_work_order_items`
--
ALTER TABLE `pm_work_order_items`
  ADD CONSTRAINT `fk_pmwoi_contract_item` FOREIGN KEY (`pm_contract_item_id`) REFERENCES `pm_contract_items` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_pmwoi_equipment` FOREIGN KEY (`equipment_id`) REFERENCES `customer_equipment` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_pmwoi_wo` FOREIGN KEY (`work_order_id`) REFERENCES `pm_work_orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `po_status_history`
--
ALTER TABLE `po_status_history`
  ADD CONSTRAINT `po_status_history_ibfk_1` FOREIGN KEY (`po_id`) REFERENCES `purchase_orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `po_status_history_ibfk_2` FOREIGN KEY (`changed_by`) REFERENCES `admins` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `project_assignments`
--
ALTER TABLE `project_assignments`
  ADD CONSTRAINT `fk_pa_equipment` FOREIGN KEY (`equipment_id`) REFERENCES `equipment_items` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_pa_order_item` FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_pa_project` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `project_expenses`
--
ALTER TABLE `project_expenses`
  ADD CONSTRAINT `fk_expense_approved_by` FOREIGN KEY (`approved_by`) REFERENCES `admins` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_expense_assignment` FOREIGN KEY (`assignment_id`) REFERENCES `project_assignments` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_expense_created_by` FOREIGN KEY (`created_by`) REFERENCES `admins` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_expense_currency` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`),
  ADD CONSTRAINT `fk_expense_po` FOREIGN KEY (`po_id`) REFERENCES `purchase_orders` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_expense_project` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `promotion_coupons`
--
ALTER TABLE `promotion_coupons`
  ADD CONSTRAINT `fk_pc_promo` FOREIGN KEY (`promotion_id`) REFERENCES `promotions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  ADD CONSTRAINT `purchase_orders_ibfk_1` FOREIGN KEY (`rfq_id`) REFERENCES `rfqs` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchase_orders_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`),
  ADD CONSTRAINT `purchase_orders_ibfk_3` FOREIGN KEY (`contact_id`) REFERENCES `supplier_contacts` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchase_orders_ibfk_4` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchase_orders_ibfk_5` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`),
  ADD CONSTRAINT `purchase_orders_ibfk_6` FOREIGN KEY (`created_by`) REFERENCES `admins` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchase_orders_ibfk_7` FOREIGN KEY (`approved_by`) REFERENCES `admins` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `purchase_order_items`
--
ALTER TABLE `purchase_order_items`
  ADD CONSTRAINT `purchase_order_items_ibfk_1` FOREIGN KEY (`po_id`) REFERENCES `purchase_orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_order_items_ibfk_2` FOREIGN KEY (`rfq_item_id`) REFERENCES `rfq_items` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchase_order_items_ibfk_3` FOREIGN KEY (`equipment_id`) REFERENCES `equipment_items` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchase_order_items_ibfk_4` FOREIGN KEY (`vat_id`) REFERENCES `vat_rates` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `quotations`
--
ALTER TABLE `quotations`
  ADD CONSTRAINT `fk_quotations_admin` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_quotations_contact` FOREIGN KEY (`contact_id`) REFERENCES `company_contacts` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_quotations_created_by` FOREIGN KEY (`created_by`) REFERENCES `admins` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_quotations_currency` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_quotations_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `quotation_discounts`
--
ALTER TABLE `quotation_discounts`
  ADD CONSTRAINT `fk_qd_c` FOREIGN KEY (`coupon_id`) REFERENCES `promotion_coupons` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_qd_p` FOREIGN KEY (`promotion_id`) REFERENCES `promotions` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_qd_q` FOREIGN KEY (`quotation_id`) REFERENCES `quotations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_qd_qi` FOREIGN KEY (`quotation_item_id`) REFERENCES `quotation_items` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `quotation_items`
--
ALTER TABLE `quotation_items`
  ADD CONSTRAINT `fk_qi_equipment` FOREIGN KEY (`equipment_id`) REFERENCES `equipment_items` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_qi_quotation` FOREIGN KEY (`quotation_id`) REFERENCES `quotations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_qi_vat` FOREIGN KEY (`vat_id`) REFERENCES `vat_rates` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `repair_quotations`
--
ALTER TABLE `repair_quotations`
  ADD CONSTRAINT `fk_rq_admin` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_rq_contact` FOREIGN KEY (`contact_id`) REFERENCES `company_contacts` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_rq_created_by` FOREIGN KEY (`created_by`) REFERENCES `admins` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_rq_currency` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_rq_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_rq_equipment` FOREIGN KEY (`equipment_id`) REFERENCES `customer_equipment` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_rq_project` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `repair_work_orders`
--
ALTER TABLE `repair_work_orders`
  ADD CONSTRAINT `fk_rwo_created_by` FOREIGN KEY (`created_by`) REFERENCES `admins` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_rwo_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_rwo_equipment` FOREIGN KEY (`equipment_id`) REFERENCES `customer_equipment` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_rwo_quotation` FOREIGN KEY (`repair_quotation_id`) REFERENCES `repair_quotations` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_rwo_technician` FOREIGN KEY (`technician_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_contact` FOREIGN KEY (`contact_id`) REFERENCES `company_contacts` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_users_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `user_activities`
--
ALTER TABLE `user_activities`
  ADD CONSTRAINT `fk_user_activities_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_sessions`
--
ALTER TABLE `user_sessions`
  ADD CONSTRAINT `fk_us_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
