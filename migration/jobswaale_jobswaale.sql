-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jul 07, 2026 at 04:43 PM
-- Server version: 8.0.37
-- PHP Version: 8.4.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `jobswaale_jobswaale`
--

-- --------------------------------------------------------

--
-- Table structure for table `JWads`
--

CREATE TABLE `JWads` (
  `id` int UNSIGNED NOT NULL,
  `country_code` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `user_id` int UNSIGNED DEFAULT NULL,
  `postlogo` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `category_id` int UNSIGNED DEFAULT NULL,
  `ad_type_id` int UNSIGNED DEFAULT '1',
  `company_name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `company_description` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `company_website` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `logo` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `work_location` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `qualification` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `salary` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `salary_min` decimal(10,2) UNSIGNED DEFAULT NULL,
  `salary_max` decimal(10,2) UNSIGNED DEFAULT NULL,
  `salary_type_id` int UNSIGNED DEFAULT '1',
  `negotiable` tinyint(1) DEFAULT '0',
  `sponsored` tinyint DEFAULT NULL,
  `start_date` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `contact_name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `contact_email` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `contact_phone` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `contact_phone_hidden` tinyint(1) DEFAULT '0',
  `address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `city_id` int UNSIGNED NOT NULL,
  `lat` double DEFAULT '0',
  `lon` double DEFAULT '0',
  `package_id` int UNSIGNED DEFAULT NULL,
  `ip_addr` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `visits` int UNSIGNED DEFAULT '0',
  `activation_token` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `active` tinyint UNSIGNED DEFAULT '0',
  `expire` tinyint NOT NULL DEFAULT '1',
  `status` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT 'Pending',
  `experience` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `position` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `vacancy` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `no_of_employees` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `rqs` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci,
  `reviewed` tinyint UNSIGNED DEFAULT '0',
  `featured` tinyint UNSIGNED DEFAULT '0',
  `archived` tinyint UNSIGNED DEFAULT '0',
  `partner` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `industry_type` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWads`
--

INSERT INTO `JWads` (`id`, `country_code`, `user_id`, `postlogo`, `category_id`, `ad_type_id`, `company_name`, `company_description`, `company_website`, `logo`, `title`, `work_location`, `qualification`, `description`, `salary`, `salary_min`, `salary_max`, `salary_type_id`, `negotiable`, `sponsored`, `start_date`, `contact_name`, `contact_email`, `contact_phone`, `contact_phone_hidden`, `address`, `city_id`, `lat`, `lon`, `package_id`, `ip_addr`, `visits`, `activation_token`, `active`, `expire`, `status`, `experience`, `position`, `vacancy`, `no_of_employees`, `rqs`, `reviewed`, `featured`, `archived`, `partner`, `industry_type`, `created_at`, `updated_at`, `deleted_at`) VALUES
(11, 'IN', 378, '', NULL, 1, 'Vashist Trading Company', NULL, '', '', 'Billing Executive', 'Hamirpur (HP)', '12th', ' <p>Billing and office work\n</p> ', '10,000-15,000', NULL, NULL, 3, 1, NULL, '13 September 2025', 'Sunil Kumar', 'vtcchowki@gmail.com', '9816040788', NULL, NULL, 8, 8, 8, NULL, '49.43.142.3', 0, '06c51bd6406275b9058bc85ec67f5a81', 1, 1, 'Pending', 'Fresher', 'Junior', '1', NULL, NULL, 0, 0, 0, NULL, 38, '2025-09-13 01:08:59', '2025-09-13 04:05:05', NULL),
(12, 'IN', 380, '', NULL, 1, 'Lord Shiva Institute', NULL, '', '', 'Marketing Executive', 'Hamirpur (HP)', '12th', '  <p>Responsbility:- Identify and approach potential customers for billing software &amp; handle calls walk-in inquiries etc.                                                                            Handling of online and offline Customer support after software sales.\n</p>  ', '10,000-15,000', NULL, NULL, 3, 1, NULL, '13 September 2025', 'Sanjeev Kumar', 'lordshiva.hmr@gmail.com', '8628821441', NULL, NULL, 8, 8, 8, NULL, '49.43.142.3', 0, '440d47b5ee3e4f1cdbedaa9a93f29759', 1, 1, 'Accept', 'Fresher', 'Junior', '1', NULL, NULL, 0, 0, 0, NULL, 12, '2025-09-13 01:12:25', '2026-06-17 00:36:41', NULL),
(13, 'IN', 379, '', NULL, 1, 'Udaan Marketing', NULL, '', '', 'Accounts Executive', 'Hamirpur (HP)', '12th', '  <p>responsibility : preparing and processing bill and invoices. \ncoordinating with customers regarding billing and payment.\n</p>  ', '10,000-15,000', NULL, NULL, 3, 1, NULL, '13 September 2025', 'Vinod Kumar', 'udaanmarketingindia@gmail.com', '9999884426', NULL, NULL, 8, 8, 8, NULL, '49.43.142.3', 0, 'ee00b8165f200fcf9b10962f4e29a025', 1, 1, 'Pending', 'Fresher', 'Junior', '1', NULL, NULL, 0, 0, 0, NULL, 38, '2025-09-13 01:16:49', '2025-09-13 03:28:10', NULL),
(15, 'IN', 383, '', NULL, 1, 'Sajjakaar Home Decor', NULL, '', NULL, 'Billing Executive', 'Hamirpur (HP)', '12th', '<p>Responsbility:- Maintain and update billing records with related documentation.                                                                       Respond to client inquiries and handle desputes professionally.</p>', '10,000-15,000', NULL, NULL, 3, 1, NULL, '13 September 2025', 'Rajneesh Puri', 'sajjakaar@gmail.com', '9418060562', NULL, NULL, 8, 8, 8, NULL, '49.43.142.3', 0, '555cc9a59ab943afdfdf9d5e20b50997', 1, 1, 'Pending', 'Fresher', 'Junior', '1', NULL, NULL, 0, 0, 0, NULL, 41, '2025-09-13 03:54:59', '2025-09-13 03:55:12', NULL),
(16, 'IN', 382, '', NULL, 1, 'Duke Infosys', NULL, '', NULL, 'Area Manager', 'Bilaspur', 'Web Designing', '<p>Web designing knowledge</p>', '10,000-15,000', NULL, NULL, 3, NULL, NULL, '13 September 2025', 'Vivek Kumar', 'info@dukeinfosys.com', '9417370706', NULL, NULL, 223, 223, 223, NULL, '49.43.142.3', 0, 'e1b3cc99c9523e8978020287620d0acb', 1, 1, 'Pending', 'Fresher', 'Junior', '1', NULL, NULL, 0, 0, 0, NULL, 31, '2025-09-13 04:02:25', '2025-12-08 01:47:38', NULL),
(17, 'IN', 384, '', NULL, 1, 'Parkash Royal Automobiles', NULL, '', NULL, 'Accountant', 'Hamirpur (HP)', '12th', '<p>Responsbility:-To manage financial records, billing, cash handling, prepare reports, and ensure compliance with accounting regulations.</p>', '10,000-15,000', NULL, NULL, 3, 1, NULL, '18 September 2025', 'Bandana Sharma', 'bandanavj@gmail.com', '9418956083', NULL, NULL, 8, 8, 8, NULL, '49.43.141.163', 0, '5c390cbfb2e015c6b648a50db905ad9f', 1, 1, 'Pending', 'Fresher', 'Junior', '1', NULL, NULL, 0, 0, 0, NULL, 39, '2025-09-18 01:23:28', '2025-09-18 01:24:02', NULL),
(18, 'IN', 392, '', NULL, 1, 'Jagdamba Interior ', NULL, '', NULL, 'Tally Operator', 'Hamirpur, Himachal Pradesh', '12th ', '<p>Responsible for managing and recording financial transactions using Tally ERP/Tally Prime.role includes maintaining accurate books of accounts, preparing financial reports, handling invoices, and assisting with day-to-day accounting tasks.while also providing support in customer handling,</p>', '5,000-10,000', NULL, NULL, 3, 1, NULL, '08 December 2025', 'SUMIT SHAMA', 'jagdamba.interio@gmail.com', '8260000015', NULL, NULL, 8, 8, 8, NULL, '49.43.140.9', 0, 'b05cdcf5a77d6073b9bf2c355c5a0ed1', 1, 1, 'Pending', 'Fresher', 'Junior', '1', NULL, NULL, 0, 0, 0, NULL, 35, '2025-12-08 01:46:43', '2025-12-08 01:47:23', NULL),
(19, 'IN', 393, '', NULL, 1, 'DS Solutions', NULL, '', '', 'Back Office Executive ', 'Chandigarh', 'Graduation inm any stream', ' <p>Manage and maintain company databases, records, and documentation.\nHandle back-end processes, including file organization and record updates.\nProcess forms, applications, and documents as required.</p> ', '15,000-20,000', NULL, NULL, 3, 1, NULL, '08 December 2025', 'Chanda Rawat', 'hr@dssols.in', '9878169010', 1, NULL, 219, 219, 219, NULL, '49.43.140.9', 0, '9a15328e250b96a5a85b4bda7ce2f361', 1, 1, 'Pending', 'Fresher', 'Junior', '20', NULL, NULL, 0, 0, 0, NULL, 6, '2025-12-08 04:21:13', '2025-12-08 04:24:42', NULL),
(20, 'IN', 393, '', NULL, 1, 'DS Solutions', NULL, '', NULL, 'Operation Executive in HDFC Chandigarh', 'Chandigarh', 'Graduation in any stream', '<p>Maintain administrative tasks, data entry and documentation to support daily tasks. </p>', '15,000-20,000', NULL, NULL, 3, 1, NULL, '08 December 2025', 'Chanda Rawat', 'hr@dssols.in', '9878169010', 1, NULL, 219, 219, 219, NULL, '49.43.140.9', 0, 'ab2db642a07875e3cf3a12de65ab249a', 1, 1, 'Pending', 'Fresher', 'Junior', '10', NULL, NULL, 0, 0, 0, NULL, 6, '2025-12-08 04:30:38', '2025-12-08 04:30:56', NULL),
(21, 'IN', 394, '', NULL, 1, 'Neelkamal Homes', NULL, '', NULL, 'Salesman', 'Thakurdwara, Palampur', '12th', '<p>responsible for promoting and selling products to customers while ensuring a positive shopping experience.Handling customer inquiries,and feedback professionally.</p>', '10,000-15,000', NULL, NULL, 3, 1, NULL, '10 December 2025', 'Sumit', 'lordshiva.hamirpur@gmail.com', '9459955298', 1, NULL, 80, 80, 80, NULL, '49.43.140.40', 0, '8f72d66b20e5a7fef04e129aec82f590', 1, 1, 'Pending', 'Fresher', 'Junior', '1', NULL, NULL, 0, 0, 0, NULL, 22, '2025-12-10 03:34:44', '2025-12-10 03:35:33', NULL),
(22, 'IN', 395, '', NULL, 1, 'D-Mart', NULL, '', NULL, 'Cashier', 'Chandigarh', '12th', '<p>responsible for handling all customer transactions accurately and efficiently while providing excellent customer service.</p>', '15,000-20,000', NULL, NULL, 3, 1, NULL, '10 December 2025', 'Javed Khan', 'javed.khan@quess.com', '9467860020', 1, NULL, 233, 233, 233, NULL, '49.43.140.40', 0, '60f68ba4e25fd64311bb408074577996', 1, 1, 'Pending', 'Fresher', 'Junior', '10', NULL, NULL, 0, 0, 0, NULL, 30, '2025-12-10 04:44:20', '2025-12-10 04:44:58', NULL),
(23, 'IN', 413, '', NULL, 1, 'Jobs Guru Test', NULL, '', NULL, 'Billing ', 'Badi', 'Bcom', '<p>This job is only for Billing excecutive and Testing</p>', '10,000-15,000', NULL, NULL, 3, 1, NULL, '08 May 2026', 'Arun Test', 'mukesh.vickeykatoch@gmai.com', '9650771923', NULL, NULL, 189, 189, 189, NULL, '110.224.70.64', 0, '6f6415087b60ea4a37370361b2cebd39', 1, 1, 'Accept', '1-2 years', 'Junior', '4', NULL, NULL, 1, 0, 0, NULL, 6, '2026-05-08 02:56:59', '2026-05-08 03:40:26', NULL),
(24, 'IN', 384, '', NULL, 1, 'Parkash Royal Automobiles', NULL, '', NULL, 'Service advisor ', 'Dugha near Hamirpur ', 'Diploma in computer ', '<p>Service advisor </p>', '10,000-15,000', NULL, NULL, 3, 1, NULL, '27 May 2026', 'Bandana Sharma', 'bandanavj@gmail.com', '9418956083', NULL, NULL, 8, 8, 8, NULL, '152.58.80.249', 0, '0f3ca777469bcca1157149e4c0a7a9b5', 0, 1, 'Pending', 'Fresher', 'Junior', '1', NULL, NULL, 0, 0, 0, NULL, 39, '2026-05-26 10:41:58', '2026-05-26 10:41:58', NULL),
(25, 'IN', 384, '', NULL, 1, 'Parkash Royal Automobiles', NULL, '', NULL, 'Machnic ', 'Dugha near Hamirpur ', 'No Qualification ', '<p>Machanic Helper</p>', '10,000-15,000', NULL, NULL, 3, 1, NULL, '27 May 2026', 'Bandana Sharma', 'bandanavj@gmail.com', '9418956083', NULL, NULL, 8, 8, 8, NULL, '152.58.80.249', 0, 'c853f131bef636e0fd505a925fec3bb7', 0, 1, 'Pending', 'Fresher', 'Junior', '3', NULL, NULL, 0, 0, 0, NULL, 39, '2026-05-26 10:45:19', '2026-05-26 10:45:19', NULL),
(26, 'IN', 384, '', NULL, 1, 'Parkash Royal Automobiles', NULL, '', NULL, 'Machnic ', 'Dugha near Hamirpur ', 'No Qualification ', '<p>Machanic Helper</p>', '10,000-15,000', NULL, NULL, 3, 1, NULL, '27 May 2026', 'Bandana Sharma', 'bandanavj@gmail.com', '9418956083', NULL, NULL, 8, 8, 8, NULL, '152.58.80.249', 0, 'ea9afec9b3513ac2cd676283919143ef', 0, 1, 'Pending', 'Fresher', 'Junior', '3', NULL, NULL, 0, 0, 0, NULL, 39, '2026-05-26 10:45:29', '2026-05-26 10:45:29', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `JWadvertising`
--

CREATE TABLE `JWadvertising` (
  `id` int UNSIGNED NOT NULL,
  `slug` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `provider_name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `tracking_code_large` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci,
  `tracking_code_medium` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci,
  `tracking_code_small` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci,
  `active` tinyint UNSIGNED DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWadvertising`
--

INSERT INTO `JWadvertising` (`id`, `slug`, `provider_name`, `tracking_code_large`, `tracking_code_medium`, `tracking_code_small`, `active`) VALUES
(1, 'top', 'Google AdSense', '', '', '', 0),
(2, 'bottom', 'Google AdSense', '', '', '', 0);

-- --------------------------------------------------------

--
-- Table structure for table `JWad_type`
--

CREATE TABLE `JWad_type` (
  `id` int UNSIGNED NOT NULL,
  `translation_lang` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `translation_of` int UNSIGNED DEFAULT NULL,
  `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `lft` int UNSIGNED DEFAULT NULL,
  `rgt` int UNSIGNED DEFAULT NULL,
  `depth` int UNSIGNED DEFAULT NULL,
  `active` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWad_type`
--

INSERT INTO `JWad_type` (`id`, `translation_lang`, `translation_of`, `name`, `lft`, `rgt`, `depth`, `active`) VALUES
(1, 'en', 1, 'Full-time', NULL, NULL, NULL, 1),
(2, 'en', 2, 'Part-time', NULL, NULL, NULL, 1),
(3, 'en', 3, 'Temporary', NULL, NULL, NULL, 1),
(4, 'en', 4, 'Contract', NULL, NULL, NULL, 1),
(5, 'en', 5, 'Internship', NULL, NULL, NULL, 1),
(6, 'fr', 1, 'Plein temps', NULL, NULL, NULL, 1),
(7, 'fr', 2, 'Temps partiel', NULL, NULL, NULL, 1),
(8, 'fr', 3, 'Temporaire', NULL, NULL, NULL, 1),
(9, 'fr', 4, 'Intérimaire', NULL, NULL, NULL, 1),
(10, 'fr', 5, 'Stage', NULL, NULL, NULL, 1),
(11, 'es', 1, 'Full-time', NULL, NULL, NULL, 1),
(12, 'es', 2, 'Part-time', NULL, NULL, NULL, 1),
(13, 'es', 3, 'Temporary', NULL, NULL, NULL, 1),
(14, 'es', 4, 'Contract', NULL, NULL, NULL, 1),
(15, 'es', 5, 'Internship', NULL, NULL, NULL, 1),
(16, 'en', 16, 'WFH', NULL, NULL, NULL, 1),
(17, 'es', 16, 'WFH', NULL, NULL, NULL, 1),
(18, 'fr', 16, 'WFH', NULL, NULL, NULL, 1),
(19, 'en', 19, 'WFO', NULL, NULL, NULL, 1),
(20, 'es', 19, 'WFO', NULL, NULL, NULL, 1),
(21, 'fr', 19, 'WFO', NULL, NULL, NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `JWapply`
--

CREATE TABLE `JWapply` (
  `id` int NOT NULL,
  `post_id` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `message` longtext NOT NULL,
  `revert_message` longtext NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `JWapply`
--

INSERT INTO `JWapply` (`id`, `post_id`, `user_id`, `status`, `message`, `revert_message`, `created_at`, `updated_at`) VALUES
(1, 5, 362, 'Accept', '', '', '2025-06-26 03:55:07', '2025-06-25 22:25:07'),
(2, 1, 362, 'pending', '', '', '2025-06-25 09:58:05', '0000-00-00 00:00:00'),
(3, 2, 325, 'pending', '', '', '2025-06-27 05:09:40', '2025-06-27 05:09:40'),
(4, 4, 325, 'pending', '', '', '2025-06-27 05:10:18', '2025-06-27 05:10:18'),
(5, 4, 318, 'pending', '', '', '2025-06-29 08:48:12', '2025-06-29 08:48:12'),
(6, 1, 365, 'pending', '', '', '2025-07-19 10:18:58', '2025-07-19 10:18:58'),
(7, 2, 365, 'pending', '', '', '2025-07-19 15:51:18', '0000-00-00 00:00:00'),
(8, 6, 370, 'pending', '', '', '2025-07-31 05:26:41', '0000-00-00 00:00:00'),
(9, 5, 370, 'pending', '', '', '2025-07-31 05:26:44', '0000-00-00 00:00:00'),
(10, 4, 370, 'pending', '', '', '2025-07-31 05:26:47', '0000-00-00 00:00:00'),
(11, 3, 370, 'pending', '', '', '2025-07-31 05:26:57', '0000-00-00 00:00:00'),
(12, 6, 371, 'pending', '', '', '2025-07-31 05:34:39', '0000-00-00 00:00:00'),
(13, 5, 371, 'pending', '', '', '2025-07-31 05:34:42', '0000-00-00 00:00:00'),
(14, 4, 371, 'pending', '', '', '2025-07-31 05:34:45', '0000-00-00 00:00:00'),
(15, 3, 371, 'pending', '', '', '2025-07-31 05:34:53', '0000-00-00 00:00:00'),
(16, 9, 372, 'Accept', 'come for interview today', '', '2025-08-08 06:16:15', '2025-08-08 00:46:15'),
(17, 9, 370, 'Accept', 'come for interview today or tomorrow ', 'ok sir I\'ll come tomorrow', '2025-08-08 06:18:49', '2025-08-08 00:48:49'),
(18, 10, 375, 'pending', '', '', '2025-08-12 04:19:02', '0000-00-00 00:00:00'),
(19, 3, 318, 'pending', '', '', '2025-08-23 01:07:14', '2025-08-23 01:07:14'),
(20, 10, 377, 'pending', '', '', '2025-09-12 03:49:14', '2025-09-12 03:49:14'),
(21, 15, 336, 'pending', '', '', '2025-09-27 08:20:40', '2025-09-27 08:20:40'),
(22, 17, 336, 'pending', '', '', '2025-09-27 08:21:09', '2025-09-27 08:21:09'),
(23, 15, 376, 'pending', '', '', '2025-10-07 05:46:17', '2025-10-07 05:46:17'),
(24, 20, 342, 'pending', '', '', '2026-04-24 11:45:19', '2026-04-24 11:45:19'),
(25, 22, 342, 'pending', '', '', '2026-04-25 06:01:37', '2026-04-25 06:01:37'),
(26, 17, 410, 'pending', '', '', '2026-05-08 02:29:35', '2026-05-08 02:29:35'),
(27, 13, 410, 'pending', '', '', '2026-05-08 02:29:58', '2026-05-08 02:29:58'),
(28, 11, 410, 'pending', '', '', '2026-05-08 02:34:27', '2026-05-08 02:34:27'),
(29, 23, 414, 'Accept', 'come for interview today', 'ok i m ready', '2026-05-08 09:10:26', '2026-05-08 03:40:26'),
(30, 15, 410, 'pending', '', '', '2026-05-08 03:34:37', '2026-05-08 03:34:37'),
(31, 22, 406, 'pending', '', '', '2026-05-17 00:18:22', '2026-05-17 00:18:22'),
(32, 23, 421, 'pending', '', '', '2026-05-21 17:36:22', '0000-00-00 00:00:00'),
(33, 22, 422, 'pending', '', '', '2026-05-21 23:49:25', '2026-05-21 23:49:25'),
(34, 12, 407, 'Accept', 'kindly come ofr interview on 20th june 2026 at 10:30am', '', '2026-06-17 06:06:41', '2026-06-17 00:36:41'),
(35, 15, 449, 'pending', '', '', '2026-06-21 03:05:30', '2026-06-21 03:05:30'),
(36, 18, 449, 'pending', '', '', '2026-06-22 21:58:09', '2026-06-22 21:58:09');

-- --------------------------------------------------------

--
-- Table structure for table `JWblacklist`
--

CREATE TABLE `JWblacklist` (
  `id` int UNSIGNED NOT NULL,
  `type` enum('domain','email','ip','word') CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `entry` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `JWcache`
--

CREATE TABLE `JWcache` (
  `key` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `value` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci,
  `expiration` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `JWcategories`
--

CREATE TABLE `JWcategories` (
  `id` int UNSIGNED NOT NULL,
  `translation_lang` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `translation_of` int UNSIGNED DEFAULT NULL,
  `parent_id` int UNSIGNED DEFAULT '0',
  `name` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `slug` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `picture` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `css_class` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `lft` int UNSIGNED DEFAULT NULL,
  `rgt` int UNSIGNED DEFAULT NULL,
  `depth` int UNSIGNED DEFAULT NULL,
  `type` enum('classified','job-offer','job-search','service') CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT 'classified' COMMENT 'Only select this for parent categories',
  `active` tinyint UNSIGNED DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWcategories`
--

INSERT INTO `JWcategories` (`id`, `translation_lang`, `translation_of`, `parent_id`, `name`, `slug`, `description`, `picture`, `css_class`, `lft`, `rgt`, `depth`, `type`, `active`) VALUES
(1, 'en', 1, 0, 'Engineering', 'engineering', NULL, NULL, NULL, 14, 15, 1, 'classified', 1),
(2, 'en', 2, 0, 'Financial Services', 'financial-services', NULL, NULL, NULL, 12, 13, 1, 'classified', 1),
(3, 'en', 3, 0, 'Banking', 'banking', NULL, NULL, NULL, 10, 11, 1, 'classified', 1),
(4, 'en', 4, 0, 'Security & Safety', 'security-safety', NULL, NULL, NULL, 8, 9, 1, 'classified', 1),
(5, 'en', 5, 0, 'Training', 'training', NULL, NULL, NULL, 6, 7, 1, 'classified', 1),
(6, 'en', 6, 0, 'Public Service', 'public-service', NULL, NULL, NULL, 4, 5, 1, 'classified', 1),
(7, 'en', 7, 0, 'Real Estate', 'real-estate', NULL, NULL, NULL, 24, 25, 1, 'classified', 0),
(8, 'en', 8, 0, 'Independent & Freelance', 'independent-freelance', NULL, NULL, NULL, 16, 17, 1, 'classified', 1),
(9, 'en', 9, 0, 'IT & Telecoms', 'it-telecoms', NULL, NULL, NULL, 18, 19, 1, 'classified', 1),
(10, 'en', 10, 0, 'Marketing & Communication', 'marketing-communication', NULL, NULL, NULL, 32, 33, 1, 'classified', 0),
(11, 'en', 11, 0, 'Babysitting & Nanny Work', 'babysitting-nanny-work', NULL, NULL, NULL, 30, 31, 1, 'classified', 0),
(12, 'en', 12, 0, 'Human Resources', 'human-resources', NULL, NULL, NULL, 28, 29, 1, 'classified', 0),
(13, 'en', 13, 0, 'Medical & Healthcare', 'medical-healthcare', NULL, NULL, NULL, 26, 27, 1, 'classified', 0),
(14, 'en', 14, 0, 'Tourism & Restaurants', 'tourism-restaurants', NULL, NULL, NULL, 22, 23, 1, 'classified', 0),
(15, 'en', 15, 0, 'Transportation & Logistics', 'transportation-logistics', NULL, NULL, NULL, 20, 21, 1, 'classified', 0),
(46, 'en', 46, 0, 'Education', 'EDUCATION', 'Definitions of education aim to describe the essential features of education. A great variety of definitions has been proposed. There is wide agreement that education involves, among other things, the transmission of knowledge. But there are deep disagree', NULL, NULL, 2, 3, 1, 'classified', 1),
(55, 'en', 55, 0, 'Accounts', 'related to the management of an organization\'s assets', 'related to the management of an organization\'s assets', NULL, NULL, NULL, NULL, NULL, 'classified', 1),
(58, 'en', 58, 0, 'Fashion', 'responsible for measuring customers, cutting fabric, and making or altering clothing', 'responsible for measuring customers, cutting fabric, and making or altering clothing', NULL, NULL, NULL, NULL, NULL, 'classified', 1),
(61, 'en', 61, 0, 'Restaurant & Hotel', 'teaches students how to run a hospitality business, including hotels, restaurants, and other businesses', 'teaches students how to run a hospitality business, including hotels, restaurants, and other businesses', NULL, NULL, NULL, NULL, NULL, 'classified', 1),
(64, 'en', 64, 0, 'Telecalling ', 'a tele caller who works for a BPO company and is responsible for making outbound calls or receiving inbound calls on behalf of a client company', 'a tele caller who works for a BPO company and is responsible for making outbound calls or receiving inbound calls on behalf of a client company', NULL, NULL, NULL, NULL, NULL, 'classified', 1),
(67, 'en', 67, 0, 'Receptionist & Front Office Executive', 'a professional responsible for managing the front desk of an organization, greeting visitors, answering phone calls, directing them to the appropriate', 'a professional responsible for managing the front desk of an organization, greeting visitors, answering phone calls, directing them to the appropriate personnel, handling incoming mail, scheduling appointments, maintaining the reception area, and performi', NULL, NULL, NULL, NULL, NULL, 'classified', 1),
(70, 'en', 70, 0, 'Field Sales', 'promoting products and services, generating leads, and driving revenue. ', 'promoting products and services, generating leads, and driving revenue. ', NULL, NULL, NULL, NULL, NULL, 'classified', 1),
(73, 'en', 73, 0, 'Education & Teaching', 'the process of learning and gaining knowledge and skills.', 'the process of learning and gaining knowledge and skills.', NULL, NULL, NULL, NULL, NULL, 'classified', 1),
(76, 'en', 76, 0, 'Retail', 'responsible for overseeing all aspects of a company\'s retail and wholesale operations, including planning, organizing, coordinating, and controlling t', 'responsible for overseeing all aspects of a company\'s retail and wholesale operations, including planning, organizing, coordinating, and controlling the sale of goods to both consumers and other businesses, ensuring efficient inventory management, maximiz', NULL, NULL, NULL, NULL, NULL, 'classified', 1),
(79, 'en', 79, 0, 'Human Resources', 'a business department that manages employees, including recruiting, training, and benefits', 'a business department that manages employees, including recruiting, training, and benefits', NULL, NULL, NULL, NULL, NULL, 'classified', 1),
(82, 'en', 82, 0, 'Beautician', 'a trained professional who helps clients improve their appearance through beauty treatments.', 'a trained professional who helps clients improve their appearance through beauty treatments.', NULL, NULL, NULL, NULL, NULL, 'classified', 1),
(85, 'en', 85, 0, 'Electrical Engineer', 'design, develop, test, and maintain electrical systems and equipment.', 'design, develop, test, and maintain electrical systems and equipment.', NULL, NULL, NULL, NULL, NULL, 'classified', 1),
(88, 'en', 88, 0, 'Content Writing', 'A Content Writer is responsible for creating engaging and informative written content across various digital platforms, including blogs, websites, soc', 'A Content Writer is responsible for creating engaging and informative written content across various digital platforms, including blogs, websites, social media, and email marketing campaigns, to promote a brand, educate audiences, and achieve marketing go', NULL, NULL, NULL, NULL, NULL, 'classified', 1),
(91, 'en', 91, 0, 'Computer', 'computer operator, software engineer, and computer technician', 'computer operator, software engineer, and computer technician', NULL, NULL, NULL, NULL, NULL, 'classified', 1),
(94, 'en', 94, 0, 'Admin & Back Office', 'refers to the administrative and support functions within a company that are not directly customer-facing,', 'refers to the administrative and support functions within a company that are not directly customer-facing,', NULL, NULL, NULL, NULL, NULL, 'classified', 0),
(97, 'en', 97, 0, 'Hospital', 'a healthcare facility that provides medical care to people who are sick or injured.', 'a healthcare facility that provides medical care to people who are sick or injured.', NULL, NULL, NULL, NULL, NULL, 'classified', 1),
(100, 'en', 100, 0, 'Back Office', 'a part of a company that handles administrative and support tasks, and is not usually client-facing.', 'a part of a company that handles administrative and support tasks, and is not usually client-facing.', NULL, NULL, NULL, NULL, NULL, 'classified', 1),
(103, 'en', 103, 0, 'chemical', 'chemical', 'chemical', NULL, NULL, NULL, NULL, NULL, 'classified', 1),
(106, 'en', 106, 0, 'Automobile', 'Automobile', 'Automobile', NULL, NULL, NULL, NULL, NULL, 'classified', 1),
(109, 'en', 109, 0, 'Multi Tasking', 'Multi Tasking', 'Multi Tasking', NULL, NULL, NULL, NULL, NULL, 'classified', 1),
(115, 'en', 115, 0, 'AI Manager', 'ai-manager', 'AI Jobs ', NULL, NULL, NULL, NULL, NULL, 'classified', 1),
(116, 'es', 115, 0, 'AI Manager', 'ai-manager-1', 'AI Jobs ', NULL, NULL, NULL, NULL, NULL, 'classified', 1),
(117, 'fr', 115, 0, 'AI Manager', 'ai-manager-2', 'AI Jobs ', NULL, NULL, NULL, NULL, NULL, 'classified', 1);

-- --------------------------------------------------------

--
-- Table structure for table `JWcities`
--

CREATE TABLE `JWcities` (
  `id` int UNSIGNED NOT NULL,
  `country_code` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '' COMMENT 'ISO-3166 2-letter country code, 2 characters',
  `name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '' COMMENT 'name of geographical point (utf8) varchar(200)',
  `asciiname` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT 'name of geographical point in plain ascii characters, varchar(200)',
  `longitude` float DEFAULT NULL COMMENT 'longitude in decimal degrees (wgs84)',
  `latitude` float DEFAULT NULL COMMENT 'latitude in decimal degrees (wgs84)',
  `feature_class` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT 'see http://www.geonames.org/export/codes.html, char(1)',
  `feature_code` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT 'see http://www.geonames.org/export/codes.html, varchar(10)',
  `subadmin1_code` varchar(80) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT 'fipscode (subject to change to iso code), see exceptions below, see file admin1Codes.txt for display names of this code; varchar(20)',
  `subadmin2_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT 'code for the second administrative division, a county in the US, see file admin2Codes.txt; varchar(80)',
  `population` bigint DEFAULT NULL COMMENT 'bigint (4 byte int) ',
  `time_zone` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT 'the timezone id (see file timeZone.txt)',
  `active` tinyint UNSIGNED DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWcities`
--

INSERT INTO `JWcities` (`id`, `country_code`, `name`, `asciiname`, `longitude`, `latitude`, `feature_class`, `feature_code`, `subadmin1_code`, `subadmin2_code`, `population`, `time_zone`, `active`, `created_at`, `updated_at`) VALUES
(1, 'IN', 'Barsar', 'Barsar', 1, 1, 'P', 'PPL', '11', '001', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(2, 'IN', 'Bamsan', 'Bamsan', 2, 2, 'P', 'PPL', '11', '001', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(3, 'IN', 'Bijhari', 'Bijhari', 3, 3, 'P', 'PPL', '11', '001', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(4, 'IN', 'Bhoranj', 'Bhoranj', 4, 4, 'P', 'PPL', '11', '001', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(5, 'IN', 'Bhota', 'Bhota', 5, 5, 'P', 'PPL', '11', '001', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(6, 'IN', 'Dhatwal', 'Dhatwal', 6, 6, 'P', 'PPL', '11', '001', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(7, 'IN', 'Galore', 'Galore', 7, 7, 'P', 'PPL', '11', '001', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(8, 'IN', 'Hamirpur', 'Hamirpur', 8, 8, 'P', 'PPL', '11', '001', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(9, 'IN', 'Jahu', 'Jahu', 9, 9, 'P', 'PPL', '11', '001', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(10, 'IN', 'Kangoo', 'Kangoo', 10, 10, 'P', 'PPL', '11', '001', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(11, 'IN', 'Lambloo', 'Lambloo', 11, 11, 'P', 'PPL', '11', '001', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(12, 'IN', 'Nadaun', 'Nadaun', 12, 12, 'P', 'PPL', '11', '001', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(13, 'IN', 'Tauni Devi Bamson', 'Tauni Devi Bamson', 13, 13, 'P', 'PPL', '11', '001', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(14, 'IN', 'Tira Sujanpur', 'Tira Sujanpur', 14, 14, 'P', 'PPL', '11', '001', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(15, 'IN', 'Bharari', 'Bharari', 15, 15, 'P', 'PPL', '11', '002', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(16, 'IN', 'Bilaspur Sadar', 'Bilaspur Sadar', 16, 16, 'P', 'PPL', '11', '002', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(17, 'IN', 'Ghumarwin', 'Ghumarwin', 17, 17, 'P', 'PPL', '11', '002', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(18, 'IN', 'Jhanduta', 'Jhanduta', 18, 18, 'P', 'PPL', '11', '002', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(19, 'IN', 'Kalol', 'Kalol', 19, 19, 'P', 'PPL', '11', '002', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(20, 'IN', 'Naina Devi', 'Naina Devi', 20, 20, 'P', 'PPL', '11', '002', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(21, 'IN', 'Namhol', 'Namhol', 21, 21, 'P', 'PPL', '11', '002', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(22, 'IN', 'Bhalai', 'Bhalai', 22, 22, 'P', 'PPL', '11', '003', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(23, 'IN', 'Bharmour', 'Bharmour', 23, 23, 'P', 'PPL', '11', '003', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(24, 'IN', 'Bhattiyat', 'Bhattiyat', 24, 24, 'P', 'PPL', '11', '003', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(25, 'IN', 'Chamba', 'Chamba', 25, 25, 'P', 'PPL', '11', '003', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(26, 'IN', 'Churah', 'Churah', 26, 26, 'P', 'PPL', '11', '003', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(27, 'IN', 'Dalhousie', 'Dalhousie', 27, 27, 'P', 'PPL', '11', '003', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(28, 'IN', 'Dharwala', 'Dharwala', 28, 28, 'P', 'PPL', '11', '003', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(29, 'IN', 'Holi', 'Holi', 29, 29, 'P', 'PPL', '11', '003', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(30, 'IN', 'Kakira', 'Kakira', 30, 30, 'P', 'PPL', '11', '003', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(31, 'IN', 'Mehla', 'Mehla', 31, 31, 'P', 'PPL', '11', '003', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(32, 'IN', 'Pangi', 'Pangi', 32, 32, 'P', 'PPL', '11', '003', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(33, 'IN', 'Pukhri', 'Pukhri', 33, 33, 'P', 'PPL', '11', '003', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(34, 'IN', 'Saho', 'Saho', 34, 34, 'P', 'PPL', '11', '003', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(35, 'IN', 'Saluni', 'Saluni', 35, 35, 'P', 'PPL', '11', '003', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(36, 'IN', 'Sihunta', 'Sihunta', 36, 36, 'P', 'PPL', '11', '003', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(37, 'IN', 'Tissa', 'Tissa', 37, 37, 'P', 'PPL', '11', '003', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(38, 'IN', 'Telka', 'Telka', 38, 38, 'P', 'PPL', '11', '003', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(39, 'IN', 'Alampur', 'Alampur', 39, 39, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(40, 'IN', 'Baijnath', 'Baijnath', 40, 40, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(41, 'IN', 'Baroh', 'Baroh', 41, 41, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(42, 'IN', 'Bharoli', 'Bharoli', 42, 42, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(43, 'IN', 'Bhawarna', 'Bhawarna', 43, 43, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(44, 'IN', 'Chadiyar', 'Chadiyar', 44, 44, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(45, 'IN', 'Dadasiba', 'Dadasiba', 45, 45, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(46, 'IN', 'Dareeni', 'Dareeni', 46, 46, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(47, 'IN', 'Dehra Gopipur', 'Dehra Gopipur', 47, 47, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(48, 'IN', 'Dharmsala', 'Dharmsala', 48, 48, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(49, 'IN', 'Dhira', 'Dhira', 49, 49, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(50, 'IN', 'Fatehpur', 'Fatehpur', 50, 50, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(51, 'IN', 'Gangath', 'Gangath', 51, 51, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(52, 'IN', 'Harchakian', 'Harchakian', 52, 52, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(53, 'IN', 'Haripur', 'Haripur', 53, 53, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(54, 'IN', 'Indora', 'Indora', 54, 54, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(55, 'IN', 'Jaisinghpur', 'Jaisinghpur', 55, 55, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(56, 'IN', 'Jaswan', 'Jaswan', 56, 56, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(57, 'IN', 'Jawalamukhi', 'Jawalamukhi', 57, 57, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(58, 'IN', 'Jawali', 'Jawali', 58, 58, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(59, 'IN', 'Kangra', 'Kangra', 59, 59, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(60, 'IN', 'Khundian', 'Khundian', 60, 60, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(61, 'IN', 'Kotla', 'Kotla', 61, 61, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(62, 'IN', 'Lambagaon', 'Lambagaon', 62, 62, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(63, 'IN', 'Lagru', 'Lagru', 63, 63, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(64, 'IN', 'Majheen', 'Majheen', 64, 64, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(65, 'IN', 'Multhan', 'Multhan', 65, 65, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(66, 'IN', 'Nagrota Bagwan', 'Nagrota Bagwan', 66, 66, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(67, 'IN', 'Nagrota Surian', 'Nagrota Surian', 67, 67, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(68, 'IN', 'Nurpur', 'Nurpur', 68, 68, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(69, 'IN', 'Palampur', 'Palampur', 69, 69, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(70, 'IN', 'Panchrukhi', 'Panchrukhi', 70, 70, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(71, 'IN', 'Pragpur', 'Pragpur', 71, 71, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(72, 'IN', 'Rait', 'Rait', 72, 72, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(73, 'IN', 'Raja Ka Talab', 'Raja Ka Talab', 73, 73, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(74, 'IN', 'Rakkar', 'Rakkar', 74, 74, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(75, 'IN', 'Rey', 'Rey', 75, 75, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(76, 'IN', 'Sadwan', 'Sadwan', 76, 76, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(77, 'IN', 'Shahpur', 'Shahpur', 77, 77, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(78, 'IN', 'Surani', 'Surani', 78, 78, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(79, 'IN', 'Sulah', 'Sulah', 79, 79, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(80, 'IN', 'Thakurdwara', 'Thakurdwara', 80, 80, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(81, 'IN', 'Thural', 'Thural', 81, 81, 'P', 'PPL', '11', '004', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(82, 'IN', 'Hangrang', 'Hangrang', 82, 82, 'P', 'PPL', '11', '005', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(83, 'IN', 'Kalpa', 'Kalpa', 83, 83, 'P', 'PPL', '11', '005', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(84, 'IN', 'Morang', 'Morang', 84, 84, 'P', 'PPL', '11', '005', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(85, 'IN', 'Nichar', 'Nichar', 85, 85, 'P', 'PPL', '11', '005', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(86, 'IN', 'Poo', 'Poo', 86, 86, 'P', 'PPL', '11', '005', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(87, 'IN', 'Sangla', 'Sangla', 87, 87, 'P', 'PPL', '11', '005', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(88, 'IN', 'Tapri', 'Tapri', 88, 88, 'P', 'PPL', '11', '005', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(89, 'IN', 'Ani', 'Ani', 89, 89, 'P', 'PPL', '11', '006', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(90, 'IN', 'Banjar', 'Banjar', 90, 90, 'P', 'PPL', '11', '006', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(91, 'IN', 'Bhuntar', 'Bhuntar', 91, 91, 'P', 'PPL', '11', '006', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(92, 'IN', 'Jari', 'Jari', 92, 92, 'P', 'PPL', '11', '006', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(93, 'IN', 'Kullu', 'Kullu', 93, 93, 'P', 'PPL', '11', '006', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(94, 'IN', 'Manali', 'Manali', 94, 94, 'P', 'PPL', '11', '006', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(95, 'IN', 'Naggar', 'Naggar', 95, 95, 'P', 'PPL', '11', '006', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(96, 'IN', 'Nirmand', 'Nirmand', 96, 96, 'P', 'PPL', '11', '006', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(97, 'IN', 'Nither', 'Nither', 97, 97, 'P', 'PPL', '11', '006', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(98, 'IN', 'Sainj', 'Sainj', 98, 98, 'P', 'PPL', '11', '006', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(99, 'IN', 'Lahul', 'Lahul', 99, 99, 'P', 'PPL', '11', '007', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(100, 'IN', 'Spiti', 'Spiti', 100, 100, 'P', 'PPL', '11', '007', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(101, 'IN', 'Udaipur', 'Udaipur', 101, 101, 'P', 'PPL', '11', '007', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(102, 'IN', 'Aut', 'Aut', 102, 102, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(103, 'IN', 'Bagachnogi', 'Bagachnogi', 103, 103, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(104, 'IN', 'Bagshad', 'Bagshad', 104, 104, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(105, 'IN', 'Baldwara', 'Baldwara', 105, 105, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(106, 'IN', 'Balh', 'Balh', 106, 106, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(107, 'IN', 'Bali Chowki', 'Bali Chowki', 107, 107, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(108, 'IN', 'Bhadrota', 'Bhadrota', 108, 108, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(109, 'IN', 'Chauntra', 'Chauntra', 109, 109, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(110, 'IN', 'Churag', 'Churag', 110, 110, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(111, 'IN', 'Chachyot', 'Chachyot', 111, 111, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(112, 'IN', 'Chhatri', 'Chhatri', 112, 112, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(113, 'IN', 'Drang', 'Drang', 113, 113, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(114, 'IN', 'Dhanotu', 'Dhanotu', 114, 114, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(115, 'IN', 'Dehar', 'Dehar', 115, 115, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(116, 'IN', 'Dhalwan', 'Dhalwan', 116, 116, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(117, 'IN', 'Dharmpur', 'Dharmpur', 117, 117, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(118, 'IN', 'Gopalpur', 'Gopalpur', 118, 118, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(119, 'IN', 'Gohar', 'Gohar', 119, 119, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(120, 'IN', 'Jogindarnagar', 'Jogindarnagar', 120, 120, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(121, 'IN', 'Karsog', 'Karsog', 121, 121, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(122, 'IN', 'Katoula', 'Katoula', 122, 122, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(123, 'IN', 'Kotli', 'Kotli', 123, 123, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(124, 'IN', 'Lad Bharol', 'Lad Bharol', 124, 124, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(125, 'IN', 'Mandi Sadar', 'Mandi Sadar', 125, 125, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(126, 'IN', 'Makridi', 'Makridi', 126, 126, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(127, 'IN', 'Mandap', 'Mandap', 127, 127, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(128, 'IN', 'Mandi', 'Mandi', 128, 128, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(129, 'IN', 'Nihri', 'Nihri', 129, 129, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(130, 'IN', 'Padhar', 'Padhar', 130, 130, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(131, 'IN', 'Pangna', 'Pangna', 131, 131, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(132, 'IN', 'Rewalsar', 'Rewalsar', 132, 132, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(133, 'IN', 'Sundarnagar', 'Sundarnagar', 133, 133, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(134, 'IN', 'Sandhol', 'Sandhol', 134, 134, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(135, 'IN', 'Sarkaghat', 'Sarkaghat', 135, 135, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(136, 'IN', 'Sundarnagar', 'Sundarnagar', 136, 136, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(137, 'IN', 'Thachi', 'Thachi', 137, 137, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(138, 'IN', 'Thunag', 'Thunag', 138, 138, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(139, 'IN', 'Tihra', 'Tihra', 139, 139, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(140, 'IN', 'Tikken', 'Tikken', 140, 140, 'P', 'PPL', '11', '008', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(141, 'IN', 'Basantpur', 'Basantpur', 141, 141, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(142, 'IN', 'Chhohara', 'Chhohara', 142, 142, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(143, 'IN', 'Chaupal', 'Chaupal', 143, 143, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(144, 'IN', 'Chirgaon', 'Chirgaon', 144, 144, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(145, 'IN', 'Deha', 'Deha', 145, 145, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(146, 'IN', 'Dhami', 'Dhami', 146, 146, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(147, 'IN', 'Dodra Kwar', 'Dodra Kwar', 147, 147, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(148, 'IN', 'Jalog', 'Jalog', 148, 148, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(149, 'IN', 'Jangla', 'Jangla', 149, 149, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(150, 'IN', 'Jubbal', 'Jubbal', 150, 150, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(151, 'IN', 'Junga', 'Junga', 151, 151, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(152, 'IN', 'Kalbog', 'Kalbog', 152, 152, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(153, 'IN', 'Kotgarh', 'Kotgarh', 153, 153, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(154, 'IN', 'Kotkhai', 'Kotkhai', 154, 154, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(155, 'IN', 'Kumarsain', 'Kumarsain', 155, 155, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(156, 'IN', 'Kupvi', 'Kupvi', 156, 156, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(157, 'IN', 'Mashobra', 'Mashobra', 157, 157, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(158, 'IN', 'Narkanda', 'Narkanda', 158, 158, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(159, 'IN', 'Nankhari', 'Nankhari', 159, 159, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(160, 'IN', 'Nerwa', 'Nerwa', 160, 160, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(161, 'IN', 'Rampur', 'Rampur', 161, 161, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(162, 'IN', 'Rohru', 'Rohru', 162, 162, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(163, 'IN', 'Sarahan', 'Sarahan', 163, 163, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(164, 'IN', 'Sarawati Nagar', 'Sarawati Nagar', 164, 164, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(165, 'IN', 'Shimla ( Rural )', 'Shimla ( Rural )', 165, 165, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(166, 'IN', 'Shimla (Urban)', 'Shimla (Urban)', 166, 166, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(167, 'IN', 'Sunni', 'Sunni', 167, 167, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(168, 'IN', 'Taklech', 'Taklech', 168, 168, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(169, 'IN', 'Theog', 'Theog', 169, 169, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(170, 'IN', 'Totu', 'Totu', 170, 170, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(171, 'IN', 'Tikar', 'Tikar', 171, 171, 'P', 'PPL', '11', '009', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(172, 'IN', 'Dadahu', 'Dadahu', 172, 172, 'P', 'PPL', '11', '010', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(173, 'IN', 'Haripurdhar', 'Haripurdhar', 173, 173, 'P', 'PPL', '11', '010', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(174, 'IN', 'Kamrau', 'Kamrau', 174, 174, 'P', 'PPL', '11', '010', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(175, 'IN', 'Majra', 'Majra', 175, 175, 'P', 'PPL', '11', '010', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(176, 'IN', 'Nahan', 'Nahan', 176, 176, 'P', 'PPL', '11', '010', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(177, 'IN', 'Narag', 'Narag', 177, 177, 'P', 'PPL', '11', '010', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(178, 'IN', 'Nohra', 'Nohra', 178, 178, 'P', 'PPL', '11', '010', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(179, 'IN', 'Pachhad', 'Pachhad', 179, 179, 'P', 'PPL', '11', '010', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(180, 'IN', 'Pajhota', 'Pajhota', 180, 180, 'P', 'PPL', '11', '010', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(181, 'IN', 'Paonta Sahib', 'Paonta Sahib', 181, 181, 'P', 'PPL', '11', '010', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(182, 'IN', 'Rajgarh', 'Rajgarh', 182, 182, 'P', 'PPL', '11', '010', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(183, 'IN', 'Renuka', 'Renuka', 183, 183, 'P', 'PPL', '11', '010', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(184, 'IN', 'Ronhat', 'Ronhat', 184, 184, 'P', 'PPL', '11', '010', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(185, 'IN', 'Sangrah', 'Sangrah', 185, 185, 'P', 'PPL', '11', '010', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(186, 'IN', 'Shillai', 'Shillai', 186, 186, 'P', 'PPL', '11', '010', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(187, 'IN', 'Tilordhar', 'Tilordhar', 187, 187, 'P', 'PPL', '11', '010', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(188, 'IN', 'Arki', 'Arki', 188, 188, 'P', 'PPL', '11', '011', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(189, 'IN', 'Baddi', 'Baddi', 189, 189, 'P', 'PPL', '11', '011', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(190, 'IN', 'Dharampur', 'Dharampur', 190, 190, 'P', 'PPL', '11', '011', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(191, 'IN', 'Darlaghat', 'Darlaghat', 191, 191, 'P', 'PPL', '11', '011', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(192, 'IN', 'Kandaghat', 'Kandaghat', 192, 192, 'P', 'PPL', '11', '011', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(193, 'IN', 'Kasauli', 'Kasauli', 193, 193, 'P', 'PPL', '11', '011', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(194, 'IN', 'Krishangarh', 'Krishangarh', 194, 194, 'P', 'PPL', '11', '011', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(195, 'IN', 'Kunihar', 'Kunihar', 195, 195, 'P', 'PPL', '11', '011', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(196, 'IN', 'Loharghat', 'Loharghat', 196, 196, 'P', 'PPL', '11', '011', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(197, 'IN', 'Mamlig', 'Mamlig', 197, 197, 'P', 'PPL', '11', '011', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(198, 'IN', 'Nalagarh', 'Nalagarh', 198, 198, 'P', 'PPL', '11', '011', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(199, 'IN', 'Patta', 'Patta', 199, 199, 'P', 'PPL', '11', '011', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(200, 'IN', 'Panjehra', 'Panjehra', 200, 200, 'P', 'PPL', '11', '011', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(201, 'IN', 'Parwanoo', 'Parwanoo', 201, 201, 'P', 'PPL', '11', '011', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(202, 'IN', 'Ramshahr', 'Ramshahr', 202, 202, 'P', 'PPL', '11', '011', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(203, 'IN', 'Solan', 'Solan', 203, 203, 'P', 'PPL', '11', '011', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(204, 'IN', 'Amb', 'Amb', 204, 204, 'P', 'PPL', '11', '012', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(205, 'IN', 'Bangana', 'Bangana', 205, 205, 'P', 'PPL', '11', '012', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(206, 'IN', 'Bharwain', 'Bharwain', 206, 206, 'P', 'PPL', '11', '012', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(207, 'IN', 'Birhu Kalan', 'Birhu Kalan', 207, 207, 'P', 'PPL', '11', '012', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(208, 'IN', 'Dulahar', 'Dulahar', 208, 208, 'P', 'PPL', '11', '012', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(209, 'IN', 'Gagret', 'Gagret', 209, 209, 'P', 'PPL', '11', '012', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(210, 'IN', 'Ghanari', 'Ghanari', 210, 210, 'P', 'PPL', '11', '012', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(211, 'IN', 'Haroli', 'Haroli', 211, 211, 'P', 'PPL', '11', '012', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(212, 'IN', 'Ispur', 'Ispur', 212, 212, 'P', 'PPL', '11', '012', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(213, 'IN', 'Jol', 'Jol', 213, 213, 'P', 'PPL', '11', '012', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(214, 'IN', 'Mehatpur', 'Mehatpur', 214, 214, 'P', 'PPL', '11', '012', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(215, 'IN', 'Una', 'Una', 215, 215, 'P', 'PPL', '11', '012', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(216, 'IN', 'MANIMAJRA', 'MANIMAJRA', 216, 216, 'P', 'PPL', '05', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(217, 'IN', 'BURAIL', 'BURAIL', 217, 217, 'P', 'PPL', '05', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(218, 'IN', 'DLF MULLANPUR', 'DLF MULLANPUR', 218, 218, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(219, 'IN', 'INDUSTRIAL AREA PHASE-1', 'INDUSTRIAL AREA PHASE-1', 219, 219, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(220, 'IN', 'INDUSTRIAL AREA PHASE-2', 'INDUSTRIAL AREA PHASE-2', 220, 220, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(221, 'IN', 'M.C DHANAS', 'M.C DHANAS', 221, 221, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(222, 'IN', 'MADHYA MARG', 'MADHYA MARG', 222, 222, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(223, 'IN', 'MOHALI', 'MOHALI', 223, 223, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(224, 'IN', 'RAM DARBAR', 'RAM DARBAR', 224, 224, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(225, 'IN', 'SECTOR 1', 'SECTOR 1', 225, 225, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(226, 'IN', 'SECTOR 4', 'SECTOR 4', 226, 226, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(227, 'IN', 'SECTOR 5', 'SECTOR 5', 227, 227, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(228, 'IN', 'SECTOR 6', 'SECTOR 6', 228, 228, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(229, 'IN', 'SECTOR 7', 'SECTOR 7', 229, 229, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(230, 'IN', 'SECTOR 8', 'SECTOR 8', 230, 230, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(231, 'IN', 'SECTOR 8A', 'SECTOR 8A', 231, 231, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(232, 'IN', 'SECTOR 8B', 'SECTOR 8B', 232, 232, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(233, 'IN', 'SECTOR 8C', 'SECTOR 8C', 233, 233, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(234, 'IN', 'SECTOR 9', 'SECTOR 9', 234, 234, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(235, 'IN', 'SECTOR 9C', 'SECTOR 9C', 235, 235, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(236, 'IN', 'SECTOR 9D', 'SECTOR 9D', 236, 236, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(237, 'IN', 'SECTOR 10', 'SECTOR 10', 237, 237, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(238, 'IN', 'SECTOR 10A', 'SECTOR 10A', 238, 238, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(239, 'IN', 'SECTOR 10D', 'SECTOR 10D', 239, 239, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(240, 'IN', 'SECTOR 11', 'SECTOR 11', 240, 240, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(241, 'IN', 'SECTOR 11A', 'SECTOR 11A', 241, 241, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(242, 'IN', 'SECTOR 11B', 'SECTOR 11B', 242, 242, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(243, 'IN', 'SECTOR 11D', 'SECTOR 11D', 243, 243, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(244, 'IN', 'SECTOR 12', 'SECTOR 12', 244, 244, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(245, 'IN', 'SECTOR 14', 'SECTOR 14', 245, 245, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(246, 'IN', 'SECTOR 15', 'SECTOR 15', 246, 246, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(247, 'IN', 'SECTOR 15A', 'SECTOR 15A', 247, 247, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(248, 'IN', 'SECTOR 15B', 'SECTOR 15B', 248, 248, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(249, 'IN', 'SECTOR 15C', 'SECTOR 15C', 249, 249, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(250, 'IN', 'SECTOR 15D', 'SECTOR 15D', 250, 250, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(251, 'IN', 'SECTOR 16', 'SECTOR 16', 251, 251, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(252, 'IN', 'SECTOR 16A', 'SECTOR 16A', 252, 252, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(253, 'IN', 'SECTOR 16D', 'SECTOR 16D', 253, 253, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(254, 'IN', 'SECTOR 17', 'SECTOR 17', 254, 254, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(255, 'IN', 'SECTOR 17A', 'SECTOR 17A', 255, 255, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(256, 'IN', 'SECTOR 17B', 'SECTOR 17B', 256, 256, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(257, 'IN', 'SECTOR 17D', 'SECTOR 17D', 257, 257, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(258, 'IN', 'SECTOR 17E', 'SECTOR 17E', 258, 258, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(259, 'IN', 'SECTOR 18', 'SECTOR 18', 259, 259, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(260, 'IN', 'SECTOR 18A', 'SECTOR 18A', 260, 260, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(261, 'IN', 'SECTOR 18B', 'SECTOR 18B', 261, 261, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(262, 'IN', 'SECTOR 18C', 'SECTOR 18C', 262, 262, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(263, 'IN', 'SECTOR 19', 'SECTOR 19', 263, 263, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(264, 'IN', 'SECTOR 19A', 'SECTOR 19A', 264, 264, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(265, 'IN', 'SECTOR 19B', 'SECTOR 19B', 265, 265, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(266, 'IN', 'SECTOR 19C', 'SECTOR 19C', 266, 266, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(267, 'IN', 'SECTOR 19D', 'SECTOR 19D', 267, 267, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(268, 'IN', 'SECTOR 20', 'SECTOR 20', 268, 268, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(269, 'IN', 'SECTOR 20A', 'SECTOR 20A', 269, 269, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(270, 'IN', 'SECTOR 20C', 'SECTOR 20C', 270, 270, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(271, 'IN', 'SECTOR 20D', 'SECTOR 20D', 271, 271, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(272, 'IN', 'SECTOR 21', 'SECTOR 21', 272, 272, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(273, 'IN', 'SECTOR 21A', 'SECTOR 21A', 273, 273, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(274, 'IN', 'SECTOR 21B', 'SECTOR 21B', 274, 274, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(275, 'IN', 'SECTOR 21C', 'SECTOR 21C', 275, 275, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(276, 'IN', 'SECTOR 21D', 'SECTOR 21D', 276, 276, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(277, 'IN', 'SECTOR 22', 'SECTOR 22', 277, 277, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(278, 'IN', 'SECTOR 22A', 'SECTOR 22A', 278, 278, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(279, 'IN', 'SECTOR 22B', 'SECTOR 22B', 279, 279, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(280, 'IN', 'SECTOR 22C', 'SECTOR 22C', 280, 280, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(281, 'IN', 'SECTOR 22D', 'SECTOR 22D', 281, 281, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(282, 'IN', 'SECTOR 23', 'SECTOR 23', 282, 282, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(283, 'IN', 'SECTOR 23C', 'SECTOR 23C', 283, 283, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(284, 'IN', 'SECTOR 23D', 'SECTOR 23D', 284, 284, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(285, 'IN', 'SECTOR 24C', 'SECTOR 24C', 285, 285, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(286, 'IN', 'SECTOR 24D', 'SECTOR 24D', 286, 286, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(287, 'IN', 'SECTOR 26', 'SECTOR 26', 287, 287, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(288, 'IN', 'SECTOR 27', 'SECTOR 27', 288, 288, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(289, 'IN', 'SECTOR 27A', 'SECTOR 27A', 289, 289, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(290, 'IN', 'SECTOR 27C', 'SECTOR 27C', 290, 290, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(291, 'IN', 'SECTOR 27D', 'SECTOR 27D', 291, 291, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(292, 'IN', 'SECTOR 28', 'SECTOR 28', 292, 292, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(293, 'IN', 'SECTOR 28A', 'SECTOR 28A', 293, 293, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(294, 'IN', 'SECTOR 28C', 'SECTOR 28C', 294, 294, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(295, 'IN', 'SECTOR 28D', 'SECTOR 28D', 295, 295, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(296, 'IN', 'SECTOR 29', 'SECTOR 29', 296, 296, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(297, 'IN', 'SECTOR 29D', 'SECTOR 29D', 297, 297, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(298, 'IN', 'SECTOR 30', 'SECTOR 30', 298, 298, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(299, 'IN', 'SECTOR 31', 'SECTOR 31', 299, 299, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(300, 'IN', 'SECTOR 31D', 'SECTOR 31D', 300, 300, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(301, 'IN', 'SECTOR 32', 'SECTOR 32', 301, 301, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(302, 'IN', 'SECTOR 32A', 'SECTOR 32A', 302, 302, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(303, 'IN', 'SECTOR 32C', 'SECTOR 32C', 303, 303, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(304, 'IN', 'SECTOR 32D', 'SECTOR 32D', 304, 304, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(305, 'IN', 'SECTOR 33A', 'SECTOR 33A', 305, 305, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(306, 'IN', 'SECTOR 33C', 'SECTOR 33C', 306, 306, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(307, 'IN', 'SECTOR 33D', 'SECTOR 33D', 307, 307, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(308, 'IN', 'SECTOR 34', 'SECTOR 34', 308, 308, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(309, 'IN', 'SECTOR 34A', 'SECTOR 34A', 309, 309, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(310, 'IN', 'SECTOR 34C', 'SECTOR 34C', 310, 310, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(311, 'IN', 'SECTOR 35', 'SECTOR 35', 311, 311, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(312, 'IN', 'SECTOR 36', 'SECTOR 36', 312, 312, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(313, 'IN', 'SECTOR 37', 'SECTOR 37', 313, 313, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(314, 'IN', 'SECTOR 38A', 'SECTOR 38A', 314, 314, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(315, 'IN', 'SECTOR 38B', 'SECTOR 38B', 315, 315, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(316, 'IN', 'SECTOR 38C', 'SECTOR 38C', 316, 316, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(317, 'IN', 'SECTOR 38D', 'SECTOR 38D', 317, 317, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(318, 'IN', 'SECTOR40', 'SECTOR40', 318, 318, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(319, 'IN', 'SECTOR40A', 'SECTOR40A', 319, 319, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(320, 'IN', 'SECTOR40B', 'SECTOR40B', 320, 320, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(321, 'IN', 'SECTOR40C', 'SECTOR40C', 321, 321, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(322, 'IN', 'SECTOR40D', 'SECTOR40D', 322, 322, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(323, 'IN', 'SECTOR40', 'SECTOR40', 323, 323, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(324, 'IN', 'SECTOR 41D', 'SECTOR 41D', 324, 324, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(325, 'IN', 'SECTOR42', 'SECTOR42', 325, 325, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(326, 'IN', 'SECTOR42B', 'SECTOR42B', 326, 326, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(327, 'IN', 'SECTOR42C', 'SECTOR42C', 327, 327, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(328, 'IN', 'SECTOR43 A ', 'SECTOR43 A ', 328, 328, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(329, 'IN', 'SECTOR43 B ', 'SECTOR43 B ', 329, 329, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(330, 'IN', 'SECTOR44', 'SECTOR44', 330, 330, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(331, 'IN', 'SECTOR44A', 'SECTOR44A', 331, 331, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(332, 'IN', 'SECTOR44B', 'SECTOR44B', 332, 332, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(333, 'IN', 'SECTOR44C', 'SECTOR44C', 333, 333, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(334, 'IN', 'SECTOR44D ', 'SECTOR44D ', 334, 334, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(335, 'IN', 'SECTOR 45', 'SECTOR 45', 335, 335, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(336, 'IN', 'SECTOR 45A', 'SECTOR 45A', 336, 336, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(337, 'IN', 'SECTOR 45B', 'SECTOR 45B', 337, 337, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(338, 'IN', 'SECTOR 45C', 'SECTOR 45C', 338, 338, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(339, 'IN', 'SECTOR 45D', 'SECTOR 45D', 339, 339, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(340, 'IN', 'SECTOR 46', 'SECTOR 46', 340, 340, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(341, 'IN', 'SECTOR 46 C ', 'SECTOR 46 C ', 341, 341, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(342, 'IN', 'SECTOR 47', 'SECTOR 47', 342, 342, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(343, 'IN', 'SECTOR 47C', 'SECTOR 47C', 343, 343, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(344, 'IN', 'SECTOR 47D', 'SECTOR 47D', 344, 344, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(345, 'IN', 'SECTOR 48', 'SECTOR 48', 345, 345, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(346, 'IN', 'SECTOR 49', 'SECTOR 49', 346, 346, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(347, 'IN', 'SECTOR 49 A', 'SECTOR 49 A', 347, 347, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(348, 'IN', 'SECTOR 50', 'SECTOR 50', 348, 348, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(349, 'IN', 'SECTOR 61', 'SECTOR 61', 349, 349, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(350, 'IN', 'SECTOR 65', 'SECTOR 65', 350, 350, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(351, 'IN', 'SECTOR 70', 'SECTOR 70', 351, 351, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(352, 'IN', 'SECTOR 70 C ', 'SECTOR 70 C ', 352, 352, 'P', 'PPL', '11', '013', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(353, 'IN', 'Ajnala', 'Ajnala', 353, 353, 'P', 'PPL', '11', '014', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(354, 'IN', 'Amritsar -I', 'Amritsar -I', 354, 354, 'P', 'PPL', '11', '014', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(355, 'IN', 'Amritsar- II', 'Amritsar- II', 355, 355, 'P', 'PPL', '11', '014', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(356, 'IN', 'Attari', 'Attari', 356, 356, 'P', 'PPL', '11', '014', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(357, 'IN', 'Baba Bakala', 'Baba Bakala', 357, 357, 'P', 'PPL', '11', '014', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(358, 'IN', 'Chogawan', 'Chogawan', 358, 358, 'P', 'PPL', '11', '014', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(359, 'IN', 'Harshe Chhina', 'Harshe Chhina', 359, 359, 'P', 'PPL', '11', '014', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(360, 'IN', 'Jandiala Guru', 'Jandiala Guru', 360, 360, 'P', 'PPL', '11', '014', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(361, 'IN', 'Lopoke', 'Lopoke', 361, 361, 'P', 'PPL', '11', '014', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(362, 'IN', 'Majitha', 'Majitha', 362, 362, 'P', 'PPL', '11', '014', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(363, 'IN', 'Ramdas', 'Ramdas', 363, 363, 'P', 'PPL', '11', '014', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(364, 'IN', 'Rayya', 'Rayya', 364, 364, 'P', 'PPL', '11', '014', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(365, 'IN', 'Tarsikka', 'Tarsikka', 365, 365, 'P', 'PPL', '11', '014', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(366, 'IN', 'Verka', 'Verka', 366, 366, 'P', 'PPL', '11', '014', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(367, 'IN', 'Barnala', 'Barnala', 367, 367, 'P', 'PPL', '11', '015', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(368, 'IN', 'Mehal Kalan', 'Mehal Kalan', 368, 368, 'P', 'PPL', '11', '015', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(369, 'IN', 'Tapa', 'Tapa', 369, 369, 'P', 'PPL', '11', '015', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(370, 'IN', 'Sehna', 'Sehna', 370, 370, 'P', 'PPL', '11', '015', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(371, 'IN', ' Bathinda', ' Bathinda', 371, 371, 'P', 'PPL', '11', '016', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(372, 'IN', 'Bhagta Bhaika', 'Bhagta Bhaika', 372, 372, 'P', 'PPL', '11', '016', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(373, 'IN', 'Goniana', 'Goniana', 373, 373, 'P', 'PPL', '11', '016', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(374, 'IN', 'Maur', 'Maur', 374, 374, 'P', 'PPL', '11', '016', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(375, 'IN', 'Nathana', 'Nathana', 375, 375, 'P', 'PPL', '11', '016', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(376, 'IN', 'Rampura Phul', 'Rampura Phul', 376, 376, 'P', 'PPL', '11', '016', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(377, 'IN', 'Talwandi Sabo', 'Talwandi Sabo', 377, 377, 'P', 'PPL', '11', '016', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(378, 'IN', 'Sangat', 'Sangat', 378, 378, 'P', 'PPL', '11', '016', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(379, 'IN', 'Faridkot', 'Faridkot', 379, 379, 'P', 'PPL', '11', '017', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(380, 'IN', 'Jaitu', 'Jaitu', 380, 380, 'P', 'PPL', '11', '017', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(381, 'IN', 'Kotkapura', 'Kotkapura', 381, 381, 'P', 'PPL', '11', '017', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(382, 'IN', 'Amloh', 'Amloh', 382, 382, 'P', 'PPL', '11', '018', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(383, 'IN', 'Bassi Pathana', 'Bassi Pathana', 383, 383, 'P', 'PPL', '11', '018', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(384, 'IN', 'Fatehgarh Sahib', 'Fatehgarh Sahib', 384, 384, 'P', 'PPL', '11', '018', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(385, 'IN', 'Khera', 'Khera', 385, 385, 'P', 'PPL', '11', '018', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(386, 'IN', 'Khamanon', 'Khamanon', 386, 386, 'P', 'PPL', '11', '018', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(387, 'IN', 'Sirhind', 'Sirhind', 387, 387, 'P', 'PPL', '11', '018', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(388, 'IN', 'Abohar', 'Abohar', 388, 388, 'P', 'PPL', '11', '019', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(389, 'IN', 'Arniwala Shiekh Subhan', 'Arniwala Shiekh Subhan', 389, 389, 'P', 'PPL', '11', '019', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(390, 'IN', 'Fazilka', 'Fazilka', 390, 390, 'P', 'PPL', '11', '019', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(391, 'IN', 'Jalalabad', 'Jalalabad', 391, 391, 'P', 'PPL', '11', '019', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(392, 'IN', 'Khuian Sarwar', 'Khuian Sarwar', 392, 392, 'P', 'PPL', '11', '019', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(393, 'IN', 'Firozpur', 'Firozpur', 393, 393, 'P', 'PPL', '11', '020', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(394, 'IN', 'Guru Har Sahai', 'Guru Har Sahai', 394, 394, 'P', 'PPL', '11', '020', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(395, 'IN', 'Ghall Khurd', 'Ghall Khurd', 395, 395, 'P', 'PPL', '11', '020', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(396, 'IN', 'Makhu', 'Makhu', 396, 396, 'P', 'PPL', '11', '020', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(397, 'IN', 'Mamdot', 'Mamdot', 397, 397, 'P', 'PPL', '11', '020', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(398, 'IN', 'Zira', 'Zira', 398, 398, 'P', 'PPL', '11', '020', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(399, 'IN', 'Batala', 'Batala', 399, 399, 'P', 'PPL', '11', '021', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(400, 'IN', 'Dera Baba Nanak', 'Dera Baba Nanak', 400, 400, 'P', 'PPL', '11', '021', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(401, 'IN', 'Dhariwal', 'Dhariwal', 401, 401, 'P', 'PPL', '11', '021', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(402, 'IN', 'Dorangla', 'Dorangla', 402, 402, 'P', 'PPL', '11', '021', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(403, 'IN', 'Dinanagar', 'Dinanagar', 403, 403, 'P', 'PPL', '11', '021', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(404, 'IN', 'Fatehgarh Churian', 'Fatehgarh Churian', 404, 404, 'P', 'PPL', '11', '021', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(405, 'IN', 'Gurdaspur', 'Gurdaspur', 405, 405, 'P', 'PPL', '11', '021', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(406, 'IN', 'Kalanaur', 'Kalanaur', 406, 406, 'P', 'PPL', '11', '021', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(407, 'IN', 'Kahnuwan', 'Kahnuwan', 407, 407, 'P', 'PPL', '11', '021', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(408, 'IN', 'Sri Hargobindpur', 'Sri Hargobindpur', 408, 408, 'P', 'PPL', '11', '021', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(409, 'IN', 'Qadian', 'Qadian', 409, 409, 'P', 'PPL', '11', '021', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(410, 'IN', 'Bhunga', 'Bhunga', 410, 410, 'P', 'PPL', '11', '022', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(411, 'IN', 'Dasua', 'Dasua', 411, 411, 'P', 'PPL', '11', '022', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(412, 'IN', 'Garhshankar', 'Garhshankar', 412, 412, 'P', 'PPL', '11', '022', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(413, 'IN', 'Hajipur', 'Hajipur', 413, 413, 'P', 'PPL', '11', '022', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(414, 'IN', 'Hoshiarpur', 'Hoshiarpur', 414, 414, 'P', 'PPL', '11', '022', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(415, 'IN', 'Mahilpur', 'Mahilpur', 415, 415, 'P', 'PPL', '11', '022', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(416, 'IN', 'Mukerian', 'Mukerian', 416, 416, 'P', 'PPL', '11', '022', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(417, 'IN', 'Tanda', 'Tanda', 417, 417, 'P', 'PPL', '11', '022', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(418, 'IN', 'Talwara', 'Talwara', 418, 418, 'P', 'PPL', '11', '022', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(419, 'IN', 'Adampur', 'Adampur', 419, 419, 'P', 'PPL', '11', '023', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(420, 'IN', 'Bhogpur', 'Bhogpur', 420, 420, 'P', 'PPL', '11', '023', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(421, 'IN', 'Jalandhar - West', 'Jalandhar - West', 421, 421, 'P', 'PPL', '11', '023', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(422, 'IN', 'Jalandhar-East', 'Jalandhar-East', 422, 422, 'P', 'PPL', '11', '023', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(423, 'IN', 'Lohian', 'Lohian', 423, 423, 'P', 'PPL', '11', '023', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(424, 'IN', 'Mehatpur', 'Mehatpur', 424, 424, 'P', 'PPL', '11', '023', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(425, 'IN', 'Nakodar', 'Nakodar', 425, 425, 'P', 'PPL', '11', '023', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(426, 'IN', 'Nurmahal', 'Nurmahal', 426, 426, 'P', 'PPL', '11', '023', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(427, 'IN', 'Phillaur', 'Phillaur', 427, 427, 'P', 'PPL', '11', '023', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(428, 'IN', 'Rurka Kalan', 'Rurka Kalan', 428, 428, 'P', 'PPL', '11', '023', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(429, 'IN', 'Shahkot', 'Shahkot', 429, 429, 'P', 'PPL', '11', '023', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(430, 'IN', 'Bhulath', 'Bhulath', 430, 430, 'P', 'PPL', '11', '024', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(431, 'IN', 'Dhilwan', 'Dhilwan', 431, 431, 'P', 'PPL', '11', '024', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(432, 'IN', 'Kapurthala', 'Kapurthala', 432, 432, 'P', 'PPL', '11', '024', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(433, 'IN', 'Nadala', 'Nadala', 433, 433, 'P', 'PPL', '11', '024', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(434, 'IN', 'Phagwara', 'Phagwara', 434, 434, 'P', 'PPL', '11', '024', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(435, 'IN', 'Sultanpur Lodhi', 'Sultanpur Lodhi', 435, 435, 'P', 'PPL', '11', '024', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(436, 'IN', 'Dehlon', 'Dehlon', 436, 436, 'P', 'PPL', '11', '025', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(437, 'IN', 'Doraha', 'Doraha', 437, 437, 'P', 'PPL', '11', '025', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(438, 'IN', 'Jagraon', 'Jagraon', 438, 438, 'P', 'PPL', '11', '025', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(439, 'IN', 'Khanna', 'Khanna', 439, 439, 'P', 'PPL', '11', '025', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(440, 'IN', 'Ludhiana (East)', 'Ludhiana (East)', 440, 440, 'P', 'PPL', '11', '025', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(441, 'IN', 'Ludhiana (West)', 'Ludhiana (West)', 441, 441, 'P', 'PPL', '11', '025', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(442, 'IN', 'Machhiwara', 'Machhiwara', 442, 442, 'P', 'PPL', '11', '025', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(443, 'IN', 'Maloud', 'Maloud', 443, 443, 'P', 'PPL', '11', '025', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(444, 'IN', 'Pakhowal', 'Pakhowal', 444, 444, 'P', 'PPL', '11', '025', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(445, 'IN', 'Payal', 'Payal', 445, 445, 'P', 'PPL', '11', '025', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(446, 'IN', 'Raikot', 'Raikot', 446, 446, 'P', 'PPL', '11', '025', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(447, 'IN', 'Samrala', 'Samrala', 447, 447, 'P', 'PPL', '11', '025', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(448, 'IN', 'Sidhwan Bet', 'Sidhwan Bet', 448, 448, 'P', 'PPL', '11', '025', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(449, 'IN', 'Sudhar', 'Sudhar', 449, 449, 'P', 'PPL', '11', '025', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(450, 'IN', 'Ahmedgarh', 'Ahmedgarh', 450, 450, 'P', 'PPL', '11', '026', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(451, 'IN', 'Amargarh', 'Amargarh', 451, 451, 'P', 'PPL', '11', '026', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(452, 'IN', 'Malerkotla', 'Malerkotla', 452, 452, 'P', 'PPL', '11', '026', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(453, 'IN', 'Bhikhi', 'Bhikhi', 453, 453, 'P', 'PPL', '11', '027', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(454, 'IN', 'Budhlada', 'Budhlada', 454, 454, 'P', 'PPL', '11', '027', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(455, 'IN', 'Jhunir', 'Jhunir', 455, 455, 'P', 'PPL', '11', '027', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(456, 'IN', 'Mansa', 'Mansa', 456, 456, 'P', 'PPL', '11', '027', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(457, 'IN', 'Sardulgarh', 'Sardulgarh', 457, 457, 'P', 'PPL', '11', '027', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(458, 'IN', 'Bagha Purana', 'Bagha Purana', 458, 458, 'P', 'PPL', '11', '028', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(459, 'IN', 'Dharamkot', 'Dharamkot', 459, 459, 'P', 'PPL', '11', '028', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(460, 'IN', 'Kot-Ise-Khan', 'Kot-Ise-Khan', 460, 460, 'P', 'PPL', '11', '028', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(461, 'IN', 'Moga', 'Moga', 461, 461, 'P', 'PPL', '11', '028', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(462, 'IN', 'Nihal Singhwala', 'Nihal Singhwala', 462, 462, 'P', 'PPL', '11', '028', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(463, 'IN', 'Bamial', 'Bamial', 463, 463, 'P', 'PPL', '11', '029', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(464, 'IN', 'Dhar Kalan', 'Dhar Kalan', 464, 464, 'P', 'PPL', '11', '029', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(465, 'IN', 'Gharota', 'Gharota', 465, 465, 'P', 'PPL', '11', '029', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(466, 'IN', 'Narot Jaimal Singh', 'Narot Jaimal Singh', 466, 466, 'P', 'PPL', '11', '029', 7601, 'Asia/Kolkata', 1, NULL, NULL);
INSERT INTO `JWcities` (`id`, `country_code`, `name`, `asciiname`, `longitude`, `latitude`, `feature_class`, `feature_code`, `subadmin1_code`, `subadmin2_code`, `population`, `time_zone`, `active`, `created_at`, `updated_at`) VALUES
(467, 'IN', 'Pathankot', 'Pathankot', 467, 467, 'P', 'PPL', '11', '029', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(468, 'IN', 'Sujanpur', 'Sujanpur', 468, 468, 'P', 'PPL', '11', '029', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(469, 'IN', 'Bhuner Heri', 'Bhuner Heri', 469, 469, 'P', 'PPL', '11', '030', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(470, 'IN', 'Dudhan Sadhan', 'Dudhan Sadhan', 470, 470, 'P', 'PPL', '11', '030', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(471, 'IN', 'Ghanaur', 'Ghanaur', 471, 471, 'P', 'PPL', '11', '030', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(472, 'IN', 'Nabha', 'Nabha', 472, 472, 'P', 'PPL', '11', '030', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(473, 'IN', 'Patiala', 'Patiala', 473, 473, 'P', 'PPL', '11', '030', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(474, 'IN', 'Patran', 'Patran', 474, 474, 'P', 'PPL', '11', '030', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(475, 'IN', 'Rajpura', 'Rajpura', 475, 475, 'P', 'PPL', '11', '030', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(476, 'IN', 'Samana', 'Samana', 476, 476, 'P', 'PPL', '11', '030', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(477, 'IN', 'Sanour', 'Sanour', 477, 477, 'P', 'PPL', '11', '030', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(478, 'IN', 'Shambu Kalan', 'Shambu Kalan', 478, 478, 'P', 'PPL', '11', '030', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(479, 'IN', 'Anandpur Sahib', 'Anandpur Sahib', 479, 479, 'P', 'PPL', '11', '031', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(480, 'IN', 'Chamkaur Sahib', 'Chamkaur Sahib', 480, 480, 'P', 'PPL', '11', '031', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(481, 'IN', 'Morinda', 'Morinda', 481, 481, 'P', 'PPL', '11', '031', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(482, 'IN', 'Nurpur Bedi', 'Nurpur Bedi', 482, 482, 'P', 'PPL', '11', '031', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(483, 'IN', 'Nangal', 'Nangal', 483, 483, 'P', 'PPL', '11', '031', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(484, 'IN', 'Rup Nagar', 'Rup Nagar', 484, 484, 'P', 'PPL', '11', '031', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(485, 'IN', 'Dera Bassi', 'Dera Bassi', 485, 485, 'P', 'PPL', '11', '032', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(486, 'IN', 'Kharar', 'Kharar', 486, 486, 'P', 'PPL', '11', '032', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(487, 'IN', 'Majri', 'Majri', 487, 487, 'P', 'PPL', '11', '032', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(488, 'IN', 'Sas Nagar (Mohali)', 'Sas Nagar (Mohali)', 488, 488, 'P', 'PPL', '11', '032', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(489, 'IN', 'Andana', 'Andana', 489, 489, 'P', 'PPL', '11', '033', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(490, 'IN', 'Bhawani Garh', 'Bhawani Garh', 490, 490, 'P', 'PPL', '11', '033', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(491, 'IN', 'Dhuri', 'Dhuri', 491, 491, 'P', 'PPL', '11', '033', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(492, 'IN', 'Dirba', 'Dirba', 492, 492, 'P', 'PPL', '11', '033', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(493, 'IN', 'Lehragaga', 'Lehragaga', 493, 493, 'P', 'PPL', '11', '033', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(494, 'IN', 'Lehra', 'Lehra', 494, 494, 'P', 'PPL', '11', '033', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(495, 'IN', 'Moonak', 'Moonak', 495, 495, 'P', 'PPL', '11', '033', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(496, 'IN', 'Sangrur', 'Sangrur', 496, 496, 'P', 'PPL', '11', '033', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(497, 'IN', 'Sunam', 'Sunam', 497, 497, 'P', 'PPL', '11', '033', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(498, 'IN', 'Sherpur', 'Sherpur', 498, 498, 'P', 'PPL', '11', '033', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(499, 'IN', 'Aur', 'Aur', 499, 499, 'P', 'PPL', '11', '034', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(500, 'IN', 'Balachaur', 'Balachaur', 500, 500, 'P', 'PPL', '11', '034', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(501, 'IN', 'Banga', 'Banga', 501, 501, 'P', 'PPL', '11', '034', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(502, 'IN', 'Nawanshahr', 'Nawanshahr', 502, 502, 'P', 'PPL', '11', '034', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(503, 'IN', 'Saroya', 'Saroya', 503, 503, 'P', 'PPL', '11', '034', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(504, 'IN', 'Gidderbaha', 'Gidderbaha', 504, 504, 'P', 'PPL', '11', '035', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(505, 'IN', 'Lambi', 'Lambi', 505, 505, 'P', 'PPL', '11', '035', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(506, 'IN', 'Muktsar', 'Muktsar', 506, 506, 'P', 'PPL', '11', '035', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(507, 'IN', 'Malout', 'Malout', 507, 507, 'P', 'PPL', '11', '035', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(508, 'IN', 'Sri Muktsar Sahib', 'Sri Muktsar Sahib', 508, 508, 'P', 'PPL', '11', '035', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(509, 'IN', 'Bhikhiwind', 'Bhikhiwind', 509, 509, 'P', 'PPL', '11', '036', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(510, 'IN', 'Chohla Sahib-8', 'Chohla Sahib-8', 510, 510, 'P', 'PPL', '11', '036', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(511, 'IN', 'Gandiwind-9', 'Gandiwind-9', 511, 511, 'P', 'PPL', '11', '036', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(512, 'IN', 'Khadur Sahib', 'Khadur Sahib', 512, 512, 'P', 'PPL', '11', '036', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(513, 'IN', 'Naushehra Pannuan-11', 'Naushehra Pannuan-11', 513, 513, 'P', 'PPL', '11', '036', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(514, 'IN', 'Patti', 'Patti', 514, 514, 'P', 'PPL', '11', '036', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(515, 'IN', 'Tarn Taran', 'Tarn Taran', 515, 515, 'P', 'PPL', '11', '036', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(516, 'IN', 'Valtoha-15', 'Valtoha-15', 516, 516, 'P', 'PPL', '11', '036', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(517, 'IN', 'Ambala', 'Ambala', 517, 517, 'P', 'PPL', '11', '037', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(518, 'IN', 'Ambala Cantonment', 'Ambala Cantonment', 518, 518, 'P', 'PPL', '11', '037', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(519, 'IN', 'Barara', 'Barara', 519, 519, 'P', 'PPL', '11', '037', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(520, 'IN', 'Mulana St', 'Mulana St', 520, 520, 'P', 'PPL', '11', '037', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(521, 'IN', 'Naraingarh', 'Naraingarh', 521, 521, 'P', 'PPL', '11', '037', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(522, 'IN', 'Saha St', 'Saha St', 522, 522, 'P', 'PPL', '11', '037', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(523, 'IN', 'Shahzadpur St', 'Shahzadpur St', 523, 523, 'P', 'PPL', '11', '037', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(524, 'IN', 'Behal', 'Behal', 524, 524, 'P', 'PPL', '11', '038', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(525, 'IN', 'Bawani Khera', 'Bawani Khera', 525, 525, 'P', 'PPL', '11', '038', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(526, 'IN', 'Bhiwani', 'Bhiwani', 526, 526, 'P', 'PPL', '11', '038', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(527, 'IN', 'Kairu', 'Kairu', 527, 527, 'P', 'PPL', '11', '038', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(528, 'IN', 'Loharu', 'Loharu', 528, 528, 'P', 'PPL', '11', '038', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(529, 'IN', 'Siwani', 'Siwani', 529, 529, 'P', 'PPL', '11', '038', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(530, 'IN', 'Tosham', 'Tosham', 530, 530, 'P', 'PPL', '11', '038', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(531, 'IN', 'Badhra', 'Badhra', 531, 531, 'P', 'PPL', '11', '039', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(532, 'IN', 'Baund', 'Baund', 532, 532, 'P', 'PPL', '11', '039', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(533, 'IN', 'Bondkalan St', 'Bondkalan St', 533, 533, 'P', 'PPL', '11', '039', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(534, 'IN', 'Charkhi Dadri', 'Charkhi Dadri', 534, 534, 'P', 'PPL', '11', '039', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(535, 'IN', 'Dadri', 'Dadri', 535, 535, 'P', 'PPL', '11', '039', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(536, 'IN', 'Jhojhu', 'Jhojhu', 536, 536, 'P', 'PPL', '11', '039', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(537, 'IN', 'Badkhal', 'Badkhal', 537, 537, 'P', 'PPL', '11', '040', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(538, 'IN', 'Ballabgarh', 'Ballabgarh', 538, 538, 'P', 'PPL', '11', '040', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(539, 'IN', 'Dayalpur St', 'Dayalpur St', 539, 539, 'P', 'PPL', '11', '040', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(540, 'IN', 'Dhauj St', 'Dhauj St', 540, 540, 'P', 'PPL', '11', '040', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(541, 'IN', 'Faridabad', 'Faridabad', 541, 541, 'P', 'PPL', '11', '040', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(542, 'IN', 'Gaunchi St', 'Gaunchi St', 542, 542, 'P', 'PPL', '11', '040', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(543, 'IN', 'Mohna St', 'Mohna St', 543, 543, 'P', 'PPL', '11', '040', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(544, 'IN', 'Tigaon St', 'Tigaon St', 544, 544, 'P', 'PPL', '11', '040', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(545, 'IN', 'Bhattukalan St', 'Bhattukalan St', 545, 545, 'P', 'PPL', '11', '041', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(546, 'IN', 'Bhuna St', 'Bhuna St', 546, 546, 'P', 'PPL', '11', '041', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(547, 'IN', 'Fatehabad', 'Fatehabad', 547, 547, 'P', 'PPL', '11', '041', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(548, 'IN', 'Jakhal St', 'Jakhal St', 548, 548, 'P', 'PPL', '11', '041', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(549, 'IN', 'Kulan St', 'Kulan St', 549, 549, 'P', 'PPL', '11', '041', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(550, 'IN', 'Nagpur', 'Nagpur', 550, 550, 'P', 'PPL', '11', '041', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(551, 'IN', 'Ratia', 'Ratia', 551, 551, 'P', 'PPL', '11', '041', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(552, 'IN', 'Tohana', 'Tohana', 552, 552, 'P', 'PPL', '11', '041', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(553, 'IN', 'Badshahpur St', 'Badshahpur St', 553, 553, 'P', 'PPL', '11', '042', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(554, 'IN', 'Farrukhnagar', 'Farrukhnagar', 554, 554, 'P', 'PPL', '11', '042', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(555, 'IN', 'Gurgaon', 'Gurgaon', 555, 555, 'P', 'PPL', '11', '042', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(556, 'IN', 'Harsaru St', 'Harsaru St', 556, 556, 'P', 'PPL', '11', '042', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(557, 'IN', 'Kadipur St', 'Kadipur St', 557, 557, 'P', 'PPL', '11', '042', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(558, 'IN', 'Manesar', 'Manesar', 558, 558, 'P', 'PPL', '11', '042', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(559, 'IN', 'Pataudi', 'Pataudi', 559, 559, 'P', 'PPL', '11', '042', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(560, 'IN', 'Sohna', 'Sohna', 560, 560, 'P', 'PPL', '11', '042', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(561, 'IN', 'Wazirabad St', 'Wazirabad St', 561, 561, 'P', 'PPL', '11', '042', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(562, 'IN', 'Adampur', 'Adampur', 562, 562, 'P', 'PPL', '11', '043', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(563, 'IN', 'Agroha', 'Agroha', 563, 563, 'P', 'PPL', '11', '043', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(564, 'IN', 'Balsamand St', 'Balsamand St', 564, 564, 'P', 'PPL', '11', '043', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(565, 'IN', 'Barwala', 'Barwala', 565, 565, 'P', 'PPL', '11', '043', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(566, 'IN', 'Bass', 'Bass', 566, 566, 'P', 'PPL', '11', '043', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(567, 'IN', 'Hansi', 'Hansi', 567, 567, 'P', 'PPL', '11', '043', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(568, 'IN', 'Hisar', 'Hisar', 568, 568, 'P', 'PPL', '11', '043', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(569, 'IN', 'Kheri Jalab St', 'Kheri Jalab St', 569, 569, 'P', 'PPL', '11', '043', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(570, 'IN', 'Narnaund', 'Narnaund', 570, 570, 'P', 'PPL', '11', '043', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(571, 'IN', 'Uklana St', 'Uklana St', 571, 571, 'P', 'PPL', '11', '043', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(572, 'IN', 'Badli', 'Badli', 572, 572, 'P', 'PPL', '11', '044', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(573, 'IN', 'Bahadurgarh', 'Bahadurgarh', 573, 573, 'P', 'PPL', '11', '044', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(574, 'IN', 'Beri', 'Beri', 574, 574, 'P', 'PPL', '11', '044', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(575, 'IN', 'Jhajjar', 'Jhajjar', 575, 575, 'P', 'PPL', '11', '044', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(576, 'IN', 'Machhrauli', 'Machhrauli', 576, 576, 'P', 'PPL', '11', '044', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(577, 'IN', 'Matenhail', 'Matenhail', 577, 577, 'P', 'PPL', '11', '044', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(578, 'IN', 'Salhawas', 'Salhawas', 578, 578, 'P', 'PPL', '11', '044', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(579, 'IN', 'Alewa', 'Alewa', 579, 579, 'P', 'PPL', '11', '045', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(580, 'IN', 'Jind', 'Jind', 580, 580, 'P', 'PPL', '11', '045', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(581, 'IN', 'Julana', 'Julana', 581, 581, 'P', 'PPL', '11', '045', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(582, 'IN', 'Narwana', 'Narwana', 582, 582, 'P', 'PPL', '11', '045', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(583, 'IN', 'Pillukhera St', 'Pillukhera St', 583, 583, 'P', 'PPL', '11', '045', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(584, 'IN', 'Safidon', 'Safidon', 584, 584, 'P', 'PPL', '11', '045', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(585, 'IN', 'Uchana', 'Uchana', 585, 585, 'P', 'PPL', '11', '045', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(586, 'IN', 'Dhand St', 'Dhand St', 586, 586, 'P', 'PPL', '11', '046', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(587, 'IN', 'Fatehpur Pundri', 'Fatehpur Pundri', 587, 587, 'P', 'PPL', '11', '046', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(588, 'IN', 'Guhla', 'Guhla', 588, 588, 'P', 'PPL', '11', '046', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(589, 'IN', 'Kaithal', 'Kaithal', 589, 589, 'P', 'PPL', '11', '046', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(590, 'IN', 'Kalayat', 'Kalayat', 590, 590, 'P', 'PPL', '11', '046', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(591, 'IN', 'Pundri', 'Pundri', 591, 591, 'P', 'PPL', '11', '046', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(592, 'IN', 'Rajaund St', 'Rajaund St', 592, 592, 'P', 'PPL', '11', '046', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(593, 'IN', 'Siwan St', 'Siwan St', 593, 593, 'P', 'PPL', '11', '046', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(594, 'IN', 'Assandh', 'Assandh', 594, 594, 'P', 'PPL', '11', '047', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(595, 'IN', 'Ballah St', 'Ballah St', 595, 595, 'P', 'PPL', '11', '047', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(596, 'IN', 'Chirao', 'Chirao', 596, 596, 'P', 'PPL', '11', '047', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(597, 'IN', 'Gharaunda', 'Gharaunda', 597, 597, 'P', 'PPL', '11', '047', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(598, 'IN', 'Indri', 'Indri', 598, 598, 'P', 'PPL', '11', '047', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(599, 'IN', 'Kunjpura', 'Kunjpura', 599, 599, 'P', 'PPL', '11', '047', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(600, 'IN', 'Karnal', 'Karnal', 600, 600, 'P', 'PPL', '11', '047', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(601, 'IN', 'Munak', 'Munak', 601, 601, 'P', 'PPL', '11', '047', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(602, 'IN', 'Nigdu St', 'Nigdu St', 602, 602, 'P', 'PPL', '11', '047', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(603, 'IN', 'Nilokheri', 'Nilokheri', 603, 603, 'P', 'PPL', '11', '047', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(604, 'IN', 'Nising St', 'Nising St', 604, 604, 'P', 'PPL', '11', '047', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(605, 'IN', 'Babain St', 'Babain St', 605, 605, 'P', 'PPL', '11', '048', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(606, 'IN', 'Ismailabad St', 'Ismailabad St', 606, 606, 'P', 'PPL', '11', '048', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(607, 'IN', 'Ladwa', 'Ladwa', 607, 607, 'P', 'PPL', '11', '048', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(608, 'IN', 'Pipli', 'Pipli', 608, 608, 'P', 'PPL', '11', '048', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(609, 'IN', 'Pehowa', 'Pehowa', 609, 609, 'P', 'PPL', '11', '048', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(610, 'IN', 'Shahbad', 'Shahbad', 610, 610, 'P', 'PPL', '11', '048', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(611, 'IN', 'Thanesar', 'Thanesar', 611, 611, 'P', 'PPL', '11', '048', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(612, 'IN', 'Ateli', 'Ateli', 612, 612, 'P', 'PPL', '11', '049', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(613, 'IN', 'Kanina', 'Kanina', 613, 613, 'P', 'PPL', '11', '049', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(614, 'IN', 'Mahendragarh', 'Mahendragarh', 614, 614, 'P', 'PPL', '11', '049', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(615, 'IN', 'Nizampur', 'Nizampur', 615, 615, 'P', 'PPL', '11', '049', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(616, 'IN', 'Nangal Chawdhary', 'Nangal Chawdhary', 616, 616, 'P', 'PPL', '11', '049', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(617, 'IN', 'Narnaul', 'Narnaul', 617, 617, 'P', 'PPL', '11', '049', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(618, 'IN', 'Sihma', 'Sihma', 618, 618, 'P', 'PPL', '11', '049', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(619, 'IN', 'Satnali St', 'Satnali St', 619, 619, 'P', 'PPL', '11', '049', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(620, 'IN', 'Ferozepur Jhirka', 'Ferozepur Jhirka', 620, 620, 'P', 'PPL', '11', '050', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(621, 'IN', 'Indri', 'Indri', 621, 621, 'P', 'PPL', '11', '050', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(622, 'IN', 'Nagina St', 'Nagina St', 622, 622, 'P', 'PPL', '11', '050', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(623, 'IN', 'Nuh', 'Nuh', 623, 623, 'P', 'PPL', '11', '050', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(624, 'IN', 'Pingwan', 'Pingwan', 624, 624, 'P', 'PPL', '11', '050', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(625, 'IN', 'Punahana', 'Punahana', 625, 625, 'P', 'PPL', '11', '050', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(626, 'IN', 'Taoru', 'Taoru', 626, 626, 'P', 'PPL', '11', '050', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(627, 'IN', 'Bahin St', 'Bahin St', 627, 627, 'P', 'PPL', '11', '051', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(628, 'IN', 'Badoli', 'Badoli', 628, 628, 'P', 'PPL', '11', '051', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(629, 'IN', 'Hassanpur St', 'Hassanpur St', 629, 629, 'P', 'PPL', '11', '051', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(630, 'IN', 'Hathin', 'Hathin', 630, 630, 'P', 'PPL', '11', '051', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(631, 'IN', 'Hodal', 'Hodal', 631, 631, 'P', 'PPL', '11', '051', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(632, 'IN', 'Prithla', 'Prithla', 632, 632, 'P', 'PPL', '11', '051', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(633, 'IN', 'Palwal', 'Palwal', 633, 633, 'P', 'PPL', '11', '051', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(634, 'IN', 'Barwala St', 'Barwala St', 634, 634, 'P', 'PPL', '11', '052', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(635, 'IN', 'Kalka', 'Kalka', 635, 635, 'P', 'PPL', '11', '052', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(636, 'IN', 'Morni St', 'Morni St', 636, 636, 'P', 'PPL', '11', '052', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(637, 'IN', 'Pinjore', 'Pinjore', 637, 637, 'P', 'PPL', '11', '052', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(638, 'IN', 'Panchkula', 'Panchkula', 638, 638, 'P', 'PPL', '11', '052', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(639, 'IN', 'Raipur Rani', 'Raipur Rani', 639, 639, 'P', 'PPL', '11', '052', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(640, 'IN', 'Bapoli', 'Bapoli', 640, 640, 'P', 'PPL', '11', '053', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(641, 'IN', 'Israna', 'Israna', 641, 641, 'P', 'PPL', '11', '053', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(642, 'IN', 'Matlauda', 'Matlauda', 642, 642, 'P', 'PPL', '11', '053', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(643, 'IN', 'Panipat', 'Panipat', 643, 643, 'P', 'PPL', '11', '053', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(644, 'IN', 'Sanauli Khurd', 'Sanauli Khurd', 644, 644, 'P', 'PPL', '11', '053', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(645, 'IN', 'Samalkha', 'Samalkha', 645, 645, 'P', 'PPL', '11', '053', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(646, 'IN', 'Bawal', 'Bawal', 646, 646, 'P', 'PPL', '11', '054', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(647, 'IN', 'Dahina St', 'Dahina St', 647, 647, 'P', 'PPL', '11', '054', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(648, 'IN', 'Dharuhera St', 'Dharuhera St', 648, 648, 'P', 'PPL', '11', '054', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(649, 'IN', 'Jatusana', 'Jatusana', 649, 649, 'P', 'PPL', '11', '054', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(650, 'IN', 'Khol At Rewari', 'Khol At Rewari', 650, 650, 'P', 'PPL', '11', '054', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(651, 'IN', 'Kosli', 'Kosli', 651, 651, 'P', 'PPL', '11', '054', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(652, 'IN', 'Manethi St', 'Manethi St', 652, 652, 'P', 'PPL', '11', '054', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(653, 'IN', 'Nahar St', 'Nahar St', 653, 653, 'P', 'PPL', '11', '054', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(654, 'IN', 'Palhawas St', 'Palhawas St', 654, 654, 'P', 'PPL', '11', '054', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(655, 'IN', 'Rewari', 'Rewari', 655, 655, 'P', 'PPL', '11', '054', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(656, 'IN', 'Kalanaur', 'Kalanaur', 656, 656, 'P', 'PPL', '11', '055', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(657, 'IN', 'Lakhan Majra St', 'Lakhan Majra St', 657, 657, 'P', 'PPL', '11', '055', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(658, 'IN', 'Maham', 'Maham', 658, 658, 'P', 'PPL', '11', '055', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(659, 'IN', 'Rohtak', 'Rohtak', 659, 659, 'P', 'PPL', '11', '055', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(660, 'IN', 'Sampla', 'Sampla', 660, 660, 'P', 'PPL', '11', '055', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(661, 'IN', 'Baragudha', 'Baragudha', 661, 661, 'P', 'PPL', '11', '056', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(662, 'IN', 'Dabwali', 'Dabwali', 662, 662, 'P', 'PPL', '11', '056', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(663, 'IN', 'Ellenabad', 'Ellenabad', 663, 663, 'P', 'PPL', '11', '056', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(664, 'IN', 'Goriwala St', 'Goriwala St', 664, 664, 'P', 'PPL', '11', '056', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(665, 'IN', 'Kalanwali', 'Kalanwali', 665, 665, 'P', 'PPL', '11', '056', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(666, 'IN', 'Nathusari Chopta', 'Nathusari Chopta', 666, 666, 'P', 'PPL', '11', '056', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(667, 'IN', 'Odhan', 'Odhan', 667, 667, 'P', 'PPL', '11', '056', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(668, 'IN', 'Rania', 'Rania', 668, 668, 'P', 'PPL', '11', '056', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(669, 'IN', 'Sirsa', 'Sirsa', 669, 669, 'P', 'PPL', '11', '056', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(670, 'IN', 'Ganaur', 'Ganaur', 670, 670, 'P', 'PPL', '11', '057', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(671, 'IN', 'Gohana', 'Gohana', 671, 671, 'P', 'PPL', '11', '057', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(672, 'IN', 'Kathura', 'Kathura', 672, 672, 'P', 'PPL', '11', '057', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(673, 'IN', 'Kharkhoda', 'Kharkhoda', 673, 673, 'P', 'PPL', '11', '057', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(674, 'IN', 'Murthal', 'Murthal', 674, 674, 'P', 'PPL', '11', '057', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(675, 'IN', 'Mundlana', 'Mundlana', 675, 675, 'P', 'PPL', '11', '057', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(676, 'IN', 'Rai St', 'Rai St', 676, 676, 'P', 'PPL', '11', '057', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(677, 'IN', 'Sonipat', 'Sonipat', 677, 677, 'P', 'PPL', '11', '058', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(678, 'IN', 'Bilaspur', 'Bilaspur', 678, 678, 'P', 'PPL', '11', '058', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(679, 'IN', 'Chhachhrauli', 'Chhachhrauli', 679, 679, 'P', 'PPL', '11', '058', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(680, 'IN', 'Jagadhri', 'Jagadhri', 680, 680, 'P', 'PPL', '11', '058', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(681, 'IN', 'Pratap Nagar St', 'Pratap Nagar St', 681, 681, 'P', 'PPL', '11', '058', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(682, 'IN', 'Radaur', 'Radaur', 682, 682, 'P', 'PPL', '11', '058', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(683, 'IN', 'Sadhaura St', 'Sadhaura St', 683, 683, 'P', 'PPL', '11', '058', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(684, 'IN', 'Saraswati Nagar St', 'Saraswati Nagar St', 684, 684, 'P', 'PPL', '11', '058', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(685, 'IN', 'Almora', 'Almora', 685, 685, 'P', 'PPL', '11', '059', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(686, 'IN', 'Bhaisiya Chhana', 'Bhaisiya Chhana', 686, 686, 'P', 'PPL', '11', '059', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(687, 'IN', 'Bagwalipokhar', 'Bagwalipokhar', 687, 687, 'P', 'PPL', '11', '059', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(688, 'IN', 'Bhikiyasain', 'Bhikiyasain', 688, 688, 'P', 'PPL', '11', '059', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(689, 'IN', 'Bhanoli', 'Bhanoli', 689, 689, 'P', 'PPL', '11', '059', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(690, 'IN', 'Bhikiasain', 'Bhikiasain', 690, 690, 'P', 'PPL', '11', '059', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(691, 'IN', 'Chaukhutiya', 'Chaukhutiya', 691, 691, 'P', 'PPL', '11', '059', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(692, 'IN', 'Dhaulchhina', 'Dhaulchhina', 692, 692, 'P', 'PPL', '11', '059', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(693, 'IN', 'Dhyari', 'Dhyari', 693, 693, 'P', 'PPL', '11', '059', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(694, 'IN', 'Dwarahat', 'Dwarahat', 694, 694, 'P', 'PPL', '11', '059', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(695, 'IN', 'Hawalbag', 'Hawalbag', 695, 695, 'P', 'PPL', '11', '059', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(696, 'IN', 'Jainti', 'Jainti', 696, 696, 'P', 'PPL', '11', '059', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(697, 'IN', 'Jalali', 'Jalali', 697, 697, 'P', 'PPL', '11', '059', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(698, 'IN', 'Lamgada', 'Lamgada', 698, 698, 'P', 'PPL', '11', '059', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(699, 'IN', 'Machhor', 'Machhor', 699, 699, 'P', 'PPL', '11', '059', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(700, 'IN', 'Ranikhet', 'Ranikhet', 700, 700, 'P', 'PPL', '11', '059', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(701, 'IN', 'Syaldey', 'Syaldey', 701, 701, 'P', 'PPL', '11', '059', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(702, 'IN', 'Someshwar', 'Someshwar', 702, 702, 'P', 'PPL', '11', '059', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(703, 'IN', 'Sult', 'Sult', 703, 703, 'P', 'PPL', '11', '059', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(704, 'IN', 'Syalde', 'Syalde', 704, 704, 'P', 'PPL', '11', '059', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(705, 'IN', 'Takula', 'Takula', 705, 705, 'P', 'PPL', '11', '059', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(706, 'IN', 'Tarikhet', 'Tarikhet', 706, 706, 'P', 'PPL', '11', '059', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(707, 'IN', 'Bageshwar', 'Bageshwar', 707, 707, 'P', 'PPL', '11', '060', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(708, 'IN', 'Dugnakuri', 'Dugnakuri', 708, 708, 'P', 'PPL', '11', '060', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(709, 'IN', 'Garud', 'Garud', 709, 709, 'P', 'PPL', '11', '060', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(710, 'IN', 'Kafligair', 'Kafligair', 710, 710, 'P', 'PPL', '11', '060', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(711, 'IN', 'Kanda', 'Kanda', 711, 711, 'P', 'PPL', '11', '060', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(712, 'IN', 'Kapkot', 'Kapkot', 712, 712, 'P', 'PPL', '11', '060', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(713, 'IN', 'Shama', 'Shama', 713, 713, 'P', 'PPL', '11', '060', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(714, 'IN', 'Adibadri', 'Adibadri', 714, 714, 'P', 'PPL', '11', '061', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(715, 'IN', 'Chamoli', 'Chamoli', 715, 715, 'P', 'PPL', '11', '061', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(716, 'IN', 'Dasholi', 'Dasholi', 716, 716, 'P', 'PPL', '11', '061', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(717, 'IN', 'Dewal', 'Dewal', 717, 717, 'P', 'PPL', '11', '061', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(718, 'IN', 'Gairsain', 'Gairsain', 718, 718, 'P', 'PPL', '11', '061', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(719, 'IN', 'Ghaat', 'Ghaat', 719, 719, 'P', 'PPL', '11', '061', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(720, 'IN', 'Jilasu', 'Jilasu', 720, 720, 'P', 'PPL', '11', '061', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(721, 'IN', 'Joshimath', 'Joshimath', 721, 721, 'P', 'PPL', '11', '061', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(722, 'IN', 'Karnaprayag', 'Karnaprayag', 722, 722, 'P', 'PPL', '11', '061', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(723, 'IN', 'Nandprayag', 'Nandprayag', 723, 723, 'P', 'PPL', '11', '061', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(724, 'IN', 'Narayanbagar', 'Narayanbagar', 724, 724, 'P', 'PPL', '11', '061', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(725, 'IN', 'Pokhari', 'Pokhari', 725, 725, 'P', 'PPL', '11', '061', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(726, 'IN', 'Tharali', 'Tharali', 726, 726, 'P', 'PPL', '11', '061', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(727, 'IN', 'Barakot', 'Barakot', 727, 727, 'P', 'PPL', '11', '062', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(728, 'IN', 'Champawat', 'Champawat', 728, 728, 'P', 'PPL', '11', '062', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(729, 'IN', 'Lohaghat', 'Lohaghat', 729, 729, 'P', 'PPL', '11', '062', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(730, 'IN', 'Manch', 'Manch', 730, 730, 'P', 'PPL', '11', '062', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(731, 'IN', 'Pati', 'Pati', 731, 731, 'P', 'PPL', '11', '062', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(732, 'IN', 'Poornagiri', 'Poornagiri', 732, 732, 'P', 'PPL', '11', '062', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(733, 'IN', 'Pulla Gumdesh', 'Pulla Gumdesh', 733, 733, 'P', 'PPL', '11', '062', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(734, 'IN', 'Chakrata', 'Chakrata', 734, 734, 'P', 'PPL', '11', '063', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(735, 'IN', 'Dehradun', 'Dehradun', 735, 735, 'P', 'PPL', '11', '063', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(736, 'IN', 'Doiwala', 'Doiwala', 736, 736, 'P', 'PPL', '11', '063', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(737, 'IN', 'Kalsi', 'Kalsi', 737, 737, 'P', 'PPL', '11', '063', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(738, 'IN', 'Mussoorie', 'Mussoorie', 738, 738, 'P', 'PPL', '11', '063', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(739, 'IN', 'Raipur', 'Raipur', 739, 739, 'P', 'PPL', '11', '063', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(740, 'IN', 'Rishikesh', 'Rishikesh', 740, 740, 'P', 'PPL', '11', '063', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(741, 'IN', 'Sahaspur', 'Sahaspur', 741, 741, 'P', 'PPL', '11', '063', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(742, 'IN', 'Tyuni', 'Tyuni', 742, 742, 'P', 'PPL', '11', '063', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(743, 'IN', 'Vikas Nagar', 'Vikas Nagar', 743, 743, 'P', 'PPL', '11', '063', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(744, 'IN', 'Bhagwanpur', 'Bhagwanpur', 744, 744, 'P', 'PPL', '11', '064', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(745, 'IN', 'Bahadrabad', 'Bahadrabad', 745, 745, 'P', 'PPL', '11', '064', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(746, 'IN', 'Hardwar', 'Hardwar', 746, 746, 'P', 'PPL', '11', '064', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(747, 'IN', 'Khanpur', 'Khanpur', 747, 747, 'P', 'PPL', '11', '064', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(748, 'IN', 'Laksar', 'Laksar', 748, 748, 'P', 'PPL', '11', '064', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(749, 'IN', 'Laldhang', 'Laldhang', 749, 749, 'P', 'PPL', '11', '064', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(750, 'IN', 'Narsan', 'Narsan', 750, 750, 'P', 'PPL', '11', '064', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(751, 'IN', 'Roorkee', 'Roorkee', 751, 751, 'P', 'PPL', '11', '064', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(752, 'IN', 'Betalghat', 'Betalghat', 752, 752, 'P', 'PPL', '11', '065', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(753, 'IN', 'Bhimtal', 'Bhimtal', 753, 753, 'P', 'PPL', '11', '065', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(754, 'IN', 'Dhari', 'Dhari', 754, 754, 'P', 'PPL', '11', '065', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(755, 'IN', 'Haldwani', 'Haldwani', 755, 755, 'P', 'PPL', '11', '065', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(756, 'IN', 'Kaladhungi', 'Kaladhungi', 756, 756, 'P', 'PPL', '11', '065', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(757, 'IN', 'Kotabag', 'Kotabag', 757, 757, 'P', 'PPL', '11', '065', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(758, 'IN', 'Kosya Kutauli', 'Kosya Kutauli', 758, 758, 'P', 'PPL', '11', '065', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(759, 'IN', 'Lalkuan', 'Lalkuan', 759, 759, 'P', 'PPL', '11', '065', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(760, 'IN', 'Nainital', 'Nainital', 760, 760, 'P', 'PPL', '11', '065', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(761, 'IN', 'Okhalkanda', 'Okhalkanda', 761, 761, 'P', 'PPL', '11', '065', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(762, 'IN', 'Ramgarh', 'Ramgarh', 762, 762, 'P', 'PPL', '11', '065', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(763, 'IN', 'Ramnagar', 'Ramnagar', 763, 763, 'P', 'PPL', '11', '065', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(764, 'IN', 'Bironkhal', 'Bironkhal', 764, 764, 'P', 'PPL', '11', '066', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(765, 'IN', 'Chakisain', 'Chakisain', 765, 765, 'P', 'PPL', '11', '066', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(766, 'IN', 'Chaubatta Khal', 'Chaubatta Khal', 766, 766, 'P', 'PPL', '11', '066', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(767, 'IN', 'Duggada', 'Duggada', 767, 767, 'P', 'PPL', '11', '066', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(768, 'IN', 'Dhoomakot', 'Dhoomakot', 768, 768, 'P', 'PPL', '11', '066', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(769, 'IN', 'Dwarikhal', 'Dwarikhal', 769, 769, 'P', 'PPL', '11', '066', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(770, 'IN', 'Ekeshwar', 'Ekeshwar', 770, 770, 'P', 'PPL', '11', '066', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(771, 'IN', 'Jakhanikhal', 'Jakhanikhal', 771, 771, 'P', 'PPL', '11', '066', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(772, 'IN', 'Khirsu', 'Khirsu', 772, 772, 'P', 'PPL', '11', '066', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(773, 'IN', 'Kaljikhal', 'Kaljikhal', 773, 773, 'P', 'PPL', '11', '066', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(774, 'IN', 'Kot', 'Kot', 774, 774, 'P', 'PPL', '11', '066', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(775, 'IN', 'Kotdwara', 'Kotdwara', 775, 775, 'P', 'PPL', '11', '066', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(776, 'IN', 'Lansdowne', 'Lansdowne', 776, 776, 'P', 'PPL', '11', '066', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(777, 'IN', 'Nainidanda', 'Nainidanda', 777, 777, 'P', 'PPL', '11', '066', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(778, 'IN', 'Pabau', 'Pabau', 778, 778, 'P', 'PPL', '11', '066', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(779, 'IN', 'Pokhra', 'Pokhra', 779, 779, 'P', 'PPL', '11', '066', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(780, 'IN', 'Pauri', 'Pauri', 780, 780, 'P', 'PPL', '11', '066', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(781, 'IN', 'Rikhanikhal', 'Rikhanikhal', 781, 781, 'P', 'PPL', '11', '066', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(782, 'IN', 'Satpuli', 'Satpuli', 782, 782, 'P', 'PPL', '11', '066', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(783, 'IN', 'Srinagar', 'Srinagar', 783, 783, 'P', 'PPL', '11', '066', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(784, 'IN', 'Thailisain', 'Thailisain', 784, 784, 'P', 'PPL', '11', '066', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(785, 'IN', 'Yamkeshwar', 'Yamkeshwar', 785, 785, 'P', 'PPL', '11', '066', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(786, 'IN', 'Zahrikhal', 'Zahrikhal', 786, 786, 'P', 'PPL', '11', '066', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(787, 'IN', 'Bangapani', 'Bangapani', 787, 787, 'P', 'PPL', '11', '067', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(788, 'IN', 'Berinag', 'Berinag', 788, 788, 'P', 'PPL', '11', '067', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(789, 'IN', 'Devalthal', 'Devalthal', 789, 789, 'P', 'PPL', '11', '067', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(790, 'IN', 'Dharchula', 'Dharchula', 790, 790, 'P', 'PPL', '11', '067', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(791, 'IN', 'Didihat', 'Didihat', 791, 791, 'P', 'PPL', '11', '067', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(792, 'IN', 'Ganai Gangoli', 'Ganai Gangoli', 792, 792, 'P', 'PPL', '11', '067', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(793, 'IN', 'Gangolihat', 'Gangolihat', 793, 793, 'P', 'PPL', '11', '067', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(794, 'IN', 'Kanalichhina', 'Kanalichhina', 794, 794, 'P', 'PPL', '11', '067', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(795, 'IN', 'Munakot', 'Munakot', 795, 795, 'P', 'PPL', '11', '067', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(796, 'IN', 'Munsiari', 'Munsiari', 796, 796, 'P', 'PPL', '11', '067', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(797, 'IN', 'Pankhu', 'Pankhu', 797, 797, 'P', 'PPL', '11', '067', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(798, 'IN', 'Pithoragarh', 'Pithoragarh', 798, 798, 'P', 'PPL', '11', '067', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(799, 'IN', 'Tejam', 'Tejam', 799, 799, 'P', 'PPL', '11', '067', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(800, 'IN', 'Thal', 'Thal', 800, 800, 'P', 'PPL', '11', '067', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(801, 'IN', 'Augustmuni', 'Augustmuni', 801, 801, 'P', 'PPL', '11', '068', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(802, 'IN', 'Basukedar', 'Basukedar', 802, 802, 'P', 'PPL', '11', '068', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(803, 'IN', 'Jakholi', 'Jakholi', 803, 803, 'P', 'PPL', '11', '068', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(804, 'IN', 'Rudraprayag', 'Rudraprayag', 804, 804, 'P', 'PPL', '11', '068', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(805, 'IN', 'Ukhimath', 'Ukhimath', 805, 805, 'P', 'PPL', '11', '068', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(806, 'IN', 'Balganga', 'Balganga', 806, 806, 'P', 'PPL', '11', '069', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(807, 'IN', 'Chamba', 'Chamba', 807, 807, 'P', 'PPL', '11', '069', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(808, 'IN', 'Devprayag', 'Devprayag', 808, 808, 'P', 'PPL', '11', '069', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(809, 'IN', 'Dhanaulti', 'Dhanaulti', 809, 809, 'P', 'PPL', '11', '069', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(810, 'IN', 'Gaja', 'Gaja', 810, 810, 'P', 'PPL', '11', '069', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(811, 'IN', 'Ghansali', 'Ghansali', 811, 811, 'P', 'PPL', '11', '069', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(812, 'IN', 'Jaunpur', 'Jaunpur', 812, 812, 'P', 'PPL', '11', '069', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(813, 'IN', 'Jakhani Dhar', 'Jakhani Dhar', 813, 813, 'P', 'PPL', '11', '069', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(814, 'IN', 'Kandisaur', 'Kandisaur', 814, 814, 'P', 'PPL', '11', '069', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(815, 'IN', 'Kirtinagar', 'Kirtinagar', 815, 815, 'P', 'PPL', '11', '069', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(816, 'IN', 'Madannegi', 'Madannegi', 816, 816, 'P', 'PPL', '11', '069', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(817, 'IN', 'Nainbag', 'Nainbag', 817, 817, 'P', 'PPL', '11', '069', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(818, 'IN', 'Narendra Nagar', 'Narendra Nagar', 818, 818, 'P', 'PPL', '11', '069', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(819, 'IN', 'Pawkidevi', 'Pawkidevi', 819, 819, 'P', 'PPL', '11', '069', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(820, 'IN', 'Pratapnagar', 'Pratapnagar', 820, 820, 'P', 'PPL', '11', '069', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(821, 'IN', 'Thauldhar', 'Thauldhar', 821, 821, 'P', 'PPL', '11', '069', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(822, 'IN', 'Tehri', 'Tehri', 822, 822, 'P', 'PPL', '11', '069', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(823, 'IN', 'Bajpur', 'Bajpur', 823, 823, 'P', 'PPL', '11', '070', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(824, 'IN', 'Gadarpur', 'Gadarpur', 824, 824, 'P', 'PPL', '11', '070', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(825, 'IN', 'Jaspur', 'Jaspur', 825, 825, 'P', 'PPL', '11', '070', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(826, 'IN', 'Kashipur', 'Kashipur', 826, 826, 'P', 'PPL', '11', '070', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(827, 'IN', 'Khatima', 'Khatima', 827, 827, 'P', 'PPL', '11', '070', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(828, 'IN', 'Kichha', 'Kichha', 828, 828, 'P', 'PPL', '11', '070', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(829, 'IN', 'Nanakmatta', 'Nanakmatta', 829, 829, 'P', 'PPL', '11', '070', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(830, 'IN', 'Rudrapur', 'Rudrapur', 830, 830, 'P', 'PPL', '11', '070', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(831, 'IN', 'Sitarganj', 'Sitarganj', 831, 831, 'P', 'PPL', '11', '070', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(832, 'IN', 'Barnigad', 'Barnigad', 832, 832, 'P', 'PPL', '11', '071', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(833, 'IN', 'Bhatwari', 'Bhatwari', 833, 833, 'P', 'PPL', '11', '071', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(834, 'IN', 'Chinyali Saur', 'Chinyali Saur', 834, 834, 'P', 'PPL', '11', '071', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(835, 'IN', 'Dhauntari', 'Dhauntari', 835, 835, 'P', 'PPL', '11', '071', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(836, 'IN', 'Dunda', 'Dunda', 836, 836, 'P', 'PPL', '11', '071', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(837, 'IN', 'Joshiyara', 'Joshiyara', 837, 837, 'P', 'PPL', '11', '071', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(838, 'IN', 'Mori', 'Mori', 838, 838, 'P', 'PPL', '11', '071', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(839, 'IN', 'Naugaon', 'Naugaon', 839, 839, 'P', 'PPL', '11', '071', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(840, 'IN', 'Puraula', 'Puraula', 840, 840, 'P', 'PPL', '11', '071', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(841, 'IN', 'Rajgarhi', 'Rajgarhi', 841, 841, 'P', 'PPL', '11', '071', 7601, 'Asia/Kolkata', 1, NULL, NULL),
(842, 'IN', 'Sankari', 'Sankari', 842, 842, 'P', 'PPL', '11', '071', 7601, 'Asia/Kolkata', 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `JWcontact`
--

CREATE TABLE `JWcontact` (
  `id` int NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `comments` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `JWcontact`
--

INSERT INTO `JWcontact` (`id`, `name`, `subject`, `email`, `comments`, `created_at`, `updated_at`) VALUES
(1, 'testing', 'xfdf', 'jobswaale@yopmail.com', 'dsfdsfdsff', '2025-04-29 05:00:28', '0000-00-00 00:00:00'),
(2, 'testing', 'xfdf', 'jobswaale@yopmail.com', 'dsfdsfdsff', '2025-04-29 05:19:50', '0000-00-00 00:00:00'),
(3, 'Class 11', 'testing', 'admin@gmail.com', 'ssss', '2025-04-29 05:20:08', '0000-00-00 00:00:00'),
(4, 'Rashmi Sharma', 'POSTING JOB', 'rashmisharma8338@gmail.com', 'SDSDFD', '2025-04-29 05:47:20', '0000-00-00 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `JWContactNew`
--

CREATE TABLE `JWContactNew` (
  `id` int NOT NULL,
  `country_code` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `user_id` int UNSIGNED DEFAULT NULL,
  `postlogo` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `category_id` int UNSIGNED NOT NULL,
  `ad_type_id` int UNSIGNED DEFAULT '1',
  `company_name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `company_description` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `company_website` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `logo` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `work_location` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `qualification` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `salary` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `salary_min` decimal(10,2) UNSIGNED DEFAULT NULL,
  `salary_max` decimal(10,2) UNSIGNED DEFAULT NULL,
  `salary_type_id` int UNSIGNED DEFAULT '1',
  `negotiable` tinyint(1) DEFAULT '0',
  `sponsored` tinyint DEFAULT NULL,
  `start_date` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `contact_name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `contact_email` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `contact_phone` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `contact_phone_hidden` tinyint(1) DEFAULT '0',
  `address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `city_id` int UNSIGNED NOT NULL,
  `lat` double DEFAULT '0',
  `lon` double DEFAULT '0',
  `package_id` int UNSIGNED DEFAULT NULL,
  `ip_addr` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `visits` int UNSIGNED DEFAULT '0',
  `activation_token` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `active` tinyint UNSIGNED DEFAULT '0',
  `expire` tinyint NOT NULL DEFAULT '1',
  `status` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT 'Pending',
  `experience` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `position` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `vacancy` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `no_of_employees` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `rqs` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci,
  `reviewed` tinyint UNSIGNED DEFAULT '0',
  `featured` tinyint UNSIGNED DEFAULT '0',
  `archived` tinyint UNSIGNED DEFAULT '0',
  `partner` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWContactNew`
--

INSERT INTO `JWContactNew` (`id`, `country_code`, `user_id`, `postlogo`, `category_id`, `ad_type_id`, `company_name`, `company_description`, `company_website`, `logo`, `title`, `work_location`, `qualification`, `description`, `salary`, `salary_min`, `salary_max`, `salary_type_id`, `negotiable`, `sponsored`, `start_date`, `contact_name`, `contact_email`, `contact_phone`, `contact_phone_hidden`, `address`, `city_id`, `lat`, `lon`, `package_id`, `ip_addr`, `visits`, `activation_token`, `active`, `expire`, `status`, `experience`, `position`, `vacancy`, `no_of_employees`, `rqs`, `reviewed`, `featured`, `archived`, `partner`, `created_at`, `updated_at`, `deleted_at`) VALUES
(3, '', NULL, NULL, 0, 1, 'Regarding Post Job', 'eRROR OCCURING WHILE POSTING A JOB', 'rashmisharma8338@gmail.com', NULL, 'Rashmi Sharma', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2025-04-29 23:15:55', '2025-04-29 23:15:55', NULL),
(5, '', NULL, NULL, 0, 1, 'Posting a job', 'Error occuring while posting a job as', 'rashmisharma8338@gmail.com', NULL, 'Rashmi ', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2025-04-30 06:39:12', '2025-04-30 06:39:12', NULL),
(10, '', NULL, NULL, 0, 1, 'Regarding Apply for job', 'Error occuring while applying for a post', '7876414163', NULL, 'Rashmi Sharma', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2025-05-01 00:10:38', '2025-05-01 00:10:38', NULL),
(11, '', NULL, NULL, 0, 1, 'Regarding Apply for job', 'Error occuring while applying for a post', '7876414163', NULL, 'Rashmi Sharma', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2025-05-01 00:17:50', '2025-05-01 00:17:50', NULL),
(12, '', NULL, NULL, 0, 1, 'Regarding Apply for job', 'Error occuring while applying for a post', '7876414163', NULL, 'Rashmi Sharma', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2025-05-01 00:37:49', '2025-05-01 00:37:49', NULL),
(13, '', NULL, NULL, 0, 1, 'checking', 'HI', '9418021441', NULL, 'RAJ', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2025-05-05 04:17:58', '2025-05-05 04:17:58', NULL),
(14, '', NULL, NULL, 0, 1, 'cOQwaJwlMQPTr', NULL, 'aktonmz34@gmail.com', NULL, 'VHIEaPRZcBC', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2025-05-06 02:19:08', '2025-05-06 02:19:08', NULL),
(15, '', NULL, NULL, 0, 1, 'cOQwaJwlMQPTr', NULL, 'aktonmz34@gmail.com', NULL, 'VHIEaPRZcBC', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2025-05-06 02:19:10', '2025-05-06 02:19:10', NULL),
(16, '', NULL, NULL, 0, 1, 'Invitation for Vendor Registration', 'Dear Sir/Madam,\r\n\r\nDo you want to become a vendor/supplier/service provider of Delta Air Lines, Inc.? We are looking for a reliable, innovative and fair partner for 2025/2026 series tender projects, t', '+1(470) 982-2456', NULL, 'Carey Richardson', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2025-05-06 11:23:43', '2025-05-06 11:23:43', NULL),
(17, '', NULL, NULL, 0, 1, 'HAwyuAORfLySc', NULL, 'elfridgarr@gmail.com', NULL, 'amkwmuMpdlsf', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2025-05-24 11:15:39', '2025-05-24 11:15:39', NULL),
(18, '', NULL, NULL, 0, 1, 'CjNEJMrJWzJlll', NULL, 'hanirosnn39@gmail.com', NULL, 'njKRfPlC', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2025-05-31 19:49:06', '2025-05-31 19:49:06', NULL),
(19, '', NULL, NULL, 0, 1, 'CjNEJMrJWzJlll', NULL, 'hanirosnn39@gmail.com', NULL, 'njKRfPlC', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2025-05-31 19:49:08', '2025-05-31 19:49:08', NULL),
(20, '', NULL, NULL, 0, 1, 'Dominating Keywords', 'Do you want to get thousands of clicks to your website without SEO and even Pay Per Click?\r\nAll you need to do is just send list of your keywords and you\'ll get minimum monthly clicks guarantee withou', '8054002077', NULL, 'Gary Charles', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2025-06-06 15:11:02', '2025-06-06 15:11:02', NULL),
(21, '', NULL, NULL, 0, 1, 'DominatingKeywords', 'I am not offering SEO or Pay Per Click Advertising. This is something entirely different. Simply send us your desired keywords, and your website will instantly appear at the top of Google and Bing sea', '8054002077', NULL, 'Gary Miller', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2025-08-20 05:30:16', '2025-08-20 05:30:16', NULL),
(22, '', NULL, NULL, 0, 1, 'RjjOBJLfrrXuQK', NULL, 'beqehame914@gmail.com', NULL, 'GdeKerAzsm', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2025-09-02 23:25:38', '2025-09-02 23:25:38', NULL),
(23, '', NULL, NULL, 0, 1, 'RjjOBJLfrrXuQK', NULL, 'beqehame914@gmail.com', NULL, 'GdeKerAzsm', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2025-09-02 23:25:41', '2025-09-02 23:25:41', NULL),
(24, '', NULL, NULL, 0, 1, 'Quality SEO Services to Boost Up Jobswaale Com SEO', 'Greetings from SeoBests,\r\n\r\nSkyrocket your website’s search engine rankings, grow your search appearance and gain powerful backlinks!\r\nGet the top SEO services in one place - SeoBests.com\r\n\r\nCheck out', '4708273223', NULL, 'Elvia Repass', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2025-09-25 21:55:18', '2025-09-25 21:55:18', NULL),
(25, '', NULL, NULL, 0, 1, 'DominateBanners', 'We can place your website banner on top position in search engines when someone searches your keywords. If you are interested, fill online quote form on our website or send us your keywords and we\'ll ', '8054002077', NULL, 'Gary Charles', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2025-10-07 05:02:27', '2025-10-07 05:02:27', NULL),
(26, '', NULL, NULL, 0, 1, 'Quick question?', 'Hey there, I want to ask you if you\'re interested in buying/renting Google Ads accounts with free spending ads credit limit of 10k USD monthly budget on each account ($329 daily budget & $120k a year ', '524968975', NULL, 'Ivan Ramirez', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2025-10-23 17:24:36', '2025-10-23 17:24:36', NULL),
(27, '', NULL, NULL, 0, 1, 'Are you romantically compatible with your mate?', 'Discover if you can build a long-lasting relationship, or even a marriage, with your current or a potential mate? Please visit https://wexxon.com/en/home/9-romantic-compatibility.html for more details', '7209248652', NULL, 'Brian WRIGHT Eng.', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2025-11-12 06:17:20', '2025-11-12 06:17:20', NULL),
(28, '', NULL, NULL, 0, 1, 'Simple Way to Boost Your Online Reach', 'Our program helps businesses show up at the very top of search results - live within 24 hours.\r\nWould you like to learn more?', '8054002077', NULL, 'Gabrielle Simmons', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2025-11-22 05:03:08', '2025-11-22 05:03:08', NULL),
(29, '', NULL, NULL, 0, 1, 'Launch Your Keyword Campaign in One Day', 'Imagine showing up first whenever someone searches for your product or service - that\'s what we make happen.\r\n\r\nWe launch campaigns in less than 24 hours, and you\'ll immediately start seeing targeted ', '8054002077', NULL, 'Thomas Walker', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2025-12-05 19:49:35', '2025-12-05 19:49:35', NULL),
(30, '', NULL, NULL, 0, 1, 'Take the Top Spot Before Competitors Do', 'We specialize in putting businesses like yours right at the top of search results. Setup is fast and effortless.\r\nIs this something you\'d like to explore?', '8054002077', NULL, 'Joseph Matthews', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2025-12-27 01:13:28', '2025-12-27 01:13:28', NULL),
(31, '', NULL, NULL, 0, 1, 'Company Update', 'Hello my name is Joshua. Is your company hiring any marketers right now? I\'m asking because I\'ve been reaching out to a few companies in your space to see where I might be a fit.', '8644999571', NULL, 'Joshua Cruz', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2026-01-06 20:45:41', '2026-01-06 20:45:41', NULL),
(32, '', NULL, NULL, 0, 1, 'Ready to Be Found Faster?', 'We help brands show up at the top of search results within 24 hours - no long wait or heavy setup.\r\nCan I walk you through it?', '8054002077', NULL, 'David Turner', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2026-01-17 00:54:10', '2026-01-17 00:54:10', NULL),
(33, '', NULL, NULL, 0, 1, 'BYjKZTWGQYcSkHuEqoegjhhN', 'OFyAAchOKQsVCMbhgrhcC', 'aqa.l.aw.ot.a.y087@gmail.com', NULL, 'jqyDMXjGKRjmnQpvJD', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2026-01-31 13:03:01', '2026-01-31 13:03:01', NULL),
(34, '', NULL, NULL, 0, 1, '', 'Hi there,\r\n\r\n\r\n\r\nI hope this message finds you well and thriving! I’m thrilled to share some exciting news that will redefine how you approach local marketing. Introducing Local Directory Fortune – Ci', '2503974543', NULL, 'Oj James', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2026-02-03 07:10:16', '2026-02-03 07:10:16', NULL),
(35, '', NULL, NULL, 0, 1, 'Simple 24-Hour Solution to More Website Visits', 'Imagine showing up first every time someone searches for your type of service - that\'s exactly what our keyword-based advertising system does.\r\nSetup is fast (about 24 hours), and traffic comes straig', '8054002077', NULL, 'Stephen Morrison', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2026-02-07 17:49:01', '2026-02-07 17:49:01', NULL),
(36, '', NULL, NULL, 0, 1, 'What Is One New Client Worth to You?', 'This will be my last email.\r\n\r\nIf dominating your top search terms matters to you, now is the time to act.\r\n\r\nWe:\r\n\r\nGuarantee traffic in writing\r\n\r\nTrack everything in your analytics\r\n\r\nAllow keyword', '8054002077', NULL, 'David Turner', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2026-03-05 21:38:08', '2026-03-05 21:38:08', NULL),
(37, '', NULL, NULL, 0, 1, 'Let\'s Secure Your Top Search Terms', 'If someone is searching for your exact service right now... are they finding you or your competitor?\r\n\r\nWe help businesses secure specific keywords so when prospects search, your brand shows up front ', '8054002077', NULL, 'Alexander Reid', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2026-03-17 13:27:08', '2026-03-17 13:27:08', NULL),
(38, '', NULL, NULL, 0, 1, 'Let\'s Secure Your Top Search Terms', 'Business growth becomes much easier when traffic is predictable.\r\n\r\nOur system delivers targeted visitors based on the exact keywords you select.\r\n\r\nIf you\'re interested in reviewing your options, rep', '8054002077', NULL, 'Eric Warren', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2026-04-07 11:19:38', '2026-04-07 11:19:38', NULL),
(39, '', NULL, NULL, 0, 1, 'Don\'t Let Competitors Take These Spots', 'SEO takes time. PPC gets expensive. Social ads interrupt people.\r\n\r\nWe do something different.\r\n\r\nWe put your brand directly in front of people actively searching for the keywords you choose. Setup ta', '8054002077', NULL, 'Joseph Matthews', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2026-04-14 20:58:49', '2026-04-14 20:58:49', NULL),
(40, '', NULL, NULL, 0, 1, 'Hello jobswaale.com Webmaster Quick Inquiry ?', 'Hi there,\r\n\r\nNot sure who on your team handles Google Ads — could you point me to the right person?\r\n\r\nMy name is Ivan. I specialize in Google Ads and Google Ad Grants (and I share paid-ad strategies ', '3106227357', NULL, 'Jerald Loxton', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2026-05-17 13:11:29', '2026-05-17 13:11:29', NULL),
(41, '', NULL, NULL, 0, 1, 'Go Live in Search Results by Tomorrow', 'If customers are searching for what you offer, your business should show up first. We can make that happen within a day.\r\nWant to see how easy it is?', '8054002077', NULL, 'William Grant', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2026-05-20 04:20:57', '2026-05-20 04:20:57', NULL),
(42, '', NULL, NULL, 0, 1, 'testing get in toucg', 'testing get in toucg', '9650771923', NULL, 'mukesh kumar Test', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2026-05-21 12:28:28', '2026-05-21 12:28:28', NULL),
(43, '', NULL, NULL, 0, 1, '', '', '9650771923', NULL, 'Jobs Waale', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2026-05-21 12:29:53', '2026-05-21 12:29:53', NULL),
(44, '', NULL, NULL, 0, 1, 'need freshers ', 'need freshers ', '9418021441', NULL, 'RAJ ', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2026-05-22 03:02:58', '2026-05-22 03:02:58', NULL),
(45, '', NULL, NULL, 0, 1, 'Your Brand Seen First - Starting Tomorrow', 'Imagine showing up first whenever someone searches for your product or service - that\'s what we make happen.\r\n\r\nWe launch campaigns in less than 24 hours, and you\'ll immediately start seeing targeted ', '8054002077', NULL, 'David Turner', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2026-06-16 23:51:06', '2026-06-16 23:51:06', NULL),
(46, '', NULL, NULL, 0, 1, 'Better Than SEO. Smarter Than PPC.', 'We place your business right where people are already searching for your services - setup usually takes less than 24 hours.\r\nAre you interested?', '8054002077', NULL, 'Benjamin Clarke', NULL, '', '', NULL, NULL, NULL, 1, 0, NULL, NULL, '', '', NULL, 0, NULL, 0, 0, 0, NULL, NULL, 0, NULL, 0, 1, 'Pending', NULL, NULL, NULL, '', NULL, 0, 0, 0, NULL, '2026-06-27 22:58:01', '2026-06-27 22:58:01', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `JWcontinents`
--

CREATE TABLE `JWcontinents` (
  `id` int UNSIGNED NOT NULL,
  `code` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `active` tinyint UNSIGNED DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWcontinents`
--

INSERT INTO `JWcontinents` (`id`, `code`, `name`, `active`) VALUES
(1, 'AF', 'Africa', 1),
(2, 'AN', 'Antarctica', 1),
(3, 'AS', 'Asia', 1),
(4, 'EU', 'Europe', 1),
(5, 'NA', 'North America', 1),
(6, 'OC', 'Oceania', 1),
(7, 'SA', 'South America', 1);

-- --------------------------------------------------------

--
-- Table structure for table `JWcountries`
--

CREATE TABLE `JWcountries` (
  `id` int UNSIGNED NOT NULL,
  `code` char(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `iso3` char(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `iso_numeric` int UNSIGNED DEFAULT NULL,
  `fips` char(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `asciiname` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `capital` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `area` int UNSIGNED DEFAULT NULL,
  `population` int UNSIGNED DEFAULT NULL,
  `continent_code` char(4) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `tld` char(4) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `currency_code` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `phone` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `postal_code_format` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `postal_code_regex` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `languages` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `neighbours` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `equivalent_fips_code` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWcountries`
--

INSERT INTO `JWcountries` (`id`, `code`, `iso3`, `iso_numeric`, `fips`, `name`, `asciiname`, `capital`, `area`, `population`, `continent_code`, `tld`, `currency_code`, `phone`, `postal_code_format`, `postal_code_regex`, `languages`, `neighbours`, `equivalent_fips_code`, `active`, `created_at`, `updated_at`) VALUES
(1, 'AD', 'AND', 20, 'AN', 'Andorra', 'Andorra', 'Andorra la Vella', 468, 84000, 'EU', '.ad', 'EUR', '376', 'AD###', '^(?:AD)*(d{3})$', 'ca', 'ES,FR', '', 0, NULL, NULL),
(2, 'AE', 'ARE', 784, 'AE', 'al-Imārāt', 'United Arab Emirates', 'Abu Dhabi', 82880, 4975593, 'AS', '.ae', 'AED', '971', '', '', 'ar-AE,fa,en,hi,ur', 'SA,OM', '', 0, NULL, NULL),
(3, 'AF', 'AFG', 4, 'AF', 'Afġānistān', 'Afghanistan', 'Kabul', 647500, 29121286, 'AS', '.af', 'AFN', '93', '', '', 'fa-AF,ps,uz-AF,tk', 'TM,CN,IR,TJ,PK,UZ', '', 0, NULL, NULL),
(4, 'AG', 'ATG', 28, 'AC', 'Antigua and Barbuda', 'Antigua and Barbuda', 'St. John\'s', 443, 86754, 'NA', '.ag', 'XCD', '+1-268', '', '', 'en-AG', '', '', 0, NULL, NULL),
(5, 'AI', 'AIA', 660, 'AV', 'Anguilla', 'Anguilla', 'The Valley', 102, 13254, 'NA', '.ai', 'XCD', '+1-264', '', '', 'en-AI', '', '', 0, NULL, NULL),
(6, 'AL', 'ALB', 8, 'AL', 'Shqipëria', 'Albania', 'Tirana', 28748, 2986952, 'EU', '.al', 'ALL', '355', '', '', 'sq,el', 'MK,GR,ME,RS,XK', '', 0, NULL, NULL),
(7, 'AM', 'ARM', 51, 'AM', 'Hayastan', 'Armenia', 'Yerevan', 29800, 2968000, 'AS', '.am', 'AMD', '374', '######', '^(d{6})$', 'hy', 'GE,IR,AZ,TR', '', 0, NULL, NULL),
(8, 'AN', 'ANT', 530, 'NT', 'Netherlands Antilles', 'Netherlands Antilles', 'Willemstad', 960, 136197, 'NA', '.an', 'ANG', '599', '', '', 'nl-AN,en,es', 'GP', '', 0, NULL, NULL),
(9, 'AO', 'AGO', 24, 'AO', 'Angola', 'Angola', 'Luanda', 1246700, 13068161, 'AF', '.ao', 'AOA', '244', '', '', 'pt-AO', 'CD,NA,ZM,CG', '', 0, NULL, NULL),
(10, 'AQ', 'ATA', 10, 'AY', 'Antarctica', 'Antarctica', '', 14000000, 0, 'AN', '.aq', '', '', '', '', '', '', '', 0, NULL, NULL),
(11, 'AR', 'ARG', 32, 'AR', 'Argentina', 'Argentina', 'Buenos Aires', 2766890, 41343201, 'SA', '.ar', 'ARS', '54', '@####@@@', '^([A-Z]d{4}[A-Z]{3})$', 'es-AR,en,it,de,fr,gn', 'CL,BO,UY,PY,BR', '', 0, NULL, NULL),
(12, 'AS', 'ASM', 16, 'AQ', 'American Samoa', 'American Samoa', 'Pago Pago', 199, 57881, 'OC', '.as', 'USD', '+1-684', '', '', 'en-AS,sm,to', '', '', 0, NULL, NULL),
(13, 'AT', 'AUT', 40, 'AU', 'Österreich', 'Austria', 'Vienna', 83858, 8205000, 'EU', '.at', 'EUR', '43', '####', '^(d{4})$', 'de-AT,hr,hu,sl', 'CH,DE,HU,SK,CZ,IT,SI,LI', '', 0, NULL, NULL),
(14, 'AU', 'AUS', 36, 'AS', 'Australia', 'Australia', 'Canberra', 7686850, 21515754, 'OC', '.au', 'AUD', '61', '####', '^(d{4})$', 'en-AU', '', '', 0, NULL, NULL),
(15, 'AW', 'ABW', 533, 'AA', 'Aruba', 'Aruba', 'Oranjestad', 193, 71566, 'NA', '.aw', 'AWG', '297', '', '', 'nl-AW,es,en', '', '', 0, NULL, NULL),
(16, 'AX', 'ALA', 248, '', 'Aland Islands', 'Aland Islands', 'Mariehamn', 1580, 26711, 'EU', '.ax', 'EUR', '+358-18', '#####', '^(?:FI)*(d{5})$', 'sv-AX', '', 'FI', 0, NULL, NULL),
(17, 'AZ', 'AZE', 31, 'AJ', 'Azərbaycan', 'Azerbaijan', 'Baku', 86600, 8303512, 'AS', '.az', 'AZN', '994', 'AZ ####', '^(?:AZ)*(d{4})$', 'az,ru,hy', 'GE,IR,AM,TR,RU', '', 0, NULL, NULL),
(18, 'BA', 'BIH', 70, 'BK', 'Bosna i Hercegovina', 'Bosnia and Herzegovina', 'Sarajevo', 51129, 4590000, 'EU', '.ba', 'BAM', '387', '#####', '^(d{5})$', 'bs,hr-BA,sr-BA', 'HR,ME,RS', '', 0, NULL, NULL),
(19, 'BB', 'BRB', 52, 'BB', 'Barbados', 'Barbados', 'Bridgetown', 431, 285653, 'NA', '.bb', 'BBD', '+1-246', 'BB#####', '^(?:BB)*(d{5})$', 'en-BB', '', '', 0, NULL, NULL),
(20, 'BD', 'BGD', 50, 'BG', 'Bāṅlādēś', 'Bangladesh', 'Dhaka', 144000, 156118464, 'AS', '.bd', 'BDT', '880', '####', '^(d{4})$', 'bn-BD,en', 'MM,IN', '', 0, NULL, NULL),
(21, 'BE', 'BEL', 56, 'BE', 'Belgique', 'Belgium', 'Brussels', 30510, 10403000, 'EU', '.be', 'EUR', '32', '####', '^(d{4})$', 'nl-BE,fr-BE,de-BE', 'DE,NL,LU,FR', '', 0, NULL, NULL),
(22, 'BF', 'BFA', 854, 'UV', 'Burkina Faso', 'Burkina Faso', 'Ouagadougou', 274200, 16241811, 'AF', '.bf', 'XOF', '226', '', '', 'fr-BF', 'NE,BJ,GH,CI,TG,ML', '', 0, NULL, NULL),
(23, 'BG', 'BGR', 100, 'BU', 'Bŭlgarija', 'Bulgaria', 'Sofia', 110910, 7148785, 'EU', '.bg', 'BGN', '359', '####', '^(d{4})$', 'bg,tr-BG,rom', 'MK,GR,RO,TR,RS', '', 0, NULL, NULL),
(24, 'BH', 'BHR', 48, 'BA', 'al-Baḥrayn', 'Bahrain', 'Manama', 665, 738004, 'AS', '.bh', 'BHD', '973', '####|###', '^(d{3}d?)$', 'ar-BH,en,fa,ur', '', '', 0, NULL, NULL),
(25, 'BI', 'BDI', 108, 'BY', 'Burundi', 'Burundi', 'Bujumbura', 27830, 9863117, 'AF', '.bi', 'BIF', '257', '', '', 'fr-BI,rn', 'TZ,CD,RW', '', 0, NULL, NULL),
(26, 'BJ', 'BEN', 204, 'BN', 'Bénin', 'Benin', 'Porto-Novo', 112620, 9056010, 'AF', '.bj', 'XOF', '+229', '', '', 'fr-BJ', 'NE,TG,BF,NG', '', 0, NULL, '2016-05-09 20:55:29'),
(27, 'BL', 'BLM', 652, 'TB', 'Saint Barthelemy', 'Saint Barthelemy', 'Gustavia', 21, 8450, 'NA', '.gp', 'EUR', '590', '### ###', '', 'fr', '', '', 0, NULL, NULL),
(28, 'BM', 'BMU', 60, 'BD', 'Bermuda', 'Bermuda', 'Hamilton', 53, 65365, 'NA', '.bm', 'BMD', '+1-441', '@@ ##', '^([A-Z]{2}d{2})$', 'en-BM,pt', '', '', 0, NULL, NULL),
(29, 'BN', 'BRN', 96, 'BX', 'Brunei Darussalam', 'Brunei', 'Bandar Seri Begawan', 5770, 395027, 'AS', '.bn', 'BND', '673', '@@####', '^([A-Z]{2}d{4})$', 'ms-BN,en-BN', 'MY', '', 0, NULL, NULL),
(30, 'BO', 'BOL', 68, 'BL', 'Bolivia', 'Bolivia', 'Sucre', 1098580, 9947418, 'SA', '.bo', 'BOB', '591', '', '', 'es-BO,qu,ay', 'PE,CL,PY,BR,AR', '', 0, NULL, NULL),
(31, 'BQ', 'BES', 535, '', 'Bonaire, Saint Eustatius and Saba ', 'Bonaire, Saint Eustatius and Saba ', '', 328, 18012, 'NA', '.bq', 'USD', '599', '', '', 'nl,pap,en', '', '', 0, NULL, NULL),
(32, 'BR', 'BRA', 76, 'BR', 'Brasil', 'Brazil', 'Brasilia', 8511965, 201103330, 'SA', '.br', 'BRL', '55', '#####-###', '^(d{8})$', 'pt-BR,es,en,fr', 'SR,PE,BO,UY,GY,PY,GF,VE,CO,AR', '', 0, NULL, NULL),
(33, 'BS', 'BHS', 44, 'BF', 'Bahamas', 'Bahamas', 'Nassau', 13940, 301790, 'NA', '.bs', 'BSD', '+1-242', '', '', 'en-BS', '', '', 0, NULL, NULL),
(34, 'BT', 'BTN', 64, 'BT', 'Druk-yul', 'Bhutan', 'Thimphu', 47000, 699847, 'AS', '.bt', 'BTN', '975', '', '', 'dz', 'CN,IN', '', 0, NULL, NULL),
(35, 'BV', 'BVT', 74, 'BV', 'Bouvet Island', 'Bouvet Island', '', 49, 0, 'AN', '.bv', 'NOK', '', '', '', '', '', '', 0, NULL, NULL),
(36, 'BW', 'BWA', 72, 'BC', 'Botswana', 'Botswana', 'Gaborone', 600370, 2029307, 'AF', '.bw', 'BWP', '267', '', '', 'en-BW,tn-BW', 'ZW,ZA,NA', '', 0, NULL, NULL),
(37, 'BY', 'BLR', 112, 'BO', 'Biełaruś', 'Belarus', 'Minsk', 207600, 9685000, 'EU', '.by', 'BYR', '375', '######', '^(d{6})$', 'be,ru', 'PL,LT,UA,RU,LV', '', 0, NULL, NULL),
(38, 'BZ', 'BLZ', 84, 'BH', 'Belize', 'Belize', 'Belmopan', 22966, 314522, 'NA', '.bz', 'BZD', '501', '', '', 'en-BZ,es', 'GT,MX', '', 0, NULL, NULL),
(39, 'CA', 'CAN', 124, 'CA', 'Canada', 'Canada', 'Ottawa', 9984670, 33679000, 'NA', '.ca', 'CAD', '1', '@#@ #@#', '^([ABCEGHJKLMNPRSTVXY]d[ABCEGHJKLMNPRSTVWXYZ]) ?(d[ABCEGHJKLMNPRSTVWXYZ]d)$ ', 'en-CA,fr-CA,iu', 'US', '', 0, NULL, NULL),
(40, 'CC', 'CCK', 166, 'CK', 'Cocos Islands', 'Cocos Islands', 'West Island', 14, 628, 'AS', '.cc', 'AUD', '61', '', '', 'ms-CC,en', '', '', 0, NULL, NULL),
(41, 'CD', 'COD', 180, 'CG', 'RDC', 'Democratic Republic of the Congo', 'Kinshasa', 2345410, 70916439, 'AF', '.cd', 'CDF', '243', '', '', 'fr-CD,ln,kg', 'TZ,CF,SS,RW,ZM,BI,UG,CG,AO', '', 0, NULL, NULL),
(42, 'CF', 'CAF', 140, 'CT', 'Centrafrique', 'Central African Republic', 'Bangui', 622984, 4844927, 'AF', '.cf', 'XAF', '236', '', '', 'fr-CF,sg,ln,kg', 'TD,SD,CD,SS,CM,CG', '', 0, NULL, NULL),
(43, 'CG', 'COG', 178, 'CF', 'Congo', 'Republic of the Congo', 'Brazzaville', 342000, 3039126, 'AF', '.cg', 'XAF', '242', '', '', 'fr-CG,kg,ln-CG', 'CF,GA,CD,CM,AO', '', 0, NULL, NULL),
(44, 'CH', 'CHE', 756, 'SZ', 'Switzerland', 'Switzerland', 'Berne', 41290, 7581000, 'EU', '.ch', 'CHF', '41', '####', '^(d{4})$', 'de-CH,fr-CH,it-CH,rm', 'DE,IT,LI,FR,AT', '', 0, NULL, NULL),
(45, 'CI', 'CIV', 384, 'IV', 'Côte d\'Ivoire', 'Ivory Coast', 'Yamoussoukro', 322460, 21058798, 'AF', '.ci', 'XOF', '225', '', '', 'fr-CI', 'LR,GH,GN,BF,ML', '', 0, NULL, NULL),
(46, 'CK', 'COK', 184, 'CW', 'Cook Islands', 'Cook Islands', 'Avarua', 240, 21388, 'OC', '.ck', 'NZD', '682', '', '', 'en-CK,mi', '', '', 0, NULL, NULL),
(47, 'CL', 'CHL', 152, 'CI', 'Chile', 'Chile', 'Santiago', 756950, 16746491, 'SA', '.cl', 'CLP', '56', '#######', '^(d{7})$', 'es-CL', 'PE,BO,AR', '', 0, NULL, NULL),
(48, 'CM', 'CMR', 120, 'CM', 'Cameroun', 'Cameroon', 'Yaounde', 475440, 19294149, 'AF', '.cm', 'XAF', '237', '', '', 'fr-CM,en-CM', 'TD,CF,GA,GQ,CG,NG', '', 0, NULL, NULL),
(49, 'CN', 'CHN', 156, 'CH', 'Zhōngguó', 'China', 'Beijing', 9596960, 1330044000, 'AS', '.cn', 'CNY', '86', '######', '^(d{6})$', 'zh-CN,yue,wuu,dta,ug,za', 'LA,BT,TJ,KZ,MN,AF,NP,MM,KG,PK,KP,RU,VN,IN', '', 0, NULL, NULL),
(50, 'CO', 'COL', 170, 'CO', 'Colombia', 'Colombia', 'Bogota', 1138910, 47790000, 'SA', '.co', 'COP', '57', '', '', 'es-CO', 'EC,PE,PA,BR,VE', '', 0, NULL, NULL),
(51, 'CR', 'CRI', 188, 'CS', 'Costa Rica', 'Costa Rica', 'San Jose', 51100, 4516220, 'NA', '.cr', 'CRC', '506', '####', '^(d{4})$', 'es-CR,en', 'PA,NI', '', 0, NULL, NULL),
(52, 'CS', 'SCG', 891, 'YI', 'Serbia and Montenegro', 'Serbia and Montenegro', 'Belgrade', 102350, 10829175, 'EU', '.cs', 'RSD', '381', '#####', '^(d{5})$', 'cu,hu,sq,sr', 'AL,HU,MK,RO,HR,BA,BG', '', 0, NULL, NULL),
(53, 'CU', 'CUB', 192, 'CU', 'Cuba', 'Cuba', 'Havana', 110860, 11423000, 'NA', '.cu', 'CUP', '53', 'CP #####', '^(?:CP)*(d{5})$', 'es-CU', 'US', '', 0, NULL, NULL),
(54, 'CV', 'CPV', 132, 'CV', 'Cabo Verde', 'Cape Verde', 'Praia', 4033, 508659, 'AF', '.cv', 'CVE', '238', '####', '^(d{4})$', 'pt-CV', '', '', 0, NULL, NULL),
(55, 'CW', 'CUW', 531, 'UC', 'Curacao', 'Curacao', ' Willemstad', 444, 141766, 'NA', '.cw', 'ANG', '599', '', '', 'nl,pap', '', '', 0, NULL, NULL),
(56, 'CX', 'CXR', 162, 'KT', 'Christmas Island', 'Christmas Island', 'Flying Fish Cove', 135, 1500, 'AS', '.cx', 'AUD', '61', '####', '^(d{4})$', 'en,zh,ms-CC', '', '', 0, NULL, NULL),
(57, 'CY', 'CYP', 196, 'CY', 'Kýpros (Kıbrıs)', 'Cyprus', 'Nicosia', 9250, 1102677, 'EU', '.cy', 'EUR', '357', '####', '^(d{4})$', 'el-CY,tr-CY,en', '', '', 0, NULL, NULL),
(58, 'CZ', 'CZE', 203, 'EZ', 'Česko', 'Czech Republic', 'Prague', 78866, 10476000, 'EU', '.cz', 'CZK', '420', '### ##', '^(d{5})$', 'cs,sk', 'PL,DE,SK,AT', '', 0, NULL, NULL),
(59, 'DE', 'DEU', 276, 'GM', 'Deutschland', 'Germany', 'Berlin', 357021, 81802257, 'EU', '.de', 'EUR', '49', '#####', '^(d{5})$', 'de', 'CH,PL,NL,DK,BE,CZ,LU,FR,AT', '', 0, NULL, NULL),
(60, 'DJ', 'DJI', 262, 'DJ', 'Djibouti', 'Djibouti', 'Djibouti', 23000, 740528, 'AF', '.dj', 'DJF', '253', '', '', 'fr-DJ,ar,so-DJ,aa', 'ER,ET,SO', '', 0, NULL, NULL),
(61, 'DK', 'DNK', 208, 'DA', 'Danmark', 'Denmark', 'Copenhagen', 43094, 5484000, 'EU', '.dk', 'DKK', '45', '####', '^(d{4})$', 'da-DK,en,fo,de-DK', 'DE', '', 0, NULL, NULL),
(62, 'DM', 'DMA', 212, 'DO', 'Dominica', 'Dominica', 'Roseau', 754, 72813, 'NA', '.dm', 'XCD', '+1-767', '', '', 'en-DM', '', '', 0, NULL, NULL),
(63, 'DO', 'DOM', 214, 'DR', 'República Dominicana', 'Dominican Republic', 'Santo Domingo', 48730, 9823821, 'NA', '.do', 'DOP', '+809/829/849', '#####', '^(d{5})$', 'es-DO', 'HT', '', 0, NULL, NULL),
(64, 'DZ', 'DZA', 12, 'AG', 'Algérie', 'Algeria', 'Algiers', 2381740, 34586184, 'AF', '.dz', 'DZD', '213', '#####', '^(d{5})$', 'ar-DZ,fr', 'NE,EH,LY,MR,TN,MA,ML', '', 0, NULL, NULL),
(65, 'EC', 'ECU', 218, 'EC', 'Ecuador', 'Ecuador', 'Quito', 283560, 14790608, 'SA', '.ec', 'USD', '593', '@####@', '^([a-zA-Z]d{4}[a-zA-Z])$', 'es-EC', 'PE,CO', '', 0, NULL, NULL),
(66, 'EE', 'EST', 233, 'EN', 'Eesti', 'Estonia', 'Tallinn', 45226, 1291170, 'EU', '.ee', 'EUR', '372', '#####', '^(d{5})$', 'et,ru', 'RU,LV', '', 0, NULL, NULL),
(67, 'EG', 'EGY', 818, 'EG', 'Egypt', 'Egypt', 'Cairo', 1001450, 80471869, 'AF', '.eg', 'EGP', '20', '#####', '^(d{5})$', 'ar-EG,en,fr', 'LY,SD,IL,PS', '', 0, NULL, NULL),
(68, 'EH', 'ESH', 732, 'WI', 'aṣ-Ṣaḥrāwīyâ al-ʿArabīyâ', 'Western Sahara', 'El-Aaiun', 266000, 273008, 'AF', '.eh', 'MAD', '212', '', '', 'ar,mey', 'DZ,MR,MA', '', 0, NULL, NULL),
(69, 'ER', 'ERI', 232, 'ER', 'Ertrā', 'Eritrea', 'Asmara', 121320, 5792984, 'AF', '.er', 'ERN', '291', '', '', 'aa-ER,ar,tig,kun,ti-ER', 'ET,SD,DJ', '', 0, NULL, NULL),
(70, 'ES', 'ESP', 724, 'SP', 'España', 'Spain', 'Madrid', 504782, 46505963, 'EU', '.es', 'EUR', '34', '#####', '^(d{5})$', 'es-ES,ca,gl,eu,oc', 'AD,PT,GI,FR,MA', '', 0, NULL, NULL),
(71, 'ET', 'ETH', 231, 'ET', 'Ityoṗya', 'Ethiopia', 'Addis Ababa', 1127127, 88013491, 'AF', '.et', 'ETB', '251', '####', '^(d{4})$', 'am,en-ET,om-ET,ti-ET,so-ET,sid', 'ER,KE,SD,SS,SO,DJ', '', 0, NULL, NULL),
(72, 'FI', 'FIN', 246, 'FI', 'Suomi (Finland)', 'Finland', 'Helsinki', 337030, 5244000, 'EU', '.fi', 'EUR', '358', '#####', '^(?:FI)*(d{5})$', 'fi-FI,sv-FI,smn', 'NO,RU,SE', '', 0, NULL, NULL),
(73, 'FJ', 'FJI', 242, 'FJ', 'Viti', 'Fiji', 'Suva', 18270, 875983, 'OC', '.fj', 'FJD', '679', '', '', 'en-FJ,fj', '', '', 0, NULL, NULL),
(74, 'FK', 'FLK', 238, 'FK', 'Falkland Islands', 'Falkland Islands', 'Stanley', 12173, 2638, 'SA', '.fk', 'FKP', '500', '', '', 'en-FK', '', '', 0, NULL, NULL),
(75, 'FM', 'FSM', 583, 'FM', 'Micronesia', 'Micronesia', 'Palikir', 702, 107708, 'OC', '.fm', 'USD', '691', '#####', '^(d{5})$', 'en-FM,chk,pon,yap,kos,uli,woe,nkr,kpg', '', '', 0, NULL, NULL),
(76, 'FO', 'FRO', 234, 'FO', 'Føroyar', 'Faroe Islands', 'Torshavn', 1399, 48228, 'EU', '.fo', 'DKK', '298', 'FO-###', '^(?:FO)*(d{3})$', 'fo,da-FO', '', '', 0, NULL, NULL),
(77, 'FR', 'FRA', 250, 'FR', 'France', 'France', 'Paris', 547030, 64768389, 'EU', '.fr', 'EUR', '33', '#####', '^(d{5})$', 'fr-FR,frp,br,co,ca,eu,oc', 'CH,DE,BE,LU,IT,AD,MC,ES', '', 0, NULL, NULL),
(78, 'GA', 'GAB', 266, 'GB', 'Gabon', 'Gabon', 'Libreville', 267667, 1545255, 'AF', '.ga', 'XAF', '241', '', '', 'fr-GA', 'CM,GQ,CG', '', 0, NULL, NULL),
(79, 'GD', 'GRD', 308, 'GJ', 'Grenada', 'Grenada', 'St. George\'s', 344, 107818, 'NA', '.gd', 'XCD', '+1-473', '', '', 'en-GD', '', '', 0, NULL, NULL),
(80, 'GE', 'GEO', 268, 'GG', 'Sak\'art\'velo', 'Georgia', 'Tbilisi', 69700, 4630000, 'AS', '.ge', 'GEL', '995', '####', '^(d{4})$', 'ka,ru,hy,az', 'AM,AZ,TR,RU', '', 0, NULL, NULL),
(81, 'GF', 'GUF', 254, 'FG', 'Guyane', 'French Guiana', 'Cayenne', 91000, 195506, 'SA', '.gf', 'EUR', '594', '#####', '^((97|98)3d{2})$', 'fr-GF', 'SR,BR', '', 0, NULL, NULL),
(82, 'GG', 'GGY', 831, 'GK', 'Guernsey', 'Guernsey', 'St Peter Port', 78, 65228, 'EU', '.gg', 'GBP', '+44-1481', '@# #@@|@## #@@|@@# #@@|@@## #@@|@#@ #@@|@@#@ #@@|G', '^(([A-Z]d{2}[A-Z]{2})|([A-Z]d{3}[A-Z]{2})|([A-Z]{2}d{2}[A-Z]{2})|([A-Z]{2}d{3}[A-Z]{2})|([A-Z]d[A-Z]d[A-Z]{2})|([A-Z]{2}d[A-Z]d[A-Z]{2})|(GIR0AA))$', 'en,fr', '', '', 0, NULL, NULL),
(83, 'GH', 'GHA', 288, 'GH', 'Ghana', 'Ghana', 'Accra', 239460, 24339838, 'AF', '.gh', 'GHS', '233', '', '', 'en-GH,ak,ee,tw', 'CI,TG,BF', '', 0, NULL, NULL),
(84, 'GI', 'GIB', 292, 'GI', 'Gibraltar', 'Gibraltar', 'Gibraltar', 7, 27884, 'EU', '.gi', 'GIP', '350', '', '', 'en-GI,es,it,pt', 'ES', '', 0, NULL, NULL),
(85, 'GL', 'GRL', 304, 'GL', 'Grønland', 'Greenland', 'Nuuk', 2166086, 56375, 'NA', '.gl', 'DKK', '299', '####', '^(d{4})$', 'kl,da-GL,en', '', '', 0, NULL, NULL),
(86, 'GM', 'GMB', 270, 'GA', 'Gambia', 'Gambia', 'Banjul', 11300, 1593256, 'AF', '.gm', 'GMD', '220', '', '', 'en-GM,mnk,wof,wo,ff', 'SN', '', 0, NULL, NULL),
(87, 'GN', 'GIN', 324, 'GV', 'Guinée', 'Guinea', 'Conakry', 245857, 10324025, 'AF', '.gn', 'GNF', '224', '', '', 'fr-GN', 'LR,SN,SL,CI,GW,ML', '', 0, NULL, NULL),
(88, 'GP', 'GLP', 312, 'GP', 'Guadeloupe', 'Guadeloupe', 'Basse-Terre', 1780, 443000, 'NA', '.gp', 'EUR', '590', '#####', '^((97|98)d{3})$', 'fr-GP', '', '', 0, NULL, NULL),
(89, 'GQ', 'GNQ', 226, 'EK', 'Guinée Equatoriale', 'Equatorial Guinea', 'Malabo', 28051, 1014999, 'AF', '.gq', 'XAF', '240', '', '', 'es-GQ,fr', 'GA,CM', '', 0, NULL, NULL),
(90, 'GR', 'GRC', 300, 'GR', 'Elláda', 'Greece', 'Athens', 131940, 11000000, 'EU', '.gr', 'EUR', '30', '### ##', '^(d{5})$', 'el-GR,en,fr', 'AL,MK,TR,BG', '', 0, NULL, NULL),
(91, 'GS', 'SGS', 239, 'SX', 'South Georgia and the South Sandwich Islands', 'South Georgia and the South Sandwich Islands', 'Grytviken', 3903, 30, 'AN', '.gs', 'GBP', '', '', '', 'en', '', '', 0, NULL, NULL),
(92, 'GT', 'GTM', 320, 'GT', 'Guatemala', 'Guatemala', 'Guatemala City', 108890, 13550440, 'NA', '.gt', 'GTQ', '502', '#####', '^(d{5})$', 'es-GT', 'MX,HN,BZ,SV', '', 0, NULL, NULL),
(93, 'GU', 'GUM', 316, 'GQ', 'Guam', 'Guam', 'Hagatna', 549, 159358, 'OC', '.gu', 'USD', '+1-671', '969##', '^(969d{2})$', 'en-GU,ch-GU', '', '', 0, NULL, NULL),
(94, 'GW', 'GNB', 624, 'PU', 'Guiné-Bissau', 'Guinea-Bissau', 'Bissau', 36120, 1565126, 'AF', '.gw', 'XOF', '245', '####', '^(d{4})$', 'pt-GW,pov', 'SN,GN', '', 0, NULL, NULL),
(95, 'GY', 'GUY', 328, 'GY', 'Guyana', 'Guyana', 'Georgetown', 214970, 748486, 'SA', '.gy', 'GYD', '592', '', '', 'en-GY', 'SR,BR,VE', '', 0, NULL, NULL),
(96, 'HK', 'HKG', 344, 'HK', 'Hèunggóng', 'Hong Kong', 'Hong Kong', 1092, 6898686, 'AS', '.hk', 'HKD', '852', '', '', 'zh-HK,yue,zh,en', '', '', 0, NULL, NULL),
(97, 'HM', 'HMD', 334, 'HM', 'Heard Island and McDonald Islands', 'Heard Island and McDonald Islands', '', 412, 0, 'AN', '.hm', 'AUD', ' ', '', '', '', '', '', 0, NULL, NULL),
(98, 'HN', 'HND', 340, 'HO', 'Honduras', 'Honduras', 'Tegucigalpa', 112090, 7989415, 'NA', '.hn', 'HNL', '504', '@@####', '^([A-Z]{2}d{4})$', 'es-HN', 'GT,NI,SV', '', 0, NULL, NULL),
(99, 'HR', 'HRV', 191, 'HR', 'Hrvatska', 'Croatia', 'Zagreb', 56542, 4491000, 'EU', '.hr', 'HRK', '385', '#####', '^(?:HR)*(d{5})$', 'hr-HR,sr', 'HU,SI,BA,ME,RS', '', 0, NULL, NULL),
(100, 'HT', 'HTI', 332, 'HA', 'Haïti', 'Haiti', 'Port-au-Prince', 27750, 9648924, 'NA', '.ht', 'HTG', '509', 'HT####', '^(?:HT)*(d{4})$', 'ht,fr-HT', 'DO', '', 0, NULL, NULL),
(101, 'HU', 'HUN', 348, 'HU', 'Magyarország', 'Hungary', 'Budapest', 93030, 9982000, 'EU', '.hu', 'HUF', '36', '####', '^(d{4})$', 'hu-HU', 'SK,SI,RO,UA,HR,AT,RS', '', 0, NULL, NULL),
(102, 'ID', 'IDN', 360, 'ID', 'Indonesia', 'Indonesia', 'Jakarta', 1919440, 242968342, 'AS', '.id', 'IDR', '62', '#####', '^(d{5})$', 'id,en,nl,jv', 'PG,TL,MY', '', 0, NULL, NULL),
(103, 'IE', 'IRL', 372, 'EI', 'Ireland', 'Ireland', 'Dublin', 70280, 4622917, 'EU', '.ie', 'EUR', '353', '', '', 'en-IE,ga-IE', 'GB', '', 0, NULL, NULL),
(104, 'IL', 'ISR', 376, 'IS', 'Yiśrā\'ēl', 'Israel', 'Jerusalem', 20770, 7353985, 'AS', '.il', 'ILS', '972', '#####', '^(d{5})$', 'he,ar-IL,en-IL,', 'SY,JO,LB,EG,PS', '', 0, NULL, NULL),
(105, 'IM', 'IMN', 833, 'IM', 'Isle of Man', 'Isle of Man', 'Douglas, Isle of Man', 572, 75049, 'EU', '.im', 'GBP', '+44-1624', '@# #@@|@## #@@|@@# #@@|@@## #@@|@#@ #@@|@@#@ #@@|G', '^(([A-Z]d{2}[A-Z]{2})|([A-Z]d{3}[A-Z]{2})|([A-Z]{2}d{2}[A-Z]{2})|([A-Z]{2}d{3}[A-Z]{2})|([A-Z]d[A-Z]d[A-Z]{2})|([A-Z]{2}d[A-Z]d[A-Z]{2})|(GIR0AA))$', 'en,gv', '', '', 0, NULL, NULL),
(106, 'IN', 'IND', 356, 'IN', 'Bhārat', 'India', 'New Delhi', 3287590, 1173108018, 'AS', '.in', 'INR', '91', '######', '^(d{6})$', 'en-IN,hi,bn,te,mr,ta,ur,gu,kn,ml,or,pa,as,bh,sat,k', 'CN,NP,MM,BT,PK,BD', '', 1, NULL, NULL),
(107, 'IO', 'IOT', 86, 'IO', 'British Indian Ocean Territory', 'British Indian Ocean Territory', 'Diego Garcia', 60, 4000, 'AS', '.io', 'USD', '246', '', '', 'en-IO', '', '', 0, NULL, NULL),
(108, 'IQ', 'IRQ', 368, 'IZ', 'al-ʿIrāq', 'Iraq', 'Baghdad', 437072, 29671605, 'AS', '.iq', 'IQD', '964', '#####', '^(d{5})$', 'ar-IQ,ku,hy', 'SY,SA,IR,JO,TR,KW', '', 0, NULL, NULL),
(109, 'IR', 'IRN', 364, 'IR', 'Īrān', 'Iran', 'Tehran', 1648000, 76923300, 'AS', '.ir', 'IRR', '98', '##########', '^(d{10})$', 'fa-IR,ku', 'TM,AF,IQ,AM,PK,AZ,TR', '', 0, NULL, NULL),
(110, 'IS', 'ISL', 352, 'IC', 'Ísland', 'Iceland', 'Reykjavik', 103000, 308910, 'EU', '.is', 'ISK', '354', '###', '^(d{3})$', 'is,en,de,da,sv,no', '', '', 0, NULL, NULL),
(111, 'IT', 'ITA', 380, 'IT', 'Italia', 'Italy', 'Rome', 301230, 60340328, 'EU', '.it', 'EUR', '39', '#####', '^(d{5})$', 'it-IT,en,de-IT,fr-IT,sc,ca,co,sl', 'CH,VA,SI,SM,FR,AT', '', 0, NULL, NULL),
(112, 'JE', 'JEY', 832, 'JE', 'Jersey', 'Jersey', 'Saint Helier', 116, 90812, 'EU', '.je', 'GBP', '+44-1534', '@# #@@|@## #@@|@@# #@@|@@## #@@|@#@ #@@|@@#@ #@@|G', '^(([A-Z]d{2}[A-Z]{2})|([A-Z]d{3}[A-Z]{2})|([A-Z]{2}d{2}[A-Z]{2})|([A-Z]{2}d{3}[A-Z]{2})|([A-Z]d[A-Z]d[A-Z]{2})|([A-Z]{2}d[A-Z]d[A-Z]{2})|(GIR0AA))$', 'en,pt', '', '', 0, NULL, NULL),
(113, 'JM', 'JAM', 388, 'JM', 'Jamaica', 'Jamaica', 'Kingston', 10991, 2847232, 'NA', '.jm', 'JMD', '+1-876', '', '', 'en-JM', '', '', 0, NULL, NULL),
(114, 'JO', 'JOR', 400, 'JO', 'al-Urdun', 'Jordan', 'Amman', 92300, 6407085, 'AS', '.jo', 'JOD', '962', '#####', '^(d{5})$', 'ar-JO,en', 'SY,SA,IQ,IL,PS', '', 0, NULL, NULL),
(115, 'JP', 'JPN', 392, 'JA', 'Nihon', 'Japan', 'Tokyo', 377835, 127288000, 'AS', '.jp', 'JPY', '81', '###-####', '^(d{7})$', 'ja', '', '', 0, NULL, NULL),
(116, 'KE', 'KEN', 404, 'KE', 'Kenya', 'Kenya', 'Nairobi', 582650, 40046566, 'AF', '.ke', 'KES', '254', '#####', '^(d{5})$', 'en-KE,sw-KE', 'ET,TZ,SS,SO,UG', '', 0, NULL, NULL),
(117, 'KG', 'KGZ', 417, 'KG', 'Kyrgyzstan', 'Kyrgyzstan', 'Bishkek', 198500, 5508626, 'AS', '.kg', 'KGS', '996', '######', '^(d{6})$', 'ky,uz,ru', 'CN,TJ,UZ,KZ', '', 0, NULL, NULL),
(118, 'KH', 'KHM', 116, 'CB', 'Kambucā', 'Cambodia', 'Phnom Penh', 181040, 14453680, 'AS', '.kh', 'KHR', '855', '#####', '^(d{5})$', 'km,fr,en', 'LA,TH,VN', '', 0, NULL, NULL),
(119, 'KI', 'KIR', 296, 'KR', 'Kiribati', 'Kiribati', 'Tarawa', 811, 92533, 'OC', '.ki', 'AUD', '686', '', '', 'en-KI,gil', '', '', 0, NULL, NULL),
(120, 'KM', 'COM', 174, 'CN', 'Comores', 'Comoros', 'Moroni', 2170, 773407, 'AF', '.km', 'KMF', '269', '', '', 'ar,fr-KM', '', '', 0, NULL, NULL),
(121, 'KN', 'KNA', 659, 'SC', 'Saint Kitts and Nevis', 'Saint Kitts and Nevis', 'Basseterre', 261, 51134, 'NA', '.kn', 'XCD', '+1-869', '', '', 'en-KN', '', '', 0, NULL, NULL),
(122, 'KP', 'PRK', 408, 'KN', 'Joseon', 'North Korea', 'Pyongyang', 120540, 22912177, 'AS', '.kp', 'KPW', '850', '###-###', '^(d{6})$', 'ko-KP', 'CN,KR,RU', '', 0, NULL, NULL),
(123, 'KR', 'KOR', 410, 'KS', 'Hanguk', 'South Korea', 'Seoul', 98480, 48422644, 'AS', '.kr', 'KRW', '82', 'SEOUL ###-###', '^(?:SEOUL)*(d{6})$', 'ko-KR,en', 'KP', '', 0, NULL, NULL),
(124, 'KW', 'KWT', 414, 'KU', 'al-Kuwayt', 'Kuwait', 'Kuwait City', 17820, 2789132, 'AS', '.kw', 'KWD', '965', '#####', '^(d{5})$', 'ar-KW,en', 'SA,IQ', '', 0, NULL, NULL),
(125, 'KY', 'CYM', 136, 'CJ', 'Cayman Islands', 'Cayman Islands', 'George Town', 262, 44270, 'NA', '.ky', 'KYD', '+1-345', '', '', 'en-KY', '', '', 0, NULL, NULL),
(126, 'KZ', 'KAZ', 398, 'KZ', 'Ķazaķstan', 'Kazakhstan', 'Astana', 2717300, 15340000, 'AS', '.kz', 'KZT', '7', '######', '^(d{6})$', 'kk,ru', 'TM,CN,KG,UZ,RU', '', 0, NULL, NULL),
(127, 'LA', 'LAO', 418, 'LA', 'Lāw', 'Laos', 'Vientiane', 236800, 6368162, 'AS', '.la', 'LAK', '856', '#####', '^(d{5})$', 'lo,fr,en', 'CN,MM,KH,TH,VN', '', 0, NULL, NULL),
(128, 'LB', 'LBN', 422, 'LE', 'Lubnān', 'Lebanon', 'Beirut', 10400, 4125247, 'AS', '.lb', 'LBP', '961', '#### ####|####', '^(d{4}(d{4})?)$', 'ar-LB,fr-LB,en,hy', 'SY,IL', '', 0, NULL, NULL),
(129, 'LC', 'LCA', 662, 'ST', 'Saint Lucia', 'Saint Lucia', 'Castries', 616, 160922, 'NA', '.lc', 'XCD', '+1-758', '', '', 'en-LC', '', '', 0, NULL, NULL),
(130, 'LI', 'LIE', 438, 'LS', 'Liechtenstein', 'Liechtenstein', 'Vaduz', 160, 35000, 'EU', '.li', 'CHF', '423', '####', '^(d{4})$', 'de-LI', 'CH,AT', '', 0, NULL, NULL),
(131, 'LK', 'LKA', 144, 'CE', 'Šrī Laṁkā', 'Sri Lanka', 'Colombo', 65610, 21513990, 'AS', '.lk', 'LKR', '94', '#####', '^(d{5})$', 'si,ta,en', '', '', 0, NULL, NULL),
(132, 'LR', 'LBR', 430, 'LI', 'Liberia', 'Liberia', 'Monrovia', 111370, 3685076, 'AF', '.lr', 'LRD', '231', '####', '^(d{4})$', 'en-LR', 'SL,CI,GN', '', 0, NULL, NULL),
(133, 'LS', 'LSO', 426, 'LT', 'Lesotho', 'Lesotho', 'Maseru', 30355, 1919552, 'AF', '.ls', 'LSL', '266', '###', '^(d{3})$', 'en-LS,st,zu,xh', 'ZA', '', 0, NULL, NULL),
(134, 'LT', 'LTU', 440, 'LH', 'Lietuva', 'Lithuania', 'Vilnius', 65200, 2944459, 'EU', '.lt', 'EUR', '370', 'LT-#####', '^(?:LT)*(d{5})$', 'lt,ru,pl', 'PL,BY,RU,LV', '', 0, NULL, NULL),
(135, 'LU', 'LUX', 442, 'LU', 'Lëtzebuerg', 'Luxembourg', 'Luxembourg', 2586, 497538, 'EU', '.lu', 'EUR', '352', 'L-####', '^(d{4})$', 'lb,de-LU,fr-LU', 'DE,BE,FR', '', 0, NULL, NULL),
(136, 'LV', 'LVA', 428, 'LG', 'Latvija', 'Latvia', 'Riga', 64589, 2217969, 'EU', '.lv', 'EUR', '371', 'LV-####', '^(?:LV)*(d{4})$', 'lv,ru,lt', 'LT,EE,BY,RU', '', 0, NULL, NULL),
(137, 'LY', 'LBY', 434, 'LY', 'Lībiyā', 'Libya', 'Tripolis', 1759540, 6461454, 'AF', '.ly', 'LYD', '218', '', '', 'ar-LY,it,en', 'TD,NE,DZ,SD,TN,EG', '', 0, NULL, NULL),
(138, 'MA', 'MAR', 504, 'MO', 'Maroc', 'Morocco', 'Rabat', 446550, 31627428, 'AF', '.ma', 'MAD', '212', '#####', '^(d{5})$', 'ar-MA,fr', 'DZ,EH,ES', '', 0, NULL, NULL),
(139, 'MC', 'MCO', 492, 'MN', 'Monaco', 'Monaco', 'Monaco', 2, 32965, 'EU', '.mc', 'EUR', '377', '#####', '^(d{5})$', 'fr-MC,en,it', 'FR', '', 0, NULL, NULL),
(140, 'MD', 'MDA', 498, 'MD', 'Moldova', 'Moldova', 'Chisinau', 33843, 4324000, 'EU', '.md', 'MDL', '373', 'MD-####', '^(?:MD)*(d{4})$', 'ro,ru,gag,tr', 'RO,UA', '', 0, NULL, NULL),
(141, 'ME', 'MNE', 499, 'MJ', 'Crna Gora', 'Montenegro', 'Podgorica', 14026, 666730, 'EU', '.me', 'EUR', '382', '#####', '^(d{5})$', 'sr,hu,bs,sq,hr,rom', 'AL,HR,BA,RS,XK', '', 0, NULL, NULL),
(142, 'MF', 'MAF', 663, 'RN', 'Saint Martin', 'Saint Martin', 'Marigot', 53, 35925, 'NA', '.gp', 'EUR', '590', '### ###', '', 'fr', 'SX', '', 0, NULL, NULL),
(143, 'MG', 'MDG', 450, 'MA', 'Madagascar', 'Madagascar', 'Antananarivo', 587040, 21281844, 'AF', '.mg', 'MGA', '261', '###', '^(d{3})$', 'fr-MG,mg', '', '', 0, NULL, NULL),
(144, 'MH', 'MHL', 584, 'RM', 'Marshall Islands', 'Marshall Islands', 'Majuro', 181, 65859, 'OC', '.mh', 'USD', '692', '', '', 'mh,en-MH', '', '', 0, NULL, NULL),
(145, 'MK', 'MKD', 807, 'MK', 'Makedonija', 'Macedonia', 'Skopje', 25333, 2062294, 'EU', '.mk', 'MKD', '389', '####', '^(d{4})$', 'mk,sq,tr,rmm,sr', 'AL,GR,BG,RS,XK', '', 0, NULL, NULL),
(146, 'ML', 'MLI', 466, 'ML', 'Mali', 'Mali', 'Bamako', 1240000, 13796354, 'AF', '.ml', 'XOF', '223', '', '', 'fr-ML,bm', 'SN,NE,DZ,CI,GN,MR,BF', '', 0, NULL, NULL),
(147, 'MM', 'MMR', 104, 'BM', 'Mẏanmā', 'Myanmar', 'Nay Pyi Taw', 678500, 53414374, 'AS', '.mm', 'MMK', '95', '#####', '^(d{5})$', 'my', 'CN,LA,TH,BD,IN', '', 0, NULL, NULL),
(148, 'MN', 'MNG', 496, 'MG', 'Mongol Uls', 'Mongolia', 'Ulan Bator', 1565000, 3086918, 'AS', '.mn', 'MNT', '976', '######', '^(d{6})$', 'mn,ru', 'CN,RU', '', 0, NULL, NULL),
(149, 'MO', 'MAC', 446, 'MC', 'Ngoumún', 'Macao', 'Macao', 254, 449198, 'AS', '.mo', 'MOP', '853', '', '', 'zh,zh-MO,pt', '', '', 0, NULL, NULL),
(150, 'MP', 'MNP', 580, 'CQ', 'Northern Mariana Islands', 'Northern Mariana Islands', 'Saipan', 477, 53883, 'OC', '.mp', 'USD', '+1-670', '', '', 'fil,tl,zh,ch-MP,en-MP', '', '', 0, NULL, NULL),
(151, 'MQ', 'MTQ', 474, 'MB', 'Martinique', 'Martinique', 'Fort-de-France', 1100, 432900, 'NA', '.mq', 'EUR', '596', '#####', '^(d{5})$', 'fr-MQ', '', '', 0, NULL, NULL),
(152, 'MR', 'MRT', 478, 'MR', 'Mauritanie', 'Mauritania', 'Nouakchott', 1030700, 3205060, 'AF', '.mr', 'MRO', '222', '', '', 'ar-MR,fuc,snk,fr,mey,wo', 'SN,DZ,EH,ML', '', 0, NULL, NULL),
(153, 'MS', 'MSR', 500, 'MH', 'Montserrat', 'Montserrat', 'Plymouth', 102, 9341, 'NA', '.ms', 'XCD', '+1-664', '', '', 'en-MS', '', '', 0, NULL, NULL),
(154, 'MT', 'MLT', 470, 'MT', 'Malta', 'Malta', 'Valletta', 316, 403000, 'EU', '.mt', 'EUR', '356', '@@@ ###|@@@ ##', '^([A-Z]{3}d{2}d?)$', 'mt,en-MT', '', '', 0, NULL, NULL),
(155, 'MU', 'MUS', 480, 'MP', 'Mauritius', 'Mauritius', 'Port Louis', 2040, 1294104, 'AF', '.mu', 'MUR', '230', '', '', 'en-MU,bho,fr', '', '', 0, NULL, NULL),
(156, 'MV', 'MDV', 462, 'MV', 'Dhivehi', 'Maldives', 'Male', 300, 395650, 'AS', '.mv', 'MVR', '960', '#####', '^(d{5})$', 'dv,en', '', '', 0, NULL, NULL),
(157, 'MW', 'MWI', 454, 'MI', 'Malawi', 'Malawi', 'Lilongwe', 118480, 15447500, 'AF', '.mw', 'MWK', '265', '', '', 'ny,yao,tum,swk', 'TZ,MZ,ZM', '', 0, NULL, NULL),
(158, 'MX', 'MEX', 484, 'MX', 'México', 'Mexico', 'Mexico City', 1972550, 112468855, 'NA', '.mx', 'MXN', '52', '#####', '^(d{5})$', 'es-MX', 'GT,US,BZ', '', 0, NULL, NULL),
(159, 'MY', 'MYS', 458, 'MY', 'Malaysia', 'Malaysia', 'Kuala Lumpur', 329750, 28274729, 'AS', '.my', 'MYR', '60', '#####', '^(d{5})$', 'ms-MY,en,zh,ta,te,ml,pa,th', 'BN,TH,ID', '', 0, NULL, NULL),
(160, 'MZ', 'MOZ', 508, 'MZ', 'Moçambique', 'Mozambique', 'Maputo', 801590, 22061451, 'AF', '.mz', 'MZN', '258', '####', '^(d{4})$', 'pt-MZ,vmw', 'ZW,TZ,SZ,ZA,ZM,MW', '', 0, NULL, NULL),
(161, 'NA', 'NAM', 516, 'WA', 'Namibia', 'Namibia', 'Windhoek', 825418, 2128471, 'AF', '.na', 'NAD', '264', '', '', 'en-NA,af,de,hz,naq', 'ZA,BW,ZM,AO', '', 0, NULL, NULL),
(162, 'NC', 'NCL', 540, 'NC', 'Nouvelle Calédonie', 'New Caledonia', 'Noumea', 19060, 216494, 'OC', '.nc', 'XPF', '687', '#####', '^(d{5})$', 'fr-NC', '', '', 0, NULL, NULL),
(163, 'NE', 'NER', 562, 'NG', 'Niger', 'Niger', 'Niamey', 1267000, 15878271, 'AF', '.ne', 'XOF', '227', '####', '^(d{4})$', 'fr-NE,ha,kr,dje', 'TD,BJ,DZ,LY,BF,NG,ML', '', 0, NULL, NULL),
(164, 'NF', 'NFK', 574, 'NF', 'Norfolk Island', 'Norfolk Island', 'Kingston', 35, 1828, 'OC', '.nf', 'AUD', '672', '####', '^(d{4})$', 'en-NF', '', '', 0, NULL, NULL),
(165, 'NG', 'NGA', 566, 'NI', 'Nigeria', 'Nigeria', 'Abuja', 923768, 154000000, 'AF', '.ng', 'NGN', '234', '######', '^(d{6})$', 'en-NG,ha,yo,ig,ff', 'TD,NE,BJ,CM', '', 0, NULL, NULL),
(166, 'NI', 'NIC', 558, 'NU', 'Nicaragua', 'Nicaragua', 'Managua', 129494, 5995928, 'NA', '.ni', 'NIO', '505', '###-###-#', '^(d{7})$', 'es-NI,en', 'CR,HN', '', 0, NULL, NULL),
(167, 'NL', 'NLD', 528, 'NL', 'Nederland', 'Netherlands', 'Amsterdam', 41526, 16645000, 'EU', '.nl', 'EUR', '31', '#### @@', '^(d{4}[A-Z]{2})$', 'nl-NL,fy-NL', 'DE,BE', '', 0, NULL, NULL),
(168, 'NO', 'NOR', 578, 'NO', 'Norge (Noreg)', 'Norway', 'Oslo', 324220, 5009150, 'EU', '.no', 'NOK', '47', '####', '^(d{4})$', 'no,nb,nn,se,fi', 'FI,RU,SE', '', 0, NULL, NULL),
(169, 'NP', 'NPL', 524, 'NP', 'Nēpāl', 'Nepal', 'Kathmandu', 140800, 28951852, 'AS', '.np', 'NPR', '977', '#####', '^(d{5})$', 'ne,en', 'CN,IN', '', 0, NULL, NULL),
(170, 'NR', 'NRU', 520, 'NR', 'Naoero', 'Nauru', 'Yaren', 21, 10065, 'OC', '.nr', 'AUD', '674', '', '', 'na,en-NR', '', '', 0, NULL, NULL),
(171, 'NU', 'NIU', 570, 'NE', 'Niue', 'Niue', 'Alofi', 260, 2166, 'OC', '.nu', 'NZD', '683', '', '', 'niu,en-NU', '', '', 0, NULL, NULL),
(172, 'NZ', 'NZL', 554, 'NZ', 'New Zealand', 'New Zealand', 'Wellington', 268680, 4252277, 'OC', '.nz', 'NZD', '64', '####', '^(d{4})$', 'en-NZ,mi', '', '', 0, NULL, NULL),
(173, 'OM', 'OMN', 512, 'MU', 'ʿUmān', 'Oman', 'Muscat', 212460, 2967717, 'AS', '.om', 'OMR', '968', '###', '^(d{3})$', 'ar-OM,en,bal,ur', 'SA,YE,AE', '', 0, NULL, NULL),
(174, 'PA', 'PAN', 591, 'PM', 'Panamá', 'Panama', 'Panama City', 78200, 3410676, 'NA', '.pa', 'PAB', '507', '', '', 'es-PA,en', 'CR,CO', '', 0, NULL, NULL),
(175, 'PE', 'PER', 604, 'PE', 'Perú', 'Peru', 'Lima', 1285220, 29907003, 'SA', '.pe', 'PEN', '51', '', '', 'es-PE,qu,ay', 'EC,CL,BO,BR,CO', '', 0, NULL, NULL),
(176, 'PF', 'PYF', 258, 'FP', 'Polinésie Française', 'French Polynesia', 'Papeete', 4167, 270485, 'OC', '.pf', 'XPF', '689', '#####', '^((97|98)7d{2})$', 'fr-PF,ty', '', '', 0, NULL, NULL),
(177, 'PG', 'PNG', 598, 'PP', 'Papua New Guinea', 'Papua New Guinea', 'Port Moresby', 462840, 6064515, 'OC', '.pg', 'PGK', '675', '###', '^(d{3})$', 'en-PG,ho,meu,tpi', 'ID', '', 0, NULL, NULL),
(178, 'PH', 'PHL', 608, 'RP', 'Pilipinas', 'Philippines', 'Manila', 300000, 99900177, 'AS', '.ph', 'PHP', '63', '####', '^(d{4})$', 'tl,en-PH,fil', '', '', 0, NULL, NULL),
(179, 'PK', 'PAK', 586, 'PK', 'Pākistān', 'Pakistan', 'Islamabad', 803940, 184404791, 'AS', '.pk', 'PKR', '92', '#####', '^(d{5})$', 'ur-PK,en-PK,pa,sd,ps,brh', 'CN,AF,IR,IN', '', 0, NULL, NULL),
(180, 'PL', 'POL', 616, 'PL', 'Polska', 'Poland', 'Warsaw', 312685, 38500000, 'EU', '.pl', 'PLN', '48', '##-###', '^(d{5})$', 'pl', 'DE,LT,SK,CZ,BY,UA,RU', '', 0, NULL, NULL),
(181, 'PM', 'SPM', 666, 'SB', 'Saint Pierre and Miquelon', 'Saint Pierre and Miquelon', 'Saint-Pierre', 242, 7012, 'NA', '.pm', 'EUR', '508', '#####', '^(97500)$', 'fr-PM', '', '', 0, NULL, NULL),
(182, 'PN', 'PCN', 612, 'PC', 'Pitcairn', 'Pitcairn', 'Adamstown', 47, 46, 'OC', '.pn', 'NZD', '870', '', '', 'en-PN', '', '', 0, NULL, NULL),
(183, 'PR', 'PRI', 630, 'RQ', 'Puerto Rico', 'Puerto Rico', 'San Juan', 9104, 3916632, 'NA', '.pr', 'USD', '+1-787/1-939', '#####-####', '^(d{9})$', 'en-PR,es-PR', '', '', 0, NULL, NULL),
(184, 'PS', 'PSE', 275, 'WE', 'Filasṭīn', 'Palestinian Territory', 'East Jerusalem', 5970, 3800000, 'AS', '.ps', 'ILS', '970', '', '', 'ar-PS', 'JO,IL,EG', '', 0, NULL, NULL),
(185, 'PT', 'PRT', 620, 'PO', 'Portugal', 'Portugal', 'Lisbon', 92391, 10676000, 'EU', '.pt', 'EUR', '351', '####-###', '^(d{7})$', 'pt-PT,mwl', 'ES', '', 0, NULL, NULL),
(186, 'PW', 'PLW', 585, 'PS', 'Palau', 'Palau', 'Melekeok', 458, 19907, 'OC', '.pw', 'USD', '680', '96940', '^(96940)$', 'pau,sov,en-PW,tox,ja,fil,zh', '', '', 0, NULL, NULL),
(187, 'PY', 'PRY', 600, 'PA', 'Paraguay', 'Paraguay', 'Asuncion', 406750, 6375830, 'SA', '.py', 'PYG', '595', '####', '^(d{4})$', 'es-PY,gn', 'BO,BR,AR', '', 0, NULL, NULL),
(188, 'QA', 'QAT', 634, 'QA', 'Qaṭar', 'Qatar', 'Doha', 11437, 840926, 'AS', '.qa', 'QAR', '974', '', '', 'ar-QA,es', 'SA', '', 0, NULL, NULL),
(189, 'RE', 'REU', 638, 'RE', 'Réunion', 'Reunion', 'Saint-Denis', 2517, 776948, 'AF', '.re', 'EUR', '262', '#####', '^((97|98)(4|7|8)d{2})$', 'fr-RE', '', '', 0, NULL, NULL),
(190, 'RO', 'ROU', 642, 'RO', 'România', 'Romania', 'Bucharest', 237500, 21959278, 'EU', '.ro', 'RON', '40', '######', '^(d{6})$', 'ro,hu,rom', 'MD,HU,UA,BG,RS', '', 0, NULL, NULL),
(191, 'RS', 'SRB', 688, 'RI', 'Srbija', 'Serbia', 'Belgrade', 88361, 7344847, 'EU', '.rs', 'RSD', '381', '######', '^(d{6})$', 'sr,hu,bs,rom', 'AL,HU,MK,RO,HR,BA,BG,ME,XK', '', 0, NULL, NULL),
(192, 'RU', 'RUS', 643, 'RS', 'Rossija', 'Russia', 'Moscow', 17100000, 140702000, 'EU', '.ru', 'RUB', '7', '######', '^(d{6})$', 'ru,tt,xal,cau,ady,kv,ce,tyv,cv,udm,tut,mns,bua,myv', 'GE,CN,BY,UA,KZ,LV,PL,EE,LT,FI,MN,NO,AZ,KP', '', 0, NULL, NULL),
(193, 'RW', 'RWA', 646, 'RW', 'Rwanda', 'Rwanda', 'Kigali', 26338, 11055976, 'AF', '.rw', 'RWF', '250', '', '', 'rw,en-RW,fr-RW,sw', 'TZ,CD,BI,UG', '', 0, NULL, NULL),
(194, 'SA', 'SAU', 682, 'SA', 'as-Saʿūdīyâ', 'Saudi Arabia', 'Riyadh', 1960582, 25731776, 'AS', '.sa', 'SAR', '966', '#####', '^(d{5})$', 'ar-SA', 'QA,OM,IQ,YE,JO,AE,KW', '', 0, NULL, NULL),
(195, 'SB', 'SLB', 90, 'BP', 'Solomon Islands', 'Solomon Islands', 'Honiara', 28450, 559198, 'OC', '.sb', 'SBD', '677', '', '', 'en-SB,tpi', '', '', 0, NULL, NULL),
(196, 'SC', 'SYC', 690, 'SE', 'Seychelles', 'Seychelles', 'Victoria', 455, 88340, 'AF', '.sc', 'SCR', '248', '', '', 'en-SC,fr-SC', '', '', 0, NULL, NULL),
(197, 'SD', 'SDN', 729, 'SU', 'Sudan', 'Sudan', 'Khartoum', 1861484, 35000000, 'AF', '.sd', 'SDG', '249', '#####', '^(d{5})$', 'ar-SD,en,fia', 'SS,TD,EG,ET,ER,LY,CF', '', 0, NULL, NULL),
(198, 'SE', 'SWE', 752, 'SW', 'Sverige', 'Sweden', 'Stockholm', 449964, 9555893, 'EU', '.se', 'SEK', '46', '### ##', '^(?:SE)*(d{5})$', 'sv-SE,se,sma,fi-SE', 'NO,FI', '', 0, NULL, NULL),
(199, 'SG', 'SGP', 702, 'SN', 'xīnjiāpō', 'Singapore', 'Singapur', 693, 4701069, 'AS', '.sg', 'SGD', '65', '######', '^(d{6})$', 'cmn,en-SG,ms-SG,ta-SG,zh-SG', '', '', 0, NULL, NULL),
(200, 'SH', 'SHN', 654, 'SH', 'Saint Helena', 'Saint Helena', 'Jamestown', 410, 7460, 'AF', '.sh', 'SHP', '290', 'STHL 1ZZ', '^(STHL1ZZ)$', 'en-SH', '', '', 0, NULL, NULL),
(201, 'SI', 'SVN', 705, 'SI', 'Slovenija', 'Slovenia', 'Ljubljana', 20273, 2007000, 'EU', '.si', 'EUR', '386', '####', '^(?:SI)*(d{4})$', 'sl,sh', 'HU,IT,HR,AT', '', 0, NULL, NULL),
(202, 'SJ', 'SJM', 744, 'SV', 'Svalbard and Jan Mayen', 'Svalbard and Jan Mayen', 'Longyearbyen', 62049, 2550, 'EU', '.sj', 'NOK', '47', '', '', 'no,ru', '', '', 0, NULL, NULL),
(203, 'SK', 'SVK', 703, 'LO', 'Slovensko', 'Slovakia', 'Bratislava', 48845, 5455000, 'EU', '.sk', 'EUR', '421', '### ##', '^(d{5})$', 'sk,hu', 'PL,HU,CZ,UA,AT', '', 0, NULL, NULL),
(204, 'SL', 'SLE', 694, 'SL', 'Sierra Leone', 'Sierra Leone', 'Freetown', 71740, 5245695, 'AF', '.sl', 'SLL', '232', '', '', 'en-SL,men,tem', 'LR,GN', '', 0, NULL, NULL),
(205, 'SM', 'SMR', 674, 'SM', 'San Marino', 'San Marino', 'San Marino', 61, 31477, 'EU', '.sm', 'EUR', '378', '4789#', '^(4789d)$', 'it-SM', 'IT', '', 0, NULL, NULL),
(206, 'SN', 'SEN', 686, 'SG', 'Sénégal', 'Senegal', 'Dakar', 196190, 12323252, 'AF', '.sn', 'XOF', '221', '#####', '^(d{5})$', 'fr-SN,wo,fuc,mnk', 'GN,MR,GW,GM,ML', '', 0, NULL, NULL),
(207, 'SO', 'SOM', 706, 'SO', 'Soomaaliya', 'Somalia', 'Mogadishu', 637657, 10112453, 'AF', '.so', 'SOS', '252', '@@  #####', '^([A-Z]{2}d{5})$', 'so-SO,ar-SO,it,en-SO', 'ET,KE,DJ', '', 0, NULL, NULL),
(208, 'SR', 'SUR', 740, 'NS', 'Suriname', 'Suriname', 'Paramaribo', 163270, 492829, 'SA', '.sr', 'SRD', '597', '', '', 'nl-SR,en,srn,hns,jv', 'GY,BR,GF', '', 0, NULL, NULL),
(209, 'SS', 'SSD', 728, 'OD', 'South Sudan', 'South Sudan', 'Juba', 644329, 8260490, 'AF', '', 'SSP', '211', '', '', 'en', 'CD,CF,ET,KE,SD,UG,', '', 0, NULL, NULL),
(210, 'ST', 'STP', 678, 'TP', 'São Tomé e Príncipe', 'Sao Tome and Principe', 'Sao Tome', 1001, 175808, 'AF', '.st', 'STD', '239', '', '', 'pt-ST', '', '', 0, NULL, NULL),
(211, 'SV', 'SLV', 222, 'ES', 'El Salvador', 'El Salvador', 'San Salvador', 21040, 6052064, 'NA', '.sv', 'USD', '503', 'CP ####', '^(?:CP)*(d{4})$', 'es-SV', 'GT,HN', '', 0, NULL, NULL),
(212, 'SX', 'SXM', 534, 'NN', 'Sint Maarten', 'Sint Maarten', 'Philipsburg', 21, 37429, 'NA', '.sx', 'ANG', '599', '', '', 'nl,en', 'MF', '', 0, NULL, NULL),
(213, 'SY', 'SYR', 760, 'SY', 'Sūrīyâ', 'Syria', 'Damascus', 185180, 22198110, 'AS', '.sy', 'SYP', '963', '', '', 'ar-SY,ku,hy,arc,fr,en', 'IQ,JO,IL,TR,LB', '', 0, NULL, NULL),
(214, 'SZ', 'SWZ', 748, 'WZ', 'Swaziland', 'Swaziland', 'Mbabane', 17363, 1354051, 'AF', '.sz', 'SZL', '268', '@###', '^([A-Z]d{3})$', 'en-SZ,ss-SZ', 'ZA,MZ', '', 0, NULL, NULL),
(215, 'TC', 'TCA', 796, 'TK', 'Turks and Caicos Islands', 'Turks and Caicos Islands', 'Cockburn Town', 430, 20556, 'NA', '.tc', 'USD', '+1-649', 'TKCA 1ZZ', '^(TKCA 1ZZ)$', 'en-TC', '', '', 0, NULL, NULL),
(216, 'TD', 'TCD', 148, 'CD', 'Tchad', 'Chad', 'N\'Djamena', 1284000, 10543464, 'AF', '.td', 'XAF', '235', '', '', 'fr-TD,ar-TD,sre', 'NE,LY,CF,SD,CM,NG', '', 0, NULL, NULL),
(217, 'TF', 'ATF', 260, 'FS', 'French Southern Territories', 'French Southern Territories', 'Port-aux-Francais', 7829, 140, 'AN', '.tf', 'EUR', '', '', '', 'fr', '', '', 0, NULL, NULL),
(218, 'TG', 'TGO', 768, 'TO', 'Togo', 'Togo', 'Lome', 56785, 6587239, 'AF', '.tg', 'XOF', '228', '', '', 'fr-TG,ee,hna,kbp,dag,ha', 'BJ,GH,BF', '', 0, NULL, NULL),
(219, 'TH', 'THA', 764, 'TH', 'Prathēt tai', 'Thailand', 'Bangkok', 514000, 67089500, 'AS', '.th', 'THB', '66', '#####', '^(d{5})$', 'th,en', 'LA,MM,KH,MY', '', 0, NULL, NULL),
(220, 'TJ', 'TJK', 762, 'TI', 'Tojikiston', 'Tajikistan', 'Dushanbe', 143100, 7487489, 'AS', '.tj', 'TJS', '992', '######', '^(d{6})$', 'tg,ru', 'CN,AF,KG,UZ', '', 0, NULL, NULL),
(221, 'TK', 'TKL', 772, 'TL', 'Tokelau', 'Tokelau', '', 10, 1466, 'OC', '.tk', 'NZD', '690', '', '', 'tkl,en-TK', '', '', 0, NULL, NULL),
(222, 'TL', 'TLS', 626, 'TT', 'Timór Lorosa\'e', 'East Timor', 'Dili', 15007, 1154625, 'OC', '.tl', 'USD', '670', '', '', 'tet,pt-TL,id,en', 'ID', '', 0, NULL, NULL),
(223, 'TM', 'TKM', 795, 'TX', 'Turkmenistan', 'Turkmenistan', 'Ashgabat', 488100, 4940916, 'AS', '.tm', 'TMT', '993', '######', '^(d{6})$', 'tk,ru,uz', 'AF,IR,UZ,KZ', '', 0, NULL, NULL),
(224, 'TN', 'TUN', 788, 'TS', 'Tunisie', 'Tunisia', 'Tunis', 163610, 10589025, 'AF', '.tn', 'TND', '216', '####', '^(d{4})$', 'ar-TN,fr', 'DZ,LY', '', 0, NULL, NULL),
(225, 'TO', 'TON', 776, 'TN', 'Tonga', 'Tonga', 'Nuku\'alofa', 748, 122580, 'OC', '.to', 'TOP', '676', '', '', 'to,en-TO', '', '', 0, NULL, NULL),
(226, 'TR', 'TUR', 792, 'TU', 'Türkiye', 'Turkey', 'Ankara', 780580, 77804122, 'AS', '.tr', 'TRY', '90', '#####', '^(d{5})$', 'tr-TR,ku,diq,az,av', 'SY,GE,IQ,IR,GR,AM,AZ,BG', '', 0, NULL, NULL),
(227, 'TT', 'TTO', 780, 'TD', 'Trinidad and Tobago', 'Trinidad and Tobago', 'Port of Spain', 5128, 1228691, 'NA', '.tt', 'TTD', '+1-868', '', '', 'en-TT,hns,fr,es,zh', '', '', 0, NULL, NULL),
(228, 'TV', 'TUV', 798, 'TV', 'Tuvalu', 'Tuvalu', 'Funafuti', 26, 10472, 'OC', '.tv', 'AUD', '688', '', '', 'tvl,en,sm,gil', '', '', 0, NULL, NULL),
(229, 'TW', 'TWN', 158, 'TW', 'T\'ai2-wan1', 'Taiwan', 'Taipei', 35980, 22894384, 'AS', '.tw', 'TWD', '886', '#####', '^(d{5})$', 'zh-TW,zh,nan,hak', '', '', 0, NULL, NULL),
(230, 'TZ', 'TZA', 834, 'TZ', 'Tanzania', 'Tanzania', 'Dodoma', 945087, 41892895, 'AF', '.tz', 'TZS', '255', '', '', 'sw-TZ,en,ar', 'MZ,KE,CD,RW,ZM,BI,UG,MW', '', 0, NULL, NULL),
(231, 'UA', 'UKR', 804, 'UP', 'Ukrajina', 'Ukraine', 'Kiev', 603700, 45415596, 'EU', '.ua', 'UAH', '380', '#####', '^(d{5})$', 'uk,ru-UA,rom,pl,hu', 'PL,MD,HU,SK,BY,RO,RU', '', 0, NULL, NULL),
(232, 'UG', 'UGA', 800, 'UG', 'Uganda', 'Uganda', 'Kampala', 236040, 33398682, 'AF', '.ug', 'UGX', '256', '', '', 'en-UG,lg,sw,ar', 'TZ,KE,SS,CD,RW', '', 0, NULL, NULL),
(233, 'UK', 'GBR', 826, 'UK', 'United Kingdom', 'United Kingdom', 'London', 244820, 62348447, 'EU', '.uk', 'GBP', '44', '@# #@@|@## #@@|@@# #@@|@@## #@@|@#@ #@@|@@#@ #@@|G', '^(([A-Z]d{2}[A-Z]{2})|([A-Z]d{3}[A-Z]{2})|([A-Z]{2}d{2}[A-Z]{2})|([A-Z]{2}d{3}[A-Z]{2})|([A-Z]d[A-Z]d[A-Z]{2})|([A-Z]{2}d[A-Z]d[A-Z]{2})|(GIR0AA))$', 'en-GB,cy-GB,gd', 'IE', '', 0, NULL, NULL),
(234, 'UM', 'UMI', 581, '', 'United States Minor Outlying Islands', 'United States Minor Outlying Islands', '', 0, 0, 'OC', '.um', 'USD', '1', '', '', 'en-UM', '', '', 0, NULL, NULL),
(235, 'US', 'USA', 840, 'US', 'USA', 'United States', 'Washington', 9629091, 310232863, 'NA', '.us', 'USD', '1', '#####-####', '^d{5}(-d{4})?$', 'en-US,es-US,haw,fr', 'CA,MX,CU', '', 0, NULL, NULL),
(236, 'UY', 'URY', 858, 'UY', 'Uruguay', 'Uruguay', 'Montevideo', 176220, 3477000, 'SA', '.uy', 'UYU', '598', '#####', '^(d{5})$', 'es-UY', 'BR,AR', '', 0, NULL, NULL),
(237, 'UZ', 'UZB', 860, 'UZ', 'O\'zbekiston', 'Uzbekistan', 'Tashkent', 447400, 27865738, 'AS', '.uz', 'UZS', '998', '######', '^(d{6})$', 'uz,ru,tg', 'TM,AF,KG,TJ,KZ', '', 0, NULL, NULL),
(238, 'VA', 'VAT', 336, 'VT', 'Vaticanum', 'Vatican', 'Vatican City', 0, 921, 'EU', '.va', 'EUR', '379', '#####', '^(d{5})$', 'la,it,fr', 'IT', '', 0, NULL, NULL),
(239, 'VC', 'VCT', 670, 'VC', 'Saint Vincent and the Grenadines', 'Saint Vincent and the Grenadines', 'Kingstown', 389, 104217, 'NA', '.vc', 'XCD', '+1-784', '', '', 'en-VC,fr', '', '', 0, NULL, NULL),
(240, 'VE', 'VEN', 862, 'VE', 'Venezuela', 'Venezuela', 'Caracas', 912050, 27223228, 'SA', '.ve', 'VEF', '58', '####', '^(d{4})$', 'es-VE', 'GY,BR,CO', '', 0, NULL, NULL),
(241, 'VG', 'VGB', 92, 'VI', 'British Virgin Islands', 'British Virgin Islands', 'Road Town', 153, 21730, 'NA', '.vg', 'USD', '+1-284', '', '', 'en-VG', '', '', 0, NULL, NULL),
(242, 'VI', 'VIR', 850, 'VQ', 'U.S. Virgin Islands', 'U.S. Virgin Islands', 'Charlotte Amalie', 352, 108708, 'NA', '.vi', 'USD', '+1-340', '#####-####', '^d{5}(-d{4})?$', 'en-VI', '', '', 0, NULL, NULL),
(243, 'VN', 'VNM', 704, 'VM', 'Việt Nam', 'Vietnam', 'Hanoi', 329560, 89571130, 'AS', '.vn', 'VND', '84', '######', '^(d{6})$', 'vi,en,fr,zh,km', 'CN,LA,KH', '', 0, NULL, NULL),
(244, 'VU', 'VUT', 548, 'NH', 'Vanuatu', 'Vanuatu', 'Port Vila', 12200, 221552, 'OC', '.vu', 'VUV', '678', '', '', 'bi,en-VU,fr-VU', '', '', 0, NULL, NULL),
(245, 'WF', 'WLF', 876, 'WF', 'Wallis and Futuna', 'Wallis and Futuna', 'Mata Utu', 274, 16025, 'OC', '.wf', 'XPF', '681', '#####', '^(986d{2})$', 'wls,fud,fr-WF', '', '', 0, NULL, NULL),
(246, 'WS', 'WSM', 882, 'WS', 'Samoa', 'Samoa', 'Apia', 2944, 192001, 'OC', '.ws', 'WST', '685', '', '', 'sm,en-WS', '', '', 0, NULL, NULL),
(247, 'XK', 'XKX', 0, 'KV', 'Kosovo', 'Kosovo', 'Pristina', 10908, 1800000, 'EU', '', 'EUR', '', '', '', 'sq,sr', 'RS,AL,MK,ME', '', 0, NULL, NULL),
(248, 'YE', 'YEM', 887, 'YM', 'al-Yaman', 'Yemen', 'Sanaa', 527970, 23495361, 'AS', '.ye', 'YER', '967', '', '', 'ar-YE', 'SA,OM', '', 0, NULL, NULL),
(249, 'YT', 'MYT', 175, 'MF', 'Mayotte', 'Mayotte', 'Mamoudzou', 374, 159042, 'AF', '.yt', 'EUR', '262', '#####', '^(d{5})$', 'fr-YT', '', '', 0, NULL, NULL),
(250, 'ZA', 'ZAF', 710, 'SF', 'South Africa', 'South Africa', 'Pretoria', 1219912, 49000000, 'AF', '.za', 'ZAR', '27', '####', '^(d{4})$', 'zu,xh,af,nso,en-ZA,tn,st,ts,ss,ve,nr', 'ZW,SZ,MZ,BW,NA,LS', '', 0, NULL, NULL),
(251, 'ZM', 'ZMB', 894, 'ZA', 'Zambia', 'Zambia', 'Lusaka', 752614, 13460305, 'AF', '.zm', 'ZMW', '260', '#####', '^(d{5})$', 'en-ZM,bem,loz,lun,lue,ny,toi', 'ZW,TZ,MZ,CD,NA,MW,AO', '', 0, NULL, NULL),
(252, 'ZW', 'ZWE', 716, 'ZI', 'Zimbabwe', 'Zimbabwe', 'Harare', 390580, 11651858, 'AF', '.zw', 'ZWL', '263', '', '', 'en-ZW,sn,nr,nd', 'ZA,MZ,BW,ZM', '', 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `JWcurrencies`
--

CREATE TABLE `JWcurrencies` (
  `id` int UNSIGNED NOT NULL,
  `code` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `html_entity` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT 'From Github : An array of currency symbols as HTML entities',
  `font_arial` varchar(5) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `font_code2000` varchar(5) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `unicode_decimal` varchar(5) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `unicode_hex` varchar(5) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `in_left` tinyint(1) DEFAULT '0',
  `decimal_places` int UNSIGNED DEFAULT '2' COMMENT 'Currency Decimal Places - ISO 4217',
  `decimal_separator` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT '.',
  `thousand_separator` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT ',',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWcurrencies`
--

INSERT INTO `JWcurrencies` (`id`, `code`, `name`, `html_entity`, `font_arial`, `font_code2000`, `unicode_decimal`, `unicode_hex`, `in_left`, `decimal_places`, `decimal_separator`, `thousand_separator`, `created_at`, `updated_at`) VALUES
(1, 'AED', 'United Arab Emirates Dirham', '&#1583;.&#1573;', 'د.إ', 'د.إ', NULL, NULL, 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(2, 'AFN', 'Afghanistan Afghani', '&#65;&#102;', '؋', '؋', '1547', '60b', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(3, 'ALL', 'Albania Lek', '&#76;&#101;&#107;', 'Lek', 'Lek', '76, 1', '4c, 6', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(4, 'AMD', 'Armenia Dram', '', NULL, NULL, NULL, NULL, 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(5, 'ANG', 'Netherlands Antilles Guilder', '&#402;', 'ƒ', 'ƒ', '402', '192', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(6, 'AOA', 'Angola Kwanza', '&#75;&#122;', 'Kz', 'Kz', NULL, NULL, 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(7, 'ARS', 'Argentina Peso', '&#36;', '$', '$', '36', '24', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(8, 'AUD', 'Australia Dollar', '&#36;', '$', '$', '36', '24', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(9, 'AWG', 'Aruba Guilder', '&#402;', 'ƒ', 'ƒ', '402', '192', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(10, 'AZN', 'Azerbaijan New Manat', '&#1084;&#1072;&#1085;', 'ман', 'ман', '1084,', '43c, ', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(11, 'BAM', 'Bosnia and Herzegovina Convertible Marka', '&#75;&#77;', 'KM', 'KM', '75, 7', '4b, 4', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(12, 'BBD', 'Barbados Dollar', '&#36;', '$', '$', '36', '24', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(13, 'BDT', 'Bangladesh Taka', '&#2547;', '৳', '৳', NULL, NULL, 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(14, 'BGN', 'Bulgaria Lev', '&#1083;&#1074;', 'лв', 'лв', '1083,', '43b, ', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(15, 'BHD', 'Bahrain Dinar', '.&#1583;.&#1576;', NULL, NULL, NULL, NULL, 0, 3, '.', ',', NULL, '2016-04-03 12:35:01'),
(16, 'BIF', 'Burundi Franc', '&#70;&#66;&#117;', 'FBu', 'FBu', NULL, NULL, 0, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(17, 'BMD', 'Bermuda Dollar', '&#36;', '$', '$', '36', '24', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(18, 'BND', 'Brunei Darussalam Dollar', '&#36;', '$', '$', '36', '24', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(19, 'BOB', 'Bolivia Boliviano', '&#36;&#98;', '$b', '$b', '36, 9', '24, 6', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(20, 'BRL', 'Brazil Real', '&#82;&#36;', 'R$', 'R$', '82, 3', '52, 2', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(21, 'BSD', 'Bahamas Dollar', '&#36;', '$', '$', '36', '24', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(22, 'BTN', 'Bhutan Ngultrum', '&#78;&#117;&#46;', NULL, NULL, NULL, NULL, 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(23, 'BWP', 'Botswana Pula', '&#80;', 'P', 'P', '80', '50', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(24, 'BYR', 'Belarus Ruble', '&#112;&#46;', 'p.', 'p.', '112, ', '70, 2', 0, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(25, 'BZD', 'Belize Dollar', '&#66;&#90;&#36;', 'BZ$', 'BZ$', '66, 9', '42, 5', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(26, 'CAD', 'Canada Dollar', '&#36;', '$', '$', '36', '24', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(27, 'CDF', 'Congo/Kinshasa Franc', '&#70;&#67;', 'Fr', 'Fr', NULL, NULL, 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(28, 'CHF', 'Switzerland Franc', '', 'Fr', 'Fr', '67, 7', '43, 4', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(29, 'CLP', 'Chile Peso', '&#36;', '$', '$', '36', '24', 0, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(30, 'CNY', 'China Yuan Renminbi', '&#165;', '¥', '¥', '165', 'a5', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(31, 'COP', 'Colombia Peso', '&#36;', '$', '$', '36', '24', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(32, 'CRC', 'Costa Rica Colon', '&#8353;', '₡', '₡', '8353', '20a1', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(33, 'CUC', 'Cuba Convertible Peso', NULL, NULL, NULL, NULL, NULL, 0, 2, '.', ',', NULL, NULL),
(34, 'CUP', 'Cuba Peso', '&#8396;', '₱', '₱', '8369', '20b1', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(35, 'CVE', 'Cape Verde Escudo', '&#x24;', '$', '$', NULL, NULL, 1, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(36, 'CZK', 'Czech Republic Koruna', '&#75;&#269;', 'Kč', 'Kč', '75, 2', '4b, 1', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(37, 'DJF', 'Djibouti Franc', '&#70;&#100;&#106;', 'Fr', 'Fr', NULL, NULL, 0, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(38, 'DKK', 'Denmark Krone', '&#107;&#114;', 'kr', 'kr', '107, ', '6b, 7', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(39, 'DOP', 'Dominican Republic Peso', '&#82;&#68;&#36;', 'RD$', 'RD$', '82, 6', '52, 4', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(40, 'DZD', 'Algeria Dinar', '&#1583;&#1580;', 'DA', 'DA', NULL, NULL, 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(41, 'EEK', 'Estonia Kroon', NULL, 'kr', 'kr', '107, ', '6b, 7', 0, 2, '.', ',', NULL, NULL),
(42, 'EGP', 'Egypt Pound', '&#163;', '£', '£', '163', 'a3', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(43, 'ERN', 'Eritrea Nakfa', '&#x4E;&#x66;&#x6B;', 'Nfk', 'Nfk', NULL, NULL, 0, 2, '.', ',', NULL, NULL),
(44, 'ETB', 'Ethiopia Birr', '&#66;&#114;', 'Br', 'Br', NULL, NULL, 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(45, 'EUR', 'Euro Member Countries', '€', '€', '€', '8364', '20ac', 0, 2, ',', ' ', NULL, '2017-02-10 06:27:28'),
(46, 'FJD', 'Fiji Dollar', '&#36;', '$', '$', '36', '24', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(47, 'FKP', 'Falkland Islands (Malvinas) Pound', '&#163;', '£', '£', '163', 'a3', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(48, 'GBP', 'United Kingdom Pound', '&#163;', '£', '£', '163', 'a3', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(49, 'GEL', 'Georgia Lari', '&#4314;', NULL, NULL, NULL, NULL, 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(50, 'GGP', 'Guernsey Pound', NULL, '£', '£', '163', 'a3', 0, 2, '.', ',', NULL, NULL),
(51, 'GHC', 'Ghana Cedi', '&#x47;&#x48;&#xA2;', 'GH¢', 'GH¢', '162', 'a2', 1, 2, '.', ',', NULL, NULL),
(52, 'GHS', 'Ghana Cedi', '&#x47;&#x48;&#xA2;', 'GH¢', 'GH¢', NULL, NULL, 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(53, 'GIP', 'Gibraltar Pound', '&#163;', '£', '£', '163', 'a3', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(54, 'GMD', 'Gambia Dalasi', '&#68;', 'D', 'D', NULL, NULL, 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(55, 'GNF', 'Guinea Franc', '&#70;&#71;', 'Fr', 'Fr', NULL, NULL, 0, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(56, 'GTQ', 'Guatemala Quetzal', '&#81;', 'Q', 'Q', '81', '51', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(57, 'GYD', 'Guyana Dollar', '&#36;', '$', '$', '36', '24', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(58, 'HKD', 'Hong Kong Dollar', '&#36;', '$', '$', '36', '24', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(59, 'HNL', 'Honduras Lempira', '&#76;', 'L', 'L', '76', '4c', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(60, 'HRK', 'Croatia Kuna', '&#107;&#110;', 'kn', 'kn', '107, ', '6b, 6', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(61, 'HTG', 'Haiti Gourde', '&#71;', NULL, NULL, NULL, NULL, 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(62, 'HUF', 'Hungary Forint', '&#70;&#116;', 'Ft', 'Ft', '70, 1', '46, 7', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(63, 'IDR', 'Indonesia Rupiah', '&#82;&#112;', 'Rp', 'Rp', '82, 1', '52, 7', 0, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(64, 'ILS', 'Israel Shekel', '&#8362;', '₪', '₪', '8362', '20aa', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(65, 'IMP', 'Isle of Man Pound', NULL, '£', '£', '163', 'a3', 0, 2, '.', ',', NULL, NULL),
(66, 'INR', 'India Rupee', '&#8377;', '₨', '₨', '', '', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(67, 'IQD', 'Iraq Dinar', '&#1593;.&#1583;', 'د.ع;', 'د.ع;', NULL, NULL, 0, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(68, 'IRR', 'Iran Rial', '&#65020;', '﷼', '﷼', '65020', 'fdfc', 0, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(69, 'ISK', 'Iceland Krona', '&#107;&#114;', 'kr', 'kr', '107, ', '6b, 7', 0, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(70, 'JEP', 'Jersey Pound', '&#163;', '£', '£', '163', 'a3', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(71, 'JMD', 'Jamaica Dollar', '&#74;&#36;', 'J$', 'J$', '74, 3', '4a, 2', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(72, 'JOD', 'Jordan Dinar', '&#74;&#68;', NULL, NULL, NULL, NULL, 0, 3, '.', ',', NULL, '2016-04-03 12:35:01'),
(73, 'JPY', 'Japan Yen', '&#165;', '¥', '¥', '165', 'a5', 0, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(74, 'KES', 'Kenya Shilling', '&#x4B;&#x53;&#x68;', 'KSh', 'KSh', NULL, NULL, 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(75, 'KGS', 'Kyrgyzstan Som', '&#1083;&#1074;', 'лв', 'лв', '1083,', '43b, ', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(76, 'KHR', 'Cambodia Riel', '&#6107;', '៛', '៛', '6107', '17db', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(77, 'KMF', 'Comoros Franc', '&#67;&#70;', 'Fr', 'Fr', NULL, NULL, 0, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(78, 'KPW', 'Korea (North) Won', '&#8361;', '₩', '₩', '8361', '20a9', 0, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(79, 'KRW', 'Korea (South) Won', '&#8361;', '₩', '₩', '8361', '20a9', 0, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(80, 'KWD', 'Kuwait Dinar', '&#1583;.&#1603;', 'د.ك', 'د.ك', NULL, NULL, 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(81, 'KYD', 'Cayman Islands Dollar', '&#36;', '$', '$', '36', '24', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(82, 'KZT', 'Kazakhstan Tenge', '&#1083;&#1074;', 'лв', 'лв', '1083,', '43b, ', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(83, 'LAK', 'Laos Kip', '&#8365;', '₭', '₭', '8365', '20ad', 0, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(84, 'LBP', 'Lebanon Pound', '&#163;', '£', '£', '163', 'a3', 0, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(85, 'LKR', 'Sri Lanka Rupee', '&#8360;', '₨', '₨', '8360', '20a8', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(86, 'LRD', 'Liberia Dollar', '&#36;', '$', '$', '36', '24', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(87, 'LSL', 'Lesotho Loti', '&#76;', 'M', 'M', NULL, NULL, 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(88, 'LTL', 'Lithuania Litas', '&#76;&#116;', 'Lt', 'Lt', '76, 1', '4c, 7', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(89, 'LVL', 'Latvia Lat', '&#76;&#115;', 'Ls', 'Ls', '76, 1', '4c, 7', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(90, 'LYD', 'Libya Dinar', '&#1604;.&#1583;', 'DL', 'DL', NULL, NULL, 0, 3, '.', ',', NULL, '2016-04-03 12:35:01'),
(91, 'MAD', 'Morocco Dirham', '&#1583;.&#1605;.', 'Dhs', 'Dhs', NULL, NULL, 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(92, 'MDL', 'Moldova Leu', '&#76;', NULL, NULL, NULL, NULL, 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(93, 'MGA', 'Madagascar Ariary', '&#65;&#114;', 'Ar', 'Ar', NULL, NULL, 0, 5, '.', ',', NULL, '2016-04-03 12:35:01'),
(94, 'MKD', 'Macedonia Denar', '&#1076;&#1077;&#1085;', 'ден', 'ден', '1076,', '434, ', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(95, 'MMK', 'Myanmar (Burma) Kyat', '&#75;', NULL, NULL, NULL, NULL, 0, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(96, 'MNT', 'Mongolia Tughrik', '&#8366;', '₮', '₮', '8366', '20ae', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(97, 'MOP', 'Macau Pataca', '&#77;&#79;&#80;&#36;', NULL, NULL, NULL, NULL, 0, 1, '.', ',', NULL, '2016-04-03 12:35:01'),
(98, 'MRO', 'Mauritania Ouguiya', '&#85;&#77;', 'UM', 'UM', NULL, NULL, 0, 5, '.', ',', NULL, '2016-04-03 12:35:01'),
(99, 'MUR', 'Mauritius Rupee', '&#8360;', '₨', '₨', '8360', '20a8', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(100, 'MVR', 'Maldives (Maldive Islands) Rufiyaa', '.&#1923;', NULL, NULL, NULL, NULL, 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(101, 'MWK', 'Malawi Kwacha', '&#77;&#75;', 'MK', 'MK', NULL, NULL, 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(102, 'MXN', 'Mexico Peso', '&#36;', '$', '$', '36', '24', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(103, 'MYR', 'Malaysia Ringgit', '&#82;&#77;', 'RM', 'RM', '82, 7', '52, 4', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(104, 'MZN', 'Mozambique Metical', '&#77;&#84;', 'MT', 'MT', '77, 8', '4d, 5', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(105, 'NAD', 'Namibia Dollar', '&#36;', '$', '$', '36', '24', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(106, 'NGN', 'Nigeria Naira', '&#8358;', '₦', '₦', '8358', '20a6', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(107, 'NIO', 'Nicaragua Cordoba', '&#67;&#36;', 'C$', 'C$', '67, 3', '43, 2', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(108, 'NOK', 'Norway Krone', '&#107;&#114;', 'kr', 'kr', '107, ', '6b, 7', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(109, 'NPR', 'Nepal Rupee', '&#8360;', '₨', '₨', '8360', '20a8', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(110, 'NZD', 'New Zealand Dollar', '&#36;', '$', '$', '36', '24', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(111, 'OMR', 'Oman Rial', '&#65020;', '﷼', '﷼', '65020', 'fdfc', 0, 3, '.', ',', NULL, '2016-04-03 12:35:01'),
(112, 'PAB', 'Panama Balboa', '&#66;&#47;&#46;', 'B/.', 'B/.', '66, 4', '42, 2', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(113, 'PEN', 'Peru Nuevo Sol', '&#83;&#47;&#46;', 'S/.', 'S/.', '83, 4', '53, 2', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(114, 'PGK', 'Papua New Guinea Kina', '&#75;', NULL, NULL, NULL, NULL, 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(115, 'PHP', 'Philippines Peso', '&#8369;', '₱', '₱', '8369', '20b1', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(116, 'PKR', 'Pakistan Rupee', '&#8360;', '₨', '₨', '8360', '20a8', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(117, 'PLN', 'Poland Zloty', '&#122;&#322;', 'zł', 'zł', '122, ', '7a, 1', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(118, 'PYG', 'Paraguay Guarani', '&#71;&#115;', 'Gs', 'Gs', '71, 1', '47, 7', 0, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(119, 'QAR', 'Qatar Riyal', '&#65020;', '﷼', '﷼', '65020', 'fdfc', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(120, 'RON', 'Romania New Leu', '&#108;&#101;&#105;', 'lei', 'lei', '108, ', '6c, 6', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(121, 'RSD', 'Serbia Dinar', '&#1044;&#1080;&#1085;&#46;', 'Дин.', 'Дин.', '1044,', '414, ', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(122, 'RUB', 'Russia Ruble', '&#1088;&#1091;&#1073;', 'руб', 'руб', '1088,', '440, ', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(123, 'RWF', 'Rwanda Franc', '&#1585;.&#1587;', 'FRw', 'FRw', NULL, NULL, 0, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(124, 'SAR', 'Saudi Arabia Riyal', '&#65020;', '﷼', '﷼', '65020', 'fdfc', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(125, 'SBD', 'Solomon Islands Dollar', '&#36;', '$', '$', '36', '24', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(126, 'SCR', 'Seychelles Rupee', '&#8360;', '₨', '₨', '8360', '20a8', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(127, 'SDG', 'Sudan Pound', '&#163;', 'DS', 'DS', NULL, NULL, 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(128, 'SEK', 'Sweden Krona', '&#107;&#114;', 'kr', 'kr', '107, ', '6b, 7', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(129, 'SGD', 'Singapore Dollar', '&#36;', '$', '$', '36', '24', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(130, 'SHP', 'Saint Helena Pound', '&#163;', '£', '£', '163', 'a3', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(131, 'SLL', 'Sierra Leone Leone', '&#76;&#101;', 'Le', 'Le', NULL, NULL, 1, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(132, 'SOS', 'Somalia Shilling', '&#83;', 'S', 'S', '83', '53', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(133, 'SPL', 'Seborga Luigino', NULL, NULL, NULL, NULL, NULL, 0, 2, '.', ',', NULL, NULL),
(134, 'SRD', 'Suriname Dollar', '&#36;', '$', '$', '36', '24', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(135, 'SSP', 'South Sudanese Pound', '&#xA3;', '£', '£', NULL, NULL, 0, 2, '.', ',', NULL, NULL),
(136, 'STD', 'São Tomé and Príncipe Dobra', '&#68;&#98;', 'Db', 'Db', NULL, NULL, 0, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(137, 'SVC', 'El Salvador Colon', '&#36;', '$', '$', '36', '24', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(138, 'SYP', 'Syria Pound', '&#163;', '£', '£', '163', 'a3', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(139, 'SZL', 'Swaziland Lilangeni', '&#76;', 'E', 'E', NULL, NULL, 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(140, 'THB', 'Thailand Baht', '&#3647;', '฿', '฿', '3647', 'e3f', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(141, 'TJS', 'Tajikistan Somoni', '&#84;&#74;&#83;', NULL, NULL, NULL, NULL, 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(142, 'TMT', 'Turkmenistan Manat', '&#109;', NULL, NULL, NULL, NULL, 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(143, 'TND', 'Tunisia Dinar', '&#1583;.&#1578;', 'DT', 'DT', NULL, NULL, 1, 3, '.', ',', NULL, '2016-04-03 12:35:01'),
(144, 'TOP', 'Tonga Pa\'anga', '&#84;&#36;', NULL, NULL, NULL, NULL, 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(145, 'TRL', 'Turkey Lira', NULL, '₤', '₤', '8356', '20a4', 1, 2, '.', ',', NULL, NULL),
(146, 'TRY', 'Turkey Lira', '&#x20BA;', '₺', '₺', '', '', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(147, 'TTD', 'Trinidad and Tobago Dollar', '&#36;', 'TT$', 'TT$', '84, 8', '54, 5', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(148, 'TVD', 'Tuvalu Dollar', NULL, '$', '$', '36', '24', 1, 2, '.', ',', NULL, NULL),
(149, 'TWD', 'Taiwan New Dollar', '&#78;&#84;&#36;', 'NT$', 'NT$', '78, 8', '4e, 5', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(150, 'TZS', 'Tanzania Shilling', '&#x54;&#x53;&#x68;', 'TSh', 'TSh', NULL, NULL, 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(151, 'UAH', 'Ukraine Hryvnia', '&#8372;', '₴', '₴', '8372', '20b4', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(152, 'UGX', 'Uganda Shilling', '&#85;&#83;&#104;', 'USh', 'USh', NULL, NULL, 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(153, 'USD', 'United States Dollar', '&#36;', '$', '$', '36', '24', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(154, 'UYU', 'Uruguay Peso', '&#36;&#85;', '$U', '$U', '36, 8', '24, 5', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(155, 'UZS', 'Uzbekistan Som', '&#1083;&#1074;', 'лв', 'лв', '1083,', '43b, ', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(156, 'VEF', 'Venezuela Bolivar', '&#66;&#115;', 'Bs', 'Bs', '66, 1', '42, 7', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(157, 'VND', 'Viet Nam Dong', '&#8363;', '₫', '₫', '8363', '20ab', 1, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(158, 'VUV', 'Vanuatu Vatu', '&#86;&#84;', NULL, NULL, NULL, NULL, 0, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(159, 'WST', 'Samoa Tala', '&#87;&#83;&#36;', NULL, NULL, NULL, NULL, 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(160, 'XAF', 'Communauté Financière Africaine (BEAC) CFA Franc B', '&#70;&#67;&#70;&#65;', 'F', 'F', NULL, NULL, 0, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(161, 'XCD', 'East Caribbean Dollar', '&#36;', '$', '$', '36', '24', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(162, 'XDR', 'International Monetary Fund (IMF) Special Drawing ', '', NULL, NULL, NULL, NULL, 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(163, 'XOF', 'Communauté Financière Africaine (BCEAO) Franc', '&#70;&#67;&#70;&#65;', 'F', 'F', NULL, NULL, 0, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(164, 'XPF', 'Comptoirs Français du Pacifique (CFP) Franc', '&#70;', 'F', 'F', NULL, NULL, 0, 0, '.', ',', NULL, '2016-04-03 12:35:01'),
(165, 'YER', 'Yemen Rial', '&#65020;', '﷼', '﷼', '65020', 'fdfc', 0, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(166, 'ZAR', 'South Africa Rand', '&#82;', 'R', 'R', '82', '52', 1, 2, '.', ',', NULL, '2016-04-03 12:35:01'),
(167, 'ZMW', 'Zambia Kwacha', NULL, 'ZK', 'ZK', NULL, NULL, 0, 2, '.', ',', NULL, NULL),
(168, 'ZWD', 'Zimbabwe Dollar', NULL, 'Z$', 'Z$', '90, 3', '5a, 2', 1, 2, '.', ',', NULL, NULL),
(169, 'ZWL', 'Zimbabwe Dollar', NULL, 'Z$', 'Z$', '90, 3', '5a, 2', 1, 2, '.', ',', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `JWgender`
--

CREATE TABLE `JWgender` (
  `id` int UNSIGNED NOT NULL,
  `translation_lang` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `translation_of` int UNSIGNED DEFAULT NULL,
  `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWgender`
--

INSERT INTO `JWgender` (`id`, `translation_lang`, `translation_of`, `name`) VALUES
(1, 'en', 1, 'Male'),
(2, 'en', 2, 'Female'),
(3, 'fr', 1, 'Monsieur'),
(4, 'fr', 2, 'Madame'),
(5, 'es', 1, 'Señor'),
(6, 'es', 2, 'Señora');

-- --------------------------------------------------------

--
-- Table structure for table `JWindustry_types`
--

CREATE TABLE `JWindustry_types` (
  `id` int NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `active` int NOT NULL DEFAULT '1'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `JWindustry_types`
--

INSERT INTO `JWindustry_types` (`id`, `name`, `active`) VALUES
(1, 'Administration', 1),
(2, 'Agriculture', 1),
(3, 'Aviation', 1),
(4, 'Advertising', 1),
(5, 'Art & Craft', 1),
(6, 'Banking', 1),
(7, 'Beauty & Wellness', 1),
(8, 'Call Centre & BPO', 1),
(9, 'Construction', 1),
(10, 'Consultancy', 1),
(11, 'Chemical', 1),
(12, 'Education', 1),
(13, 'Entertainment', 1),
(14, 'Fashion', 1),
(15, 'Finance & Accounting', 1),
(16, 'Food Manufacturing', 1),
(17, 'Hospitality', 1),
(18, 'Human Resources', 1),
(19, 'Insurance', 1),
(20, 'Law', 1),
(21, 'Mining', 1),
(22, 'Manufacturing', 1),
(23, 'Metal Fabrication', 1),
(24, 'Medical & Healthcare', 1),
(25, 'Media', 1),
(26, 'Marketing', 1),
(27, 'Printing & Publishing', 1),
(28, 'Public Administration', 1),
(29, 'Real Estate', 1),
(30, 'Retail', 1),
(31, 'Software ', 1),
(32, 'Sales', 1),
(33, 'Transportation', 1),
(34, 'Textile', 1),
(35, 'Tools & Hardware', 1),
(36, 'Telecom ', 1),
(37, 'Veterinary', 1),
(38, 'Wholesale & Distribution', 1),
(39, 'Automobile', 1),
(40, 'Multi Tasking', 1),
(41, 'Home Decor & Interior', 1),
(42, 'Healthcare', 1);

-- --------------------------------------------------------

--
-- Table structure for table `JWlanguages`
--

CREATE TABLE `JWlanguages` (
  `id` int UNSIGNED NOT NULL,
  `abbr` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `locale` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `native` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `flag` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `app_name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `script` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `russian_pluralization` tinyint UNSIGNED DEFAULT '0',
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `default` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWlanguages`
--

INSERT INTO `JWlanguages` (`id`, `abbr`, `locale`, `name`, `native`, `flag`, `app_name`, `script`, `russian_pluralization`, `active`, `default`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'en', 'en_US', 'English', 'English', NULL, 'english', 'Latn', 0, 1, 1, NULL, NULL, NULL),
(2, 'fr', 'fr_FR', 'French', 'Français', NULL, 'french', 'Latn', 0, 1, 0, NULL, NULL, NULL),
(3, 'es', 'es_ES', 'Spanish', 'Español', NULL, 'spanish', 'Latn', 0, 1, 0, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `JWmessages`
--

CREATE TABLE `JWmessages` (
  `id` int UNSIGNED NOT NULL,
  `ad_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `email` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `phone` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `message` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `filename` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT 'File attach (e.i. resume)',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `JWmigrations`
--

CREATE TABLE `JWmigrations` (
  `migration` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `JWotps`
--

CREATE TABLE `JWotps` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `otp` int NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `JWotps`
--

INSERT INTO `JWotps` (`id`, `user_id`, `otp`, `created_at`, `updated_at`) VALUES
(1, 109, 1820, '2024-08-07 04:54:20', '2024-08-24 04:23:11'),
(2, 197, 4460, '2024-10-06 23:16:20', '2024-10-11 04:26:59');

-- --------------------------------------------------------

--
-- Table structure for table `JWpackages`
--

CREATE TABLE `JWpackages` (
  `id` int UNSIGNED NOT NULL,
  `translation_lang` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `translation_of` int UNSIGNED DEFAULT NULL,
  `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT 'In country language',
  `short_name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT 'In country language',
  `ribbon` enum('red','orange','green') CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `has_badge` tinyint UNSIGNED DEFAULT '0',
  `price` decimal(10,2) UNSIGNED DEFAULT NULL,
  `currency_code` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `duration` int UNSIGNED DEFAULT '30' COMMENT 'In days',
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT 'In country language',
  `parent_id` int UNSIGNED DEFAULT NULL,
  `lft` int UNSIGNED DEFAULT NULL,
  `rgt` int UNSIGNED DEFAULT NULL,
  `depth` int UNSIGNED DEFAULT NULL,
  `active` tinyint UNSIGNED DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWpackages`
--

INSERT INTO `JWpackages` (`id`, `translation_lang`, `translation_of`, `name`, `short_name`, `ribbon`, `has_badge`, `price`, `currency_code`, `duration`, `description`, `parent_id`, `lft`, `rgt`, `depth`, `active`) VALUES
(1, 'en', 1, 'Regular List', 'FREE', NULL, 0, 0.00, 'USD', 7, 'Display ads during 7 days', 0, 2, 3, 1, 0),
(2, 'en', 2, 'Premium 30 days', 'Urgent', 'red', 0, 99.00, 'USD', 30, 'Display ads during 30 days', 0, 4, 5, 1, 0),
(3, 'en', 3, 'Premium 90 days', 'Premium', 'green', 1, 129.00, 'USD', 90, 'Display ads during 90 days', 0, 6, 7, 1, 0),
(4, 'fr', 1, 'Gratuit', 'FREE', NULL, 0, 0.00, 'USD', 7, 'Annonce diffusée durant 7 jours', 0, 2, 3, 1, 0),
(5, 'fr', 2, 'Premium 30 jours', 'Urgent', 'red', 0, 99.00, 'USD', 30, 'Annonce diffusée durant 30 jours', 0, 6, 7, 1, 0),
(6, 'fr', 3, 'Premium 90 jours', 'Premium', 'green', 1, 129.00, 'USD', 90, 'Annonce diffusée durant 90 jours', 0, 4, 5, 1, 0),
(7, 'es', 1, 'Regular List', 'FREE', NULL, 0, 0.00, 'USD', 7, 'Display ads during 7 days', 0, 2, 3, 1, 0),
(8, 'es', 2, 'Premium 30 days', 'Urgent', 'red', 0, 99.00, 'USD', 30, 'Display ads during 30 days', 0, 6, 7, 1, 0),
(9, 'es', 3, 'Premium 90 days', 'Premium', 'green', 1, 129.00, 'USD', 90, 'Display ads during 90 days', 0, 4, 5, 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `JWpages`
--

CREATE TABLE `JWpages` (
  `id` int UNSIGNED NOT NULL,
  `translation_lang` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `translation_of` int UNSIGNED DEFAULT NULL,
  `parent_id` int UNSIGNED DEFAULT NULL,
  `type` enum('standard','terms','privacy','tips') CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `slug` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `title` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `picture` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `content` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci,
  `lft` int UNSIGNED DEFAULT NULL,
  `rgt` int UNSIGNED DEFAULT NULL,
  `depth` int UNSIGNED DEFAULT NULL,
  `name_color` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `title_color` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `excluded_from_footer` tinyint UNSIGNED DEFAULT '0',
  `active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWpages`
--

INSERT INTO `JWpages` (`id`, `translation_lang`, `translation_of`, `parent_id`, `type`, `name`, `slug`, `title`, `picture`, `content`, `lft`, `rgt`, `depth`, `name_color`, `title_color`, `excluded_from_footer`, `active`, `created_at`, `updated_at`) VALUES
(1, 'en', 1, 0, 'terms', 'Terms', 'terms', 'Terms & Conditions', NULL, '<h4><b>Definitions</b></h4><p>Each of the terms mentioned below have in these Conditions of Sale LaraClassified Service (hereinafter the \"Conditions\") the following meanings:</p><ol><li>Announcement&nbsp;: refers to all the elements and data (visual, textual, sound, photographs, drawings), presented by an Advertiser editorial under his sole responsibility, in order to buy, rent or sell a product or service and broadcast on the Website and Mobile Site.</li><li>Advertiser&nbsp;: means any natural or legal person, a major, established in France, holds an account and having submitted an announcement, from it, on the Website. Any Advertiser must be connected to the Personal Account for deposit and or manage its ads. Ad first deposit automatically entails the establishment of a Personal Account to the Advertiser.</li><li>Personal Account&nbsp;: refers to the free space than any Advertiser must create and which it should connect from the Website to disseminate, manage and view its ads.</li><li>LaraClassified&nbsp;: means the company that publishes and operates the Website and Mobile Site {YourCompany}, registered at the Trade and Companies Register of Cotonou under the number {YourCompany Registration Number} whose registered office is at {YourCompany Address}.</li><li>Customer Service&nbsp;: LaraClassified means the department to which the Advertiser may obtain further information. This service can be contacted via email by clicking the link on the Website and Mobile Site.</li><li>LaraClassified Service&nbsp;: LaraClassified means the services made available to Users and Advertisers on the Website and Mobile Site.</li><li>Website&nbsp;: means the website operated by LaraClassified accessed mainly from the URL <a href=\"http://www.bedigit.com\">http://www.bedigit.com</a> and allowing Users and Advertisers to access the Service via internet LaraClassified.</li><li>Mobile Site&nbsp;: is the mobile site operated by LaraClassified accessible from the URL <a href=\"http://www.bedigit.com\">http://www.bedigit.com</a> and allowing Users and Advertisers to access via their mobile phone service {YourSiteName}.</li><li>User&nbsp;: any visitor with access to LaraClassified Service via the Website and Mobile Site and Consultant Service LaraClassified accessible from different media.</li></ol><h4><b>Subject</b></h4><p>These Terms and Conditions Of Use establish the contractual conditions applicable to any subscription by an Advertiser connected to its Personal Account from the Website and Mobile Site.<br></p><h4><b>Acceptance</b></h4><p>Any use of the website by an Advertiser is full acceptance of the current Terms.<br></p><h4><b>Responsibility</b></h4><p>Responsibility for LaraClassified can not be held liable for non-performance or improper performance of due control, either because of the Advertiser, or a case of major force.<br></p><h4><b>Modification of these terms</b></h4><p>LaraClassified reserves the right, at any time, to modify all or part of the Terms and Conditions.</p><p>Advertisers are advised to consult the Terms to be aware of the changes.</p><h4><b>Miscellaneous</b></h4><p>If part of the Terms should be illegal, invalid or unenforceable for any reason whatsoever, the provisions in question would be deemed unwritten, without questioning the validity of the remaining provisions will continue to apply between Advertisers and LaraClassified.</p><p>Any complaints should be addressed to Customer Service LaraClassified.</p>', 6, 7, 1, NULL, NULL, 0, 1, '2017-02-10 11:10:40', '2017-02-13 15:22:30'),
(2, 'fr', 1, 0, 'terms', 'CGU', 'cgu', 'Conditions d\'utilisation et de vente', NULL, '<p><b>Définitions</b><br></p><p>Chacun des termes mentionnés ci-dessous aura dans les présentes Conditions Générales d\'Utilisation et de Vente du Service LaraClassified (ci-après dénommées les « CGU/CGV ») la signification suivante :</p><ol><li>Annonce : désigne l\'ensemble des éléments et données (visuelles, textuelles, sonores, photographies, dessins), déposé par un Annonceur sous sa responsabilité éditoriale exclusive, en vue d\'acheter, de louer ou de vendre un bien ou un service et diffusé sur le Site Internet et le Site Mobile.</li><li>Annonceur : désigne toute personne physique ou morale, majeure, établie en États-Unis, titulaire d\'un Compte et ayant déposé une Annonce, à partir de celui-ci, sur le Site Internet. Tout Annonceur doit impérativement être connecté à son Compte Personnel pour déposer et gérer sa ou ses Annonces. Tout premier dépôt d’annonce entraîne automatiquement la création d’un Compte Personnel propre à l’Annonceur.</li><li>Compte Personnel : désigne l\'espace gratuit que tout Annonceur doit se créer et auquel il doit se connecter depuis le Site Internet, afin de diffuser, gérer et visualiser ses annonces.</li><li>LaraClassified : désigne la société qui édite et exploite le Site Internet et le Site Mobile {YourCompany}, immatriculée au registre du commerce et des sociétés de Cotonou sous le numéro {YourCompany Registration Number} dont le siège social est situé {YourCompany Address}.</li><li>Service client : désigne le service de LaraClassified auprès duquel l\'Annonceur peut obtenir toute information complémentaire. Ce service peut être contacté par e-mail en cliquant sur le lien présent sur le Site Internet et le Site Mobile.</li><li>Service LaraClassified : désigne les services LaraClassified mis à la disposition des Utilisateurs et des Annonceurs sur le Site Internet et le Site Mobile.</li><li>Site Internet : désigne le site internet exploité par LaraClassified accessible principalement depuis l\'URL <a href=\"http://www.bedigit.com\">http://www.bedigit.com</a> et permettant aux Utilisateurs et aux Annonceurs d\'accéder via internet au Service LaraClassified.</li><li>Site Mobile : désigne le site mobile exploité par LaraClassified accessible depuis l\'URL <a href=\"http://www.bedigit.com\">http://www.bedigit.com</a> et permettant aux Utilisateurs et aux Annonceurs d\'accéder via leur téléphone mobile au Service LaraClassified.</li><li>Utilisateur : désigne tout visiteur, ayant accès au Service LaraClassified via le Site Internet et le Site Mobile et consultant le Service LaraClassified accessible depuis les différents supports.</li></ol><p><b>Objet</b></p><p>Les présentes Conditions Générales d\'Utilisation et de Vente (CGU/GCV) établissent les conditions contractuelles applicables à toute souscription, par un Annonceur connecté à son Compte Personnel depuis le Site Internet et le Site Mobile.</p><p><b>Acceptation</b></p><p>Toute utilisation du site du Site par un Annonceur vaut acceptation pleine et entière des CGU/CGV en vigueur.</p><p><b>Responsabilité</b></p><p>La responsabilité de LaraClassified ne peut être engagée en cas d\'inexécution ou de mauvaise exécution de la commande due, soit du fait de l\'Annonceur, soit d\'un cas de force majeure.</p><p><b>Modification des Conditions</b></p><p>LaraClassified se réserve la possibilité, à tout moment, de modifier en tout ou partie les CGV.<br>Les Annonceurs sont invités à consulter régulièrement les CGV afin de prendre connaissance des changements apportés.</p><p><b>Dispositions Diverses</b></p><p>Si une partie des CGV devait s\'avérer illégale, invalide ou inapplicable, pour quelque raison que ce soit, les dispositions en question seraient réputées non écrites, sans remettre en cause la validité des autres dispositions qui continueront de s\'appliquer entre les Annonceurs et LaraClassified.</p><p>Toute réclamation doit être adressée au Service Client de LaraClassified.</p>', 6, 7, 1, NULL, NULL, 0, 1, '2017-02-10 11:10:40', '2017-02-13 15:22:30'),
(3, 'es', 1, 0, 'terms', 'Términos', 'terminos', 'Términos y Condiciones', NULL, '<h4 style=\"margin-left: 0px;\"><b>Definitions</b></h4><p>Each of the terms mentioned below have in these Conditions of Sale LaraClassified Service (hereinafter the \"Conditions\") the following meanings:</p><ol><li>Announcement&nbsp;: refers to all the elements and data (visual, textual, sound, photographs, drawings), presented by an Advertiser editorial under his sole responsibility, in order to buy, rent or sell a product or service and broadcast on the Website and Mobile Site.</li><li>Advertiser&nbsp;: means any natural or legal person, a major, established in France, holds an account and having submitted an announcement, from it, on the Website. Any Advertiser must be connected to the Personal Account for deposit and or manage its ads. Ad first deposit automatically entails the establishment of a Personal Account to the Advertiser.</li><li>Personal Account&nbsp;: refers to the free space than any Advertiser must create and which it should connect from the Website to disseminate, manage and view its ads.</li><li>LaraClassified&nbsp;: means the company that publishes and operates the Website and Mobile Site {YourCompany}, registered at the Trade and Companies Register of Cotonou under the number {YourCompany Registration Number} whose registered office is at {YourCompany Address}.</li><li>Customer Service&nbsp;: LaraClassified means the department to which the Advertiser may obtain further information. This service can be contacted via email by clicking the link on the Website and Mobile Site.</li><li>LaraClassified Service&nbsp;: LaraClassified means the services made available to Users and Advertisers on the Website and Mobile Site.</li><li>Website&nbsp;: means the website operated by LaraClassified accessed mainly from the URL&nbsp;<a href=\"http://www.bedigit.com/\">http://www.bedigit.com</a>&nbsp;and allowing Users and Advertisers to access the Service via internet LaraClassified.</li><li>Mobile Site&nbsp;: is the mobile site operated by LaraClassified accessible from the URL&nbsp;<a href=\"http://www.bedigit.com/\">http://www.bedigit.com</a>&nbsp;and allowing Users and Advertisers to access via their mobile phone service LaraClassified.</li><li>User&nbsp;: any visitor with access to LaraClassified Service via the Website and Mobile Site and Consultant Service LaraClassified accessible from different media.</li></ol><h4><b>Subject</b></h4><p>These Terms and Conditions Of Use establish the contractual conditions applicable to any subscription by an Advertiser connected to its Personal Account from the Website and Mobile Site.<br></p><h4><b>Acceptance</b></h4><p>Any use of the website by an Advertiser is full acceptance of the current Terms.<br></p><h4><b>Responsibility</b></h4><p>Responsibility for LaraClassified can not be held liable for non-performance or improper performance of due control, either because of the Advertiser, or a case of force majeure.<br></p><h4><b>Modification of these terms</b></h4><p>LaraClassified reserves the right, at any time, to modify all or part of the Terms and Conditions.</p><p>Advertisers are advised to consult the Terms to be aware of the changes.</p><h4><b>Miscellaneous</b></h4><p>If part of the Terms should be illegal, invalid or unenforceable for any reason whatsoever, the provisions in question would be deemed unwritten, without questioning the validity of the remaining provisions will continue to apply between Advertisers and LaraClassified.</p><p>Any complaints should be addressed to Customer Service LaraClassified.</p>', 6, 7, 1, NULL, NULL, 0, 1, '2017-02-10 11:10:40', '2017-02-13 15:22:30'),
(4, 'en', 4, 0, 'privacy', 'Privacy', 'privacy', 'Privacy', NULL, '<p>Your privacy is an important part of our relationship with you. Protecting your privacy is only part of our mission to provide a secure web environment. When using our site, including our services, your information will remain strictly confidential. Contributions made on our blog or on our forum are open to public view; so please do not post any personal information in your dealings with others. We accept no liability for those actions because it is your sole responsibility to adequate and safe post content on our site. We will not share, rent or share your information with third parties.</p><p>When you visit our site, we collect technical information about your computer and how you access our website and analyze this information such as Internet Protocol (IP) address of your computer, the operating system used by your computer, the browser (eg, Chrome, Firefox, Internet Explorer or other) your computer uses, the name of your Internet service provider (ISP), the Uniform Resource Locator (URL) of the website from which you come and the URL to which you go next and certain operating metrics such as the number of times you use our website. This general information can be used to help us better understand how our site is viewed and used. We may share this general information about our site with our business partners or the general public. For example, we may share the information on the number of daily unique visitors to our site with potential corporate partners or use them for advertising purposes. This information does contain any of your personal data that can be used to contact you or identify you.</p><p>When we place links or banners to other sites of our website, please note that we do not control this kind of content or practices or privacy policies of those sites. We do not endorse or assume no responsibility for the privacy policies or information collection practices of any other website other than managed sites LaraClassified.</p><p>We use the highest security standard available to protect your identifiable information in transit to us. All data stored on our servers are protected by a secure firewall for the unauthorized use or activity can not take place. Although we make every effort to protect your personal information against loss, misuse or alteration by third parties, you should be aware that there is always a risk that low-intentioned manage to find a way to thwart our security system or that Internet transmissions could be intercepted.</p><p>We reserve the right, without notice, to change, modify, add or remove portions of our Privacy Policy at any time and from time to time. These changes will be posted publicly on our website. When you visit our website, you accept all the terms of our privacy policy. Your continued use of this website constitutes your continued agreement to these terms. If you do not agree with the terms of our privacy policy, you should cease using our website.</p>', 8, 9, 1, NULL, NULL, 0, 1, '2017-02-10 11:28:37', '2017-02-12 20:24:52'),
(5, 'fr', 4, 0, 'privacy', 'Vie privée', 'vie-privee', 'Vie privée', NULL, '<p>Votre vie privée est une partie importante de notre relation avec vous. Protéger votre vie privée n’est qu’une partie de notre mission de vous fournir un environnement Web sécurisé. Lorsque vous utilisez notre site y compris nos prestations, vos informations resteront strictement confidentielles. Les contributions faites sur notre blog ou sur notre forum sont ouverts à l’affichage public; ainsi nous vous invitons à ne pas poster d’informations personnelles dans vos échanges avec d’autres utilisateurs. Nous déclinons toute responsabilité de ces actions car il est de votre seule responsabilité de poster des contenus appropriés et sûrs sur notre site. Nous n’allons pas partager, louer ou échanger vos informations avec des tiers.</p><p>Lorsque vous visitez notre site, nous collectons des informations techniques relatives à votre ordinateur et la manière dont vous accédez à notre site internet et analysons ces informations telles que l’adresse de Protocole Internet (IP) de votre ordinateur, le système d’exploitation utilisé par votre ordinateur, le navigateur (par exemple, Chrome, Firefox, Internet Explorer ou autre) que votre ordinateur utilise, le nom de votre fournisseur de services Internet (FAI), le Uniform Resource Locator (URL) du site Web à partir duquel vous venez et l’URL vers laquelle vous allez prochaine et certaines mesures d’exploitation tels que le nombre de fois que vous utilisez notre site Web. Ces informations générales peuvent être utilisées pour nous aider à mieux comprendre comment notre site est vu et utilisé. Nous pouvons partager ces informations générales sur notre site avec nos partenaires d’affaires ou le grand public. Par exemple, nous pouvons partager les informations sur le nombre de visiteurs uniques quotidien sur notre site avec des entreprises partenaires potentiels ou les utiliser à des fins publicitaires. Ces informations ne contiennent aucune de vos données personnelles qui peuvent être utilisées pour vous contacter ou vous identifier.</p><p>Quand nous plaçons des liens ou des bannières publicitaires vers d’autres sites de notre site Web, veuillez noter que nous ne contrôlons pas ce genre de contenu, ni les pratiques ou les politiques de vie privée de ces sites. Nous ne soutenons ni n’assumons responsable des politiques de confidentialité ou les pratiques de collecte de renseignements de tout autre site internet autre que les sites gérés par LaraClassified.</p><p>Nous utilisons la norme de sécurité la plus élevée disponible pour protéger vos informations identifiables qui transitent vers nous. Toutes les données stockées sur nos serveurs sont protégés par un pare-feu sécurisé pour que l’utilisation ou activité non autorisée ne puisse pas avoir lieu. Bien que nous ferons tous les efforts pour protéger vos renseignements personnels contre la perte, l’usage abusif ou la modification par des tiers, vous devez être conscient qu’il y a toujours un certain risque que des personnes peu intentionnées arrivent à trouver un moyen de contrecarrer notre système de sécurité ou que les transmissions sur Internet soient interceptées.</p><p>Nous nous réservons le droit, sans préavis, de changer, modifier, ajouter ou retirer des parties de notre politique de confidentialité à tout moment et de temps à autre. Ces changements seront affichés publiquement sur notre site. Lorsque vous visitez notre site, vous acceptez tous les termes de notre politique de confidentialité. Votre utilisation continue de notre site constitue la continuité de votre accord à ces termes. Si vous n’êtes pas d’accord avec les termes de notre politique de confidentialité, vous devez cesser d’utiliser notre site Web.</p>', 8, 9, 1, NULL, NULL, 0, 1, '2017-02-10 11:28:37', '2017-02-12 20:24:52'),
(6, 'es', 4, 0, 'privacy', 'Vida privada', 'vida-privada', 'Vida privada', NULL, '<p>Your privacy is an important part of our relationship with you. Protecting your privacy is only part of our mission to provide a secure web environment. When using our site, including our services, your information will remain strictly confidential. Contributions made on our blog or on our forum are open to public view; so please do not post any personal information in your dealings with others. We accept no liability for those actions because it is your sole responsibility to adequate and safe post content on our site. We will not share, rent or share your information with third parties.</p><p>When you visit our site, we collect technical information about your computer and how you access our website and analyze this information such as Internet Protocol (IP) address of your computer, the operating system used by your computer, the browser (eg, Chrome, Firefox, Internet Explorer or other) your computer uses, the name of your Internet service provider (ISP), the Uniform Resource Locator (URL) of the website from which you come and the URL to which you go next and certain operating metrics such as the number of times you use our website. This general information can be used to help us better understand how our site is viewed and used. We may share this general information about our site with our business partners or the general public. For example, we may share the information on the number of daily unique visitors to our site with potential corporate partners or use them for advertising purposes. This information does contain any of your personal data that can be used to contact you or identify you.</p><p>When we place links or banners to other sites of our website, please note that we do not control this kind of content or practices or privacy policies of those sites. We do not endorse or assume no responsibility for the privacy policies or information collection practices of any other website other than managed sites LaraClassified.</p><p>We use the highest security standard available to protect your identifiable information in transit to us. All data stored on our servers are protected by a secure firewall for the unauthorized use or activity can not take place. Although we make every effort to protect your personal information against loss, misuse or alteration by third parties, you should be aware that there is always a risk that low-intentioned manage to find a way to thwart our security system or that Internet transmissions could be intercepted.</p><p>We reserve the right, without notice, to change, modify, add or remove portions of our Privacy Policy at any time and from time to time. These changes will be posted publicly on our website. When you visit our website, you accept all the terms of our privacy policy. Your continued use of this website constitutes your continued agreement to these terms. If you do not agree with the terms of our privacy policy, you should cease using our website.</p>', 8, 9, 1, NULL, NULL, 0, 1, '2017-02-10 11:28:37', '2017-02-12 20:24:52'),
(7, 'en', 7, 0, 'standard', 'Anti-Scam', 'anti-scam', 'Anti-Scam', NULL, '<p><b>Protect yourself against Internet fraud!</b></p><p>The vast majority of ads are posted by honest people and trust. So you can do excellent business. Despite this, it is important to follow a few common sense rules following to prevent any attempt to scam.</p><p><b>Our advices</b></p><ul><li>Doing business with people you can meet in person.</li><li>Never send money by Western Union, MoneyGram or other anonymous payment systems.</li><li>Never send money or products abroad.</li><li>Do not accept checks.</li><li>Ask about the person you\'re dealing with another confirming source name, address and telephone number.</li><li>Keep copies of all correspondence (emails, ads, letters, etc.) and details of the person.</li><li>If a deal seems too good to be true, there is every chance that this is the case. Refrain.</li></ul><p><b>Recognize attempted scam</b></p><ul><li>The majority of scams have one or more of these characteristics:</li><li>The person is abroad or traveling abroad.</li><li>The person refuses to meet you in person.</li><li>Payment is made through Western Union, Money Gram or check.</li><li>The messages are in broken language (English or French or ...).</li><li>The texts seem to be copied and pasted.</li><li>The deal seems to be too good to be true.</li></ul>', 4, 5, 1, NULL, NULL, 0, 1, '2017-02-10 11:31:56', '2017-02-12 20:24:52'),
(8, 'fr', 7, 0, 'standard', 'Anti-Arnaque', 'anti-arnaque', 'Anti-Arnaque', NULL, '<p><b>Protégez-vous contre la fraude sur Internet!</b></p><p>L\'immense majorité des annonces sont publiées par des personnes honnêtes et de confiance. Vous pouvez donc faire d\'excellentes affaires. Malgré cela, il est important de suivre les quelques règles de bon sens suivantes pour éviter toute tentative d\'arnaque.</p><p><b>Nos conseils</b></p><ul><li>Faîtes des affaires avec des gens que vous pouvez rencontrer en personne.</li><li>N\'envoyez jamais d\'argent par Western Union, MoneyGram ou des systèmes de paiement anonymes.</li><li>N\'envoyez jamais des marchandises ou de l\'argent à l\'étranger.</li><li>N\'acceptez pas de chèques.</li><li>Renseignez-vous sur la personne à laquelle vous avez affaire en confirmant par une autre source son nom, son adresse et son numéro de téléphone.</li><li>Conservez une copie de toutes les correspondances (emails, annonces, lettres, etc.) et coordonnées de la personne.</li><li>Si une affaire semble trop belle pour être vraie, il y a toutes les chances que ce soit le cas. Abstenez-vous.</li></ul><p><b>Reconnaitre une tentative d\'arnaque</b></p><ul><li>La majorité des arnaques ont une ou plusieurs de ces caractéristiques:</li><li>La personne est à l\'étranger ou en déplacement à l\'étranger.</li><li>La personne refuse de vous rencontrer en personne.</li><li>Le paiement est fait par Western Union, Money Gram ou par chèque.</li><li>Les messages sont dans un langage approximatif (que ce soit en anglais ou en français).</li><li>Les textes semblent être copiés-collés.</li><li>L\'affaire semble être trop belle pour être vraie.</li></ul>', 4, 5, 1, NULL, NULL, 0, 1, '2017-02-10 11:31:56', '2017-02-12 20:24:52'),
(9, 'es', 7, 0, 'standard', 'Contra el Fraude', 'contra-el-fraude', 'Contra el Fraude', NULL, '<p><b>Protect yourself against Internet fraud!</b></p><p>The vast majority of ads are posted by honest people and trust. So you can do excellent business. Despite this, it is important to follow a few common sense rules following to prevent any attempt to scam.</p><p><b>Our advices</b></p><ul><li>Doing business with people you can meet in person.</li><li>Never send money by Western Union, MoneyGram or other anonymous payment systems.</li><li>Never send money or products abroad.</li><li>Do not accept checks.</li><li>Ask about the person you\'re dealing with another confirming source name, address and telephone number.</li><li>Keep copies of all correspondence (emails, ads, letters, etc.) and details of the person.</li><li>If a deal seems too good to be true, there is every chance that this is the case. Refrain.</li></ul><p><b>Recognize attempted scam</b></p><ul><li>The majority of scams have one or more of these characteristics:</li><li>The person is abroad or traveling abroad.</li><li>The person refuses to meet you in person.</li><li>Payment is made through Western Union, Money Gram or check.</li><li>The messages are in broken language (English or French or ...).</li><li>The texts seem to be copied and pasted.</li><li>The deal seems to be too good to be true.</li></ul>', 4, 5, 1, NULL, NULL, 0, 1, '2017-02-10 11:31:56', '2017-02-12 20:24:52'),
(10, 'en', 10, 0, 'standard', 'FAQ', 'faq', 'Frequently Asked Questions', NULL, '<p><b>How do I place an ad?</b></p><p>It\'s very easy to place an ad: click on the button \"Post free Ads\" above right.</p><p><b>What does it cost to advertise?</b></p><p>The publication is 100% free throughout the website.</p><p><b>If I post an ad, will I also get more spam e-mails?</b></p><p>Absolutely not because your email address is not visible on the website.</p><p><b>How long will my ad remain on the website?</b></p><p>In general, an ad is automatically deactivated from the website after 3 months. You will receive an email a week before D-Day and another on the day of deactivation. You have the ability to put them online in the following month by logging into your account on the site. After this delay, your ad will be automatically removed permanently from the website.</p><p><b>I sold my item. How do I delete my ad?</b></p><p>Once your product is sold or leased, log in to your account to remove your ad.</p>', 2, 3, 1, NULL, NULL, 0, 1, '2017-02-10 11:34:56', '2017-02-14 05:23:52'),
(11, 'fr', 10, 0, 'standard', 'FAQ', 'faq', 'Foire aux Questions', NULL, '<p><b>Comment passer une annonce?</b></p><p>Pour passer une annonce c\'est très simple: vous cliquez que le bouton \"Publiez une annonce\" en haut à droite.</p><p><b>Quel est le coût de la publication?</b></p><p>La publication est 100% gratuite sur l\'ensemble du site.</p><p><b>Si je poste une annonce, vais-je recevoir plus de spams?</b></p><p>Absolument pas car votre adresse email n\'est pas rendu visible sur le site.</p><p><b>Pour combien de temps mon annonce restera sur le site?</b></p><p>En général, une annonce est automatiquement désactivée du site après 3 mois. Vous recevrez un email une semaine précédent le jour-j et un autre le jour même de la désactivation. Vous avez la possibilité de les remettre en ligne dans le mois suivant en vous connectant à votre compte sur le site. Après ce délais, votre annonce sera automatiquement supprimée définitivement du site.</p><p><b>J\'ai vendu mon article. Comment puis-je supprimer mon annonce?</b></p><p>Une fois que votre bien et vendu ou loué, connectez-vous à votre compte pour supprimer votre annonce.</p>', 2, 3, 1, NULL, NULL, 0, 1, '2017-02-10 11:34:56', '2017-02-14 05:23:52'),
(12, 'es', 10, 0, 'standard', 'FAQ', 'faq', 'Preguntas más frecuentes', NULL, '<p><b>How do I place an ad?</b></p><p>It\'s very easy to place an ad: click on the button \"Post free Ads\" above right.</p><p><b>What does it cost to advertise?</b></p><p>The publication is 100% free throughout the website.</p><p><b>If I post an ad, will I also get more spam e-mails?</b></p><p>Absolutely not because your email address is not visible on the website.</p><p><b>How long will my ad remain on the website?</b></p><p>In general, an ad is automatically deactivated from the website after 3 months. You will receive an email a week before D-Day and another on the day of deactivation. You have the ability to put them online in the following month by logging into your account on the site. After this delay, your ad will be automatically removed permanently from the website.</p><p><b>I sold my item. How do I delete my ad?</b></p><p>Once your product is sold or leased, log in to your account to remove your ad.</p>', 2, 3, 1, NULL, NULL, 0, 1, '2017-02-10 11:34:56', '2017-02-14 05:23:52');

-- --------------------------------------------------------

--
-- Table structure for table `JWpassword_resets`
--

CREATE TABLE `JWpassword_resets` (
  `email` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT '',
  `token` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWpassword_resets`
--

INSERT INTO `JWpassword_resets` (`email`, `token`, `created_at`) VALUES
('jobswaale@yopmail.com', '83f58a391ab33ef2117e863160be716c81fe38b0b28c113e4c9523552fe66806', '2024-10-14 04:48:53'),
('testing998@gmail.com', 'b9xLpUxfnh9UnmDAMIMkVmz7WaWATYafQgCE2gmhaHCL1teC9ib6Qar6G7nX', '2024-10-16 01:52:12'),
('testing998@gmail.com', '7B2kurT42WMNZPCsh1xpMieqpMhsLirEUybdTBhwn84YDB0t339bUkmz9rBd', '2024-10-16 02:10:34'),
('testing998@gmail.com', 'ze9eGrWH3gS0rhXWNpKRKlWkOHeRdJMlfgg2jX45OqPL5WRU1Wlqs8GSiaYb', '2024-10-16 02:11:38'),
('rashmisharma8338@gmail.com', 'XxXkaPMvZX0UYAEl33lFaM2jCOyFB4kDfBDDofvTgeZGLmKYx4tjrLSIMX9m', '2024-10-16 23:28:06'),
('rashmisharma8338@gmail.com', '7mjcllK18MPfOVnbCZ8gs9dHLwRSjcJotzBH5hkKAr2HrefiBlGuB6I1sF2P', '2024-10-16 23:29:06'),
('rashmisharma8338@gmail.com', 'bevWFsPoHq2mFYnZIn4tH9REARUjkFV5JcIbpahpHnCuGP95dYvDuFob4JoR', '2024-10-21 22:40:22'),
('rs3097697@gmail.com', 'b08fd9b1a414520cdbcb34dcdacacca900dc51aee96b57c60d616aa690c5b4fe', '2024-10-24 03:29:45'),
('rs3097691@gmail.com', '0fd2b8fbc2cc0cea6f38ad7f6bec3122ba04764a5768c42cd96bde3512b8dbac', '2024-11-04 01:15:00'),
('lsi.hmr@gmail.com', 'EJ51Agt1aZCS41fJ7Z8B8UblLutOotIShA2dNU4h5ZqCtAADsEF0lDTwi2XF', '2024-11-16 01:56:16'),
('amit@yopmail.com', 'da885d66673eff94e28e09a826375d85c38941d13827fdff272c56045b703d96', '2024-11-25 23:42:56'),
('lsi.hmr@gmail.com', 'vZoza8S0OQNEdw2dI5CM961oyWxR5l0beJiwRan2MFjkzyDILtRtM9yfWCWp', '2024-11-27 01:17:15'),
('amit@yopmail.com', 'aXerB0RK5dswgrYRMpnOPkaFWEAu6NMZhTGFKinRjvYs2TMjkembj8W6M3wn', '2024-11-27 03:28:04'),
('rs3097691@gmail.com', 'EN2rdt9lMyxE1kuIUZaTxm1UXVk6jxFYTBEtyKlc71e91mTClWy15nhod8Ku', '2024-11-27 04:09:35'),
('daman@yopmail.com', 'HkoIXPPgcPsNefDcbBgURRBfeMvwx8NVISPxTAgRneaIO37AcSOWkwfhMgmS', '2024-11-27 04:15:46'),
('daman@yopmail.com', 'SGQIiyxLAMBpzKNFRElh4agRvEPYwpxy6TWbeI7lfVsECCG4XCGjhTfqtpHJ', '2024-11-27 04:20:17'),
('daman@yopmail.com', 'uy6JVTOSydUd48CyOQWljxz7tsONGSjG29n4qHlkxnQXt022cwxrjxomyqMo', '2024-11-27 04:55:30'),
('daman@yopmail.com', 'SR87OFnlHk1NpEhyPmDxV5UayWS5CJS4mZSHdSTP6R85KbbJq7mrQhBuqtAA', '2024-11-27 23:59:58'),
('daman@yopmail.com', '3bESkyfmak1EykzMR9P1hjkmKgZ8lwImfajku9IRiyNOx29LfR01BZi1PMPT', '2024-11-28 00:07:47'),
('rs3097691@gmail.com', 'RlYmDMPJgynLvKOA1EwrCw148trt7iDdqO3Tj0cv4lsGomn5R6eQnm3FeTJ4', '2024-11-28 00:31:42'),
('rs3097691@gmail.com', 'YpjKPzZWmnLASh2SmBFXtNCMG1Gk2J9Bm89fPOsTW6s6KWfpE2npzApYcrP7', '2024-11-28 00:51:37'),
('rs3097691@gmail.com', 'ZAVD4V19hyyI3r70TK9bdE2a3AHqUvFQRQJfr34o8Mdz8u8znivNtVs7SZSV', '2024-11-28 04:16:34'),
('rashmisharma8338@gmail.com', 'mZ7pWm1yvdqxiN5PZlMjVWgGWkkJ2pGG6QNjPMGBo3tSzORaOqLcnrfo0jur', '2024-11-28 23:59:28'),
('rashmisharma8338@gmail.com', 'cDAji9mOpH9RJ3sdS6Ty0zE0sUthyPhyFqaj9uNFzYoZuhMMgWRGDdv9Wsqb', '2024-11-29 00:01:06'),
('rashmisharma8338@gmail.com', 'dT0SXgS1EXjwl22nTggxjwunVkZrSYnASF3zHzZdnHZXXt9gOkVAvOQ4aL8b', '2024-11-29 00:04:36'),
('rashmisharma8338@gmail.com', 'Y0cvw4HYVFOhglFw2lkOACRyvPoK98zauwTXRH0WDo2Y4fDChkUABbZ4WsFB', '2024-11-29 00:58:52'),
('rs3097691@gmail.com', 'q0yu2iTVdMhulvJORRy6b7KO0CBclv6PvHsZvhYuMQ1PGUQttaMEBEwAReMB', '2024-11-29 03:18:34'),
('rashmisharma8338@gmail.com', 'GAcxktVHaWPPvcLZIGVV3q0LI4KKTzh6Hc0c8GToI5WN2Rl5xOzDfce44jLL', '2025-01-23 01:33:59'),
('thakurmridula585@gmail.com', 'zl2jpy6aPyozwEu7WpnG8Hg5jC1A2ao1De1FJkPv9BsGQYK2U8xA5c5zQsNp', '2025-04-04 02:03:22'),
('thakurmridula585@gmail.com', 'CKNzcgr9WFrgaYCyuvHgh19oAQVYpbJkN728MjhsvKQWEE8cXDvt3YTPiCVa', '2025-04-04 02:03:35'),
('thakurmridula585@gmail.com', 'MBEV1J3xs1slHx9M7O59SlWJTMcSdITCvQ6BB1lvyEnFKSOVNasMyOjWHM3i', '2025-04-04 02:14:44'),
('thakurmridula585@gmail.com', 'HE68IDqUJEKLTztBuvS92Qw5VNOzjh2DQEjUghGU8Js9qO5Wx1DDDB2fnlYd', '2025-04-04 02:19:10'),
('thakurmridula585@gmail.com', 'uo3c5nSqcMYuNEqm51KCK4Lx45qAqNNmnh5lVsraDQ07z3D1hDXF8gqibkmS', '2025-04-04 02:24:10'),
('dgd80962@gmail.com', 'TYAlfafOjY5iL6gnIVDMCWcYWPMUynr8eavLZNfLZZAQczERIdCMnAnXNNed', '2025-04-07 10:22:33'),
('palakranaa7@gmail.com', 'Q1OREIT1ZdeSmDG9iajoZCpjFDibtKzgVDe30NJR9OIHWub9EIgTaCU73G69', '2025-06-10 07:56:44'),
('sharmaarju617@gmail.com', 'EDsbW4cO4oNdvn9VrSTMSGyswhD7CyCmo3n1eKwPO9sC5GxOJEvVBVmyA8SV', '2025-10-08 01:32:26'),
('sharmaarju617@gmail.com', '2notMoCJLYmGFwHtmJCmshf4ODkrAXeHyUMERY4y3jyjr5MaphwQGevgvpYq', '2025-10-08 01:33:12'),
('sharmaarju617@gmail.com', 'wKwGmwGT8mpsk4AnkAfP0utGRBymOUepU66EMkV1bmnkQliTV5enjwNzkUeR', '2025-10-08 01:33:54'),
('sharmaarju617@gmail.com', 'HRw3BpTFFYY2hZnjAmohDwMILjJTxOtT7CVAFGuJIyHZTKx97HM47TAwjyJG', '2025-10-08 01:34:02'),
('raman.kumar.mern@gmail.com', 'a560156c0b998d64e8159734f4182c0aac371b6817b4a9d6924e2ecef63e0c88', '2026-04-28 22:38:56'),
('mukesh.vickeykatoch@gmai.com', '570676fb657b9e70571f1423cea095266e58cded07b3b7ed1939da0527296f3b', '2026-05-08 03:42:53'),
('kanikathakur422@gmail.com', 'BaQcOmcjsQbkQEVmpbj9XIqLaYskiceuAzWXzy1ikRvTWsJ6NJo4h2SW8BIw', '2026-05-18 04:07:54'),
('kanikathakur422@gmail.com', 'SWp1zHtzjqTSdHZEh6XI3TXxFKTH0EQjTQV0APgzk52rjrl64JEO04zx4p31', '2026-05-18 04:09:59'),
('isha90798@gmail.com', 'PhxDbu17DhjYgiIxBBEsNzckVFtBhmXykKZUxsxAzZqYyygkA3n2xl2eJ7UT', '2026-06-02 00:53:21');

-- --------------------------------------------------------

--
-- Table structure for table `JWpayments`
--

CREATE TABLE `JWpayments` (
  `id` int UNSIGNED NOT NULL,
  `ad_id` int UNSIGNED DEFAULT NULL,
  `package_id` int UNSIGNED DEFAULT NULL,
  `payment_method_id` int UNSIGNED DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `JWpayment_methods`
--

CREATE TABLE `JWpayment_methods` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `display_name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT '',
  `has_ccbox` tinyint UNSIGNED DEFAULT '0',
  `lft` int UNSIGNED DEFAULT NULL,
  `rgt` int UNSIGNED DEFAULT NULL,
  `depth` int UNSIGNED DEFAULT NULL,
  `active` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWpayment_methods`
--

INSERT INTO `JWpayment_methods` (`id`, `name`, `display_name`, `description`, `has_ccbox`, `lft`, `rgt`, `depth`, `active`) VALUES
(1, 'paypal', 'Paypal', 'Payment with Paypal', 0, 0, 0, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `JWpermissions`
--

CREATE TABLE `JWpermissions` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `display_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
  `updated_at` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `JWpermission_role`
--

CREATE TABLE `JWpermission_role` (
  `permission_id` int UNSIGNED NOT NULL,
  `role_id` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `JWpictures`
--

CREATE TABLE `JWpictures` (
  `id` int UNSIGNED NOT NULL,
  `ad_id` int UNSIGNED DEFAULT NULL,
  `filename` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `active` tinyint UNSIGNED DEFAULT '1' COMMENT 'Set at 0 if ads is updated',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `JWreport_type`
--

CREATE TABLE `JWreport_type` (
  `id` int UNSIGNED NOT NULL,
  `translation_lang` varchar(10) DEFAULT NULL,
  `translation_of` int UNSIGNED DEFAULT NULL,
  `name` varchar(100) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `JWreport_type`
--

INSERT INTO `JWreport_type` (`id`, `translation_lang`, `translation_of`, `name`) VALUES
(1, 'en', 1, 'Fraud'),
(2, 'en', 2, 'Duplicate'),
(3, 'en', 3, 'Spam'),
(4, 'en', 4, 'Wrong category'),
(5, 'en', 5, 'Other'),
(6, 'fr', 1, 'Fraude'),
(7, 'fr', 2, 'Dupliquée'),
(8, 'fr', 3, 'Indésirable'),
(9, 'fr', 4, 'Mauvaise categorie'),
(10, 'fr', 5, 'Autre'),
(11, 'es', 1, 'Fraude'),
(12, 'es', 2, 'Duplicar'),
(13, 'es', 3, 'indeseable'),
(14, 'es', 4, 'Categoría incorrecta'),
(15, 'es', 5, 'Otro');

-- --------------------------------------------------------

--
-- Table structure for table `JWresumes`
--

CREATE TABLE `JWresumes` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `country_code` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `user_id` int UNSIGNED NOT NULL,
  `filename` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `city_id` int NOT NULL,
  `lat` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `lon` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `active` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWresumes`
--

INSERT INTO `JWresumes` (`id`, `name`, `email`, `phone`, `country_code`, `user_id`, `filename`, `city_id`, `lat`, `lon`, `active`, `created_at`, `updated_at`) VALUES
(13, 'JYOTI SHARMA', 'sharma68876@gmail.com', '7876839090', 'IN', 17, '1716276536.pdf', 1270454, '31.6841', '76.5251', 1, '2024-05-14 23:52:32', '2024-05-14 23:52:32'),
(14, 'Anmol ', 'pt89230@gmail.com', '8091036436', 'IN', 18, '1716277355.docx', 1270454, '31.6841', '76.5251', 1, '2024-05-14 23:56:39', '2024-05-14 23:56:39'),
(15, 'sunil kumar', 'kumarskhp2@gmail.com', '8091364315', 'IN', 19, '1716277549.pdf', 1270454, '31.6841', '76.5251', 1, '2024-05-15 00:06:00', '2024-05-15 00:06:00'),
(16, 'Aniket Sharma', 'aniket1920416@gmail.com', '7814882015', 'IN', 20, '1716277685.pdf', 1270454, '31.6841', '76.5251', 1, '2024-05-15 00:11:27', '2024-05-15 00:11:27'),
(17, 'parveen sharma', 'praveengandholi@gmail.com', '8580732573', 'IN', 21, '1716277800.pdf', 1270454, '31.6841', '76.5251', 1, '2024-05-15 00:17:42', '2024-05-15 00:17:42'),
(18, 'Gurmeet Singh', 'gurmeetwwe53@gmail.com', '9877416745', 'IN', 22, '1716278094.pdf', 1270454, '31.6841', '76.5251', 1, '2024-05-15 00:24:46', '2024-05-15 00:24:46'),
(19, ' aarti ', 'sanuattri452@gmail.com', '9015215364', 'IN', 23, '1716278274.pdf', 1270454, '31.6841', '76.5251', 1, '2024-05-15 00:27:52', '2024-05-15 00:27:52'),
(20, 'abhishek', 'abhishekdhaloch@gmail.com', '8219430186', 'IN', 24, '1716283675.pdf', 1270454, '31.6841', '76.5251', 1, '2024-05-15 00:32:48', '2024-05-15 00:32:48'),
(21, 'Priyanka Devi', 'priyanka002023@gmail.com', '8628918050', 'IN', 25, '1716288660.pdf', 1270454, '31.6841', '76.5251', 1, '2024-05-15 00:38:04', '2024-05-15 00:38:04'),
(22, 'shivali', 'shivali010103@gmail.com', '8580554607', 'IN', 26, '1716284775.docx', 1270454, '31.6841', '76.5251', 1, '2024-05-15 00:45:33', '2024-05-15 00:45:33'),
(23, 'kajal', 'kajalrana1592002@gmail.com', '7018448193', 'IN', 29, '1716285252.pdf', 1270454, '31.6841', '76.5251', 1, '2024-05-15 02:05:11', '2024-05-15 02:05:11'),
(24, 'Shalu Devi', 'thakurshalu43564@gmail.com', '6230597829', 'IN', 30, '1716286322.pdf', 1270454, '31.6841', '76.5251', 1, '2024-05-15 02:10:44', '2024-05-15 02:10:44'),
(25, 'Sujata rana', 'sujatachauhan142@gmail.com', '', 'IN', 31, '', 1270454, '31.6841', '76.5251', 1, '2024-05-15 02:17:34', '2024-05-15 02:17:34'),
(26, 'DEEKSHA KUMARI', 'kumarideeksha97@gmail.com', '', 'IN', 33, '1716268617.docx', 1270454, '31.6841', '76.5251', 1, '2024-05-20 23:46:57', '2024-05-20 23:46:57'),
(27, 'DEEKSHA', 'jaswaldiksha@gmail.com', '9319125792', 'IN', 34, '1716272250.docx', 1270454, '31.6841', '76.5251', 1, '2024-05-20 23:59:04', '2024-05-20 23:59:04'),
(28, 'ANCHAL SONI', 'anchalsoni07112002@gmail.com', '', 'IN', 35, '1716269672.pdf', 1270454, '31.6841', '76.5251', 1, '2024-05-21 00:04:32', '2024-05-21 00:04:32'),
(29, 'KANAN', 'kananme2004@gmail.com', '', 'IN', 36, '1716270126.pdf', 1270454, '31.6841', '76.5251', 1, '2024-05-21 00:12:06', '2024-05-21 00:12:06'),
(31, 'Abhishek kumar', 'abhishek97454@gmail.com', '', 'IN', 38, '1716271085.docx', 1270454, '31.6841', '76.5251', 1, '2024-05-21 00:28:05', '2024-05-21 00:28:05'),
(32, 'AMIT SYAL', 'amitsyal0@gmail.com', '', 'IN', 40, '1716271476.pdf', 1270454, '31.6841', '76.5251', 1, '2024-05-21 00:34:36', '2024-05-21 00:34:36'),
(33, 'ANJALI SHARMA', 'sharmaanjali92003@gmail.com', '', 'IN', 42, '1716276347.docx', 1270454, '31.6841', '76.5251', 1, '2024-05-21 01:55:47', '2024-05-21 01:55:47'),
(34, 'DIVYA BHARTI', 'bharti28012001@GMAIL.COM', '', 'IN', 43, '', 1270454, '31.6841', '76.5251', 1, '2024-05-21 04:52:53', '2024-05-21 04:52:53'),
(35, 'KHUSHBOO', 'thakurkhushi064@gmail.com', '', 'IN', 44, '1716287426.pdf', 1270454, '31.6841', '76.5251', 1, '2024-05-21 05:00:26', '2024-05-21 05:00:26'),
(36, 'ISHA SHARMA', 'sharmaishasharma08@gmail.com', '', 'IN', 45, '1716438405.pdf', 1270454, '31.6841', '76.5251', 1, '2024-05-22 22:56:46', '2024-05-22 22:56:46'),
(37, 'SANIYA BIBI', 'saniyasanu730@gmail.com', '', 'IN', 46, '1716438821.pdf', 1270454, '31.6841', '76.5251', 1, '2024-05-22 23:03:41', '2024-05-22 23:03:41'),
(38, 'TANUJA KUMARI', 'tanujat015@gmail.com', '', 'IN', 49, '1719374087.docx', 1270454, '31.6841', '76.5251', 1, '2024-06-25 22:24:47', '2024-06-25 22:24:47'),
(39, 'Manish Kumar', 'mr7419369@gmail.com', '', 'IN', 50, '1719374947.pdf', 1270454, '31.6841', '76.5251', 1, '2024-06-25 22:39:07', '2024-06-25 22:39:07'),
(40, 'priyanka kumari', 'pu8625640@gmail.com', '', 'IN', 51, '1719375287.pdf', 1270454, '31.6841', '76.5251', 1, '2024-06-25 22:44:47', '2024-06-25 22:44:47'),
(41, 'Ankita', 'ankita1910199@gmail.com', '', 'IN', 52, '1719376225.docx', 1270454, '31.6841', '76.5251', 1, '2024-06-25 23:00:25', '2024-06-25 23:00:25'),
(42, 'karuna sharma', 'iriyasharma6802@gmail.com', '', 'IN', 53, '1719376616.docx', 1270454, '31.6841', '76.5251', 1, '2024-06-25 23:06:56', '2024-06-25 23:06:56'),
(43, 'uday thakur', 'bnyaluday32@gmail.com', '', 'IN', 54, '1719378352.docx', 1270454, '31.6841', '76.5251', 1, '2024-06-25 23:35:52', '2024-06-25 23:35:52'),
(44, 'sejal', 'thakursejal236@gmail.com', '', 'IN', 55, '1719378700.pdf', 1270454, '31.6841', '76.5251', 1, '2024-06-25 23:41:40', '2024-06-25 23:41:40'),
(45, 'shikha', 'shikhapathania55994@gmail.com', '', 'IN', 56, '1719379087.pdf', 1270454, '31.6841', '76.5251', 1, '2024-06-25 23:48:07', '2024-06-25 23:48:07'),
(46, 'shivani', 'shivanikaushal679@gmail.com', '', 'IN', 57, '', 1270454, '31.6841', '76.5251', 1, '2024-06-26 00:00:38', '2024-06-26 00:00:38'),
(47, 'shubham chauhan', 'sc5524097@gmail.com', '', 'IN', 58, '1719463622.docx', 1270454, '31.6841', '76.5251', 1, '2024-06-26 23:17:02', '2024-06-26 23:17:02'),
(48, 'neha sharma', 'sharmaneha0322@gmail.com', '', 'IN', 59, '1719464134.docx', 1270454, '31.6841', '76.5251', 1, '2024-06-26 23:25:35', '2024-06-26 23:25:35'),
(49, 'alka rathore', 'alkar3666@gmail.com', '', 'IN', 60, '', 1270454, '31.6841', '76.5251', 1, '2024-06-26 23:32:38', '2024-06-26 23:32:38'),
(50, 'priyanka', 'priyanka176055@gmail.com', '', 'IN', 61, '1719464931.docx', 1270454, '31.6841', '76.5251', 1, '2024-06-26 23:38:51', '2024-06-26 23:38:51'),
(51, 'Amisha kumari', 'amishakumari24874@gmail.com', '', 'IN', 62, '1719465533.docx', 1270454, '31.6841', '76.5251', 1, '2024-06-26 23:48:53', '2024-06-26 23:48:53'),
(52, 'pooja kumari', 'poojathakur3069@gmail.com', '', 'IN', 63, '1719465910.pdf', 1270454, '31.6841', '76.5251', 1, '2024-06-26 23:55:10', '2024-06-26 23:55:10'),
(53, 'Ritika', 'ritika3049@gmail.com', '', 'IN', 64, '1719467198.docx', 1270454, '31.6841', '76.5251', 1, '2024-06-27 00:16:38', '2024-06-27 00:16:38'),
(54, 'Priyanshu Thakur', 'priyurajpu@gmail.com', '', 'IN', 65, '1719467890.pdf', 1270454, '31.6841', '76.5251', 1, '2024-06-27 00:28:10', '2024-06-27 00:28:10'),
(55, 'shailza', 'shailzarana20072000@gmail.com', '', 'IN', 66, '1719559712.pdf', 1270454, '31.6841', '76.5251', 1, '2024-06-28 01:58:32', '2024-06-28 01:58:32'),
(56, 'komal sharma', 'ks3200021@gmail.com', '', 'IN', 67, '1719646273.docx', 1270454, '31.6841', '76.5251', 1, '2024-06-29 02:01:13', '2024-06-29 02:01:13'),
(57, 'Shivani Thakur', 'st5455703@gmail.com', '', 'IN', 68, '1719647165.docx', 1270454, '31.6841', '76.5251', 1, '2024-06-29 02:16:05', '2024-06-29 02:16:05'),
(58, 'ABHAY SHARMA', 'abhays91514@gmail.com', '', 'IN', 69, '1719656786.pdf', 1270454, '31.6841', '76.5251', 1, '2024-06-29 04:56:26', '2024-06-29 04:56:26'),
(59, 'kritika sharma', 'kritikasharma737272@gmail.com', '', 'IN', 70, '1719657439.pdf', 1270454, '31.6841', '76.5251', 1, '2024-06-29 05:07:19', '2024-06-29 05:07:19'),
(60, 'sakshi', 'katochsakshi149@gmail.com', '', 'IN', 71, '1719657890.docx', 1270454, '31.6841', '76.5251', 1, '2024-06-29 05:14:50', '2024-06-29 05:14:50'),
(64, 'Tamanna Gupta', 'guptatamanna50@gmail.com', '', 'IN', 75, '1720761497.pdf', 1270454, '31.6841', '76.5251', 1, '2024-07-11 23:48:17', '2024-07-11 23:48:17'),
(65, 'Anchal', 'anchalrana5736@gmail.com', '', 'IN', 76, '1720762342.pdf', 1270454, '31.6841', '76.5251', 1, '2024-07-12 00:02:22', '2024-07-12 00:02:22'),
(66, 'Rohit Kumar', 'rohitk18413@gmail.com', '', 'IN', 77, '1720763318.pdf', 1270454, '31.6841', '76.5251', 1, '2024-07-12 00:18:38', '2024-07-12 00:18:38'),
(67, 'Pankaj Rathore', 'rajputpanku2023@gmail.com', '', 'IN', 78, '1720866323.pdf', 1270454, '31.6841', '76.5251', 1, '2024-07-13 04:55:23', '2024-07-13 04:55:23'),
(68, 'Priyanka Thakur', 'pt580821@gmail.com', '', 'IN', 79, '1720867951.docx', 1270454, '31.6841', '76.5251', 1, '2024-07-13 05:22:31', '2024-07-13 05:22:31'),
(69, 'Mansi', 'mansikashiv@gmail.com', '', 'IN', 80, '', 1270454, '31.6841', '76.5251', 1, '2024-07-14 23:04:38', '2024-07-14 23:04:38'),
(70, 'Sahil Dhiman', 'sbdhiman759@gmail.com', '', 'IN', 81, '1721018751.pdf', 1270454, '31.6841', '76.5251', 1, '2024-07-14 23:15:51', '2024-07-14 23:15:51'),
(71, 'Aditya Kumar', 'sentymehtalak47@gmail.com', '', 'IN', 82, '1721019415.docx', 1270454, '31.6841', '76.5251', 1, '2024-07-14 23:26:55', '2024-07-14 23:26:55'),
(72, 'Shilpa Kumari', 'anushilpa0612@gmail.com', '', 'IN', 83, '1721022425.docx', 1270454, '31.6841', '76.5251', 1, '2024-07-15 00:17:05', '2024-07-15 00:17:05'),
(73, 'Himakshi Sharma', 'himakshisharma728@gmail.com', '', 'IN', 84, '1721023899.docx', 1270454, '31.6841', '76.5251', 1, '2024-07-15 00:41:39', '2024-07-15 00:41:39'),
(74, 'Ayesha', 'ayesha28282@gmail.com', '', 'IN', 85, '1721033225.docx', 1270454, '31.6841', '76.5251', 1, '2024-07-15 03:17:05', '2024-07-15 03:17:05'),
(75, 'Manoj Kumar', 'himachaliadventure175024@gmail.com', '', 'IN', 86, '1721035882.pdf', 1270454, '31.6841', '76.5251', 1, '2024-07-15 04:01:22', '2024-07-15 04:01:22'),
(76, 'Himani Rana', 'himanirana1601@gmail.com', '', 'IN', 87, '1721036712.docx', 1270454, '31.6841', '76.5251', 1, '2024-07-15 04:15:12', '2024-07-15 04:15:12'),
(77, 'payal', 'pp7769460@gmail.com', '', 'IN', 88, '1721038988.docx', 1270454, '31.6841', '76.5251', 1, '2024-07-15 04:53:08', '2024-07-15 04:53:08'),
(78, 'diksha', 'dikshakumari6950@gmail.com', '', 'IN', 89, '1721041222.docx', 1270454, '31.6841', '76.5251', 1, '2024-07-15 05:30:22', '2024-07-15 05:30:22'),
(79, 'Sweta Thakur', 'rnandini763@gmail.com', '', 'IN', 90, '', 1270454, '31.6841', '76.5251', 1, '2024-07-15 05:51:37', '2024-07-15 05:51:37'),
(80, 'Vishal Singh', 'vishal111020@gmail.com', '', 'IN', 91, '1721456980.pdf', 1270454, '31.6841', '76.5251', 1, '2024-07-20 00:59:40', '2024-07-20 00:59:40'),
(81, 'Shiya Kumari', 'shiyapatial02@gmail.com', '', 'IN', 92, '1721457241.docx', 1270454, '31.6841', '76.5251', 1, '2024-07-20 01:04:01', '2024-07-20 01:04:01'),
(82, 'Puneet Kumar', 'choudharypuneet19@gmail.com', '', 'IN', 93, '1721457666.pdf', 1270454, '31.6841', '76.5251', 1, '2024-07-20 01:11:06', '2024-07-20 01:11:06'),
(83, 'Riya Thakur', 'triya4617@gmail.com', '', 'IN', 94, '1721458232.pdf', 1270454, '31.6841', '76.5251', 1, '2024-07-20 01:20:32', '2024-07-20 01:20:32'),
(84, 'kajal', 'kajaljaswal1799@gmail.com', '', 'IN', 95, '1721458603.pdf', 1270454, '31.6841', '76.5251', 1, '2024-07-20 01:26:43', '2024-07-20 01:26:43'),
(85, 'Akshay Chouhan', 'itzakshayhere@gmail.com', '', 'IN', 96, '1721460084.pdf', 1270454, '31.6841', '76.5251', 1, '2024-07-20 01:51:24', '2024-07-20 01:51:24'),
(90, 'Vikas Kumar', 'itsmevikasbtc@outloom.com', '', 'IN', 112, '1722326386.pdf', 1270454, '31.6841', '76.5251', 1, '2024-07-30 02:29:46', '2024-07-30 02:29:46'),
(91, 'Seema', 'bhardwajseema442@gmail.com', '', 'IN', 113, '1722922732.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-06 00:08:52', '2024-08-06 00:08:52'),
(92, 'Anita Kumari', 'anitaanita41264@gmail.com', '', 'IN', 114, '1723004712.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-06 22:55:12', '2024-08-06 22:55:12'),
(93, 'Anamika Khanan', 'anamikakhan896@gmail.com', '', 'IN', 115, '1723005287.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-06 23:04:47', '2024-08-06 23:04:47'),
(94, 'Diksha Kumari', 'dikshabanyal40@gmail.com', '', 'IN', 116, '1723089653.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-07 22:30:53', '2024-08-07 22:30:53'),
(95, 'Parveen kaundal', 'kaundalparveen7@gmail.com', '', 'IN', 117, '1723091796.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-07 23:06:36', '2024-08-07 23:06:36'),
(96, 'Sahil Singh', 'singhs4084@gmail.com', '', 'IN', 118, '1723092406.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-07 23:16:47', '2024-08-07 23:16:47'),
(97, 'Rishabh Sharma', 'rishabhsharma.om@gmail.com', '', 'IN', 119, '1723093693.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-07 23:38:13', '2024-08-07 23:38:13'),
(98, 'Deepika', 'd4980565@gmail.com', '', 'IN', 120, '', 1270454, '31.6841', '76.5251', 1, '2024-08-07 23:54:17', '2024-08-07 23:54:17'),
(99, 'Deepika', 'divuchauhan405@gmail.com', '', 'IN', 121, '1723095024.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-08 00:00:25', '2024-08-08 00:00:25'),
(100, 'Shikha Kumari', 'shikhathakur97180@gmail.com', '', 'IN', 122, '1723099474.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-08 01:14:34', '2024-08-08 01:14:34'),
(101, 'Dimple', 'dimplethakur922@gmail.com', '', 'IN', 123, '1723100018.docx', 1270454, '31.6841', '76.5251', 1, '2024-08-08 01:23:38', '2024-08-08 01:23:38'),
(102, 'Kanchana Devi', 'kanchanmandhotra71@gmail.com', '', 'IN', 124, '1723100768.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-08 01:36:08', '2024-08-08 01:36:08'),
(103, 'Murtaza Ali', 'mar677515@gmail.com', '', 'IN', 125, '1723101321.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-08 01:45:21', '2024-08-08 01:45:21'),
(104, 'Simran', 'modgilsimran@gmail.com', '', 'IN', 126, '1723101908.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-08 01:55:08', '2024-08-08 01:55:08'),
(105, 'Ankita Sharma', 'ankitasharma43627@gmail.com', '', 'IN', 127, '1723102480.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-08 02:04:40', '2024-08-08 02:04:40'),
(106, 'Kritika', 'ranaritu69474@gmail.com', '', 'IN', 128, '1723103452.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-08 02:20:52', '2024-08-08 02:20:52'),
(107, 'Shivani Sharma', 'shivusharma511@gmail.com', '', 'IN', 129, '1723103930.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-08 02:28:50', '2024-08-08 02:28:50'),
(108, 'Mohit Rana', 'mr4500784@gmail.com', '', 'IN', 130, '1723182216.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-09 00:13:36', '2024-08-09 00:13:36'),
(109, 'Tanuja Sharma', 'sharmatanuja187@gmail.com', '', 'IN', 131, '1723184981.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-09 00:59:41', '2024-08-09 00:59:41'),
(110, 'Neha kumari', 'nrthour404@gmail.com', '', 'IN', 132, '1723185992.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-09 01:16:32', '2024-08-09 01:16:32'),
(111, 'Nitika', 'nitika07899@gmail.com', '', 'IN', 136, '1723524848.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-12 23:24:08', '2024-08-12 23:24:08'),
(112, 'priyanka', 'priyanka85357@gmail.com', '', 'IN', 137, '1723526625.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-12 23:53:45', '2024-08-12 23:53:45'),
(113, 'Rohit Sharma', 'tsharma2484@gmail.com', '', 'IN', 138, '1723529138.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-13 00:35:38', '2024-08-13 00:35:38'),
(114, 'Isha', 'ishapathania196@gmail.com', '', 'IN', 139, '1723529764.docx', 1270454, '31.6841', '76.5251', 1, '2024-08-13 00:46:04', '2024-08-13 00:46:04'),
(115, 'Deeksha Kumari', 'choudharydeeksha170@gmail.com', '', 'IN', 140, '', 1270454, '31.6841', '76.5251', 1, '2024-08-13 00:51:35', '2024-08-13 00:51:35'),
(124, 'Shivani Chandel', 'chandelshivani195@gmail.com', '', 'IN', 153, '1724905148.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-28 22:49:08', '2024-08-28 22:49:08'),
(125, 'Sahil Kumar', 'sahilchandel272@gmail.com', '', 'IN', 154, '1724905720.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-28 22:58:40', '2024-08-28 22:58:40'),
(126, 'Riya Rawat', 'riarawat4647@gmail.com', '', 'IN', 155, '1724906073.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-28 23:04:33', '2024-08-28 23:04:33'),
(127, 'Pooja Devi', 'pooja23.thakur@gmail.com', '', 'IN', 156, '', 1270454, '31.6841', '76.5251', 1, '2024-08-28 23:10:46', '2024-08-28 23:10:46'),
(128, 'Ajay Kumar', 'aj2532001@gmail.com', '', 'IN', 157, '1724906947.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-28 23:19:07', '2024-08-28 23:19:07'),
(129, 'Prince Rana', 'princerana12346@gmail.com', '', 'IN', 158, '1724907504.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-28 23:28:24', '2024-08-28 23:28:24'),
(130, 'Harsh', 'abhirajput7711@gmail.com', '', 'IN', 159, '1724907808.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-28 23:33:28', '2024-08-28 23:33:28'),
(131, 'Ritika Sharma', 'ritika.2003garg@gmail.com', '', 'IN', 160, '1724908507.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-28 23:45:07', '2024-08-28 23:45:07'),
(132, 'Shalu Devi', 'rajputshaluthakur2002@gmail.com', '', 'IN', 161, '1724908847.pdf', 1275631, '31.3303', '76.7566', 1, '2024-08-28 23:50:47', '2024-08-28 23:50:47'),
(133, 'Jagriti', 'jagriti.panjgain@gmail.com', '', 'IN', 162, '1724909171.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-28 23:56:11', '2024-08-28 23:56:11'),
(134, 'Aditi', 'aditi2004bhardwaj@gmail.com', '', 'IN', 163, '', 1270454, '31.6841', '76.5251', 1, '2024-08-29 00:12:51', '2024-08-29 00:12:51'),
(135, 'Sandeep Kumar', 'sk18294972@gmail.com', '', 'IN', 164, '', 1270454, '31.6841', '76.5251', 1, '2024-08-30 23:29:37', '2024-08-30 23:29:37'),
(136, 'Vishal Verma', 'vishalverma816@gmail.com', '', 'IN', 165, '1725080917.doc', 1270454, '31.6841', '76.5251', 1, '2024-08-30 23:38:37', '2024-08-30 23:38:37'),
(137, 'Sahil Sharma', 'sahilmanisharma2003@gmail.com', '', 'IN', 166, '1725081488.pdf', 1270454, '31.6841', '76.5251', 1, '2024-08-30 23:48:09', '2024-08-30 23:48:09'),
(138, 'Nishant', 'rc5633693@gmail.com', '', 'IN', 167, '', 1270454, '31.6841', '76.5251', 1, '2024-08-31 00:37:17', '2024-08-31 00:37:17'),
(139, 'Lakhanpal', 'lakhanpalrana74@gmail.com', '', 'IN', 168, '', 1270454, '31.6841', '76.5251', 1, '2024-09-02 00:18:32', '2024-09-02 00:18:32'),
(140, 'Karan Kumar', 'kb967717@gmail.com', '', 'IN', 169, '', 1270454, '31.6841', '76.5251', 1, '2024-09-02 00:39:39', '2024-09-02 00:39:39'),
(141, 'Namarta Kumari', 'namartabanyalhmr@gmail.com', '', 'IN', 170, '', 1270454, '31.6841', '76.5251', 1, '2024-09-02 00:46:28', '2024-09-02 00:46:28'),
(142, 'Simran ', 'simranchauhan879@gmail.com', '', 'IN', 171, '', 1270454, '31.6841', '76.5251', 1, '2024-09-02 01:15:09', '2024-09-02 01:15:09'),
(143, 'Shalini Thakur', 'shalinithakur811@gmail.com', '', 'IN', 172, '1725260304.pdf', 1270454, '31.6841', '76.5251', 1, '2024-09-02 01:28:25', '2024-09-02 01:28:25'),
(144, 'Shilpa Pathania', 'shilparoyalrajput@gmail.com', '', 'IN', 173, '', 1270454, '31.6841', '76.5251', 1, '2024-09-02 01:35:22', '2024-09-02 01:35:22'),
(146, 'Anuj', 'anuj9898rana@gmail.com', '', 'IN', 175, '1726817805.pdf', 1270454, '31.6841', '76.5251', 1, '2024-09-20 02:06:45', '2024-09-20 02:06:45'),
(147, 'YASHVIR SINGH', 'yashvirattri420@gmail.com', '', 'IN', 176, '1726893960.pdf', 1270454, '31.6841', '76.5251', 1, '2024-09-20 23:16:00', '2024-09-20 23:16:00'),
(150, 'Shailza', 'shailza0905@gmail.com', '', 'IN', 182, '1727085835.docx', 1270454, '31.6841', '76.5251', 1, '2024-09-23 04:33:55', '2024-09-23 04:33:55'),
(157, 'palvi Sharma', 'pallavibhardwaj155@gmail.com', '', 'IN', 192, '', 1270454, '31.6841', '76.5251', 1, '2024-09-26 00:32:58', '2024-09-26 00:32:58'),
(159, 'Kartik Thakur', 'kartikthakur7261@gmail.com', '', 'IN', 196, '1728109617.pdf', 1270454, '31.6841', '76.5251', 1, '2024-10-05 00:56:58', '2024-10-05 00:56:58'),
(160, 'Harshit ', 'hharshit590@gmail.com', '', 'IN', 198, '1728286637.docx', 1270454, '31.6841', '76.5251', 1, '2024-10-07 02:07:17', '2024-10-07 02:07:17'),
(161, 'Nidhi Sharma', 'nidhisharma.kashyap@gmail.com', '', 'IN', 199, '1728291780.pdf', 1270454, '31.6841', '76.5251', 1, '2024-10-07 03:33:01', '2024-10-07 03:33:01'),
(199, 'Priya Sharma ', 'priyasharma2165536@gmail.com', '', 'IN', 241, '', 1270454, '31.6841', '76.5251', 1, '2024-11-12 02:21:16', '2024-11-12 02:21:16'),
(200, 'Muskan Verma', 'verma500muskan@gmail.com', '', 'IN', 242, '', 1270454, '31.6841', '76.5251', 1, '2024-11-15 23:17:29', '2024-11-15 23:17:29'),
(201, 'Atul Dhiman', 'atuld7363@gmail.com', '', 'IN', 243, '', 1270454, '31.6841', '76.5251', 1, '2024-11-15 23:25:41', '2024-11-15 23:25:41'),
(202, 'Sakshi Patial', 'sakshipatialp@gmail.com', '', 'IN', 244, '1731733722.pdf', 1270454, '31.6841', '76.5251', 1, '2024-11-15 23:38:42', '2024-11-15 23:38:42'),
(203, 'Muskan Sharma', 'muskan802sharma@gmail.com', '', 'IN', 245, '1731734235.pdf', 1270454, '31.6841', '76.5251', 1, '2024-11-15 23:47:15', '2024-11-15 23:47:15'),
(205, 'Chandani', 'chikkisuryavanshi@gmail.com', '', 'IN', 247, '', 1270454, '31.6841', '76.5251', 1, '2024-11-25 23:01:30', '2024-11-25 23:01:30'),
(206, 'Diksha Kumari', 'diksha134759@gmail.com', '', 'IN', 248, '', 1270454, '31.6841', '76.5251', 1, '2024-11-27 00:14:55', '2024-11-27 00:14:55'),
(207, 'Priyanka', 'priyankarathour567@gmail.com', '', 'IN', 249, '1732686620.pdf', 1270454, '31.6841', '76.5251', 1, '2024-11-27 00:20:20', '2024-11-27 00:20:20'),
(208, 'Komal', 'komalkatwal66@gmail.com', '', 'IN', 250, '1732687585.pdf', 1270454, '31.6841', '76.5251', 1, '2024-11-27 00:36:25', '2024-11-27 00:36:25'),
(209, 'Shailza', 'shailjashailjathakur1196@gmail.com', '', 'IN', 251, '', 1270454, '31.6841', '76.5251', 1, '2024-11-27 00:44:03', '2024-11-27 00:44:03'),
(214, 'Ramna Devi', 'taniyavarun07@gmail.com', '8580947948', 'IN', 259, '1734414938.docx', 1270454, '31.6841', '76.5251', 1, '2024-12-17 00:25:38', '2024-12-30 02:08:00'),
(215, 'Nikita', 'nikitathakur3931@gmail.com', '', 'IN', 260, '1734415359.pdf', 1270454, '31.6841', '76.5251', 1, '2024-12-17 00:32:39', '2024-12-17 00:32:39'),
(216, 'Anjali', 'anjalithakur18022002@gmail.com', '', 'IN', 261, '1734415865.pdf', 1270454, '31.6841', '76.5251', 1, '2024-12-17 00:41:05', '2024-12-17 00:41:05'),
(217, 'Neelam kumari', 'dhatwalianeenu2@gmail.com', '8219116533', 'IN', 263, '1734929934_6768ee0ea1381.docx', 1270454, '31.6841', '76.5251', 1, '2024-12-22 23:28:54', '2024-12-26 00:34:58'),
(218, 'shivali', 'shivalishanu2003@gmail.com', '', 'IN', 264, '1734932654_6768f8ae7407e.pdf', 1270454, '31.6841', '76.5251', 1, '2024-12-23 00:14:14', '2024-12-23 00:14:14'),
(219, 'Kiran Lata Attri ', 'kiranattri53@gmail.com', '', 'IN', 265, '1734932655_6768f8af800e9.pdf', 1270454, '31.6841', '76.5251', 1, '2024-12-23 00:14:15', '2024-12-23 00:14:15'),
(220, 'Aarti Thakur', 'aartithakur0199@gmail.com', '', 'IN', 266, '', 6954929, '28.4961', '77.536', 1, '2024-12-23 00:45:42', '2024-12-23 00:45:42'),
(221, 'Ashish Patial', 'ashishpatial66@gmail.com', '', 'IN', 267, '1734934570_6769002a93030.docx', 1270454, '31.6841', '76.5251', 1, '2024-12-23 00:46:10', '2024-12-23 00:46:10'),
(224, 'palvi', 'palvipalu53@gmail.com', '', 'IN', 270, '1734944121_67692579a6062.docx', 1272832, '32.2201', '76.3201', 1, '2024-12-23 03:25:21', '2024-12-23 03:25:21'),
(225, 'Shivali', '301998shivali@gmail.com', '', 'IN', 271, '1734944512_6769270090c45.docx', 1270454, '31.6841', '76.5251', 1, '2024-12-23 03:31:52', '2024-12-23 03:31:52'),
(226, 'anchal sharma ', 'anchalsharma7327@gmail.com', '', 'IN', 272, '', 1270454, '31.6841', '76.5251', 1, '2024-12-25 23:43:39', '2024-12-25 23:43:39'),
(227, 'shivali', 'sonishivali831@gmail.com', '', 'IN', 273, '', 1270454, '31.6841', '76.5251', 1, '2024-12-26 00:20:59', '2024-12-26 00:20:59'),
(228, 'Rupali', 'kangorupali192@gmail.com', '', 'IN', 274, '', 1270454, '31.6841', '76.5251', 1, '2024-12-26 00:21:01', '2024-12-26 00:21:01'),
(229, 'Neha sharma', 'nehasharma86280@gmail.com', '', 'IN', 275, '1735276633_676e3859588d2.pdf', 1271393, '31.4417', '76.7151', 1, '2024-12-26 23:47:14', '2024-12-26 23:47:14'),
(230, 'Riya Thakur', 'riya99367@gmail.com', '8626837284', 'IN', 276, '', 1270454, '31.6841', '76.5251', 1, '2024-12-26 23:50:48', '2025-03-18 11:30:15'),
(231, 'Nitin thakur', 'nt039826@gmail.com', '', 'IN', 277, '', 1270454, '31.6841', '76.5251', 1, '2024-12-27 00:31:07', '2024-12-27 00:31:07'),
(232, 'Richa kumari', 'richabhatiya82@gmail.com', '', 'IN', 278, '', 1270454, '31.6841', '76.5251', 1, '2024-12-30 00:26:11', '2024-12-30 00:26:11'),
(233, 'payal', 'rajputpayalthakur6@gmail.com', '', 'IN', 279, '', 1270454, '31.6841', '76.5251', 1, '2024-12-30 00:27:11', '2024-12-30 00:27:11'),
(234, 'Ramna 2', 'thakurdisu070@gmail.com', '', 'IN', 280, '', 1270454, '31.6841', '76.5251', 1, '2024-12-31 23:22:17', '2024-12-31 23:22:17'),
(235, 'Reema Dhiman', 'reemadhiman@yopmail.com', '9876543219', 'IN', 281, '1736143111.pdf', 1274746, '30.7363', '76.7884', 1, '2025-01-06 00:23:58', '2025-01-06 00:23:58'),
(237, 'Sanjay kaundal', 'sanjay9805961997@gmail.com', '', 'IN', 283, '', 1270454, '31.6841', '76.5251', 1, '2025-01-07 01:30:24', '2025-01-07 01:30:24'),
(238, 'Divyank Nandan', 'divyanknandan75@gmail.com', '', 'IN', 284, '', 1277333, '12.9719', '77.5937', 1, '2025-01-08 16:56:43', '2025-01-08 16:56:43'),
(242, 'sangavi.J', 'sangavij2001@gmail.com', '', 'IN', 288, '', 1257629, '11.6512', '78.1587', 1, '2025-01-17 03:42:05', '2025-01-17 03:42:05'),
(244, 'Priyanka', 'priyanka13799@gmail.com', '', 'IN', 294, '', 1270454, '31.6841', '76.5251', 1, '2025-02-07 03:01:20', '2025-02-07 03:01:20'),
(245, 'Pooja Thakur ', 'thakur17pooja@gmail.com', '', 'IN', 295, '', 1270454, '31.6841', '76.5251', 1, '2025-02-07 03:01:21', '2025-02-07 03:01:21'),
(246, 'Rohini Thakur', 'rohinitha281810@gmail.com', '', 'IN', 296, '', 15000009, '31.8336', '76.5054', 1, '2025-02-07 03:17:44', '2025-02-07 03:17:44'),
(247, 'Mandeep Kaur', 'mandeepk0108@gmail.com', '', 'IN', 297, '', 1274746, '30.7363', '76.7884', 1, '2025-02-10 03:33:52', '2025-02-10 03:33:52'),
(248, 'Aaditya Thakur', 'at9816940915@gmail.com', '', 'IN', 305, '1743751533.docx', 15000121, '31.8336', '76.5054', 1, '2025-04-04 01:55:33', '2025-04-04 01:55:33'),
(249, 'MRidula', 'thakurmridula585@gmail.com', '', 'IN', 306, '', 15000121, '31.8336', '76.5054', 1, '2025-04-04 01:55:37', '2025-04-04 01:55:37'),
(250, 'shivani', 'shivanishivu98168@gmail.com', '', 'IN', 307, '', 15000011, '31.8336', '76.5054', 1, '2025-04-04 02:17:52', '2025-04-04 02:17:52'),
(251, 'muskan ', 'mc5404393@gmail.com', '', 'IN', 308, '', 15000010, '31.8336', '76.5054', 1, '2025-04-04 02:18:35', '2025-04-04 02:18:35'),
(252, 'Palak kumari', 'palakranaa7@gmail.com', '', 'IN', 309, '', 15000055, '31.8336', '76.5054', 1, '2025-04-04 02:22:19', '2025-04-04 02:22:19'),
(253, 'shailja kumari', 'shailjakumari2311@gmail.com', '', 'IN', 310, '', 15000120, '31.8336', '76.5054', 1, '2025-04-04 02:24:31', '2025-04-04 02:24:31'),
(254, 'Diksha Devi ', 'diksha80911@gmail.com', '', 'IN', 311, '', 15000012, '31.8336', '76.5054', 1, '2025-04-04 02:24:33', '2025-04-04 02:24:33'),
(255, 'Diksha Chauhan ', 'Anchuchauhan4@gmail.com', '', 'IN', 313, '', 1254415, '31.8336', '76.5054', 1, '2025-04-04 02:38:23', '2025-04-04 02:38:23'),
(256, 'Diksha Chauhan ', 'anchuchauhan4@gmai.com', '', 'IN', 314, '', 1254415, '31.8336', '76.5054', 1, '2025-04-04 02:48:25', '2025-04-04 02:48:25'),
(257, 'muskan pathania ', 'pathaniamuskan6@gmail.com', '', 'IN', 316, '', 1270454, '31.6841', '76.5251', 1, '2025-04-04 03:36:28', '2025-04-04 03:36:28'),
(258, 'Kanika Thakur', 'kanikathakur422@gmail.com', '9805399020', 'IN', 317, '1779097810.pdf', 15000001, '31.8336', '76.5054', 1, '2025-04-04 03:37:14', '2026-05-18 04:20:10'),
(259, 'Neha', 'n42520565@gmail.com', '9317604609', 'IN', 318, '1745988954.docx', 1254415, '31.8336', '76.5054', 1, '2025-04-04 03:37:47', '2025-04-29 23:25:54'),
(260, 'Nidhi', 's.nidhi1119@gmail.com', '7807686061', 'IN', 319, '', 15000006, '31.8336', '76.5054', 1, '2025-04-04 03:53:34', '2026-05-16 00:10:49'),
(261, 'Nikita', 'nikitamalhotra026@gmail.com', '', 'IN', 320, '', 1254415, '31.8336', '76.5054', 1, '2025-04-04 23:30:40', '2025-04-04 23:30:40'),
(262, 'Aman Thakur', 'amu9971106105@gmail.com', '', 'IN', 321, '', 1274746, '30.7363', '76.7884', 1, '2025-04-04 23:30:53', '2025-04-04 23:30:53'),
(263, 'Vishal Jaswal', 'vishaljaswal1357@gmail.com', '', 'IN', 322, '', 15000006, '31.8336', '76.5054', 1, '2025-04-04 23:31:06', '2025-04-04 23:31:06'),
(264, 'abhay ', 'abhayrana892005@gmail.com', '', 'IN', 323, '', 15000006, '31.8336', '76.5054', 1, '2025-04-04 23:31:40', '2025-04-04 23:31:40'),
(265, 'Manish Sharma', 'mk7876136740@gmail.com', '', 'IN', 324, '', 15000002, '31.8336', '76.5054', 1, '2025-04-04 23:32:04', '2025-04-04 23:32:04'),
(266, 'Rajinu', 'rajinukhan@gmail.com', '7876761158', 'IN', 325, '', 1270454, '31.6841', '76.5251', 1, '2025-04-04 23:33:37', '2025-06-27 05:11:03'),
(267, 'alisha rani', 'alisharani73461@gmail.com', '7807796251', 'IN', 326, '', 15000011, '31.8336', '76.5054', 1, '2025-04-04 23:35:16', '2025-04-04 23:43:25'),
(268, 'siya', 'siyadevi44732@gmail.com', '', 'IN', 327, '', 1270454, '31.6841', '76.5251', 1, '2025-04-04 23:35:19', '2025-04-04 23:35:19'),
(269, 'Virendersingh', 'g31160701@gmail.com', '8091184096', 'IN', 328, '', 15000002, '31.8336', '76.5054', 1, '2025-04-04 23:36:10', '2025-06-17 23:56:49'),
(270, 'Prince Thakur', 'thakurprince0075555@gmail.com', '', 'IN', 329, '', 15000006, '31.8336', '76.5054', 1, '2025-04-04 23:41:03', '2025-04-04 23:41:03'),
(271, 'Bhumika khanam ', 'bhumikakhan916@gmail.com', '', 'IN', 330, '', 15000004, '31.8336', '76.5054', 1, '2025-04-04 23:45:15', '2025-04-04 23:45:15'),
(272, 'Anshul changra ', 'anshulchangra7028@gmail.com', '', 'IN', 331, '', 15000002, '31.8336', '76.5054', 1, '2025-04-04 23:55:39', '2025-04-04 23:55:39'),
(273, 'Vishal Dhatwalia ', 'dhatwalia207@gmail.com', '', 'IN', 332, '', 15000001, '31.8336', '76.5054', 1, '2025-04-04 23:55:52', '2025-04-04 23:55:52'),
(274, 'Tarun kumar', 'mrtarun78767@gmail.com', '', 'IN', 333, '', 15000002, '31.8336', '76.5054', 1, '2025-04-04 23:56:01', '2025-04-04 23:56:01'),
(275, 'varun sharma ', 'officialvarunsharma54@gmail.com', '', 'IN', 334, '', 15000001, '31.8336', '76.5054', 1, '2025-04-04 23:56:32', '2025-04-04 23:56:32'),
(276, 'Sahil Patial ', 'patial132004sahil@gmail.com', '', 'IN', 335, '', 1270454, '31.6841', '76.5251', 1, '2025-04-04 23:57:54', '2025-04-04 23:57:54'),
(277, 'NIKHIL DHIMAN', 'dgd80962@gmail.com', '7807724748', 'IN', 336, '1758981020.pdf', 1270454, '31.6841', '76.5251', 1, '2025-04-04 23:57:56', '2025-09-27 08:20:20'),
(278, 'Mohit Sharma', 'mohitsharma21748@gmail.com', '', 'IN', 337, '', 15000002, '31.8336', '76.5054', 1, '2025-04-04 23:58:14', '2025-04-04 23:58:14'),
(279, 'sahil dhariwal', 'sahildhariwal031@gmail.com', '', 'IN', 338, '', 15000008, '31.8336', '76.5054', 1, '2025-04-04 23:58:16', '2025-04-04 23:58:16'),
(280, 'priti', 'preetithakur652002@gmail.com', '+918219289', 'IN', 339, '1743832655.docx', 15000121, '31.8336', '76.5054', 1, '2025-04-04 23:58:20', '2025-04-05 00:27:35'),
(282, 'Neha ', 'n8433011@gmail.com', '', 'IN', 341, '', 15000011, '31.8336', '76.5054', 1, '2025-04-05 00:00:06', '2025-04-05 00:00:06'),
(283, 'Yogesh kumar', 'nkumar97518@gmail.com', '7876623234', 'IN', 342, '1777116669.pdf', 15000006, '31.8336', '76.5054', 1, '2025-04-05 00:00:42', '2026-04-25 06:01:09'),
(284, 'Gaurav bhatia', 'gauravbhatiatanu555@gmail.com', '', 'IN', 343, '', 15000002, '31.8336', '76.5054', 1, '2025-04-05 00:02:32', '2025-04-05 00:02:32'),
(285, 'Ashish Bhatt', 'bashish506@gmail.com', '', 'IN', 344, '', 1270454, '31.6841', '76.5251', 1, '2025-04-05 00:14:14', '2025-04-05 00:14:14'),
(286, 'Diksha Chauhan ', 'Dikshachauhanhp@gmail.com', '', 'IN', 345, '', 1254415, '31.8336', '76.5054', 1, '2025-04-05 01:12:31', '2025-04-05 01:12:31'),
(290, 'Vijay Kumar Dogra ', 'vijaykdogra889@gmail.com', '', 'IN', 353, '1749528930.doc', 1270454, '31.6841', '76.5251', 1, '2025-06-09 22:45:30', '2025-06-09 22:45:30'),
(292, 'Gourav Verma', 'gouravverma@yopmail.com', '', 'IN', 362, '1750843012.pdf', 1274746, '30.7363', '76.7884', 1, '2025-06-25 03:46:52', '2025-06-25 03:46:52'),
(294, 'Sachin Seth', 'sachinseth999999@gmail.com', '', 'IN', 366, '1753126083_687e94c3ef3ff.pdf', 223, '223', '223', 1, '2025-07-21 13:58:04', '2025-07-21 13:58:04'),
(296, 'Kajal Sharma ', 'kajal21@gmail.com', '', 'IN', 371, '', 8, '8', '8', 1, '2025-07-31 00:03:23', '2025-07-31 00:03:23'),
(298, 'pooja', 'poojarana39706@gmail.com', '', 'IN', 375, '1754972139_689abfebf2f01.pdf', 205, '205', '205', 1, '2025-08-11 22:45:39', '2025-08-11 22:45:39'),
(299, 'Komal Thakur', 'devilkomu@gmail.com', '', 'IN', 376, '', 1, '1', '1', 1, '2025-09-12 03:46:37', '2025-09-12 03:46:37'),
(300, 'shivani', 'shivanidogra3158@gmail.com', '', 'IN', 377, '', 13, '13', '13', 1, '2025-09-12 03:47:18', '2025-09-12 03:47:18'),
(301, 'Anil kumar', 'anilrajbhar3345@gmail.com', '', 'IN', 385, '', 225, '225', '225', 1, '2025-09-30 15:39:46', '2025-09-30 15:39:46'),
(302, 'Arju sharma ', 'sharmaarju617@gmail.com', '7876306371', 'IN', 386, '1759906886_68e60c469df2d.pdf', 12, '12', '12', 1, '2025-10-08 01:31:27', '2025-10-08 01:43:16'),
(303, 'Shubham Thakur', 'subhamthakur980@gmail.com', '', 'IN', 387, '1759907275_68e60dcb55a5d.pdf', 8, '8', '8', 1, '2025-10-08 01:37:55', '2025-10-08 01:37:55'),
(304, 'Nidhi kumari ', 'nidhi6thakur@gmail.com', '', 'IN', 388, '1759907286_68e60dd615571.docx', 8, '8', '8', 1, '2025-10-08 01:38:06', '2025-10-08 01:38:06'),
(305, 'Harish Kumar', 'hk12121209@gmail.com', '', 'IN', 389, '1761661873_6900d3b1b509c.pdf', 216, '216', '216', 1, '2025-10-28 09:01:13', '2025-10-28 09:01:13'),
(306, 'Harish Kumar', 'stylox.rishu009@gmail.com', '', 'IN', 390, '1761661995_6900d42b2254e.pdf', 216, '216', '216', 1, '2025-10-28 09:03:15', '2025-10-28 09:03:15'),
(307, 'Vinay Gupta', 'vgupta.hp@gmail.com', '', 'IN', 396, '', 4, '4', '4', 1, '2026-01-29 08:51:45', '2026-01-29 08:51:45'),
(308, 'ramita ', 'ramitasingh7055565803@gmail.com', '', 'IN', 399, '1776489411_69e313c3abaea.pdf', 830, '830', '830', 1, '2026-04-17 23:46:51', '2026-04-17 23:46:51'),
(309, 'Raman Kumar', 'raman.kumar.mern@gmail.com', '', 'IN', 400, '', 1, '1', '1', 1, '2026-04-28 08:00:32', '2026-04-28 08:00:32'),
(310, 'Sonam Sharma ', 'sonamsharma82196@gmail.com', '', 'IN', 401, '1777445315_69f1a9c333217.pdf', 4, '4', '4', 1, '2026-04-29 01:18:35', '2026-04-29 01:18:35'),
(311, 'payal', 'kumaripayal78k@gmail.com', '', 'IN', 402, '1777445718_69f1ab56dd482.pdf', 4, '4', '4', 1, '2026-04-29 01:25:18', '2026-04-29 01:25:18'),
(312, 'Kranti Thakur ', 'kranti10122000@gmail.com', '', 'IN', 403, '1777446227.pdf', 1, '1', '1', 1, '2026-04-29 01:33:47', '2026-04-29 01:33:47'),
(313, 'Tanu Kumari ', 'chaudharytanu921@gmail.com', '8894229120', 'IN', 404, '1777446587_69f1aebbcf17c.pdf', 13, '13', '13', 1, '2026-04-29 01:39:47', '2026-05-11 06:16:52'),
(314, 'Palak Thakur ', 'palak47265thakur@gmail.com', '', 'IN', 405, '1778048353_69fadd6114e69.pdf', 4, '4', '4', 1, '2026-05-06 00:49:13', '2026-05-06 00:49:13'),
(315, 'payal thakur', 'payal2052415@gmail.com', '', 'IN', 406, '1778048369_69fadd712dbc6.pdf', 4, '4', '4', 1, '2026-05-06 00:49:29', '2026-05-06 00:49:29'),
(316, 'Muskan', 'mc9939422@gmail.com', '', 'IN', 407, '', 13, '13', '13', 1, '2026-05-07 00:53:53', '2026-05-07 00:53:53'),
(318, 'Reeta Devi', 'rd2005reeta@gmail.com', '', 'IN', 409, '', 4, '4', '4', 1, '2026-05-08 01:02:02', '2026-05-08 01:02:02'),
(319, 'Rajat Kumar', 'rajat167kumar1@gmail.com', '', 'IN', 410, '', 13, '13', '13', 1, '2026-05-08 02:12:04', '2026-05-08 02:12:04'),
(320, 'Pramod Kumar ', 'pramodkumar99128@gmail.com', '', 'IN', 411, '1778226219_69fd942b21bb7.pdf', 8, '8', '8', 1, '2026-05-08 02:13:39', '2026-05-08 02:13:39'),
(321, 'keshav patyal', 'patyalkeshav16@gmail.com', '', 'IN', 412, '', 6, '6', '6', 1, '2026-05-08 02:29:52', '2026-05-08 02:29:52'),
(322, 'mukesh kumar', 'listenraj@gmail.com', '', 'IN', 414, '', 527, '527', '527', 1, '2026-05-08 03:16:15', '2026-05-08 03:16:15'),
(323, 'Vishal ', 'vishalsubha2024@gmail.com', '', 'IN', 415, '', 8, '8', '8', 1, '2026-05-08 07:56:20', '2026-05-08 07:56:20'),
(324, 'sanjana thakur ', 'sanjanathakur52690@gmail.com', '7650083111', 'IN', 416, '1778488242.pdf', 8, '8', '8', 1, '2026-05-09 01:04:56', '2026-05-11 03:00:42'),
(325, 'Rajni Bala', 'devansh332015@gmail.com', '', 'IN', 417, '', 8, '8', '8', 1, '2026-05-11 23:43:51', '2026-05-11 23:43:51'),
(326, 'Amit Rajput', 'amitr48000@gmail.com', '', 'IN', 418, '', 4, '4', '4', 1, '2026-05-12 01:04:10', '2026-05-12 01:04:10'),
(327, 'Priya', 'chaudharypihuu@gmail.com', '', 'IN', 419, '1779164198.docx', 13, '13', '13', 1, '2026-05-18 22:46:38', '2026-05-18 22:46:38'),
(328, 'Bandna', 'bansalbandna318@gmail.com', '', 'IN', 420, '', 6, '6', '6', 1, '2026-05-18 22:51:32', '2026-05-18 22:51:32'),
(329, 'mukesh kumar Test2', 'mukesh.vickeykatoch@gmail.com', '', 'IN', 421, '', 219, '219', '219', 1, '2026-05-21 11:48:51', '2026-05-21 11:48:51'),
(331, 'Riya', 'pathaniariya010@gmail.com', '', 'IN', 423, '', 8, '8', '8', 1, '2026-05-21 23:24:01', '2026-05-21 23:24:01'),
(332, 'Riya', 'pathaniariya010@gmail.com', '', 'IN', 424, '', 8, '8', '8', 1, '2026-05-21 23:24:01', '2026-05-21 23:24:01'),
(334, 'eren ', 'adityakatoch0120@gamil.com', '', 'IN', 426, '1779429594_6a0ff0da3b406.docx', 85, '85', '85', 1, '2026-05-22 00:29:54', '2026-05-22 00:29:54'),
(335, 'Homelander ', 'adityakatoch0120@gamit.com', '', 'IN', 427, '1779430464_6a0ff44056528.docx', 133, '133', '133', 1, '2026-05-22 00:44:24', '2026-05-22 00:44:24'),
(336, 'Homelander ', 'adityakatoch0120@gamit.com', '', 'IN', 428, '1779430464_6a0ff440a02ec.docx', 133, '133', '133', 1, '2026-05-22 00:44:24', '2026-05-22 00:44:24'),
(337, 'pooja sharma', 'Poojasharma2822005@gmail.com', '', 'IN', 429, '1779856837_6a1675c60103f.pdf', 7, '7', '7', 1, '2026-05-26 23:10:38', '2026-05-26 23:10:38'),
(340, 'vaishali kaushal', 'vaishalikaushal969@gmail.com', '', 'IN', 432, '1780043751_6a194fe74ae26.pdf', 12, '12', '12', 1, '2026-05-29 03:05:51', '2026-05-29 03:05:51'),
(343, 'Anshita ', 'anshitaa016@gmail.com', '', 'IN', 434, '1780119347_6a1a7733e7367.pdf', 11, '11', '11', 1, '2026-05-30 00:05:48', '2026-05-30 00:05:48'),
(346, 'Chandan Thakur', 'thakurchandan345@gmail.com', '', 'IN', 438, '1780253315.pdf', 16, '16', '16', 1, '2026-05-31 13:18:35', '2026-05-31 13:18:35'),
(347, 'khushboo ', 'khushichangra446@gmail.com', '', 'IN', 439, '', 3, '3', '3', 1, '2026-05-31 23:40:17', '2026-05-31 23:40:17'),
(353, 'Isha', 'isha90798@gmail.com', '', 'IN', 445, '1780381146_6a1e75da81656.pdf', 57, '57', '57', 1, '2026-06-02 00:49:06', '2026-06-02 00:49:06'),
(354, 'Manshu ', 'thakurmanshu13@gmail.com', '', 'IN', 446, '', 7, '7', '7', 1, '2026-06-02 04:26:29', '2026-06-02 04:26:29'),
(357, 'narayan', 'nakshkumar1313@gmail.com', '', 'IN', 449, '', 1, '1', '1', 1, '2026-06-02 23:28:58', '2026-06-02 23:28:58'),
(359, 'Akshay Kumar', 'ak0184705@gmail.com', '', 'IN', 451, '', 1, '1', '1', 1, '2026-06-03 04:58:56', '2026-06-03 04:58:56'),
(360, 'Ayush Verma ', 'ayushverma8278816578@gmail.com', '', 'IN', 452, '', 8, '8', '8', 1, '2026-06-04 23:30:13', '2026-06-04 23:30:13'),
(361, 'mukesh kumar Test', 'mukesh.vickeykatoch@gmail.com1', '', 'IN', 453, '1780738648.pdf', 225, '225', '225', 1, '2026-06-06 04:07:28', '2026-06-06 04:07:28'),
(362, 'Muskan saroch ', 'msaroch770@gmail.com', '+918629075', 'IN', 454, '1780986989.pdf', 7, '7', '7', 1, '2026-06-08 23:44:43', '2026-06-09 01:06:29'),
(363, 'sapna kumari', '1512kumari.sapna@gmail.com', '', 'IN', 455, '', 13, '13', '13', 1, '2026-06-08 23:45:59', '2026-06-08 23:45:59'),
(364, 'Ankita', 'ankita78768@gmail.com', '', 'IN', 456, '1780983611_6a27a73bc489c.pdf', 7, '7', '7', 1, '2026-06-09 00:10:13', '2026-06-09 00:10:13'),
(365, 'Ankita ', 'ankitathakur00005@gmail.com', '', 'IN', 457, '', 8, '8', '8', 1, '2026-06-10 00:22:59', '2026-06-10 00:22:59'),
(366, 'Kanchana', 'kanchanapatiyal6@gmail.com', '', 'IN', 458, '1781239781_6a2b8fe58cffe.docx', 1, '1', '1', 1, '2026-06-11 23:19:41', '2026-06-11 23:19:41'),
(367, 'komal dogra ', 'komudogra3@gmail.com', '', 'IN', 459, '1781243239_6a2b9d67d0db4.docx', 12, '12', '12', 1, '2026-06-12 00:17:19', '2026-06-12 00:17:19'),
(368, 'Anamika kumari ', 'anamikarana7046@gmail.com', '9015085972', 'IN', 460, '1781243264_6a2b9d8022d14.docx', 55, '55', '55', 1, '2026-06-12 00:17:44', '2026-06-14 02:39:26'),
(369, 'deeksha', 'deekshagoswami098765@gmail.com', '', 'IN', 461, '', 55, '55', '55', 1, '2026-06-18 01:30:13', '2026-06-18 01:30:13'),
(370, 'khushboo', 'patiyalkhushi713@gmail.com', '', 'IN', 462, '', 14, '14', '14', 1, '2026-06-18 01:31:22', '2026-06-18 01:31:22'),
(371, 'shilpa Rana', 'tshivi732@gmail.com', '', 'IN', 463, '1782282521_6a3b791994700.pdf', 12, '12', '12', 1, '2026-06-24 00:58:41', '2026-06-24 00:58:41'),
(372, 'Suraj Kaundal', 'surajkaundal912@gmail.com', '7876221881', 'IN', 464, '1783161809.pdf', 8, '8', '8', 1, '2026-06-27 02:49:19', '2026-07-04 05:13:29'),
(373, 'Tamnna', 'rajputtamnna20@gmail.com', '7876216447', 'IN', 465, '1783061731_6a475ce3825be.pdf', 6, '6', '6', 1, '2026-07-03 01:25:31', '2026-07-03 01:59:30'),
(374, 'Kumari neha', 'kn6294456@gmail.com', '', 'IN', 466, '', 8, '8', '8', 1, '2026-07-03 02:56:13', '2026-07-03 02:56:13'),
(375, 'shabnam bharti', 'shabushabnam491@gmail.com', '', 'IN', 467, '1783067193_6a47723951645.docx', 4, '4', '4', 1, '2026-07-03 02:56:33', '2026-07-03 02:56:33'),
(376, 'Shivani thakur ', 'st6703832@gmail.com', '', 'IN', 468, '1783317675_6a4b44ab42e58.docx', 7, '7', '7', 1, '2026-07-06 00:31:15', '2026-07-06 00:31:15'),
(377, 'Ayush Thakur ', 'atayush48@gmail.com', '', 'IN', 469, '1783324531_6a4b5f737f080.pdf', 8, '8', '8', 1, '2026-07-06 02:25:31', '2026-07-06 02:25:31'),
(378, 'Anjli ', 'anjlidhiman163@gmail.com', '', 'IN', 470, '1783325018_6a4b615a4a135.pdf', 8, '8', '8', 1, '2026-07-06 02:33:38', '2026-07-06 02:33:38'),
(379, 'Sejal Gautam', 'sejalgautam387@gmail.com', '', 'IN', 471, '1783325554.pdf', 4, '4', '4', 1, '2026-07-06 02:42:34', '2026-07-06 02:42:34'),
(380, 'Ritin dohar', 'ritindohar87@gmail.com', '', 'IN', 472, '', 204, '204', '204', 1, '2026-07-06 03:08:59', '2026-07-06 03:08:59'),
(381, 'Raman Choudhary', 'ramanchoudhary716@gmail.com', '', 'IN', 473, '', 204, '204', '204', 1, '2026-07-06 03:09:23', '2026-07-06 03:09:23'),
(382, 'Anuj Kumar ', 'anujkumar1111hh@gmail.com', '', 'IN', 474, '', 204, '204', '204', 1, '2026-07-06 03:10:26', '2026-07-06 03:10:26'),
(383, 'Prince Thakur', 'www.princethakur780@gmail.com', '', 'IN', 475, '1783407692_6a4ca44ca9a13.docx', 8, '8', '8', 1, '2026-07-07 01:31:32', '2026-07-07 01:31:32'),
(384, 'Rishabh Dhiman ', 'rishabhdhiman090@gmail.com', '', 'IN', 476, '1783407723_6a4ca46b5673d.docx', 12, '12', '12', 1, '2026-07-07 01:32:04', '2026-07-07 01:32:04');

-- --------------------------------------------------------

--
-- Table structure for table `JWroles`
--

CREATE TABLE `JWroles` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `display_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
  `updated_at` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `JWrole_users`
--

CREATE TABLE `JWrole_users` (
  `role_id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `JWsalary_type`
--

CREATE TABLE `JWsalary_type` (
  `id` int UNSIGNED NOT NULL,
  `translation_lang` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `translation_of` int UNSIGNED DEFAULT NULL,
  `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `lft` int UNSIGNED DEFAULT NULL,
  `rgt` int UNSIGNED DEFAULT NULL,
  `depth` int UNSIGNED DEFAULT NULL,
  `active` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWsalary_type`
--

INSERT INTO `JWsalary_type` (`id`, `translation_lang`, `translation_of`, `name`, `lft`, `rgt`, `depth`, `active`) VALUES
(1, 'en', 1, 'hour', NULL, NULL, NULL, 1),
(2, 'en', 2, 'day', NULL, NULL, NULL, 1),
(3, 'en', 3, 'month', NULL, NULL, NULL, 1),
(4, 'en', 4, 'year', NULL, NULL, NULL, 1),
(5, 'fr', 1, 'heure', NULL, NULL, NULL, 1),
(6, 'fr', 2, 'jour', NULL, NULL, NULL, 1),
(7, 'fr', 3, 'mois', NULL, NULL, NULL, 1),
(8, 'fr', 4, 'année', NULL, NULL, NULL, 1),
(9, 'es', 1, 'hour', NULL, NULL, NULL, 1),
(10, 'es', 2, 'day', NULL, NULL, NULL, 1),
(11, 'es', 3, 'month', NULL, NULL, NULL, 1),
(12, 'es', 4, 'year', NULL, NULL, NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `JWsaved_ads`
--

CREATE TABLE `JWsaved_ads` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `ad_id` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `JWsaved_search`
--

CREATE TABLE `JWsaved_search` (
  `id` int UNSIGNED NOT NULL,
  `country_code` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `keyword` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT 'To show',
  `query` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `count` int UNSIGNED DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `JWsessions`
--

CREATE TABLE `JWsessions` (
  `id` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `payload` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci,
  `last_activity` int UNSIGNED DEFAULT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `ip_address` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT '',
  `user_agent` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `JWsettings`
--

CREATE TABLE `JWsettings` (
  `id` int UNSIGNED NOT NULL,
  `key` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `value` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci,
  `description` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `field` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `parent_id` int UNSIGNED DEFAULT NULL,
  `lft` int UNSIGNED DEFAULT NULL,
  `rgt` int UNSIGNED DEFAULT NULL,
  `depth` int UNSIGNED DEFAULT NULL,
  `active` tinyint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWsettings`
--

INSERT INTO `JWsettings` (`id`, `key`, `name`, `value`, `description`, `field`, `parent_id`, `lft`, `rgt`, `depth`, `active`, `created_at`, `updated_at`) VALUES
(1, 'app_name', 'App Name', 'jobswaale', 'Website name', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 2, 13, 1, 1, NULL, '2016-11-03 17:30:11'),
(2, 'app_logo', 'Logo', NULL, 'Website Logo', '{\"name\":\"value\",\"label\":\"Logo\",\"type\":\"image\",\"upload\":\"true\",\"disk\":\"uploads\",\"default\":\"app/default/logo.png\"}', 0, 3, 4, 1, 1, NULL, '2016-06-14 22:27:49'),
(3, 'app_slogan', 'App Slogan', 'jobswaale', 'Website slogan (for Meta Title)', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 5, 6, 1, 1, NULL, '2016-11-03 17:30:24'),
(4, 'app_theme', 'Theme', '', 'Supported: blue, yellow, green, red (or empty)', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"select_from_array\",\"options\":{\"default\":\"Default\",\"blue\":\"Blue\",\"yellow\":\"Yellow\",\"green\":\"Green\",\"red\":\"Red\"}}', 0, 7, 8, 1, 1, NULL, '2016-11-04 02:28:17'),
(5, 'app_email', 'Email', 'jobswaale@yopmail.com', 'The email address that all emails from the contact form will go to.', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"email\"}', 0, 9, 10, 1, 1, NULL, '2016-11-03 15:41:13'),
(6, 'app_phone_number', 'Phone number', NULL, 'Website phone number', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 11, 12, 1, 1, NULL, '2016-06-14 22:27:49'),
(7, 'activation_geolocation', 'Geolocation activation', '0', 'Geolocation activation', '{\"name\":\"value\",\"label\":\"Activation\",\"type\":\"checkbox\"}', 0, 16, 21, 1, 1, NULL, '2016-10-23 08:21:20'),
(8, 'app_default_country', 'Default Country', 'IN', 'Default country (ISO alpha-2 codes - e.g. US)', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 17, 18, 1, 1, NULL, '2016-11-04 04:18:31'),
(9, 'activation_country_flag', 'Show country flag on top', '1', 'Show country flag on top page', '{\"name\":\"value\",\"label\":\"Activation\",\"type\":\"checkbox\"}', 0, 19, 20, 1, 1, NULL, '2025-03-12 01:11:07'),
(10, 'activation_guests_can_post', 'Guests can post Ads', '1', 'Guest can post Ad', '{\"name\":\"value\",\"label\":\"Activation\",\"type\":\"checkbox\"}', 0, 24, 31, 1, 1, NULL, '2016-10-23 08:21:20'),
(11, 'require_users_activation', 'Users activation required', '0', 'Users activation required', '{\"name\":\"value\",\"label\":\"Required\",\"type\":\"checkbox\"}', 0, 25, 26, 1, 1, NULL, '2016-10-23 08:21:20'),
(12, 'require_ads_activation', 'Ads activation required', '0', 'Ads activation required', '{\"name\":\"value\",\"label\":\"Required\",\"type\":\"checkbox\"}', 0, 29, 30, 1, 1, NULL, '2016-10-23 08:21:20'),
(13, 'activation_social_login', 'Social Login Activation', '0', 'Allow users to connect via social networks', '{\"name\":\"value\",\"label\":\"Required\",\"type\":\"checkbox\"}', 0, 44, 45, 1, 1, NULL, '2016-10-23 08:21:20'),
(14, 'activation_facebook_comments', 'Facebook Comments activation', '0', 'Allow Facebook comments on single page', '{\"name\":\"value\",\"label\":\"Required\",\"type\":\"checkbox\"}', 0, 42, 43, 1, 1, NULL, '2016-10-23 08:21:20'),
(15, 'show_powered_by', 'Show Powered by', '1', 'Show Powered by infos', '{\"name\":\"value\",\"label\":\"Activation\",\"type\":\"checkbox\"}', 0, 32, 33, 1, 1, NULL, '2016-10-23 08:21:20'),
(16, 'google_site_verification', 'Google site verification content', NULL, 'Google site verification content', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 34, 37, 1, 1, NULL, '2016-10-23 08:21:20'),
(17, 'msvalidate', 'Bing site verification content', NULL, 'Bing site verification content', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 33, 34, 1, 1, NULL, '2016-06-14 22:28:49'),
(18, 'alexa_verify_id', 'Alexa site verification content', NULL, 'Alexa site verification content', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 35, 36, 1, 1, NULL, '2016-06-14 22:28:49'),
(19, 'activation_home_stats', 'Show Homepage Stats', '1', 'Show Homepage Stats (bottom page)', '{\"name\":\"value\",\"label\":\"Activation\",\"type\":\"checkbox\"}', 0, 38, 39, 1, 1, NULL, '2016-10-23 08:21:20'),
(20, 'tracking_code', 'Tracking Code', '', 'Tracking Code (ex: Google Analytics Code)', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"textarea\",\"hint\":\"Paste your Google Analytics (or other) tracking code here. This will be added into the footer. <br>Please <strong>do not</strong> include the &lt;script&gt; tags.\"}', 0, 40, 41, 1, 1, NULL, '2016-10-23 08:21:20'),
(21, 'facebook_page_url', 'Facebook - Page URL', 'https://web.facebook.com/bedigitcom', 'Website Facebook Page URL', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 46, 55, 1, 1, NULL, '2016-10-29 10:47:03'),
(22, 'facebook_page_id', 'Facebook - Page ID', '806182476160185', 'Website Facebook Page ID (Not username)', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 49, 50, 1, 1, NULL, '2016-10-23 08:21:20'),
(23, 'facebook_client_id', 'Facebook Client ID', '', 'Facebook Client ID', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 51, 52, 1, 1, NULL, '2016-10-23 08:21:20'),
(24, 'facebook_client_secret', 'Facebook Client Secret', '', 'Facebook Client Secret', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 53, 54, 1, 1, NULL, '2016-10-23 08:21:20'),
(25, 'google_client_id', 'Google Client ID', '', 'Google Client ID', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 56, 61, 1, 1, NULL, '2016-10-23 08:21:20'),
(26, 'google_client_secret', 'Google Client Secret', '', 'Google Client Secret', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 57, 58, 1, 1, NULL, '2016-10-23 08:21:20'),
(27, 'googlemaps_key', 'Google Maps key', '', 'Google Maps key', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 59, 60, 1, 1, NULL, '2016-10-23 08:21:20'),
(28, 'twitter_url', 'Twitter - URL', 'https://twitter.com/bedigit', 'Website Twitter URL', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 62, 69, 1, 1, NULL, '2016-10-29 10:47:16'),
(29, 'twitter_username', 'Twitter - Username', 'bedigit', 'Website Twitter username', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 63, 64, 1, 1, NULL, '2016-10-29 10:47:29'),
(30, 'twitter_client_id', 'Twitter Client ID', NULL, 'Twitter Client ID', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 65, 66, 1, 0, NULL, '2016-10-23 08:21:20'),
(31, 'twitter_client_secret', 'Twitter Client Secret', NULL, 'Twitter Client Secret', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 67, 68, 1, 0, NULL, '2016-10-23 08:21:20'),
(32, 'activation_recaptcha', 'Recaptcha activation', '0', 'Recaptcha activation', '{\"name\":\"value\",\"label\":\"Activation\",\"type\":\"checkbox\"}', 0, 70, 75, 1, 1, NULL, '2016-10-23 08:21:20'),
(33, 'recaptcha_public_key', 'reCAPTCHA public key', '', 'reCAPTCHA public key', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 71, 72, 1, 1, NULL, '2016-10-23 08:21:20'),
(34, 'recaptcha_private_key', 'reCAPTCHA private key', '', 'reCAPTCHA private key', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 73, 74, 1, 1, NULL, '2016-10-23 08:21:20'),
(35, 'mail_driver', 'Mail driver', 'mail', 'e.g. smtp, mail, mailgun, mandrill, ses', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"select_from_array\",\"options\":{\"smtp\":\"SMTP\",\"mailgun\":\"Mailgun\",\"mandrill\":\"Mandrill\",\"ses\":\"Amazon SES\",\"mail\":\"PHP Mail\",\"sendmail\":\"Sendmail\"}}', 0, 76, 87, 1, 1, NULL, '2016-10-23 08:21:20'),
(36, 'mail_host', 'Mail host', '', 'SMTP host', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 77, 78, 1, 1, NULL, '2016-10-23 08:21:20'),
(37, 'mail_port', 'Mail port', '', 'SMTP port (e.g. 25, 587, ...)', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 79, 80, 1, 1, NULL, '2016-10-23 08:21:20'),
(38, 'mail_encryption', 'Mail encryption', 'tls', 'SMTP encryption (e.g. tls, ssl, starttls)', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 81, 82, 1, 1, NULL, '2016-10-23 08:21:20'),
(39, 'mail_username', 'Mail username', '', 'SMTP username', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 83, 84, 1, 1, NULL, '2016-10-23 08:21:20'),
(40, 'mail_password', 'Mail password', '', 'SMTP password', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 85, 86, 1, 1, NULL, '2016-10-23 08:21:20'),
(41, 'mailgun_domain', 'Mailgun domain', '', 'Mailgun domain', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 88, 91, 1, 1, NULL, '2016-10-23 08:21:20'),
(42, 'mailgun_secret', 'Mailgun secret', '', 'Mailgun secret', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 89, 90, 1, 1, NULL, '2016-10-23 08:21:20'),
(43, 'mandrill_secret', 'Mandrill secret', NULL, 'Mandrill secret', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 92, 93, 1, 1, NULL, '2016-10-23 08:21:20'),
(44, 'ses_key', 'SES key', NULL, 'SES key', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 94, 99, 1, 1, NULL, '2016-10-23 08:21:20'),
(45, 'ses_secret', 'SES secret', NULL, 'SES secret', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 95, 96, 1, 1, NULL, '2016-10-23 08:21:20'),
(46, 'ses_region', 'SES region', 'eu-west-1', 'SES region', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 97, 98, 1, 1, NULL, '2016-10-23 08:21:20'),
(47, 'stripe_secret', 'Stripe secret', NULL, 'Stripe secret', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 109, 110, 1, 0, NULL, '2016-10-23 08:21:20'),
(48, 'stripe_key', 'Stripe key', NULL, 'Stripe key', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 108, 111, 1, 0, NULL, '2016-10-23 08:21:20'),
(49, 'sparkpost_secret', 'Sparkpost secret', NULL, 'Sparkpost secret', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 112, 113, 1, 0, NULL, '2016-10-23 08:21:20'),
(50, 'app_cache_expire', 'Cache Expire duration', '60', 'Cache Expire duration (in seconde)', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 114, 121, 1, 1, NULL, '2016-10-23 08:21:20'),
(51, 'app_cookie_expire', 'Cookie Expire duration', '2592000', 'Cookie Expire duration (in seconde)', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 115, 116, 1, 1, NULL, '2016-10-23 08:21:20'),
(52, 'activation_minify_html', 'HTML Minify activation', '0', 'Optimization - HTML Minify activation', '{\"name\":\"value\",\"label\":\"Activation\",\"type\":\"checkbox\"}', 0, 117, 118, 1, 1, NULL, '2016-10-23 08:21:21'),
(53, 'activation_http_cache', 'HTTP Cache activation', '0', 'Optimization - HTTP Cache activation', '{\"name\":\"value\",\"label\":\"Activation\",\"type\":\"checkbox\"}', 0, 119, 120, 1, 1, NULL, '2016-10-23 08:21:21'),
(54, 'show_country_svgmap', 'Show country SVG map', '1', 'Show country SVG map on the homepage', '{\"name\":\"value\",\"label\":\"Show\",\"type\":\"checkbox\"}', 0, 122, 123, 1, 1, NULL, '2016-10-23 08:21:21'),
(55, 'ads_pictures_number', 'Ad\'s photos number', '1', 'Ad\'s photos number', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 14, 15, 1, 1, NULL, '2016-10-29 10:47:54'),
(56, 'show_ad_on_googlemap', 'Show Ads on Google Maps', '0', 'Show Ads on Google Maps (Single page only)', '{\"name\":\"value\",\"label\":\"Show\",\"type\":\"checkbox\"}', 0, 22, 23, 1, 1, NULL, '2016-10-25 21:21:11'),
(57, 'custom_css', 'Custom CSS', NULL, 'Custom CSS for your site', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"textarea\",\"hint\":\"Please <strong>do not</strong> include the &lt;style&gt; tags.\"}', 0, 124, 125, 1, 1, NULL, '2016-10-23 08:21:21'),
(58, 'ads_review_activation', 'Ads review activation', '0', 'Ads review activation', '{\"name\":\"value\",\"label\":\"Required\",\"type\":\"checkbox\"}', 0, 27, 28, 1, 1, NULL, '2016-10-23 08:21:20'),
(59, 'facebook_page_fans', 'Facebook - Page fans', '2343', 'Website Facebook Page number of fans', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 47, 48, 1, 1, NULL, '2016-10-23 08:21:20'),
(60, 'purchase_code', 'Purchase Code', '', 'Envato Purchase Code', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 6, 7, 1, 1, NULL, '2016-11-10 19:29:35'),
(61, 'meta_description', 'Meta description', '', 'You website meta description', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"textarea\"}', 0, 5, 6, 1, 1, NULL, '2016-11-16 19:06:12'),
(62, 'upload_max_file_size', 'Upload Max File Size', '2500', 'Upload Max File Size (in KB)', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 25, 25, 1, 1, NULL, '2017-01-13 11:21:08'),
(63, 'admin_email_notification', 'Admin Email Notification', '0', 'Send Email Notifications to the admins when ads was added or users was registered etc.', '{\"name\":\"value\",\"label\":\"Activation\",\"type\":\"checkbox\"}', 0, 26, 33, 1, 1, NULL, '2017-01-13 14:38:08'),
(64, 'payment_email_notification', 'Payment Email Notification', '0', 'Send Email Notifications to user and admins when payments was sent.', '{\"name\":\"value\",\"label\":\"Activation\",\"type\":\"checkbox\"}', 0, 26, 33, 1, 1, NULL, '2017-01-13 14:38:08'),
(65, 'ads_per_page', 'Ads per page', '12', 'Number of ads per page (> 4 and < 40)', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 18, 19, 1, 1, NULL, '2017-02-08 13:51:10'),
(66, 'decimals_superscript', 'Decimals Superscript', '0', 'Decimals Superscript (For Price, Salary, etc.)', '{\"name\":\"value\",\"label\":\"Activation\",\"type\":\"checkbox\"}', 0, 19, 19, 1, 1, NULL, '2017-02-08 13:51:10'),
(67, 'simditor_wysiwyg', 'Simditor WYSIWYG Editor', '1', 'Simditor WYSIWYG Editor', '{\"name\":\"value\",\"label\":\"Activation\",\"type\":\"checkbox\"}', 0, 19, 19, 1, 1, NULL, '2017-02-08 13:51:10'),
(68, 'ckeditor_wysiwyg', 'CKEditor WYSIWYG Editor', '0', 'CKEditor WYSIWYG Editor (For commercial use: http://ckeditor.com/pricing) - You need to disable the \"Simditor WYSIWYG Editor\"', '{\"name\":\"value\",\"label\":\"Activation\",\"type\":\"checkbox\"}', 0, 19, 19, 1, 1, NULL, '2017-02-08 13:51:10'),
(69, 'admin_theme', 'Admin Theme', 'skin-blue', 'Admin Panel Theme', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"select_from_array\",\"options\":{\"skin-black\":\"Black\",\"skin-blue\":\"Blue\",\"skin-purple\":\"Purple\",\"skin-red\":\"Red\",\"skin-yellow\":\"Yellow\",\"skin-green\":\"Green\",\"skin-blue-light\":\"Blue light\",\"skin-black-light\":\"Black light\",\"skin-purple-light\":\"Purple light\",\"skin-green-light\":\"Green light\",\"skin-red-light\":\"Red light\",\"skin-yellow-light\":\"Yellow light\"}}', 0, 13, 13, 1, 1, NULL, '2017-02-12 03:53:11'),
(70, 'upload_image_types', 'Upload Image Types', 'jpg,jpeg,gif,png', 'Upload image types (ex: jpg,jpeg,gif,png,...)', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 20, 21, 1, 1, NULL, '2017-02-21 15:02:43'),
(71, 'upload_file_types', 'Upload File Types', 'pdf,doc,docx,word,rtf,rtx,ppt,pptx,odt,odp,wps,jpeg,jpg,bmp,png', 'Upload file types (ex: pdf,doc,docx,odt,...)', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 20, 21, 1, 1, NULL, '2017-02-21 15:03:06'),
(72, 'app_favicon', 'Favicon', NULL, 'Favicon (extension: png,jpg)', '{\"name\":\"value\",\"label\":\"Favicon\",\"type\":\"image\",\"upload\":\"true\",\"disk\":\"uploads\",\"default\":\"app/default/ico/favicon.png\"}', 0, 4, 4, 1, 1, NULL, '2017-02-24 09:15:38'),
(73, 'unactivated_ads_expiration', 'Unactivated Ads Expiration', '30', 'In days (Delete the unactivated ads after this expiration) - You need to add \"/usr/bin/php -q /path/to/your/website/artisan ads:clean\" in your Cron Job tab', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 25, 25, 1, 1, NULL, '2017-03-14 19:31:10'),
(74, 'activated_ads_expiration', 'Activated Ads Expiration', '150', 'In days (Archive the activated ads after this expiration) - You need to add \"/usr/bin/php -q /path/to/your/website/artisan ads:clean\" in your Cron Job tab', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 25, 25, 1, 1, NULL, '2017-03-14 19:31:10'),
(75, 'archived_ads_expiration', 'Archived Ads Expiration', '7', 'In days (Delete the archived ads after this expiration) - You need to add \"/usr/bin/php -q /path/to/your/website/artisan ads:clean\" in your Cron Job tab', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"text\"}', 0, 25, 25, 1, 1, NULL, '2017-03-14 19:31:10'),
(76, 'app_email_sender', 'Transactional Email Sender', 'jobswaale@yopmail.com', 'Transactional Email Sender. Example: noreply@yoursite.com', '{\"name\":\"value\",\"label\":\"Value\",\"type\":\"email\"}', 0, 9, 10, 1, 1, NULL, '2017-03-22 09:27:49');

-- --------------------------------------------------------

--
-- Table structure for table `JWsubadmin1`
--

CREATE TABLE `JWsubadmin1` (
  `id` int UNSIGNED NOT NULL,
  `code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `asciiname` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `active` tinyint UNSIGNED DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWsubadmin1`
--

INSERT INTO `JWsubadmin1` (`id`, `code`, `name`, `asciiname`, `active`) VALUES
(1280, 'IN.01', 'Andaman and Nicobar Islands', 'Andaman and Nicobar Islands', 1),
(1281, 'IN.02', 'Andhra Pradesh', 'Andhra Pradesh', 1),
(1282, 'IN.03', 'Assam', 'Assam', 1),
(1283, 'IN.05', 'Chandigarh', 'Chandigarh', 1),
(1284, 'IN.06', 'Dadra and Nagar Haveli', 'Dadra and Nagar Haveli', 1),
(1285, 'IN.07', 'NCT', 'NCT', 1),
(1286, 'IN.09', 'Gujarat', 'Gujarat', 1),
(1287, 'IN.10', 'Haryana', 'Haryana', 1),
(1288, 'IN.11', 'Himachal Pradesh', 'Himachal Pradesh', 1),
(1289, 'IN.12', 'Kashmir', 'Kashmir', 1),
(1290, 'IN.13', 'Kerala', 'Kerala', 1),
(1291, 'IN.14', 'Laccadives', 'Laccadives', 1),
(1292, 'IN.16', 'Maharashtra', 'Maharashtra', 1),
(1293, 'IN.17', 'Manipur', 'Manipur', 1),
(1294, 'IN.18', 'Meghalaya', 'Meghalaya', 1),
(1295, 'IN.19', 'Karnataka', 'Karnataka', 1),
(1296, 'IN.20', 'Nagaland', 'Nagaland', 1),
(1297, 'IN.21', 'Odisha', 'Odisha', 1),
(1298, 'IN.22', 'Pondicherry', 'Pondicherry', 1),
(1299, 'IN.23', 'Punjab', 'Punjab', 1),
(1300, 'IN.24', 'Rajasthan', 'Rajasthan', 1),
(1301, 'IN.25', 'Tamil Nadu', 'Tamil Nadu', 1),
(1302, 'IN.26', 'Tripura', 'Tripura', 1),
(1303, 'IN.28', 'West Bengal', 'West Bengal', 1),
(1304, 'IN.29', 'Sikkim', 'Sikkim', 1),
(1305, 'IN.30', 'Arunachal Pradesh', 'Arunachal Pradesh', 1),
(1306, 'IN.31', 'Mizoram', 'Mizoram', 1),
(1307, 'IN.32', 'Daman and Diu', 'Daman and Diu', 1),
(1308, 'IN.33', 'Goa', 'Goa', 1),
(1309, 'IN.34', 'Bihar', 'Bihar', 1),
(1310, 'IN.35', 'Madhya Pradesh', 'Madhya Pradesh', 1),
(1311, 'IN.36', 'Uttar Pradesh', 'Uttar Pradesh', 1),
(1312, 'IN.37', 'Chhattisgarh', 'Chhattisgarh', 1),
(1313, 'IN.38', 'Jharkhand', 'Jharkhand', 1),
(1314, 'IN.39', 'Uttarakhand', 'Uttarakhand', 1),
(1315, 'IN.40', 'Telangana', 'Telangana', 1);

-- --------------------------------------------------------

--
-- Table structure for table `JWsubadmin1kk`
--

CREATE TABLE `JWsubadmin1kk` (
  `id` int UNSIGNED NOT NULL,
  `code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `asciiname` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `active` tinyint UNSIGNED DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWsubadmin1kk`
--

INSERT INTO `JWsubadmin1kk` (`id`, `code`, `name`, `asciiname`, `active`) VALUES
(1280, 'IN.01', 'Himachal Pradesh', 'Himachal Pradesh', 1),
(1281, 'IN.02', 'Andhra Pradesh', 'Andhra Pradesh', 0),
(1282, 'IN.03', 'Assam', 'Assam', 0),
(1283, 'IN.05', 'Chandigarh', 'Chandigarh', 0),
(1284, 'IN.06', 'Dadra and Nagar Haveli', 'Dadra and Nagar Haveli', 0),
(1285, 'IN.07', 'NCT', 'NCT', 0),
(1286, 'IN.09', 'Gujarat', 'Gujarat', 0),
(1287, 'IN.10', 'Haryana', 'Haryana', 0),
(1289, 'IN.12', 'Kashmir', 'Kashmir', 0),
(1290, 'IN.13', 'Kerala', 'Kerala', 0),
(1291, 'IN.14', 'Laccadives', 'Laccadives', 0),
(1292, 'IN.16', 'Maharashtra', 'Maharashtra', 0),
(1293, 'IN.17', 'Manipur', 'Manipur', 0),
(1294, 'IN.18', 'Meghalaya', 'Meghalaya', 0),
(1295, 'IN.19', 'Karnataka', 'Karnataka', 0),
(1296, 'IN.20', 'Nagaland', 'Nagaland', 0),
(1297, 'IN.21', 'Odisha', 'Odisha', 0),
(1298, 'IN.22', 'Pondicherry', 'Pondicherry', 0),
(1299, 'IN.23', 'Punjab', 'Punjab', 0),
(1300, 'IN.24', 'Rajasthan', 'Rajasthan', 0),
(1301, 'IN.25', 'Tamil Nadu', 'Tamil Nadu', 0),
(1302, 'IN.26', 'Tripura', 'Tripura', 0),
(1303, 'IN.28', 'Punjab', 'Punjab', 1),
(1304, 'IN.29', 'Sikkim', 'Sikkim', 0),
(1305, 'IN.30', 'Arunachal Pradesh', 'Arunachal Pradesh', 1),
(1306, 'IN.31', 'Mizoram', 'Mizoram', 1),
(1307, 'IN.32', 'Daman and Diu', 'Daman and Diu', 1),
(1308, 'IN.33', 'Goa', 'Goa', 1),
(1309, 'IN.34', 'Bihar', 'Bihar', 1),
(1310, 'IN.35', 'Madhya Pradesh', 'Madhya Pradesh', 1),
(1311, 'IN.36', 'Uttar Pradesh', 'Uttar Pradesh', 1),
(1312, 'IN.37', 'Chhattisgarh', 'Chhattisgarh', 1),
(1313, 'IN.38', 'Jharkhand', 'Jharkhand', 1),
(1314, 'IN.39', 'Uttarakhand', 'Uttarakhand', 1),
(1315, 'IN.40', 'Telangana', 'Telangana', 1);

-- --------------------------------------------------------

--
-- Table structure for table `JWsubadmin2`
--

CREATE TABLE `JWsubadmin2` (
  `id` int UNSIGNED NOT NULL,
  `code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `asciiname` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `active` tinyint UNSIGNED DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWsubadmin2`
--

INSERT INTO `JWsubadmin2` (`id`, `code`, `name`, `asciiname`, `active`) VALUES
(1, 'IN.11.001', 'Hamirpur', 'Hamirpur', 1),
(2, 'IN.11.002', 'Bilaspur', 'Bilaspur', 1),
(3, 'IN.11.003', 'Chamba', 'Chamba', 1),
(4, 'IN.11.004', 'Kangra', 'Kangra', 1),
(5, 'IN.11.005', 'Kinnaur', 'Kinnaur', 1),
(6, 'IN.11.006', 'Kullu', 'Kullu', 1),
(7, 'IN.11.007', 'Lahaul Spiti', 'Lahaul Spiti', 1),
(8, 'IN.11.008', 'Mandi', 'Mandi', 1),
(9, 'IN.11.009', 'Shimla', 'Shimla', 1),
(10, 'IN.11.010', 'Sirmaur', 'Sirmaur', 1),
(11, 'IN.11.011', 'Solan', 'Solan', 1),
(12, 'IN.11.012', 'Una', 'Una', 1),
(13, 'IN.05.013', 'Chandigarh', 'Chandigarh', 1),
(14, 'IN.23.014', 'Amritsar', 'Amritsar', 1),
(15, 'IN.23.015', 'Barnala', 'Barnala', 1),
(16, 'IN.23.016', 'Bathinda', 'Bathinda', 1),
(17, 'IN.23.017', 'Faridkot', 'Faridkot', 1),
(18, 'IN.23.018', 'Fatehgarh Sahib', 'Fatehgarh Sahib', 1),
(19, 'IN.23.019', 'Fazilka', 'Fazilka', 1),
(20, 'IN.23.020', 'Ferozepur', 'Ferozepur', 1),
(21, 'IN.23.021', 'Gurdaspur', 'Gurdaspur', 1),
(22, 'IN.23.022', 'Hoshiarpur', 'Hoshiarpur', 1),
(23, 'IN.23.023', 'Jalandhar', 'Jalandhar', 1),
(24, 'IN.23.024', 'Kapurthala', 'Kapurthala', 1),
(25, 'IN.23.025', 'Ludhiana', 'Ludhiana', 1),
(26, 'IN.23.026', 'Malerkotla', 'Malerkotla', 1),
(27, 'IN.23.027', 'Mansa', 'Mansa', 1),
(28, 'IN.23.028', 'Moga', 'Moga', 1),
(29, 'IN.23.029', 'Pathankot', 'Pathankot', 1),
(30, 'IN.23.030', 'Patiala', 'Patiala', 1),
(31, 'IN.23.031', 'Rupnagar', 'Rupnagar', 1),
(32, 'IN.23.032', 'S.A.S. Nagar', 'S.A.S. Nagar', 1),
(33, 'IN.23.033', 'Sangrur', 'Sangrur', 1),
(34, 'IN.23.034', 'Sahid Bhagat Singh Nagar', 'Sahid Bhagat Singh Nagar', 1),
(35, 'IN.23.035', 'Sri Muktsar Sahib', 'Sri Muktsar Sahib', 1),
(36, 'IN.23.036', 'Taran Taran', 'Taran Taran', 1),
(37, 'IN.10.037', 'Ambala', 'Ambala', 1),
(38, 'IN.10.038', 'Bhiwani', 'Bhiwani', 1),
(39, 'IN.10.039', 'Charkhi Dadri', 'Charkhi Dadri', 1),
(40, 'IN.10.040', 'Faridabad', 'Faridabad', 1),
(41, 'IN.10.041', 'Fatehabad', 'Fatehabad', 1),
(42, 'IN.10.042', 'Gurugram', 'Gurugram', 1),
(43, 'IN.10.043', 'Hisar', 'Hisar', 1),
(44, 'IN.10.044', 'Jhajjar', 'Jhajjar', 1),
(45, 'IN.10.045', 'Jind', 'Jind', 1),
(46, 'IN.10.046', 'Kaithal', 'Kaithal', 1),
(47, 'IN.10.047', 'Karnal', 'Karnal', 1),
(48, 'IN.10.048', 'Kurukshetra', 'Kurukshetra', 1),
(49, 'IN.10.049', 'Mahendargarh', 'Mahendargarh', 1),
(50, 'IN.10.050', 'Nuh', 'Nuh', 1),
(51, 'IN.10.051', 'Palwal', 'Palwal', 1),
(52, 'IN.10.052', 'Panchkula', 'Panchkula', 1),
(53, 'IN.10.053', 'Panipat', 'Panipat', 1),
(54, 'IN.10.054', 'Rewari', 'Rewari', 1),
(55, 'IN.10.055', 'Rohtak', 'Rohtak', 1),
(56, 'IN.10.056', 'Sirsa', 'Sirsa', 1),
(57, 'IN.10.057', 'Sonipat', 'Sonipat', 1),
(58, 'IN.10.058', 'Yamunanagar', 'Yamunanagar', 1),
(59, 'IN.39.059', 'Almora', 'Almora', 1),
(60, 'IN.39.060', 'Bageshwar', 'Bageshwar', 1),
(61, 'IN.39.061', 'Chamoli', 'Chamoli', 1),
(62, 'IN.39.062', 'Champawat', 'Champawat', 1),
(63, 'IN.39.063', 'Dehradoon', 'Dehradoon', 1),
(64, 'IN.39.064', 'Haridwar', 'Haridwar', 1),
(65, 'IN.39.065', 'Nanital', 'Nanital', 1),
(66, 'IN.39.066', 'Pauri Gharwal', 'Pauri Gharwal', 1),
(67, 'IN.39.067', 'Pithoragarh', 'Pithoragarh', 1),
(68, 'IN.39.068', 'Rudarparyag', 'Rudarparyag', 1),
(69, 'IN.39.069', 'Tehri Garhwal', 'Tehri Garhwal', 1),
(70, 'IN.39.070', 'Udham Singh Nagar', 'Udham Singh Nagar', 1),
(71, 'IN.39.071', 'Uttarkashi', 'Uttarkashi', 1);

-- --------------------------------------------------------

--
-- Table structure for table `JWsubadmin2kk`
--

CREATE TABLE `JWsubadmin2kk` (
  `id` int UNSIGNED NOT NULL,
  `code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `asciiname` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `active` tinyint UNSIGNED DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWsubadmin2kk`
--

INSERT INTO `JWsubadmin2kk` (`id`, `code`, `name`, `asciiname`, `active`) VALUES
(14679, 'IN.01.638', 'Nicobar', 'Nicobar', 0),
(14680, 'IN.01.639', 'North  & Middle Andaman', 'North  & Middle Andaman', 0),
(14681, 'IN.01.640', 'South Andaman', 'South Andaman', 0),
(14682, 'IN.02.542', 'Srīkākulam', 'Srikakulam', 0),
(14683, 'IN.02.543', 'Vizianagaram District', 'Vizianagaram District', 0),
(14684, 'IN.02.544', 'Vishākhapatnam', 'Vishakhapatnam', 0),
(14685, 'IN.02.545', 'East Godāvari', 'East Godavari', 0),
(14686, 'IN.02.546', 'West Godāvari', 'West Godavari', 0),
(14687, 'IN.02.547', 'Krishna', 'Krishna', 0),
(14688, 'IN.02.548', 'Guntūr', 'Guntur', 0),
(14689, 'IN.02.549', 'Prakasam', 'Prakasam', 0),
(14690, 'IN.02.550', 'Nellore', 'Nellore', 0),
(14691, 'IN.02.551', 'Cuddapah', 'Cuddapah', 0),
(14692, 'IN.02.552', 'Kurnool', 'Kurnool', 0),
(14693, 'IN.02.553', 'Anantapur', 'Anantapur', 0),
(14694, 'IN.02.554', 'Chittoor', 'Chittoor', 0),
(14695, 'IN.03.300', 'Kokrajhar', 'Kokrajhar', 0),
(14696, 'IN.03.301', 'Dhuburi', 'Dhuburi', 0),
(14697, 'IN.03.302', 'Goālpāra', 'Goalpara', 0),
(14698, 'IN.03.303', 'Barpeta', 'Barpeta', 0),
(14699, 'IN.03.304', 'Morigaon', 'Morigaon', 0),
(14700, 'IN.03.305', 'Nagaon', 'Nagaon', 0),
(14701, 'IN.03.306', 'Sontipur', 'Sontipur', 0),
(14702, 'IN.03.307', 'Lakhimpur', 'Lakhimpur', 0),
(14703, 'IN.03.308', 'Dhemaji', 'Dhemaji', 0),
(14704, 'IN.03.309', 'Tinsukia', 'Tinsukia', 1),
(14705, 'IN.03.310', 'Dibrugarh', 'Dibrugarh', 1),
(14706, 'IN.03.311', 'Sibsāgar', 'Sibsagar', 1),
(14707, 'IN.03.312', 'Jorhat', 'Jorhat', 1),
(14708, 'IN.03.313', 'Golaghat', 'Golaghat', 1),
(14709, 'IN.03.314', 'Kārbi Ānglong', 'Karbi Anglong', 1),
(14710, 'IN.03.315', 'Dima Hasao District', 'Dima Hasao District', 1),
(14711, 'IN.03.316', 'Cāchār', 'Cachar', 1),
(14712, 'IN.03.317', 'Karimganj', 'Karimganj', 1),
(14713, 'IN.03.318', 'Hailakandi', 'Hailakandi', 1),
(14714, 'IN.03.319', 'Bongaigaon', 'Bongaigaon', 1),
(14715, 'IN.03.320', 'Chirang', 'Chirang', 1),
(14716, 'IN.03.321', 'Kāmrūp', 'Kamrup', 1),
(14717, 'IN.03.322', 'Kamrup Metropolitan', 'Kamrup Metropolitan', 1),
(14718, 'IN.03.323', 'Nalbari', 'Nalbari', 1),
(14719, 'IN.03.324', 'Baksa', 'Baksa', 1),
(14720, 'IN.03.325', 'Darrang', 'Darrang', 1),
(14721, 'IN.03.326', 'Udalguri', 'Udalguri', 1),
(14722, 'IN.05.055', 'Chandigarh', 'Chandigarh', 1),
(14723, 'IN.06.496', 'Dadra & Nagar Haveli', 'Dadra & Nagar Haveli', 1),
(14724, 'IN.07.090', 'North West Delhi', 'North West Delhi', 1),
(14725, 'IN.07.091', 'North Delhi', 'North Delhi', 1),
(14726, 'IN.07.092', 'North East Delhi', 'North East Delhi', 1),
(14727, 'IN.07.093', 'East Delhi', 'East Delhi', 1),
(14728, 'IN.07.094', 'New Delhi', 'New Delhi', 1),
(14729, 'IN.07.095', 'Central Delhi', 'Central Delhi', 1),
(14730, 'IN.07.096', 'West Delhi', 'West Delhi', 1),
(14731, 'IN.07.097', 'South West Delhi', 'South West Delhi', 1),
(14732, 'IN.07.098', 'South Delhi', 'South Delhi', 1),
(14733, 'IN.09.468', 'Kachchh', 'Kachchh', 1),
(14734, 'IN.09.469', 'Banās Kāntha', 'Banas Kantha', 1),
(14735, 'IN.09.470', 'Patan', 'Patan', 1),
(14736, 'IN.09.471', 'Mahesāna', 'Mahesana', 1),
(14737, 'IN.09.472', 'Sabar Kāntha', 'Sabar Kantha', 1),
(14738, 'IN.09.473', 'Gāndhīnagar', 'Gandhinagar', 1),
(14739, 'IN.09.474', 'Ahmadābād', 'Ahmadabad', 1),
(14740, 'IN.09.475', 'Surendranagar', 'Surendranagar', 1),
(14741, 'IN.09.476', 'Rājkot', 'Rajkot', 1),
(14742, 'IN.09.477', 'Jāmnagar', 'Jamnagar', 1),
(14743, 'IN.09.478', 'Porbandar', 'Porbandar', 1),
(14744, 'IN.09.479', 'Jūnāgadh', 'Junagadh', 1),
(14745, 'IN.09.480', 'Amreli', 'Amreli', 1),
(14746, 'IN.09.481', 'Bhāvnagar', 'Bhavnagar', 1),
(14747, 'IN.09.482', 'Anand', 'Anand', 1),
(14748, 'IN.09.483', 'Kheda', 'Kheda', 1),
(14749, 'IN.09.484', 'Pānch Mahāls', 'Panch Mahals', 1),
(14750, 'IN.09.485', 'Dohad', 'Dohad', 1),
(14751, 'IN.09.486', 'Vadodara', 'Vadodara', 1),
(14752, 'IN.09.487', 'Narmada District', 'Narmada District', 1),
(14753, 'IN.09.488', 'Bharūch', 'Bharuch', 1),
(14754, 'IN.09.489', 'The Dāngs', 'The Dangs', 1),
(14755, 'IN.09.490', 'Navsari', 'Navsari', 1),
(14756, 'IN.09.491', 'Valsād', 'Valsad', 1),
(14757, 'IN.09.492', 'Sūrat', 'Surat', 1),
(14758, 'IN.09.493', 'Tapi', 'Tapi', 1),
(14759, 'IN.10.069', 'Panchkula', 'Panchkula', 1),
(14760, 'IN.10.070', 'Ambāla', 'Ambala', 1),
(14761, 'IN.10.071', 'Yamunanagar', 'Yamunanagar', 1),
(14762, 'IN.10.072', 'Kurukshetra', 'Kurukshetra', 1),
(14763, 'IN.10.073', 'Kaithal', 'Kaithal', 1),
(14764, 'IN.10.074', 'Karnāl', 'Karnal', 1),
(14765, 'IN.10.075', 'Panipat', 'Panipat', 1),
(14766, 'IN.10.076', 'Sonīpat', 'Sonipat', 1),
(14767, 'IN.10.077', 'Jīnd', 'Jind', 1),
(14768, 'IN.10.078', 'Fatehabad District', 'Fatehabad District', 1),
(14769, 'IN.10.079', 'Sirsa', 'Sirsa', 1),
(14770, 'IN.10.080', 'Hisār', 'Hisar', 1),
(14771, 'IN.10.081', 'Bhiwani', 'Bhiwani', 1),
(14772, 'IN.10.082', 'Rohtak', 'Rohtak', 1),
(14773, 'IN.10.083', 'Jhajjar', 'Jhajjar', 1),
(14774, 'IN.10.084', 'Mahendragarh', 'Mahendragarh', 1),
(14775, 'IN.10.085', 'Rewari District', 'Rewari District', 1),
(14776, 'IN.10.086', 'Gurgaon', 'Gurgaon', 1),
(14777, 'IN.10.087', 'Mewat', 'Mewat', 1),
(14778, 'IN.10.088', 'Faridabad District', 'Faridabad District', 1),
(14779, 'IN.10.089', 'Palwal', 'Palwal', 1),
(14780, 'IN.11.023', 'Chamba', 'Chamba', 1),
(14781, 'IN.11.024', 'Kāngra', 'Kangra', 1),
(14782, 'IN.11.025', 'Lāhul and Spiti', 'Lahul and Spiti', 1),
(14783, 'IN.11.026', 'Kulu', 'Kulu', 1),
(14784, 'IN.11.027', 'Mandi', 'Mandi', 1),
(14785, 'IN.11.028', 'Hamīrpur', 'Hamirpur', 1),
(14786, 'IN.11.029', 'Una', 'Una', 1),
(14787, 'IN.11.030', 'Bilāspur', 'Bilaspur', 1),
(14788, 'IN.11.031', 'Solan', 'Solan', 1),
(14789, 'IN.11.032', 'Sirmaur', 'Sirmaur', 1),
(14790, 'IN.11.033', 'Shimla', 'Shimla', 1),
(14791, 'IN.11.034', 'Kinnaur', 'Kinnaur', 1),
(14792, 'IN.12.001', 'Kupwara', 'Kupwara', 1),
(14793, 'IN.12.002', 'Badgam', 'Badgam', 1),
(14794, 'IN.12.003', 'Ladākh', 'Ladakh', 1),
(14795, 'IN.12.004', 'Kargil', 'Kargil', 1),
(14796, 'IN.12.005', 'Punch', 'Punch', 1),
(14797, 'IN.12.006', 'Rājauri', 'Rajauri', 1),
(14798, 'IN.12.007', 'Kathua', 'Kathua', 1),
(14799, 'IN.12.008', 'Bāramūla', 'Baramula', 1),
(14800, 'IN.12.009', 'Bandipore', 'Bandipore', 1),
(14801, 'IN.12.010', 'Srīnagar', 'Srinagar', 1),
(14802, 'IN.12.011', 'Ganderbal', 'Ganderbal', 1),
(14803, 'IN.12.012', 'Pulwama', 'Pulwama', 1),
(14804, 'IN.12.013', 'Shupiyan', 'Shupiyan', 1),
(14805, 'IN.12.014', 'Anantnāg', 'Anantnag', 1),
(14806, 'IN.12.015', 'Kulgam', 'Kulgam', 1),
(14807, 'IN.12.016', 'Doda', 'Doda', 1),
(14808, 'IN.12.017', 'Ramban', 'Ramban', 1),
(14809, 'IN.12.018', 'Kishtwar', 'Kishtwar', 1),
(14810, 'IN.12.019', 'Udhampur', 'Udhampur', 1),
(14811, 'IN.12.020', 'Reasi', 'Reasi', 1),
(14812, 'IN.12.021', 'Jammu', 'Jammu', 1),
(14813, 'IN.12.022', 'Samba', 'Samba', 1),
(14814, 'IN.13.588', 'Kāsaragod District', 'Kasaragod District', 1),
(14815, 'IN.13.589', 'Kannur', 'Kannur', 1),
(14816, 'IN.13.590', 'Wayanad', 'Wayanad', 1),
(14817, 'IN.13.591', 'Kozhikode', 'Kozhikode', 1),
(14818, 'IN.13.592', 'Malappuram', 'Malappuram', 1),
(14819, 'IN.13.593', 'Palakkad district', 'Palakkad district', 1),
(14820, 'IN.13.594', 'Thrissur District', 'Thrissur District', 1),
(14821, 'IN.13.595', 'Ernākulam', 'Ernakulam', 1),
(14822, 'IN.13.596', 'Idukki', 'Idukki', 1),
(14823, 'IN.13.597', 'Kottayam', 'Kottayam', 1),
(14824, 'IN.13.598', 'Alappuzha', 'Alappuzha', 1),
(14825, 'IN.13.599', 'Pattanamtitta', 'Pattanamtitta', 1),
(14826, 'IN.13.600', 'Kollam', 'Kollam', 1),
(14827, 'IN.13.601', 'Thiruvananthapuram', 'Thiruvananthapuram', 1),
(14828, 'IN.14.587', 'Lakshadweep', 'Lakshadweep', 1),
(14829, 'IN.16.497', 'Nandurbar', 'Nandurbar', 1),
(14830, 'IN.16.498', 'Dhule', 'Dhule', 1),
(14831, 'IN.16.499', 'Jalgaon', 'Jalgaon', 1),
(14832, 'IN.16.500', 'Buldana', 'Buldana', 1),
(14833, 'IN.16.501', 'Akola', 'Akola', 1),
(14834, 'IN.16.502', 'Washim', 'Washim', 1),
(14835, 'IN.16.503', 'Amravati Division', 'Amravati Division', 1),
(14836, 'IN.16.504', 'Wardha', 'Wardha', 1),
(14837, 'IN.16.505', 'Nagpur Division', 'Nagpur Division', 1),
(14838, 'IN.16.506', 'Bhandara', 'Bhandara', 1),
(14839, 'IN.16.507', 'Gondiya', 'Gondiya', 1),
(14840, 'IN.16.508', 'Gadchiroli', 'Gadchiroli', 1),
(14841, 'IN.16.509', 'Chandrapur', 'Chandrapur', 1),
(14842, 'IN.16.510', 'Yavatmal', 'Yavatmal', 1),
(14843, 'IN.16.511', 'Nanded', 'Nanded', 1),
(14844, 'IN.16.512', 'Hingoli', 'Hingoli', 1),
(14845, 'IN.16.513', 'Parbhani', 'Parbhani', 1),
(14846, 'IN.16.514', 'Jalna', 'Jalna', 1),
(14847, 'IN.16.515', 'Aurangabad Division', 'Aurangabad Division', 1),
(14848, 'IN.16.516', 'Nashik Division', 'Nashik Division', 1),
(14849, 'IN.16.517', 'Thane', 'Thane', 1),
(14850, 'IN.16.518', 'Mumbai Suburban', 'Mumbai Suburban', 1),
(14851, 'IN.16.519', 'Mumbai', 'Mumbai', 1),
(14852, 'IN.16.520', 'Raigarh', 'Raigarh', 1),
(14853, 'IN.16.521', 'Pune Division', 'Pune Division', 1),
(14854, 'IN.16.522', 'Ahmadnagar', 'Ahmadnagar', 1),
(14855, 'IN.16.523', 'Bid', 'Bid', 1),
(14856, 'IN.16.524', 'Latur', 'Latur', 1),
(14857, 'IN.16.525', 'Osmanabad', 'Osmanabad', 1),
(14858, 'IN.16.526', 'Solapur', 'Solapur', 1),
(14859, 'IN.16.527', 'Satara Division', 'Satara Division', 1),
(14860, 'IN.16.528', 'Ratnagiri', 'Ratnagiri', 1),
(14861, 'IN.16.529', 'Sindhudurg', 'Sindhudurg', 1),
(14862, 'IN.16.530', 'Kolhapur', 'Kolhapur', 1),
(14863, 'IN.16.531', 'Sangli', 'Sangli', 1),
(14864, 'IN.17.272', 'Senapati', 'Senapati', 1),
(14865, 'IN.17.273', 'Tamenglong', 'Tamenglong', 1),
(14866, 'IN.17.274', 'Churachandpur', 'Churachandpur', 1),
(14867, 'IN.17.275', 'Bishnupur', 'Bishnupur', 1),
(14868, 'IN.17.276', 'Thoubal', 'Thoubal', 1),
(14869, 'IN.17.277', 'Imphal West', 'Imphal West', 1),
(14870, 'IN.17.278', 'Imphal East', 'Imphal East', 1),
(14871, 'IN.17.279', 'Ukhrul', 'Ukhrul', 1),
(14872, 'IN.17.280', 'Chandel', 'Chandel', 1),
(14873, 'IN.18.293', 'West Garo Hills', 'West Garo Hills', 1),
(14874, 'IN.18.294', 'East Gāro Hills', 'East Garo Hills', 1),
(14875, 'IN.18.295', 'South Garo Hills', 'South Garo Hills', 1),
(14876, 'IN.18.296', 'West Khasi Hills', 'West Khasi Hills', 1),
(14877, 'IN.18.297', 'Ri-Bhoi', 'Ri-Bhoi', 1),
(14878, 'IN.18.298', 'East Khāsi Hills', 'East Khasi Hills', 1),
(14879, 'IN.18.299', 'Jaintia Hills', 'Jaintia Hills', 1),
(14880, 'IN.19.555', 'Belgaum', 'Belgaum', 1),
(14881, 'IN.19.556', 'Bagalkot', 'Bagalkot', 1),
(14882, 'IN.19.557', 'Bijāpur', 'Bijapur', 1),
(14883, 'IN.19.558', 'Bīdar', 'Bidar', 1),
(14884, 'IN.19.559', 'Raichur', 'Raichur', 1),
(14885, 'IN.19.560', 'Koppal', 'Koppal', 1),
(14886, 'IN.19.561', 'Gadag', 'Gadag', 1),
(14887, 'IN.19.562', 'Dharwad', 'Dharwad', 1),
(14888, 'IN.19.563', 'Uttar Kannada', 'Uttar Kannada', 1),
(14889, 'IN.19.564', 'Haveri', 'Haveri', 1),
(14890, 'IN.19.565', 'Bellary', 'Bellary', 1),
(14891, 'IN.19.566', 'Chitradurga', 'Chitradurga', 1),
(14892, 'IN.19.567', 'Davanagere', 'Davanagere', 1),
(14893, 'IN.19.568', 'Shimoga', 'Shimoga', 1),
(14894, 'IN.19.569', 'Udupi', 'Udupi', 1),
(14895, 'IN.19.570', 'Chikmagalur', 'Chikmagalur', 1),
(14896, 'IN.19.571', 'Tumkur', 'Tumkur', 1),
(14897, 'IN.19.572', 'Bangalore Urban', 'Bangalore Urban', 1),
(14898, 'IN.19.573', 'Mandya', 'Mandya', 1),
(14899, 'IN.19.574', 'Hassan', 'Hassan', 1),
(14900, 'IN.19.575', 'Dakshina Kannada', 'Dakshina Kannada', 1),
(14901, 'IN.19.576', 'Kodagu', 'Kodagu', 1),
(14902, 'IN.19.577', 'Mysore', 'Mysore', 1),
(14903, 'IN.19.578', 'Chamrajnagar', 'Chamrajnagar', 1),
(14904, 'IN.19.579', 'Gulbarga', 'Gulbarga', 1),
(14905, 'IN.19.580', 'Yadgir', 'Yadgir', 1),
(14906, 'IN.19.581', 'Kolar', 'Kolar', 1),
(14907, 'IN.19.582', 'Chikkaballapur', 'Chikkaballapur', 1),
(14908, 'IN.19.583', 'Bangalore Rural', 'Bangalore Rural', 1),
(14909, 'IN.19.584', 'Ramanagara', 'Ramanagara', 1),
(14910, 'IN.20.261', 'Mon', 'Mon', 1),
(14911, 'IN.20.262', 'Mokokchūng', 'Mokokchung', 1),
(14912, 'IN.20.263', 'Zunheboto', 'Zunheboto', 1),
(14913, 'IN.20.264', 'Wokha', 'Wokha', 1),
(14914, 'IN.20.265', 'Dimapur', 'Dimapur', 1),
(14915, 'IN.20.266', 'Phek', 'Phek', 1),
(14916, 'IN.20.267', 'Tuensang District', 'Tuensang District', 1),
(14917, 'IN.20.268', 'Longleng', 'Longleng', 1),
(14918, 'IN.20.269', 'Kiphire', 'Kiphire', 1),
(14919, 'IN.20.270', 'Kohīma', 'Kohima', 1),
(14920, 'IN.20.271', 'Peren', 'Peren', 1),
(14921, 'IN.21.370', 'Baragarh', 'Baragarh', 1),
(14922, 'IN.21.371', 'Jharsuguda', 'Jharsuguda', 1),
(14923, 'IN.21.372', 'Sambalpur', 'Sambalpur', 1),
(14924, 'IN.21.373', 'Debagarh', 'Debagarh', 1),
(14925, 'IN.21.374', 'Sundargarh', 'Sundargarh', 1),
(14926, 'IN.21.375', 'Kendujhar', 'Kendujhar', 1),
(14927, 'IN.21.376', 'Mayūrbhanj', 'Mayurbhanj', 1),
(14928, 'IN.21.377', 'Bāleshwar', 'Baleshwar', 1),
(14929, 'IN.21.378', 'Bhadrak', 'Bhadrak', 1),
(14930, 'IN.21.379', 'Kendrapara', 'Kendrapara', 1),
(14931, 'IN.21.380', 'Jagatsinghpur', 'Jagatsinghpur', 1),
(14932, 'IN.21.381', 'Cuttack', 'Cuttack', 1),
(14933, 'IN.21.382', 'Jajpur', 'Jajpur', 1),
(14934, 'IN.21.383', 'Dhenkānāl', 'Dhenkanal', 1),
(14935, 'IN.21.384', 'Angul District', 'Angul District', 1),
(14936, 'IN.21.385', 'Nayagarh District', 'Nayagarh District', 1),
(14937, 'IN.21.386', 'Khordha', 'Khordha', 1),
(14938, 'IN.21.387', 'Puri', 'Puri', 1),
(14939, 'IN.21.388', 'Ganjām', 'Ganjam', 1),
(14940, 'IN.21.389', 'Gajapati', 'Gajapati', 1),
(14941, 'IN.21.390', 'Kandhamal', 'Kandhamal', 1),
(14942, 'IN.21.391', 'Baudh', 'Baudh', 1),
(14943, 'IN.21.392', 'Subarnapur', 'Subarnapur', 1),
(14944, 'IN.21.393', 'Balāngīr', 'Balangir', 1),
(14945, 'IN.21.394', 'Nuapada', 'Nuapada', 1),
(14946, 'IN.21.395', 'Kālāhandi', 'Kalahandi', 1),
(14947, 'IN.21.396', 'Rayagada', 'Rayagada', 1),
(14948, 'IN.21.397', 'Nabarangpur', 'Nabarangpur', 1),
(14949, 'IN.21.398', 'Koraput', 'Koraput', 1),
(14950, 'IN.21.399', 'Malkangiri', 'Malkangiri', 1),
(14951, 'IN.22.634', 'Yanam', 'Yanam', 1),
(14952, 'IN.22.635', 'Puducherry', 'Puducherry', 1),
(14953, 'IN.22.636', 'Mahe', 'Mahe', 1),
(14954, 'IN.22.637', 'Kāraikāl', 'Karaikal', 1),
(14955, 'IN.23.035', 'Gurdaspur', 'Gurdaspur', 1),
(14956, 'IN.23.036', 'Kapurthala', 'Kapurthala', 1),
(14957, 'IN.23.037', 'Jalandhar', 'Jalandhar', 1),
(14958, 'IN.23.038', 'Hoshiarpur', 'Hoshiarpur', 1),
(14959, 'IN.23.039', 'Shahid Bhagat Singh Nagar', 'Shahid Bhagat Singh Nagar', 1),
(14960, 'IN.23.040', 'Fatehgarh Sahib', 'Fatehgarh Sahib', 1),
(14961, 'IN.23.041', 'Ludhiana', 'Ludhiana', 1),
(14962, 'IN.23.042', 'Moga', 'Moga', 1),
(14963, 'IN.23.043', 'Ferozepur', 'Ferozepur', 1),
(14964, 'IN.23.044', 'Muktsar', 'Muktsar', 1),
(14965, 'IN.23.045', 'Faridkot', 'Faridkot', 1),
(14966, 'IN.23.046', 'Bathinda', 'Bathinda', 1),
(14967, 'IN.23.047', 'Mansa', 'Mansa', 1),
(14968, 'IN.23.048', 'Patiala', 'Patiala', 1),
(14969, 'IN.23.049', 'Amritsar', 'Amritsar', 1),
(14970, 'IN.23.050', 'Tarn Taran', 'Tarn Taran', 1),
(14971, 'IN.23.051', 'Rupnagar', 'Rupnagar', 1),
(14972, 'IN.23.052', 'Ajitgarh', 'Ajitgarh', 1),
(14973, 'IN.23.053', 'Sangrur', 'Sangrur', 1),
(14974, 'IN.23.054', 'Barnala', 'Barnala', 1),
(14975, 'IN.23.8407166', 'Fazilka', 'Fazilka', 1),
(14976, 'IN.23.8408318', 'Pathankot', 'Pathankot', 1),
(14977, 'IN.24.099', 'Gangānagar', 'Ganganagar', 1),
(14978, 'IN.24.100', 'Hanumangarh', 'Hanumangarh', 1),
(14979, 'IN.24.101', 'Bīkāner', 'Bikaner', 1),
(14980, 'IN.24.102', 'Chūru', 'Churu', 1),
(14981, 'IN.24.103', 'Jhunjhunūn', 'Jhunjhunun', 1),
(14982, 'IN.24.104', 'Alwar', 'Alwar', 1),
(14983, 'IN.24.105', 'Bharatpur', 'Bharatpur', 1),
(14984, 'IN.24.106', 'Dhaulpur', 'Dhaulpur', 1),
(14985, 'IN.24.107', 'Karauli', 'Karauli', 1),
(14986, 'IN.24.108', 'Sawāi Mādhopur', 'Sawai Madhopur', 1),
(14987, 'IN.24.109', 'Dausa', 'Dausa', 1),
(14988, 'IN.24.110', 'Jaipur', 'Jaipur', 1),
(14989, 'IN.24.111', 'Sīkar', 'Sikar', 1),
(14990, 'IN.24.112', 'Nāgaur', 'Nagaur', 1),
(14991, 'IN.24.113', 'Jodhpur', 'Jodhpur', 1),
(14992, 'IN.24.114', 'Jaisalmer', 'Jaisalmer', 1),
(14993, 'IN.24.115', 'Bārmer', 'Barmer', 1),
(14994, 'IN.24.116', 'Jalore', 'Jalore', 1),
(14995, 'IN.24.117', 'Sirohi', 'Sirohi', 1),
(14996, 'IN.24.118', 'Pāli', 'Pali', 1),
(14997, 'IN.24.119', 'Ajmer', 'Ajmer', 1),
(14998, 'IN.24.120', 'Tonk', 'Tonk', 1),
(14999, 'IN.24.121', 'Būndi', 'Bundi', 1),
(15000, 'IN.24.122', 'Bhīlwāra', 'Bhilwara', 1),
(15001, 'IN.24.123', 'Rajsamand', 'Rajsamand', 1),
(15002, 'IN.24.124', 'Dūngarpur', 'Dungarpur', 1),
(15003, 'IN.24.125', 'Bānswāra', 'Banswara', 1),
(15004, 'IN.24.126', 'Chittaurgarh', 'Chittaurgarh', 1),
(15005, 'IN.24.127', 'Kota', 'Kota', 1),
(15006, 'IN.24.128', 'Baran', 'Baran', 1),
(15007, 'IN.24.129', 'Jhālāwār', 'Jhalawar', 1),
(15008, 'IN.24.130', 'Udaipur', 'Udaipur', 1),
(15009, 'IN.24.131', 'Pratapgarh', 'Pratapgarh', 1),
(15010, 'IN.25.602', 'Thiruvallur', 'Thiruvallur', 1),
(15011, 'IN.25.603', 'Chennai', 'Chennai', 1),
(15012, 'IN.25.604', 'Kancheepuram', 'Kancheepuram', 1),
(15013, 'IN.25.605', 'Vellore', 'Vellore', 1),
(15014, 'IN.25.606', 'Tiruvannamalai', 'Tiruvannamalai', 1),
(15015, 'IN.25.607', 'Villupuram', 'Villupuram', 1),
(15016, 'IN.25.608', 'Salem', 'Salem', 1),
(15017, 'IN.25.609', 'Namakkal', 'Namakkal', 1),
(15018, 'IN.25.610', 'Erode', 'Erode', 1),
(15019, 'IN.25.611', 'Nilgiri', 'Nilgiri', 1),
(15020, 'IN.25.612', 'Dindigul', 'Dindigul', 1),
(15021, 'IN.25.613', 'Karur', 'Karur', 1),
(15022, 'IN.25.614', 'Tiruchchirāppalli', 'Tiruchchirappalli', 1),
(15023, 'IN.25.615', 'Perambalur', 'Perambalur', 1),
(15024, 'IN.25.616', 'Ariyalur', 'Ariyalur', 1),
(15025, 'IN.25.617', 'Cuddalore', 'Cuddalore', 1),
(15026, 'IN.25.618', 'Nagapattinam', 'Nagapattinam', 1),
(15027, 'IN.25.619', 'Thiruvarur', 'Thiruvarur', 1),
(15028, 'IN.25.620', 'Thanjavur', 'Thanjavur', 1),
(15029, 'IN.25.621', 'Pudukkottai', 'Pudukkottai', 1),
(15030, 'IN.25.622', 'Sivaganga', 'Sivaganga', 1),
(15031, 'IN.25.623', 'Madurai', 'Madurai', 1),
(15032, 'IN.25.624', 'Theni', 'Theni', 1),
(15033, 'IN.25.625', 'Virudhunagar', 'Virudhunagar', 1),
(15034, 'IN.25.626', 'Rāmanāthapuram', 'Ramanathapuram', 1),
(15035, 'IN.25.627', 'Thoothukkudi', 'Thoothukkudi', 1),
(15036, 'IN.25.628', 'Tirunelveli Kattabo', 'Tirunelveli Kattabo', 1),
(15037, 'IN.25.629', 'Kanniyakumari', 'Kanniyakumari', 1),
(15038, 'IN.25.630', 'Dharmapuri', 'Dharmapuri', 1),
(15039, 'IN.25.631', 'Krishnagiri', 'Krishnagiri', 1),
(15040, 'IN.25.632', 'Coimbatore', 'Coimbatore', 1),
(15041, 'IN.25.633', 'Tiruppur', 'Tiruppur', 1),
(15042, 'IN.26.289', 'West Tripura', 'West Tripura', 1),
(15043, 'IN.26.290', 'South Tripura', 'South Tripura', 1),
(15044, 'IN.26.291', 'Dhalai', 'Dhalai', 1),
(15045, 'IN.26.292', 'North Tripura', 'North Tripura', 1),
(15046, 'IN.28.327', 'Darjiling', 'Darjiling', 1),
(15047, 'IN.28.328', 'Jalpāiguri', 'Jalpaiguri', 1),
(15048, 'IN.28.329', 'Koch Bihār', 'Koch Bihar', 1),
(15049, 'IN.28.330', 'Uttar Dinajpur', 'Uttar Dinajpur', 1),
(15050, 'IN.28.331', 'Dakshin Dinajpur', 'Dakshin Dinajpur', 1),
(15051, 'IN.28.332', 'Māldah', 'Maldah', 1),
(15052, 'IN.28.333', 'Murshidabad', 'Murshidabad', 1),
(15053, 'IN.28.334', 'Bīrbhūm', 'Birbhum', 1),
(15054, 'IN.28.335', 'Barddhamān', 'Barddhaman', 1),
(15055, 'IN.28.336', 'Nadia', 'Nadia', 1),
(15056, 'IN.28.337', 'North 24 Parganas', 'North 24 Parganas', 1),
(15057, 'IN.28.338', 'Hugli', 'Hugli', 1),
(15058, 'IN.28.339', 'Bānkurā', 'Bankura', 1),
(15059, 'IN.28.340', 'Puruliya', 'Puruliya', 1),
(15060, 'IN.28.341', 'Hāora', 'Haora', 1),
(15061, 'IN.28.342', 'Kolkata', 'Kolkata', 1),
(15062, 'IN.28.343', 'South 24 Paraganas', 'South 24 Paraganas', 1),
(15063, 'IN.28.344', 'Paschim Medinipur', 'Paschim Medinipur', 1),
(15064, 'IN.28.345', 'Purba Medinipur', 'Purba Medinipur', 1),
(15065, 'IN.29.241', 'North District', 'North District', 1),
(15066, 'IN.29.242', 'West District', 'West District', 1),
(15067, 'IN.29.243', 'South District', 'South District', 1),
(15068, 'IN.29.244', 'East District', 'East District', 1),
(15069, 'IN.30.245', 'Tawang', 'Tawang', 1),
(15070, 'IN.30.246', 'West Kameng', 'West Kameng', 1),
(15071, 'IN.30.247', 'East Kameng', 'East Kameng', 1),
(15072, 'IN.30.248', 'Papum Pare', 'Papum Pare', 1),
(15073, 'IN.30.249', 'Upper Subansiri', 'Upper Subansiri', 1),
(15074, 'IN.30.250', 'West Siang', 'West Siang', 1),
(15075, 'IN.30.251', 'East Siang', 'East Siang', 1),
(15076, 'IN.30.252', 'Upper Siang', 'Upper Siang', 1),
(15077, 'IN.30.253', 'Changlang', 'Changlang', 1),
(15078, 'IN.30.254', 'Tirāp', 'Tirap', 1),
(15079, 'IN.30.255', 'Lower Subansiri', 'Lower Subansiri', 1),
(15080, 'IN.30.256', 'Kurung Kumey', 'Kurung Kumey', 1),
(15081, 'IN.30.257', 'Dibāng Valley', 'Dibang Valley', 1),
(15082, 'IN.30.258', 'Lower Dibang Valley', 'Lower Dibang Valley', 1),
(15083, 'IN.30.259', 'Lohit District', 'Lohit District', 1),
(15084, 'IN.30.260', 'Anjaw', 'Anjaw', 1),
(15085, 'IN.31.281', 'Mamit', 'Mamit', 1),
(15086, 'IN.31.282', 'Kolasib district', 'Kolasib district', 1),
(15087, 'IN.31.283', 'Aizawl', 'Aizawl', 1),
(15088, 'IN.31.284', 'Champhai', 'Champhai', 1),
(15089, 'IN.31.285', 'Serchhip', 'Serchhip', 1),
(15090, 'IN.31.286', 'Lunglei', 'Lunglei', 1),
(15091, 'IN.31.287', 'Lawngtlai', 'Lawngtlai', 1),
(15092, 'IN.31.288', 'Saiha', 'Saiha', 1),
(15093, 'IN.32.494', 'Diu', 'Diu', 1),
(15094, 'IN.32.495', 'Daman District', 'Daman District', 1),
(15095, 'IN.33.585', 'North Goa', 'North Goa', 1),
(15096, 'IN.33.586', 'South Goa', 'South Goa', 1),
(15097, 'IN.34.203', 'Pashchim Champāran', 'Pashchim Champaran', 1),
(15098, 'IN.34.204', 'Pūrba Champāran', 'Purba Champaran', 1),
(15099, 'IN.34.205', 'Sheohar', 'Sheohar', 1),
(15100, 'IN.34.206', 'Sītāmarhi', 'Sitamarhi', 1),
(15101, 'IN.34.207', 'Madhubani', 'Madhubani', 1),
(15102, 'IN.34.208', 'Supaul', 'Supaul', 1),
(15103, 'IN.34.209', 'Araria', 'Araria', 1),
(15104, 'IN.34.210', 'Kishanganj', 'Kishanganj', 1),
(15105, 'IN.34.211', 'Purnia', 'Purnia', 1),
(15106, 'IN.34.212', 'Katihar', 'Katihar', 1),
(15107, 'IN.34.213', 'Madhepura', 'Madhepura', 1),
(15108, 'IN.34.214', 'Saharsa', 'Saharsa', 1),
(15109, 'IN.34.215', 'Darbhanga', 'Darbhanga', 1),
(15110, 'IN.34.216', 'Muzaffarpur', 'Muzaffarpur', 1),
(15111, 'IN.34.217', 'Gopālganj', 'Gopalganj', 1),
(15112, 'IN.34.218', 'Siwān', 'Siwan', 1),
(15113, 'IN.34.219', 'Sāran', 'Saran', 1),
(15114, 'IN.34.220', 'Vaishāli', 'Vaishali', 1),
(15115, 'IN.34.221', 'Samastīpur', 'Samastipur', 1),
(15116, 'IN.34.222', 'Begusarāi', 'Begusarai', 1),
(15117, 'IN.34.223', 'Khagaria', 'Khagaria', 1),
(15118, 'IN.34.224', 'Bhāgalpur', 'Bhagalpur', 1),
(15119, 'IN.34.225', 'Banka', 'Banka', 1),
(15120, 'IN.34.226', 'Munger', 'Munger', 1),
(15121, 'IN.34.227', 'Lakhisarai', 'Lakhisarai', 1),
(15122, 'IN.34.228', 'Sheikhpura', 'Sheikhpura', 1),
(15123, 'IN.34.229', 'Nālanda', 'Nalanda', 1),
(15124, 'IN.34.230', 'Patna', 'Patna', 1),
(15125, 'IN.34.231', 'Bhojpur', 'Bhojpur', 1),
(15126, 'IN.34.232', 'Buxar', 'Buxar', 1),
(15127, 'IN.34.233', 'Kaimur District', 'Kaimur District', 1),
(15128, 'IN.34.234', 'Rohtās', 'Rohtas', 1),
(15129, 'IN.34.235', 'Aurangābād', 'Aurangabad', 1),
(15130, 'IN.34.236', 'Gayā', 'Gaya', 1),
(15131, 'IN.34.237', 'Nawāda', 'Nawada', 1),
(15132, 'IN.34.238', 'Jamui', 'Jamui', 1),
(15133, 'IN.34.239', 'Jehanabad', 'Jehanabad', 1),
(15134, 'IN.34.240', 'Arwal', 'Arwal', 1),
(15135, 'IN.35.418', 'Sheopur', 'Sheopur', 1),
(15136, 'IN.35.419', 'Morena', 'Morena', 1),
(15137, 'IN.35.420', 'Bhind', 'Bhind', 1),
(15138, 'IN.35.421', 'Gwalior', 'Gwalior', 1),
(15139, 'IN.35.422', 'Datia', 'Datia', 1),
(15140, 'IN.35.423', 'Shivpurī', 'Shivpuri', 1),
(15141, 'IN.35.424', 'Tīkamgarh', 'Tikamgarh', 1),
(15142, 'IN.35.425', 'Chhatarpur', 'Chhatarpur', 1),
(15143, 'IN.35.426', 'Panna', 'Panna', 1),
(15144, 'IN.35.427', 'Sāgar', 'Sagar', 1),
(15145, 'IN.35.428', 'Damoh', 'Damoh', 1),
(15146, 'IN.35.429', 'Satna', 'Satna', 1),
(15147, 'IN.35.430', 'Rewa', 'Rewa', 1),
(15148, 'IN.35.431', 'Umaria District', 'Umaria District', 1),
(15149, 'IN.35.432', 'Neemuch', 'Neemuch', 1),
(15150, 'IN.35.433', 'Mandsaur', 'Mandsaur', 1),
(15151, 'IN.35.434', 'Ratlām', 'Ratlam', 1),
(15152, 'IN.35.435', 'Ujjain', 'Ujjain', 1),
(15153, 'IN.35.436', 'Shājāpur', 'Shajapur', 1),
(15154, 'IN.35.437', 'Dewas', 'Dewas', 1),
(15155, 'IN.35.438', 'Dhār', 'Dhar', 1),
(15156, 'IN.35.439', 'Indore', 'Indore', 1),
(15157, 'IN.35.440', 'Khargone', 'Khargone', 1),
(15158, 'IN.35.441', 'Barwani', 'Barwani', 1),
(15159, 'IN.35.442', 'Rājgarh', 'Rajgarh', 1),
(15160, 'IN.35.443', 'Vidisha', 'Vidisha', 1),
(15161, 'IN.35.444', 'Bhopāl', 'Bhopal', 1),
(15162, 'IN.35.445', 'Sehore', 'Sehore', 1),
(15163, 'IN.35.446', 'Raisen', 'Raisen', 1),
(15164, 'IN.35.447', 'Betūl', 'Betul', 1),
(15165, 'IN.35.448', 'Harda', 'Harda', 1),
(15166, 'IN.35.449', 'Hoshangābād', 'Hoshangabad', 1),
(15167, 'IN.35.450', 'Katni', 'Katni', 1),
(15168, 'IN.35.451', 'Jabalpur', 'Jabalpur', 1),
(15169, 'IN.35.452', 'Narsimhapur', 'Narsimhapur', 1),
(15170, 'IN.35.453', 'Dindori', 'Dindori', 1),
(15171, 'IN.35.454', 'Mandla', 'Mandla', 1),
(15172, 'IN.35.455', 'Chhindwāra', 'Chhindwara', 1),
(15173, 'IN.35.456', 'Seonī', 'Seoni', 1),
(15174, 'IN.35.457', 'Bālāghāt', 'Balaghat', 1),
(15175, 'IN.35.458', 'Guna', 'Guna', 1),
(15176, 'IN.35.459', 'Ashoknagar', 'Ashoknagar', 1),
(15177, 'IN.35.460', 'Shahdol', 'Shahdol', 1),
(15178, 'IN.35.461', 'Anuppur', 'Anuppur', 1),
(15179, 'IN.35.462', 'Sidhi', 'Sidhi', 1),
(15180, 'IN.35.463', 'Singrauli', 'Singrauli', 1),
(15181, 'IN.35.464', 'Jhābua', 'Jhabua', 1),
(15182, 'IN.35.465', 'Alirajpur', 'Alirajpur', 1),
(15183, 'IN.35.466', 'East Nimār', 'East Nimar', 1),
(15184, 'IN.35.467', 'Burhanpur', 'Burhanpur', 1),
(15185, 'IN.36.132', 'Sahāranpur', 'Saharanpur', 1),
(15186, 'IN.36.133', 'Muzaffarnagar', 'Muzaffarnagar', 1),
(15187, 'IN.36.134', 'Bijnor', 'Bijnor', 1),
(15188, 'IN.36.135', 'Morādābād', 'Moradabad', 1),
(15189, 'IN.36.136', 'Rāmpur', 'Rampur', 1),
(15190, 'IN.36.137', 'Jyotiba Phule Nagar', 'Jyotiba Phule Nagar', 1),
(15191, 'IN.36.138', 'Meerut', 'Meerut', 1),
(15192, 'IN.36.139', 'Baghpat', 'Baghpat', 1),
(15193, 'IN.36.140', 'Ghāziābād', 'Ghaziabad', 1),
(15194, 'IN.36.141', 'Gautam Buddha Nagar', 'Gautam Buddha Nagar', 1),
(15195, 'IN.36.142', 'Bulandshahr', 'Bulandshahr', 1),
(15196, 'IN.36.143', 'Alīgarh', 'Aligarh', 1),
(15197, 'IN.36.144', 'Mahamaya Nagar', 'Mahamaya Nagar', 1),
(15198, 'IN.36.145', 'Mathura', 'Mathura', 1),
(15199, 'IN.36.146', 'Āgra', 'Agra', 1),
(15200, 'IN.36.147', 'Firozabad', 'Firozabad', 1),
(15201, 'IN.36.148', 'Mainpuri', 'Mainpuri', 1),
(15202, 'IN.36.149', 'Budaun', 'Budaun', 1),
(15203, 'IN.36.150', 'Bareilly', 'Bareilly', 1),
(15204, 'IN.36.151', 'Pīlībhīt', 'Pilibhit', 1),
(15205, 'IN.36.152', 'Shāhjahānpur', 'Shahjahanpur', 1),
(15206, 'IN.36.153', 'Kheri', 'Kheri', 1),
(15207, 'IN.36.154', 'Sītāpur', 'Sitapur', 1),
(15208, 'IN.36.155', 'Hardoi', 'Hardoi', 1),
(15209, 'IN.36.156', 'Unnāo', 'Unnao', 1),
(15210, 'IN.36.157', 'Lucknow District', 'Lucknow District', 1),
(15211, 'IN.36.158', 'Rāe Bareli', 'Rae Bareli', 1),
(15212, 'IN.36.159', 'Farrukhābād', 'Farrukhabad', 1),
(15213, 'IN.36.160', 'Kannauj', 'Kannauj', 1),
(15214, 'IN.36.161', 'Etāwah', 'Etawah', 1),
(15215, 'IN.36.162', 'Auraiya', 'Auraiya', 1),
(15216, 'IN.36.163', 'Kanpur Dehat', 'Kanpur Dehat', 1),
(15217, 'IN.36.164', 'Kānpur', 'Kanpur', 1),
(15218, 'IN.36.165', 'Jālaun', 'Jalaun', 1),
(15219, 'IN.36.166', 'Jhānsi', 'Jhansi', 1),
(15220, 'IN.36.167', 'Lalitpur', 'Lalitpur', 1),
(15221, 'IN.36.168', 'Hamīrpur', 'Hamirpur', 1),
(15222, 'IN.36.169', 'Mahoba', 'Mahoba', 1),
(15223, 'IN.36.170', 'Bānda', 'Banda', 1),
(15224, 'IN.36.171', 'Chitrakoot', 'Chitrakoot', 1),
(15225, 'IN.36.172', 'Fatehpur', 'Fatehpur', 1),
(15226, 'IN.36.173', 'Pratāpgarh', 'Pratapgarh', 1),
(15227, 'IN.36.174', 'Kaushambi District', 'Kaushambi District', 1),
(15228, 'IN.36.175', 'Allahābād', 'Allahabad', 1),
(15229, 'IN.36.176', 'Bāra Banki', 'Bara Banki', 1),
(15230, 'IN.36.177', 'Faizābād', 'Faizabad', 1),
(15231, 'IN.36.178', 'Ambedkar Nagar', 'Ambedkar Nagar', 1),
(15232, 'IN.36.179', 'Sultānpur', 'Sultanpur', 1),
(15233, 'IN.36.180', 'Bahraich', 'Bahraich', 1),
(15234, 'IN.36.181', 'Shrawasti', 'Shrawasti', 1),
(15235, 'IN.36.182', 'Balrampur', 'Balrampur', 1),
(15236, 'IN.36.183', 'Gonda', 'Gonda', 1),
(15237, 'IN.36.184', 'Siddharthangar', 'Siddharthangar', 1),
(15238, 'IN.36.185', 'Basti', 'Basti', 1),
(15239, 'IN.36.186', 'Sant Kabir Nagar', 'Sant Kabir Nagar', 1),
(15240, 'IN.36.187', 'Maharajganj', 'Maharajganj', 1),
(15241, 'IN.36.188', 'Gorakhpur', 'Gorakhpur', 1),
(15242, 'IN.36.189', 'Kushinagar', 'Kushinagar', 1),
(15243, 'IN.36.190', 'Deoria', 'Deoria', 1),
(15244, 'IN.36.191', 'Āzamgarh', 'Azamgarh', 1),
(15245, 'IN.36.192', 'Mau', 'Mau', 1),
(15246, 'IN.36.193', 'Ballia', 'Ballia', 1),
(15247, 'IN.36.194', 'Jaunpur', 'Jaunpur', 1),
(15248, 'IN.36.195', 'Ghāzīpur', 'Ghazipur', 1),
(15249, 'IN.36.196', 'Chandauli District', 'Chandauli District', 1),
(15250, 'IN.36.197', 'Vārānasi', 'Varanasi', 1),
(15251, 'IN.36.198', 'Sant Ravi Das Nagar', 'Sant Ravi Das Nagar', 1),
(15252, 'IN.36.199', 'Mirzāpur', 'Mirzapur', 1),
(15253, 'IN.36.200', 'Sonbhadra', 'Sonbhadra', 1),
(15254, 'IN.36.201', 'Etah', 'Etah', 1),
(15255, 'IN.36.202', 'Kanshiram Nagar', 'Kanshiram Nagar', 1),
(15256, 'IN.37.400', 'Koriya', 'Koriya', 1),
(15257, 'IN.37.401', 'Surguja', 'Surguja', 1),
(15258, 'IN.37.402', 'Jashpur', 'Jashpur', 1),
(15259, 'IN.37.403', 'Raigarh', 'Raigarh', 1),
(15260, 'IN.37.404', 'Korba', 'Korba', 1),
(15261, 'IN.37.405', 'Janjgir-Champa', 'Janjgir-Champa', 1),
(15262, 'IN.37.406', 'Bilāspur', 'Bilaspur', 1),
(15263, 'IN.37.407', 'Kabeerdham', 'Kabeerdham', 1),
(15264, 'IN.37.408', 'Rāj Nāndgaon', 'Raj Nandgaon', 1),
(15265, 'IN.37.409', 'Durg', 'Durg', 1),
(15266, 'IN.37.410', 'Raipur', 'Raipur', 1),
(15267, 'IN.37.411', 'Mahasamund', 'Mahasamund', 1),
(15268, 'IN.37.412', 'Dhamtari', 'Dhamtari', 1),
(15269, 'IN.37.413', 'Uttar Bastar Kanker', 'Uttar Bastar Kanker', 1),
(15270, 'IN.37.414', 'Bastar', 'Bastar', 1),
(15271, 'IN.37.415', 'Narayanpur', 'Narayanpur', 1),
(15272, 'IN.37.416', 'Dakshin Bastar Dantewada', 'Dakshin Bastar Dantewada', 1),
(15273, 'IN.37.417', 'Bijapur', 'Bijapur', 1),
(15274, 'IN.38.346', 'Garhwa', 'Garhwa', 1),
(15275, 'IN.38.347', 'Chatra', 'Chatra', 1),
(15276, 'IN.38.348', 'Kodarma', 'Kodarma', 1),
(15277, 'IN.38.349', 'Girīdīh', 'Giridih', 1),
(15278, 'IN.38.350', 'Deogarh', 'Deogarh', 1),
(15279, 'IN.38.351', 'Godda', 'Godda', 1),
(15280, 'IN.38.352', 'Sahibganj', 'Sahibganj', 1),
(15281, 'IN.38.353', 'Pakur', 'Pakur', 1),
(15282, 'IN.38.354', 'Dhānbād', 'Dhanbad', 1),
(15283, 'IN.38.355', 'Bokaro', 'Bokaro', 1),
(15284, 'IN.38.356', 'Lohardaga', 'Lohardaga', 1),
(15285, 'IN.38.357', 'Purba Singhbhum', 'Purba Singhbhum', 1),
(15286, 'IN.38.358', 'Palāmu', 'Palamu', 1),
(15287, 'IN.38.359', 'Latehar', 'Latehar', 1),
(15288, 'IN.38.360', 'Hazārībāg', 'Hazaribag', 1),
(15289, 'IN.38.361', 'Ramgarh', 'Ramgarh', 1),
(15290, 'IN.38.362', 'Dumka', 'Dumka', 1),
(15291, 'IN.38.363', 'Jamtara', 'Jamtara', 1),
(15292, 'IN.38.364', 'Rānchī', 'Ranchi', 1),
(15293, 'IN.38.365', 'Khunti', 'Khunti', 1),
(15294, 'IN.38.366', 'Gumla', 'Gumla', 1),
(15295, 'IN.38.367', 'Simdega', 'Simdega', 1),
(15296, 'IN.38.368', 'Pashchim Singhbhūm', 'Pashchim Singhbhum', 1),
(15297, 'IN.38.369', 'Saraikela', 'Saraikela', 1),
(15298, 'IN.39.056', 'Uttarkāshi', 'Uttarkashi', 1),
(15299, 'IN.39.057', 'Chamoli', 'Chamoli', 1),
(15300, 'IN.39.058', 'Rudraprayag', 'Rudraprayag', 1),
(15301, 'IN.39.059', 'Tehri-Garhwāl', 'Tehri-Garhwal', 1),
(15302, 'IN.39.060', 'Dehradun', 'Dehradun', 1),
(15303, 'IN.39.061', 'Garhwāl', 'Garhwal', 1),
(15304, 'IN.39.062', 'Pithorāgarh', 'Pithoragarh', 1),
(15305, 'IN.39.063', 'Bageshwar', 'Bageshwar', 1),
(15306, 'IN.39.064', 'Almora', 'Almora', 1),
(15307, 'IN.39.065', 'Champawat', 'Champawat', 1),
(15308, 'IN.39.066', 'Naini Tāl', 'Naini Tal', 1),
(15309, 'IN.39.067', 'Udham Singh Nagar', 'Udham Singh Nagar', 1),
(15310, 'IN.39.068', 'Haridwar', 'Haridwar', 1),
(15311, 'IN.40.532', 'Ādilābād', 'Adilabad', 1),
(15312, 'IN.40.533', 'Nizamabad District', 'Nizamabad District', 1),
(15313, 'IN.40.534', 'Karīmnagar', 'Karimnagar', 1),
(15314, 'IN.40.535', 'Medak', 'Medak', 1),
(15315, 'IN.40.536', 'Hyderābād', 'Hyderabad', 1),
(15316, 'IN.40.537', 'Rangareddi', 'Rangareddi', 1),
(15317, 'IN.40.538', 'Mahbūbnagar', 'Mahbubnagar', 1),
(15318, 'IN.40.539', 'Nalgonda', 'Nalgonda', 1),
(15319, 'IN.40.540', 'Warangal', 'Warangal', 1),
(15320, 'IN.40.541', 'Khammam', 'Khammam', 1);

-- --------------------------------------------------------

--
-- Table structure for table `JWtime_zones`
--

CREATE TABLE `JWtime_zones` (
  `id` int UNSIGNED NOT NULL,
  `country_code` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `time_zone_id` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT '',
  `gmt` float DEFAULT NULL,
  `dst` float DEFAULT NULL,
  `raw` float DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWtime_zones`
--

INSERT INTO `JWtime_zones` (`id`, `country_code`, `time_zone_id`, `gmt`, `dst`, `raw`) VALUES
(1, 'AD', 'Europe/Andorra', 1, 2, 1),
(2, 'AE', 'Asia/Dubai', 4, 4, 4),
(3, 'AF', 'Asia/Kabul', 4.5, 4.5, 4.5),
(4, 'AG', 'America/Antigua', -4, -4, -4),
(5, 'AI', 'America/Anguilla', -4, -4, -4),
(6, 'AL', 'Europe/Tirane', 1, 2, 1),
(7, 'AM', 'Asia/Yerevan', 4, 4, 4),
(8, 'AO', 'Africa/Luanda', 1, 1, 1),
(9, 'AQ', 'Antarctica/Casey', 8, 8, 8),
(10, 'AR', 'America/Argentina/Buenos_Aires', -3, -3, -3),
(11, 'AS', 'Pacific/Pago_Pago', -11, -11, -11),
(12, 'AT', 'Europe/Vienna', 1, 2, 1),
(13, 'AU', 'Antarctica/Macquarie', 11, 11, 11),
(14, 'AW', 'America/Aruba', -4, -4, -4),
(15, 'AX', 'Europe/Mariehamn', 2, 3, 2),
(16, 'AZ', 'Asia/Baku', 4, 5, 4),
(17, 'BA', 'Europe/Sarajevo', 1, 2, 1),
(18, 'BB', 'America/Barbados', -4, -4, -4),
(19, 'BD', 'Asia/Dhaka', 6, 6, 6),
(20, 'BE', 'Europe/Brussels', 1, 2, 1),
(21, 'BF', 'Africa/Ouagadougou', 0, 0, 0),
(22, 'BG', 'Europe/Sofia', 2, 3, 2),
(23, 'BH', 'Asia/Bahrain', 3, 3, 3),
(24, 'BI', 'Africa/Bujumbura', 2, 2, 2),
(25, 'BJ', 'Africa/Porto-Novo', 1, 1, 1),
(26, 'BL', 'America/St_Barthelemy', -4, -4, -4),
(27, 'BM', 'Atlantic/Bermuda', -4, -3, -4),
(28, 'BN', 'Asia/Brunei', 8, 8, 8),
(29, 'BO', 'America/La_Paz', -4, -4, -4),
(30, 'BQ', 'America/Kralendijk', -4, -4, -4),
(31, 'BR', 'America/Araguaina', -3, -3, -3),
(32, 'BS', 'America/Nassau', -5, -4, -5),
(33, 'BT', 'Asia/Thimphu', 6, 6, 6),
(34, 'BW', 'Africa/Gaborone', 2, 2, 2),
(35, 'BY', 'Europe/Minsk', 3, 3, 3),
(36, 'BZ', 'America/Belize', -6, -6, -6),
(37, 'CA', 'America/Atikokan', -5, -5, -5),
(38, 'CC', 'Indian/Cocos', 6.5, 6.5, 6.5),
(39, 'CD', 'Africa/Kinshasa', 1, 1, 1),
(40, 'CF', 'Africa/Bangui', 1, 1, 1),
(41, 'CG', 'Africa/Brazzaville', 1, 1, 1),
(42, 'CH', 'Europe/Zurich', 1, 2, 1),
(43, 'CI', 'Africa/Abidjan', 0, 0, 0),
(44, 'CK', 'Pacific/Rarotonga', -10, -10, -10),
(45, 'CL', 'America/Santiago', -3, -3, -3),
(46, 'CM', 'Africa/Douala', 1, 1, 1),
(47, 'CN', 'Asia/Shanghai', 8, 8, 8),
(48, 'CO', 'America/Bogota', -5, -5, -5),
(49, 'CR', 'America/Costa_Rica', -6, -6, -6),
(50, 'CU', 'America/Havana', -5, -4, -5),
(51, 'CV', 'Atlantic/Cape_Verde', -1, -1, -1),
(52, 'CW', 'America/Curacao', -4, -4, -4),
(53, 'CX', 'Indian/Christmas', 7, 7, 7),
(54, 'CY', 'Asia/Nicosia', 2, 3, 2),
(55, 'CZ', 'Europe/Prague', 1, 2, 1),
(56, 'DE', 'Europe/Berlin', 1, 2, 1),
(57, 'DJ', 'Africa/Djibouti', 3, 3, 3),
(58, 'DK', 'Europe/Copenhagen', 1, 2, 1),
(59, 'DM', 'America/Dominica', -4, -4, -4),
(60, 'DO', 'America/Santo_Domingo', -4, -4, -4),
(61, 'DZ', 'Africa/Algiers', 1, 1, 1),
(62, 'EC', 'America/Guayaquil', -5, -5, -5),
(63, 'EE', 'Europe/Tallinn', 2, 3, 2),
(64, 'EG', 'Africa/Cairo', 2, 2, 2),
(65, 'EH', 'Africa/El_Aaiun', 0, 0, 0),
(66, 'ER', 'Africa/Asmara', 3, 3, 3),
(67, 'ES', 'Africa/Ceuta', 1, 2, 1),
(68, 'ET', 'Africa/Addis_Ababa', 3, 3, 3),
(69, 'FI', 'Europe/Helsinki', 2, 3, 2),
(70, 'FJ', 'Pacific/Fiji', 13, 12, 12),
(71, 'FK', 'Atlantic/Stanley', -3, -3, -3),
(72, 'FM', 'Pacific/Chuuk', 10, 10, 10),
(73, 'FO', 'Atlantic/Faroe', 0, 1, 0),
(74, 'FR', 'Europe/Paris', 1, 2, 1),
(75, 'GA', 'Africa/Libreville', 1, 1, 1),
(76, 'GD', 'America/Grenada', -4, -4, -4),
(77, 'GE', 'Asia/Tbilisi', 4, 4, 4),
(78, 'GF', 'America/Cayenne', -3, -3, -3),
(79, 'GG', 'Europe/Guernsey', 0, 1, 0),
(80, 'GH', 'Africa/Accra', 0, 0, 0),
(81, 'GI', 'Europe/Gibraltar', 1, 2, 1),
(82, 'GL', 'America/Danmarkshavn', 0, 0, 0),
(83, 'GM', 'Africa/Banjul', 0, 0, 0),
(84, 'GN', 'Africa/Conakry', 0, 0, 0),
(85, 'GP', 'America/Guadeloupe', -4, -4, -4),
(86, 'GQ', 'Africa/Malabo', 1, 1, 1),
(87, 'GR', 'Europe/Athens', 2, 3, 2),
(88, 'GS', 'Atlantic/South_Georgia', -2, -2, -2),
(89, 'GT', 'America/Guatemala', -6, -6, -6),
(90, 'GU', 'Pacific/Guam', 10, 10, 10),
(91, 'GW', 'Africa/Bissau', 0, 0, 0),
(92, 'GY', 'America/Guyana', -4, -4, -4),
(93, 'HK', 'Asia/Hong_Kong', 8, 8, 8),
(94, 'HN', 'America/Tegucigalpa', -6, -6, -6),
(95, 'HR', 'Europe/Zagreb', 1, 2, 1),
(96, 'HT', 'America/Port-au-Prince', -5, -4, -5),
(97, 'HU', 'Europe/Budapest', 1, 2, 1),
(98, 'ID', 'Asia/Jakarta', 7, 7, 7),
(99, 'IE', 'Europe/Dublin', 0, 1, 0),
(100, 'IL', 'Asia/Jerusalem', 2, 3, 2),
(101, 'IM', 'Europe/Isle_of_Man', 0, 1, 0),
(102, 'IN', 'Asia/Kolkata', 5.5, 5.5, 5.5),
(103, 'IO', 'Indian/Chagos', 6, 6, 6),
(104, 'IQ', 'Asia/Baghdad', 3, 3, 3),
(105, 'IR', 'Asia/Tehran', 3.5, 4.5, 3.5),
(106, 'IS', 'Atlantic/Reykjavik', 0, 0, 0),
(107, 'IT', 'Europe/Rome', 1, 2, 1),
(108, 'JE', 'Europe/Jersey', 0, 1, 0),
(109, 'JM', 'America/Jamaica', -5, -5, -5),
(110, 'JO', 'Asia/Amman', 2, 3, 2),
(111, 'JP', 'Asia/Tokyo', 9, 9, 9),
(112, 'KE', 'Africa/Nairobi', 3, 3, 3),
(113, 'KG', 'Asia/Bishkek', 6, 6, 6),
(114, 'KH', 'Asia/Phnom_Penh', 7, 7, 7),
(115, 'KI', 'Pacific/Enderbury', 13, 13, 13),
(116, 'KM', 'Indian/Comoro', 3, 3, 3),
(117, 'KN', 'America/St_Kitts', -4, -4, -4),
(118, 'KP', 'Asia/Pyongyang', 9, 9, 9),
(119, 'KR', 'Asia/Seoul', 9, 9, 9),
(120, 'KW', 'Asia/Kuwait', 3, 3, 3),
(121, 'KY', 'America/Cayman', -5, -5, -5),
(122, 'KZ', 'Asia/Almaty', 6, 6, 6),
(123, 'LA', 'Asia/Vientiane', 7, 7, 7),
(124, 'LB', 'Asia/Beirut', 2, 3, 2),
(125, 'LC', 'America/St_Lucia', -4, -4, -4),
(126, 'LI', 'Europe/Vaduz', 1, 2, 1),
(127, 'LK', 'Asia/Colombo', 5.5, 5.5, 5.5),
(128, 'LR', 'Africa/Monrovia', 0, 0, 0),
(129, 'LS', 'Africa/Maseru', 2, 2, 2),
(130, 'LT', 'Europe/Vilnius', 2, 3, 2),
(131, 'LU', 'Europe/Luxembourg', 1, 2, 1),
(132, 'LV', 'Europe/Riga', 2, 3, 2),
(133, 'LY', 'Africa/Tripoli', 2, 2, 2),
(134, 'MA', 'Africa/Casablanca', 0, 0, 0),
(135, 'MC', 'Europe/Monaco', 1, 2, 1),
(136, 'MD', 'Europe/Chisinau', 2, 3, 2),
(137, 'ME', 'Europe/Podgorica', 1, 2, 1),
(138, 'MF', 'America/Marigot', -4, -4, -4),
(139, 'MG', 'Indian/Antananarivo', 3, 3, 3),
(140, 'MH', 'Pacific/Kwajalein', 12, 12, 12),
(141, 'MK', 'Europe/Skopje', 1, 2, 1),
(142, 'ML', 'Africa/Bamako', 0, 0, 0),
(143, 'MM', 'Asia/Rangoon', 6.5, 6.5, 6.5),
(144, 'MN', 'Asia/Choibalsan', 8, 8, 8),
(145, 'MO', 'Asia/Macau', 8, 8, 8),
(146, 'MP', 'Pacific/Saipan', 10, 10, 10),
(147, 'MQ', 'America/Martinique', -4, -4, -4),
(148, 'MR', 'Africa/Nouakchott', 0, 0, 0),
(149, 'MS', 'America/Montserrat', -4, -4, -4),
(150, 'MT', 'Europe/Malta', 1, 2, 1),
(151, 'MU', 'Indian/Mauritius', 4, 4, 4),
(152, 'MV', 'Indian/Maldives', 5, 5, 5),
(153, 'MW', 'Africa/Blantyre', 2, 2, 2),
(154, 'MX', 'America/Bahia_Banderas', -6, -5, -6),
(155, 'MY', 'Asia/Kuala_Lumpur', 8, 8, 8),
(156, 'MZ', 'Africa/Maputo', 2, 2, 2),
(157, 'NA', 'Africa/Windhoek', 2, 1, 1),
(158, 'NC', 'Pacific/Noumea', 11, 11, 11),
(159, 'NE', 'Africa/Niamey', 1, 1, 1),
(160, 'NF', 'Pacific/Norfolk', 11.5, 11.5, 11.5),
(161, 'NG', 'Africa/Lagos', 1, 1, 1),
(162, 'NI', 'America/Managua', -6, -6, -6),
(163, 'NL', 'Europe/Amsterdam', 1, 2, 1),
(164, 'NO', 'Europe/Oslo', 1, 2, 1),
(165, 'NP', 'Asia/Kathmandu', 5.75, 5.75, 5.75),
(166, 'NR', 'Pacific/Nauru', 12, 12, 12),
(167, 'NU', 'Pacific/Niue', -11, -11, -11),
(168, 'NZ', 'Pacific/Auckland', 13, 12, 12),
(169, 'OM', 'Asia/Muscat', 4, 4, 4),
(170, 'PA', 'America/Panama', -5, -5, -5),
(171, 'PE', 'America/Lima', -5, -5, -5),
(172, 'PF', 'Pacific/Gambier', -9, -9, -9),
(173, 'PG', 'Pacific/Bougainville', 11, 11, 11),
(174, 'PH', 'Asia/Manila', 8, 8, 8),
(175, 'PK', 'Asia/Karachi', 5, 5, 5),
(176, 'PL', 'Europe/Warsaw', 1, 2, 1),
(177, 'PM', 'America/Miquelon', -3, -2, -3),
(178, 'PN', 'Pacific/Pitcairn', -8, -8, -8),
(179, 'PR', 'America/Puerto_Rico', -4, -4, -4),
(180, 'PS', 'Asia/Gaza', 2, 3, 2),
(181, 'PT', 'Atlantic/Azores', -1, 0, -1),
(182, 'PW', 'Pacific/Palau', 9, 9, 9),
(183, 'PY', 'America/Asuncion', -3, -4, -4),
(184, 'QA', 'Asia/Qatar', 3, 3, 3),
(185, 'RE', 'Indian/Reunion', 4, 4, 4),
(186, 'RO', 'Europe/Bucharest', 2, 3, 2),
(187, 'RS', 'Europe/Belgrade', 1, 2, 1),
(188, 'RU', 'Asia/Anadyr', 12, 12, 12),
(189, 'RW', 'Africa/Kigali', 2, 2, 2),
(190, 'SA', 'Asia/Riyadh', 3, 3, 3),
(191, 'SB', 'Pacific/Guadalcanal', 11, 11, 11),
(192, 'SC', 'Indian/Mahe', 4, 4, 4),
(193, 'SD', 'Africa/Khartoum', 3, 3, 3),
(194, 'SE', 'Europe/Stockholm', 1, 2, 1),
(195, 'SG', 'Asia/Singapore', 8, 8, 8),
(196, 'SH', 'Atlantic/St_Helena', 0, 0, 0),
(197, 'SI', 'Europe/Ljubljana', 1, 2, 1),
(198, 'SJ', 'Arctic/Longyearbyen', 1, 2, 1),
(199, 'SK', 'Europe/Bratislava', 1, 2, 1),
(200, 'SL', 'Africa/Freetown', 0, 0, 0),
(201, 'SM', 'Europe/San_Marino', 1, 2, 1),
(202, 'SN', 'Africa/Dakar', 0, 0, 0),
(203, 'SO', 'Africa/Mogadishu', 3, 3, 3),
(204, 'SR', 'America/Paramaribo', -3, -3, -3),
(205, 'SS', 'Africa/Juba', 3, 3, 3),
(206, 'ST', 'Africa/Sao_Tome', 0, 0, 0),
(207, 'SV', 'America/El_Salvador', -6, -6, -6),
(208, 'SX', 'America/Lower_Princes', -4, -4, -4),
(209, 'SY', 'Asia/Damascus', 2, 3, 2),
(210, 'SZ', 'Africa/Mbabane', 2, 2, 2),
(211, 'TC', 'America/Grand_Turk', -5, -4, -5),
(212, 'TD', 'Africa/Ndjamena', 1, 1, 1),
(213, 'TF', 'Indian/Kerguelen', 5, 5, 5),
(214, 'TG', 'Africa/Lome', 0, 0, 0),
(215, 'TH', 'Asia/Bangkok', 7, 7, 7),
(216, 'TJ', 'Asia/Dushanbe', 5, 5, 5),
(217, 'TK', 'Pacific/Fakaofo', 13, 13, 13),
(218, 'TL', 'Asia/Dili', 9, 9, 9),
(219, 'TM', 'Asia/Ashgabat', 5, 5, 5),
(220, 'TN', 'Africa/Tunis', 1, 1, 1),
(221, 'TO', 'Pacific/Tongatapu', 13, 13, 13),
(222, 'TR', 'Europe/Istanbul', 2, 3, 2),
(223, 'TT', 'America/Port_of_Spain', -4, -4, -4),
(224, 'TV', 'Pacific/Funafuti', 12, 12, 12),
(225, 'TW', 'Asia/Taipei', 8, 8, 8),
(226, 'TZ', 'Africa/Dar_es_Salaam', 3, 3, 3),
(227, 'UA', 'Europe/Kiev', 2, 3, 2),
(228, 'UG', 'Africa/Kampala', 3, 3, 3),
(229, 'UK', 'Europe/London', 0, 1, 0),
(230, 'UM', 'Pacific/Johnston', -10, -10, -10),
(231, 'US', 'America/Adak', -10, -9, -10),
(232, 'UY', 'America/Montevideo', -2, -3, -3),
(233, 'UZ', 'Asia/Samarkand', 5, 5, 5),
(234, 'VA', 'Europe/Vatican', 1, 2, 1),
(235, 'VC', 'America/St_Vincent', -4, -4, -4),
(236, 'VE', 'America/Caracas', -4.5, -4.5, -4.5),
(237, 'VG', 'America/Tortola', -4, -4, -4),
(238, 'VI', 'America/St_Thomas', -4, -4, -4),
(239, 'VN', 'Asia/Ho_Chi_Minh', 7, 7, 7),
(240, 'VU', 'Pacific/Efate', 11, 11, 11),
(241, 'WF', 'Pacific/Wallis', 12, 12, 12),
(242, 'WS', 'Pacific/Apia', 14, 13, 13),
(243, 'YE', 'Asia/Aden', 3, 3, 3),
(244, 'YT', 'Indian/Mayotte', 3, 3, 3),
(245, 'ZA', 'Africa/Johannesburg', 2, 2, 2),
(246, 'ZM', 'Africa/Lusaka', 2, 2, 2),
(247, 'ZW', 'Africa/Harare', 2, 2, 2);

-- --------------------------------------------------------

--
-- Table structure for table `JWusers`
--

CREATE TABLE `JWusers` (
  `id` int UNSIGNED NOT NULL,
  `country_code` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `user_type_id` int UNSIGNED DEFAULT NULL,
  `gender_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `about` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `phone` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `phone_hidden` tinyint UNSIGNED DEFAULT '0',
  `email` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `password` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `filename` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `no_resume` tinyint(1) DEFAULT NULL,
  `qualification` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `experience` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `job_type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `preferred_salary` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `preferred_location` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `is_admin` tinyint UNSIGNED DEFAULT '0',
  `disable_comments` tinyint UNSIGNED DEFAULT '0',
  `receive_newsletter` tinyint UNSIGNED DEFAULT '1',
  `receive_advice` tinyint UNSIGNED DEFAULT '1',
  `ip_addr` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `provider` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT 'facebook, google, twitter, ...',
  `provider_id` int UNSIGNED DEFAULT NULL COMMENT 'Provider User ID',
  `designation` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `company_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `company_description` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `company_website` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci,
  `no_of_employees` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `gst_no` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `gst_no_not` tinyint(1) DEFAULT NULL,
  `other_document` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `industry_type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `logo` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `city_id` int NOT NULL,
  `location` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `sub_location` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `lat` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT '0',
  `lon` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '0',
  `address` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `landmark` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci,
  `activation_token` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `active` tinyint UNSIGNED DEFAULT '1',
  `blocked` tinyint UNSIGNED DEFAULT '0',
  `closed` tinyint UNSIGNED DEFAULT '0',
  `last_login_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWusers`
--

INSERT INTO `JWusers` (`id`, `country_code`, `user_type_id`, `gender_id`, `name`, `about`, `phone`, `phone_hidden`, `email`, `password`, `filename`, `no_resume`, `qualification`, `experience`, `job_type`, `preferred_salary`, `preferred_location`, `remember_token`, `is_admin`, `disable_comments`, `receive_newsletter`, `receive_advice`, `ip_addr`, `provider`, `provider_id`, `designation`, `company_name`, `company_description`, `company_website`, `no_of_employees`, `gst_no`, `gst_no_not`, `other_document`, `industry_type`, `logo`, `city_id`, `location`, `sub_location`, `lat`, `lon`, `address`, `landmark`, `activation_token`, `active`, `blocked`, `closed`, `last_login_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'IN', 1, 1, 'jobswaale', 'Administrator', NULL, 0, 'jobswaale@yopmail.com', '$2y$10$TUHx6iLYk/RvaNtB6BNraOHiJxAcHsfV0aV2QC/fNs5zMOgi7OvK6', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'ihDCG4pT5PmMf6YVfROZxSXQZZIb3b5Jv5Wt4ZufhMBhdNpWhV3WtANXt6nN', 1, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 0, 'IN.01', '', NULL, '0', '', '', NULL, 1, 0, 0, NULL, NULL, '2026-06-05 00:25:30', NULL),
(17, 'IN', 3, 2, 'JYOTI SHARMA', NULL, '7876839090', 0, 'sharma68876@gmail.com', '$2y$10$GAb.gq5gux3LLCnr4JERE./Im/DO8qNNsCUlSR6clO.ys0ooKvosm', NULL, NULL, 'B.COM', 'Fresher', 'marg accountant', '5,000-10,000', 'HAMIRPUR', 'LRuRdxwQnzvyfRTexQN5ZSvTtYElyyKbpduRf11Hys6EWd5lhViRss0HSDFa', 0, 0, 1, 1, '49.36.184.161', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. balute , p.o. chamned teh. & distt. hamirpur', '', '3ac4ab3ec973ace47c49647cb9b5c635', 1, 0, 0, NULL, '2024-05-14 23:52:32', '2025-09-18 00:58:26', NULL),
(18, 'IN', 3, 1, 'Anmol ', NULL, '8091036436', 0, 'pt89230@gmail.com', '$2y$10$D8N8boMwpQHMcct58cu0veFYwutBVabXh03taOmEjWF1edeAXJHem', NULL, NULL, '12th', 'Fresher', 'FRONT OFFICE EXECUTIVE', '5,000-10,000', 'chandigarh', 'EFvXQnWcNibtgJZYy06Fsbn90ZLienNePpCGJqkVgJdrZMWUWTb6o0S6FBWJ', 0, 0, 1, 1, '49.36.184.161', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. sangroh , p.o samirpur , teh. tauni devi , distt. hamirpur (hp)', '', '246eddd5e010315928239fd409fd5766', 1, 0, 0, NULL, '2024-05-14 23:56:39', '2025-09-18 02:47:12', NULL),
(19, 'IN', 3, 1, 'sunil kumar', NULL, '8091364315', 0, 'kumarskhp2@gmail.com', '$2y$10$hIGZLzcyXmoYC8SVmIqKd.EBTb7pGNYu1/XKD04aaxG9eu8MB7M/K', NULL, NULL, '12th', 'Fresher', 'Tally Accountant', '10,000-15,000', 'chandigarh , Zirakpur', 'hYEGDp281edX3VeD56NNgRIAJpFVGqYgzRRMvTuyf0KLi6bWlQPO5pfnzTw9', 0, 0, 1, 1, '49.36.184.161', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. bhamnoh , p.o. bagwara teh.  tauni devi , distt. hamirpur(hp)', '', '92a115ae846e3c198fa35993c6aa3846', 1, 0, 0, NULL, '2024-05-15 00:06:00', '2025-09-18 02:48:10', NULL),
(20, 'IN', 3, 1, 'Aniket Sharma', NULL, '7814882015', 0, 'aniket1920416@gmail.com', '$2y$10$YP/DIuvXLrvqXKGXHYQ3FeNB6gmj2U4WpGUwdduZiP5xNFKk8C0.y', NULL, NULL, '12th', 'Fresher', 'marg accountat', '10,000-15,000', 'chandigarh , shimla', 'Q8PViO8Vlr5C1rsMbmhm9dEGpscohWApYNUQDdCvG8FkT4muN9qkor4EtU5D', 0, 0, 1, 1, '49.36.184.161', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill . maseraru , p.o didwin tikkar , distt. hamirpur', '', 'f3d47fd7d5cb4d26b8272ebb3aed3792', 1, 0, 0, NULL, '2024-05-15 00:11:27', '2025-09-18 02:48:56', NULL),
(21, 'IN', 3, 1, 'parveen sharma', NULL, '8580732573', 0, 'praveengandholi@gmail.com', '$2y$10$.dF.M1RhY4Iap3CBZZTw9u1aQYYuGTAgXXcP7gs9bhZMzWlNoBBdi', NULL, NULL, 'b.sc', 'Fresher', 'cashier', '10,000-15,000', 'chandigarh , panchkula', 'Db78HNYCZFoYm3kZxd2JWwDnfgwJqJPl5eWJeOMOBVQn1brnIxrOUjOZogDA', 0, 0, 1, 1, '49.36.184.161', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 7, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill . gandoli , p.o. gahli , teh . galore distt. hamirpur (hp)', '', 'ef7e73c805c354c70cf42b545901cbe7', 1, 0, 0, NULL, '2024-05-15 00:17:42', '2025-09-18 02:49:40', NULL),
(22, 'IN', 3, 1, 'Gurmeet Singh', NULL, '9877416745', 0, 'gurmeet.wwe53@gmail.com', '$2y$10$4WhgnqWymKJgbMs//fG.OOhwB4ESwZ4.WcTz3f1nwEy/lvM9a/MtC', NULL, NULL, '12th', 'Fresher', 'back office executive', '10,000-15,000', 'chandigarh , hamirpur , ', 'OkKxAdRN97AqPa8b3xIIYZOil8VmYyUzPLUaYKXR0Bc6yfUeV2kXkTGbR9YX', 0, 0, 1, 1, '49.36.184.161', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 468, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vil. baishar , po tsrpohl teh. sujanpur', '', 'a2cdfd3855c2389e038d1cc435a45556', 1, 0, 0, NULL, '2024-05-15 00:24:46', '2025-09-18 02:51:09', NULL),
(23, 'IN', 3, 2, ' aarti ', NULL, '9015215364', 0, 'sanuaarti45@gmail.com', '$2y$10$29eZ5Hv3/u5mFHgggdaTM.gtk4k73IhPLDdlh9LMM6C3GcXVuiLUq', NULL, NULL, 'B.COM', 'Fresher', 'FRONT OFFICE EXECUTIVE', '10,000-15,000', 'chandigarh', 'QK8S85EfFTjJJRUTzJu6agRUyIN25TbX8er9TbVH2TuoB2HoXdFSrqCuMMkr', 0, 0, 1, 1, '49.36.184.161', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'v.p.o. bohni , teh & distt. hamirpur (hp)', '', 'd80e0279ff054c437cce6b61d6356b65', 1, 0, 0, NULL, '2024-05-15 00:27:52', '2025-09-18 02:51:44', NULL),
(24, 'IN', 3, 1, 'abhishek', NULL, '8219430186', 0, 'abhishekdhaloch@gmail.com', '$2y$10$hQf4KndJWyx492AwOAUvS.qt0zFC47mgohN9K6tNdm4gnKoKYA.Ym', NULL, NULL, 'b.sc', '1-2 years', 'computer operator', '10,000-15,000', 'chandigarh', 'rL3avP2P5zx2zPkDTZhha0SaHqXFd0RQqvVv9TvInCE4SBMToHhHHDbzxhJF', 0, 0, 1, 1, '49.36.184.161', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. nanot , p.o. uhal teh. bamson distt. hamirpur', '', '3e555c39e77108684b2e7529b3cf1473', 1, 0, 0, NULL, '2024-05-15 00:32:48', '2025-09-18 02:52:24', NULL),
(25, 'IN', 3, 2, 'Priyanka Devi', NULL, '8628918050', 0, 'priyanka002023@gmail.com', '$2y$10$7uUOF9vln7jatc3Gd65jrujevezaz0gZfFg10KJ1O7DWmUJpb4Nrq', NULL, NULL, 'B.COM', 'Fresher', 'FRONT OFFICE EXECUTIVE', '5,000-10,000', 'jalandhar', 'dUoCjcHuIwD9iJvvvGwUn0LzlkKMT1NtR8wD6wvJRgDPE2ik8xA2310F9gkn', 0, 0, 1, 1, '49.36.184.161', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'v.p.o. bohni , teh. & distt. hamirpur  pin code -177001 ', '', '73ccda93446546e1df2a48de51305c5c', 1, 0, 0, NULL, '2024-05-15 00:38:04', '2025-09-18 02:53:01', NULL),
(26, 'IN', 3, 2, 'shivali', NULL, '8580554607', 0, 'shivali010103@gmail.com', '$2y$10$auO8caGm4KlYVgXGTPFiIO9/atKEIqgc9CJXd9uv6Ad5R0LLCgr.C', NULL, NULL, 'B.COM', '1-2 years', 'marg accountant', '10,000-15,000', 'chandigarh , hamirpur ', 'hocwwYzMdLJkomHEwkLRiWMZy2eAZQCffJ0Lhg5fpW2mrGjHqkOYWSZxNVoQ', 0, 0, 1, 1, '49.36.184.161', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'v.p.o-bhira , teh. & distt. hamirpur (hp)', '', '6fd3353b2ad2333df6f60b74cb1614c9', 1, 0, 0, NULL, '2024-05-15 00:45:33', '2025-09-18 02:53:40', NULL),
(29, 'IN', 3, 2, 'kajal', NULL, '7018448193', 0, 'kajalrana1592002@gmail.com', '$2y$10$6Y7g0gQ4r5EcPRkhilo3ouCip/z53AdOCsgiedJ2P4r8EphyajvDm', NULL, NULL, '12th', 'Fresher', 'designer', '10,000-15,000', 'ludhiana', 'E0VpPTTf6O4SLcLJVmVMSo3RL1MFvq1JebRmynE9N0A3tc8KNmgoDICGJrrE', 0, 0, 1, 1, '49.36.184.161', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill Riyalari  post office Jhanyara , Distt. Hamirpur (HP)', '', '3ec7eda197fe710e543ec6ab3c80ad42', 1, 0, 0, NULL, '2024-05-15 02:05:11', '2025-09-18 02:54:57', NULL),
(30, 'IN', 3, 2, 'Shalu Devi', NULL, '6230597829', 0, 'thakurshalu43564@gmail.com', '$2y$10$Dqve07PN.wuYV/72pW6dC.GYLUaXuq0w1Cmr1QMNSzGPOQ.yAPOSW', NULL, NULL, '12th', 'Fresher', 'computer operator', '5,000-10,000', 'chandigarh , hamirpur ', 'KJz4K4VGro9HLWdWnGqb0NSCz1kk3q96cw6khsvWJvzHCSPIix6dMjFLcNVW', 0, 0, 1, 1, '49.36.184.161', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 468, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill: balehu p.o. Karot Teh. Sujanpur Distt. Hamirpur ', '', '9986eb010ed92995325cf83d32eb811a', 1, 0, 0, NULL, '2024-05-15 02:10:44', '2025-09-18 02:55:33', NULL),
(31, 'IN', 3, 2, 'Sujata rana', NULL, '6230054908', 0, 'sujatachauhan142@gmail.com', '$2y$10$5eBWL7BayoL7QH5iktO1peSNvKyN6kom5IiSw3AHVWWRzJwCYdXx2', NULL, NULL, '12th', 'Fresher', 'Merchandiser', '5,000-10,000', 'ludhiana', 'DqY81tTrMch8eHIGigwMhcVyTfTvVqaA9uAvbXh03Dkf8jqJ4ZxTuKJPEGVu', 0, 0, 1, 1, '49.36.184.161', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 60, 'IN.11', 'IN.11.004', '31.6841', '76.5251', 'vill . Dhatti , P.O Baggi , Teh. Khundian Distt. kangra (HP)', '', '97047d13ac76e499ac1c76e3100713d5', 1, 0, 0, NULL, '2024-05-15 02:17:34', '2025-09-18 02:56:16', NULL),
(33, 'IN', 3, 2, 'DEEKSHA KUMARI', NULL, '8699825875', 0, 'kumarideeksha97@gmail.com', '$2y$10$BBLPMmyJwWGQzkZ1hkxzquGE2OT11nbE.jzs32uXrQpAYFpaAIzZq', NULL, NULL, 'graduate', '1-2 years', 'TALLY ACCOUNTANT / MARG ACCOUNTANT', '10,000-15,000', 'Hamirpur', NULL, 0, 0, 1, 1, '49.36.184.65', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'V.P.O TIKKAR KHATRIAN , TEH. TAUNI DEVI DISTT. HAMIRPUR (HP) PIN CODE 177025', '', '13ec152f65e465287f444d3a942240e8', 1, 0, 0, NULL, '2024-05-20 23:46:57', '2025-09-18 02:56:52', NULL),
(34, 'IN', 3, 2, 'DEEKSHA', NULL, '9319125792', 0, 'jaswaldiksha@gmail.com', '$2y$10$y.D9JFcQHEvftth4DVrRc.MFPI9kdcWFgvbZPy2fe06tMSL4LkpcW', NULL, NULL, '12th', 'Fresher', 'Computer Accountant', '10,000-15,000', 'chandigarh, ludhiana', '0NQKPBznzhBxT08EqDb0AiWNdXWkmwDIaXkcMK1Jj1HTKwvIqICQa0odQxbR', 0, 0, 1, 1, '49.36.184.65', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'V.P.O CHAMBOH , TEH. BHORANJ DISTT. HAMIRPUR (HP)', '', '36a4bbf6672f17302d26eae9060cb2b2', 1, 0, 0, NULL, '2024-05-20 23:59:04', '2025-09-18 02:57:25', NULL),
(35, 'IN', 3, 2, 'ANCHAL SONI', NULL, '7876201054', 0, 'anchalsoni07112002@gmail.com', '$2y$10$GulWCRuXQAQqvwaY1gVO1egcixKELJSdfBXUsANAyZKDhS3YqGxuG', NULL, NULL, 'BA', 'Fresher', 'BILLING OPERATOR', '10,000-15,000', 'CHANDIGARH LUDHIANA', NULL, 0, 0, 1, 1, '49.36.184.65', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'VILL BAG CHOWKI P.O KUTHERA TEH. & DISTT. HAMIRPUR', '', '5eecb12fc4c70273fa32c0ee15a4f021', 1, 0, 0, NULL, '2024-05-21 00:04:32', '2025-09-18 02:58:09', NULL),
(36, 'IN', 3, 2, 'KANAN', NULL, '8091100691', 0, 'kananme2004@gmail.com', '$2y$10$2s0o9.R1UifloSBWWF2h0uVaG/HvniwvQmfZzbD9vzbUdy2R5tqT.', NULL, NULL, '12th', 'Fresher', 'back office executive', '10,000-15,000', 'chandigarh , hamirpur ', NULL, 0, 0, 1, 1, '49.36.184.65', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 1, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'v.p.o ropri teh. barsar distt. hamirpur (hp)', '', '56962d606916018c590f31914c13add7', 1, 0, 0, NULL, '2024-05-21 00:12:06', '2025-09-18 02:58:41', NULL),
(38, 'IN', 3, 1, 'Abhishek kumar', NULL, '7807494709', 0, 'abhishek37454@gmail.com', '$2y$10$h610hwMo1X4pSKW0gihr/.on7Y0i0.Gcn0Hn1rIvLBqXBR3qheIna', NULL, NULL, 'ITI', 'Fresher', 'FRONT OFFICE EXECUTIVE', '10,000-15,000', 'HAMIRPUR , CHANDIGARH', 'DI2WpGEpuDXCj0P26XLYm3uY6omydi6PkaROT9MJqUeDAbbYyEoAJUn2nGeH', 0, 0, 1, 1, '49.36.184.65', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill sakander p.o tikkar khatrian teh. tauni devi distt. hamirpur(hp)', '', '3e32a8e281dc144ac6b39f069626ba7c', 1, 0, 0, NULL, '2024-05-21 00:28:05', '2025-09-18 02:59:23', NULL),
(40, 'IN', 3, 1, 'AMIT SYAL', NULL, '8894253945', 0, 'amitsyal0@gmail.com', '$2y$10$9caAU.ScX2MxNFNy.l6xuefHAa2MLtsKlE9qZabPmqmfsfGJhmnj6', NULL, NULL, 'MBA', 'Fresher', 'TALLY ACCOUNTANT', '10,000-15,000', 'chandigarh, panchkula , ludhiana', NULL, 0, 0, 1, 1, '49.36.184.65', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 12, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill ghardun , p.o rail teh. nadaun , distt. hamirpur (hp)', '', 'fe7088341dd2886c39d0f3cad993d6f3', 1, 0, 0, NULL, '2024-05-21 00:34:36', '2025-09-18 03:00:49', NULL),
(42, 'IN', 3, 2, 'ANJALI SHARMA', NULL, '8894457051', 0, 'sharmaanjali92003@gmail.com', '$2y$10$IHbVM/yiilgPT6wihGk1cOrC5vsTS1dbcy18OH0tvbnuYNMWQzcGK', NULL, NULL, 'B.COM', 'Fresher', 'copmuter operator', '10,000-15,000', 'Ludhiana , hamirpur', NULL, 0, 0, 1, 1, '49.36.184.65', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 7, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. brahlari , p.o dudhana , teh. galore distt. hamirpur (hp) - 177026', '', 'e71742295d6025b75d0be00543887e16', 1, 0, 0, NULL, '2024-05-21 01:55:47', '2025-09-18 03:01:22', NULL),
(43, 'IN', 3, 2, 'DIVYA BHARTI', NULL, '8219454391', 0, 'bharti28012001@gmail.com', '$2y$10$QBWfLMRng3/4Fj9dtUDUb.5ARzMYMdv/ySlL3ilGKNyrihKoULh4O', NULL, NULL, 'BA', 'Fresher', 'MERCHANDISER', '5,000-10,000', 'LUDHIANA', 'NiyMOGUQP58tuEY6w9H8gbTiaJtbRo93Qp63nzX07L9geT3efQcWhZ2gVKDy', 0, 0, 1, 1, '49.36.184.65', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 18, 'IN.11', 'IN.11.002', '31.6841', '76.5251', 'VILL MUSHAN P.O.-JABLOO , TEH. JHANDUTTA , DISTT. BILASPUR (HP) PIN CODE-174034', '', '9470a0e55d441106e05bc6090e580b37', 1, 0, 0, NULL, '2024-05-21 04:52:53', '2025-09-18 03:02:24', NULL),
(44, 'IN', 3, 2, 'KHUSHBOO', NULL, '7876605462', 0, 'thakurkhushi064@gmail.com', '$2y$10$54BhL4NQR5CJEclctaKq9O3PVqGj8QEcJPF6qNknq..T7uncwC9uy', NULL, NULL, '12th', 'Fresher', 'designer', '5,000-10,000', 'LUDHIANA', NULL, 0, 0, 1, 1, '49.36.184.65', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 18, 'IN.11', 'IN.11.002', '31.6841', '76.5251', 'vill parahu ,p.o. balghora , teh. jhandutta distt. bilaspur (hp) pin code-174031', '', '593789fffe1878f50fd23781e3a155ef', 1, 0, 0, NULL, '2024-05-21 05:00:26', '2025-09-18 03:03:20', NULL),
(45, 'IN', 3, 2, 'ISHA SHARMA', NULL, '7876263602', 0, 'sharmaishasharma08@gmail.com', '$2y$10$gRDIS2BuHZ3./v6xKXjjluv9X9liVfGNlXmA5pMbHJ6GguNeaChO.', NULL, NULL, 'B.COM', 'Fresher', 'computer operator/ tally accountant', '10,000-15,000', 'HAMIRPUR , CHANDIGARH', NULL, 0, 0, 1, 1, '49.36.184.137', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. dharnasi , p.o -bharthian , teh. &distt. hamirpur (hp)', '', '66bf8810e6d21878d0011e0696f9f9a3', 1, 0, 0, NULL, '2024-05-22 22:56:45', '2025-09-18 03:03:55', NULL),
(46, 'IN', 3, 2, 'SANIYA BIBI', NULL, '9817245730', 0, 'saniyasanu730@gmail.com', '$2y$10$CMSBl3fuT9zLdDQHU9aoA.I6mLiV02IiWURgzv8vthQE5R5Z4XmX.', NULL, NULL, '12th', 'Fresher', 'computer operator', '10,000-15,000', 'Hamirpur Chandigarh ludhiana', NULL, 0, 0, 1, 1, '49.36.184.137', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 124, 'IN.11', 'IN.11.008', '31.6841', '76.5251', 'vill kumharu , p.o. balhkauar , teh. ladbharol , distt. mandi ', '', '5250e6de6f7944db9dde47747d5ab0d8', 1, 0, 0, NULL, '2024-05-22 23:03:41', '2025-09-18 03:04:56', NULL),
(49, 'IN', 3, 2, 'TANUJA KUMARI', NULL, '7807158668', 0, 'tanujat015@gmail.com', '$2y$10$IpqA25M.Gc4EdSdcvwS06.9hZD2xdKGd1gqWIP1U13j2HCQsvg/Tq', NULL, NULL, '12th', 'Fresher', 'computer operator, back office executive', '15,000-20,000', 'chandigarh, ludhiana', NULL, 0, 0, 1, 1, '49.36.191.22', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'v.p.o. utpur, teh. tauni devi, distt. hamirpur (hp)-177022', '', '11b7372d482eaf47b4cf910765a89230', 1, 0, 0, NULL, '2024-06-25 22:24:47', '2025-09-18 03:05:30', NULL),
(50, 'IN', 3, 1, 'Manish Kumar', NULL, '8580733140', 0, 'mr7419369@gmail.com', '$2y$10$Xs7yVYGgPrNC5GSyrNHvHuuRCNbi3f6OyzS4c6qqjeHy/OJ81Xn1a', NULL, NULL, '12th', 'Fresher', 'computer operator, back office executive', '10,000-15,000', 'chandigarh', NULL, 0, 0, 1, 1, '49.36.191.22', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 6, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'v.p.o. samtana kalan, teh. Dhatwal, distt. Hamirpur, pin code-176042', '', '3bde90857d070c676faeb8152d145bf8', 1, 0, 0, NULL, '2024-06-25 22:39:07', '2025-09-18 03:09:24', NULL),
(51, 'IN', 3, 2, 'priyanka kumari', NULL, '8894316375', 0, 'pu8625640@gmail.com', '$2y$10$5gV2WNwk0q9WzCPFboJJZeVHF4AtW1j0ibBkC920dMWKCUVKcn/zm', NULL, NULL, '12th', 'Fresher', 'computer operator, back office executive', '10,000-15,000', 'chandigarh', NULL, 0, 0, 1, 1, '49.36.191.22', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. mandyar, p.o. utpur, teh. tauni devi distt. hamirpur (hp) -177022', '', 'cd14331a0f672d883ce21c7b7cadfc7c', 1, 0, 0, NULL, '2024-06-25 22:44:47', '2025-09-18 03:18:17', NULL),
(52, 'IN', 3, 2, 'Ankita', NULL, '8091745886', 0, 'ankita1910199@gmail.com', '$2y$10$3SboaO6WTQDNP1K8Y6UKReya52ePqt8N.QS4aJn9SjyUIO1RbU8T6', NULL, NULL, '12th', 'Fresher', 'tally accountant, marg operator, back office executive', '10,000-15,000', 'hamirpur, chandigarh,ludhiana', NULL, 0, 0, 1, 1, '49.36.191.22', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. mansai, p.o. mansai , distt. hamirpur (hp)', '', '269c40a803fbd64315bc6f8d3b4fabd9', 1, 0, 0, NULL, '2024-06-25 23:00:25', '2025-09-18 03:19:04', NULL),
(53, 'IN', 3, 2, 'karuna sharma', NULL, '8626941251', 0, 'iriyasharma6802@gmail.com', '$2y$10$NCuPJ28AHy2m6iMm9OaR4uK6Ra0HiXh8rBiF1pPxqujIaeLg5zbdm', NULL, NULL, 'B.COM', 'Fresher', 'tally accountant, computer operator', '10,000-15,000', 'chandigarh', NULL, 0, 0, 1, 1, '49.36.191.22', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'v.p.o. dungrin , teh. bhoranj , distt. hamirpur (hp)-176045', '', '8e0f5b0c519793a899d5c49ce0c690be', 1, 0, 0, NULL, '2024-06-25 23:06:56', '2025-09-18 03:21:39', NULL),
(54, 'IN', 3, 1, 'uday thakur', NULL, '8278873347', 0, 'bnyaluday32@gmail.com', '$2y$10$STmWE.k4iVPvbYdWYO.9QeWB7Qs64j48TRKZDgiu6OKnTVCrGuZBK', NULL, NULL, '12th', 'Fresher', 'tally accountant, computer operator', '10,000-15,000', 'chandigarh', NULL, 0, 0, 1, 1, '49.36.191.22', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. balu, p.o. bharthian, teh. & distt. hamirpur (hp)-177029', '', '395c4818c13d14ac3f10fe7c6069b7d9', 1, 0, 0, NULL, '2024-06-25 23:35:52', '2025-09-18 03:28:16', NULL),
(55, 'IN', 3, 2, 'sejal', NULL, '7876836525', 0, 'thakursejal236@gmail.com', '$2y$10$U0SeAvIQsTHgpwZzVRVV0u.EeUJeqEXNXeCXZZTC2Ke9fdVY1c9pm', NULL, NULL, 'B.A', 'Fresher', 'tally accountant, computer operator, back office executive', '10,000-15,000', 'chandigarh , hamirpur , panchkula', NULL, 0, 0, 1, 1, '49.36.191.22', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. ghumarara p.o. nareli distt. & teh. hamirpur', '', 'b727fce8945998777e9c6d80e2d4a7b3', 1, 0, 0, NULL, '2024-06-25 23:41:40', '2025-09-18 03:29:14', NULL),
(56, 'IN', 3, 2, 'shikha', NULL, '9459812794', 0, 'shikhapathania55994@gmail.com', '$2y$10$YOK0xnIz6hv2YpJmqnfIROId0pL/pYtGzWumCQK2Pmz9kbOTdclte', NULL, NULL, '12th', 'Fresher', 'tally accountant, marg accountant, computer operator', '5,000-10,000', 'Hamirpur', NULL, 0, 0, 1, 1, '49.36.191.22', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 11, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. gasota, p.o. bohni, teh. lambloo, distt. hamirpur(hp)', '', 'a04c4a2f1f2d4a4fcd21f838de650bcb', 1, 0, 0, NULL, '2024-06-25 23:48:07', '2025-09-18 03:29:50', NULL),
(57, 'IN', 3, 2, 'shivani', NULL, '7018997679', 0, 'shivanikaushal679@gmail.com', '$2y$10$nJYucwoUuP8ctNXbUYAfLuAUdU3Iqg9jIR8xF5oMmKmxo/wvob6OK', NULL, NULL, '12th', 'Fresher', 'tally accountant, back office executive', '10,000-15,000', 'chandigarh , hamirpur , Zirakpur', NULL, 0, 0, 1, 1, '49.36.191.22', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 1, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'v.p.o.- bairi, teh. barsar, distt. hamirpur (hp)-176041', '', '23acf362c23e6ce7d6e948e5028ff8f4', 1, 0, 0, NULL, '2024-06-26 00:00:38', '2025-09-18 03:34:09', NULL),
(58, 'IN', 3, 1, 'shubham chauhan', NULL, '8219089504', 0, 'sc5524097@gmail.com', '$2y$10$DzNmZc7N.JAqVKpCy.X9IOdRyBR1AEsZyMJ9FK15UMQWeCIIAcsBi', NULL, NULL, '12th', 'Fresher', 'tally accountant, back office executive', '15,000-20,000', 'chandigarh, shimla, baddi', NULL, 0, 0, 1, 1, '49.36.191.82', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. jhokhar, p.o. tauni devi , teh. tauni devi , distt. hamirpur (hp)', '', '3113ccecd614774d65f6f05fa627bf56', 1, 0, 0, NULL, '2024-06-26 23:17:02', '2025-09-18 03:35:39', NULL),
(59, 'IN', 3, 2, 'neha sharma', NULL, '8580483722', 0, 'sharmaneha0322@gmail.com', '$2y$10$3Ob34RNoZw/OEECjVViaVe929jajJR0pU3IlQ9Uh4d751y40GLBIe', NULL, NULL, 'B.COM', 'Fresher', 'tally accountant, computer operator, back office executive', '15,000-20,000', 'chandigarh, panchkula, zirakpur', NULL, 0, 0, 1, 1, '49.36.191.82', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. kallar prohatan, p.o. bhira , teh. & distt. hamirpur (hp)', '', '0493392bb57ecb2483d844c510eb4117', 1, 0, 0, NULL, '2024-06-26 23:25:34', '2025-09-18 03:36:19', NULL),
(60, 'IN', 3, 2, 'alka rathore', NULL, '8351807311', 0, 'alkar3666@gmail.com', '$2y$10$hl/VMu9MVn9GS7j3yGI7peahXWixx35jLiT.luzbUKyFeGMUzHQ42', NULL, NULL, '12th', 'Fresher', 'Assistant beautician', '5,000-10,000', 'ludhiana', NULL, 0, 0, 1, 1, '49.36.191.82', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. kankari, p.o. didwin , teh. & distt. hamirpur (hp)', '', '236a8ebbe803ba104ef9bebf291e069f', 1, 0, 0, NULL, '2024-06-26 23:32:38', '2025-09-18 03:36:57', NULL),
(61, 'IN', 3, 2, 'priyanka', NULL, '8219543415', 0, 'priyanka176055@gmail.com', '$2y$10$Lluemq4BzQsYPPFoTeEMTee2UO3Lf2O4V.yPTWA/8fzHjPwqPptem', NULL, NULL, '12th', '1-2 years', 'Assistant beautician', '10,000-15,000', 'chandigarh, mohali', NULL, 0, 0, 1, 1, '49.36.191.82', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 60, 'IN.11', 'IN.11.004', '31.6841', '76.5251', 'vill. lanar, p.o. bari  kalan teh. khundia distt. kangra (hp)', '', '2aafb808eb2591f0620865a545341ed3', 1, 0, 0, NULL, '2024-06-26 23:38:51', '2025-09-18 03:37:42', NULL),
(62, 'IN', 3, 2, 'Amisha kumari', NULL, '7876206003', 0, 'amishakumari24874@gmail.com', '$2y$10$CAhkY6Ol1RcAorUApzYn8OrGIoPUG67G/EmOGCgWit6ASrES0ze.6', NULL, NULL, '12th', 'Fresher', 'Assistant beautician', '10,000-15,000', 'chandigarh, mohali', NULL, 0, 0, 1, 1, '49.36.191.82', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. darvalli, p.o. jhaniari devi , teh. & distt. Hamirpur (hp)', '', 'b04accd9c30398b5079b96fa1666a392', 1, 0, 0, NULL, '2024-06-26 23:48:53', '2025-09-18 03:38:23', NULL),
(63, 'IN', 3, 2, 'pooja kumari', NULL, '7876663069', 0, 'poojathakur3069@gmail.com', '$2y$10$q58rjbD1TN3/wxjBAKYGmODsolzNYBqWiV2e6HdJ4K2.qPHcndGqm', NULL, NULL, '12th', 'Fresher', 'Assistant beautician', '5,000-10,000', 'Hamirpur', NULL, 0, 0, 1, 1, '49.36.191.82', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 12, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. badiyar , p.o. choru teh. nadaun, distt. hamirpur (hp)', '', 'da1fa38684d6939bac52115332877908', 1, 0, 0, NULL, '2024-06-26 23:55:10', '2025-09-18 03:38:57', NULL),
(64, 'IN', 3, 2, 'Ritika', NULL, '8628963082', 0, 'ritika3049@gmail.com', '$2y$10$4Nc.Uy9NQ0g34kkPk76sAucYIW/IhQ190dk.UCvtEdFo49E/1z5e6', NULL, NULL, 'BA', '1-2 years', 'Assistant beautician', '5,000-10,000', 'Hamirpur', NULL, 0, 0, 1, 1, '49.36.191.82', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'House no. 119, ward no. 2 , Vidya niwas , near gandhi chowk hamirpur , distt. Hamirpur , teh. hamirpur (hp)', '', '92a8957502b4cc0b2048803c432fb716', 1, 0, 0, NULL, '2024-06-27 00:16:38', '2025-09-18 03:42:29', NULL),
(65, 'IN', 3, 1, 'Priyanshu Thakur', NULL, '8894168817', 0, 'priyurajpu@gmail.com', '$2y$10$tO1YbKWkqqF3sPnB/HBSDOya0TB8hhv0.hnLJ.0ECOTlXhPipKJy.', NULL, NULL, '12th', 'Fresher', 'marg accountant, computer operator, back office executive', '10,000-15,000', 'chandigarh, panchkula, zirakpur', NULL, 0, 0, 1, 1, '49.36.191.82', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 36, 'IN.11', 'IN.11.003', '31.6841', '76.5251', 'vill. binna, p.o. patka, teh. sihunta, distt. chamba (hp)', '', 'c875ff235c2ad6ec4a07bc4d7ac54d2d', 1, 0, 0, NULL, '2024-06-27 00:28:10', '2025-09-18 03:43:18', NULL),
(66, 'IN', 3, 2, 'shailza', NULL, '8219093735', 0, 'shailzarana20072000@gmail.com', '$2y$10$xPzPiV1r5fh8qOTLTpIKWOvoEZPW3uvvQek1IT23bjSSR4zao8ky2', NULL, NULL, 'MBA', 'Fresher', 'tally accountant, marg operator, back office executive', '10,000-15,000', 'chandigarh, panchkula, baddi, zirakpur', NULL, 0, 0, 1, 1, '49.36.191.182', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 1, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. chouhan, p.o. bhota, distt. hamirpur , teh. barsar,(hp) -176041', '', '48ecde0dc64d47cd865d779400239510', 1, 0, 0, NULL, '2024-06-28 01:58:32', '2025-09-18 03:43:55', NULL),
(67, 'IN', 3, 1, 'komal sharma', NULL, '8580947820', 0, 'ks3200021@gmail.com', '$2y$10$OEHxwMzyxscOjJVN7BTOs.WQTkOIApdj.psrBn.0hciP2LyZZktvO', NULL, NULL, 'B.COM', 'Fresher', 'tally accountant, computer operator, back office executive', '5,000-10,000', 'Hamirpur', NULL, 0, 0, 1, 1, '49.36.191.202', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. nareli, p.o. nareli, teh. & distt. hamirpur , pin code-177020 (hp)', '', 'c9b18f963256fa242920fcee540204dc', 1, 0, 0, NULL, '2024-06-29 02:01:13', '2025-09-18 03:44:35', NULL),
(68, 'IN', 3, 2, 'Shivani Thakur', NULL, '9816155871', 0, 'st5455703@gmail.com', '$2y$10$fQ5PRURC/EWsaO44GdfYXuneudgmuq3L0O3ePQ.1s.B0QV13U1wZ2', NULL, NULL, 'B.COM', 'Fresher', 'tally accountant, computer operator, back office executive', '5,000-10,000', 'HAMIRPUR', NULL, 0, 0, 1, 1, '49.36.191.202', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 468, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. chuhak, p.o. ree, teh. sujanpur , distt. hamirpur (hp) -177007', '', '167fc8de0d703707e7c702c7ad834447', 1, 0, 0, NULL, '2024-06-29 02:16:05', '2025-09-18 03:52:30', NULL),
(69, 'IN', 3, 1, 'ABHAY SHARMA', NULL, '8627097188', 0, 'abhays91514@gmail.com', '$2y$10$BUT0EJIoYYtdszvPGQrBQONR6Xi5E58x1xsTArCfj36N/YBlTUmc.', NULL, NULL, 'B.COM', 'Fresher', 'tally accountant, cash supervisior,computer operator,back office executive', '10,000-15,000', 'chandigarh, panchkula,zirakpur', NULL, 0, 0, 1, 1, '49.36.191.202', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'v.p.o- bhira, teh. & distt. hamirpur (h.p)-177001', '', '872c99f176a3c095510e0dfefd413607', 1, 0, 0, NULL, '2024-06-29 04:56:26', '2025-09-18 03:53:16', NULL),
(70, 'IN', 3, 2, 'kritika sharma', NULL, '8894056328', 0, 'kritikasharma737272@gmail.com', '$2y$10$9U/j0zMwJz7OKslEfx2jDOEHY3DX84CPeFrPLh6h5oss69bzKvZui', NULL, NULL, '12th', 'Fresher', 'designer, merchandiser', '5,000-10,000', 'HAMIRPUR', NULL, 0, 0, 1, 1, '49.36.191.202', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'v.p.o. badhani, teh. bhoranj, distt. hamirpur (hp)', '', '7b2af35feb5ccc7d99d3f30bc07becf9', 1, 0, 0, NULL, '2024-06-29 05:07:19', '2025-09-18 03:54:50', NULL),
(71, 'IN', 3, 2, 'sakshi', NULL, '7018010314', 0, 'katochsakshi149@gmail.com', '$2y$10$vtS7U8tUArMecLE/GwP25epe4AaLwayg3WoMXQ.O00IdbDa/aszXe', NULL, NULL, 'bca', 'Fresher', 'designer, merchandiser', '5,000-10,000', 'HAMIRPUR', NULL, 0, 0, 1, 1, '49.36.191.202', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 6, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. kachhwin, p.o. sohari, teh. dhatwal, distt. hamirpur (h.p)', '', '0aef85b91aa47711229cdf1a68268ff7', 1, 0, 0, NULL, '2024-06-29 05:14:50', '2025-09-18 03:55:28', NULL),
(75, 'IN', 3, 2, 'Tamanna Gupta', NULL, '8219347267', 0, 'guptatamanna50@gmail.com', '$2y$10$Avvmvqg3FkaFyaF1TDpOtOq9Vp8tjiro3ODiUjIWKZoBg4LaKq6K2', NULL, NULL, 'MBA', 'Fresher', 'Human Resource', '15,000-20,000', 'chandigarh, shimla, delhi', NULL, 0, 0, 1, 1, '49.36.187.139', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 169, 'IN.11', 'IN.11.009', '31.6841', '76.5251', 'v.p.o jais , teh. theog, distt. shimla (himachal pradesh)', '', '2487b693b2ac959f64916ea660ca55e3', 1, 0, 0, NULL, '2024-07-11 23:48:17', '2025-09-18 03:56:14', NULL),
(76, 'IN', 3, 2, 'Anchal', NULL, '7876188628', 0, 'anchalrana5736@gmail.com', '$2y$10$0t/bwiq8tjHaG9fwP580LuXHbJtf13yecMzS5tdM6LpHYng8Xru5m', NULL, NULL, 'MBA', 'Fresher', 'Human Resource', '10,000-15,000', 'chandigarh, shimla, delhi', NULL, 0, 0, 1, 1, '49.36.187.139', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. katiyara, p.o. sarakhar, teh. & distt. Hamirpur (Hp)', '', '552e5f66bc7bb406e2ac9596866a2be5', 1, 0, 0, NULL, '2024-07-12 00:02:22', '2025-09-18 03:56:51', NULL),
(77, 'IN', 3, 1, 'Rohit Kumar', NULL, '8627049762', 0, 'rohitk18413@gmail.com', '$2y$10$/3sXlGaB42.hmemcB0pP2uEBPhmfA1rQK9q2rcXOzQjRxT649l5/q', NULL, NULL, 'B.COM', 'Fresher', 'tally accountant, computer operator, back office executive', '10,000-15,000', 'chandigarh, ludhiana, panchkula', NULL, 0, 0, 1, 1, '49.36.187.139', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'v.p.o. Dimmi, Teh. Tauni Devi, Distt. hamirpur (HP)', '', 'f53713ea06b238e068e2de448f87b8da', 1, 0, 0, NULL, '2024-07-12 00:18:38', '2025-09-18 03:57:29', NULL),
(78, 'IN', 3, 1, 'Pankaj Rathore', NULL, '7876179213', 0, 'rajputpanku2023@gmail.com', '$2y$10$IT1OjdXW.OcdsXNdIn/0PesNhk/unvyrQTin0LVktAsYD4UXDwWCS', NULL, NULL, 'B.COM', 'Fresher', 'tally accountant, computer operator, back office executive', '10,000-15,000', 'baddi , chandigarh, ludhiana, delhi', NULL, 0, 0, 1, 1, '49.36.187.67', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 2, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. chhoun, p.o.- barara, teh. bamson, distt. hamirpur (hp)-177023', '', 'af70b4e089fa82bea51430875f8168cf', 1, 0, 0, NULL, '2024-07-13 04:55:23', '2025-09-18 04:15:11', NULL),
(79, 'IN', 3, 2, 'Priyanka Thakur', NULL, '7876224393', 0, 'pt580821@gmail.com', '$2y$10$G.8.hbpO/JQZXRVygCLoO.yPVerDH7KJIJM1adpZNFykiSZf86jCK', NULL, NULL, 'B.A', 'Fresher', 'Tally Accountant, Marg Accountant', '5,000-10,000', 'Hamirpur', NULL, 0, 0, 1, 1, '49.36.187.67', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill dhunater , p.o. kuthera, teh. & distt. hamirpur (hp)-177020', '', '6f1a79947bf235001d9abaa0c51234eb', 1, 0, 0, NULL, '2024-07-13 05:22:31', '2025-09-18 04:15:46', NULL),
(80, 'IN', 3, 2, 'Mansi', NULL, '9015026934', 0, 'mansikashiv@gmail.com', '$2y$10$xrcJXcDAyMCC7SC2vKI9y.96hHAwMI7MDrtTT89Kzhm6z51LleKyi', NULL, NULL, '12th', 'Fresher', 'Tally Accountant, Marg Accountant', '5,000-10,000', 'Hamirpur', NULL, 0, 0, 1, 1, '49.36.191.221', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 12, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. kamlahu, p.o. rail teh. nadaun, distt. Hamirpur (hp), pin code-177045', '', 'cf39a7fd221bc71293b7e5779770cb95', 1, 0, 0, NULL, '2024-07-14 23:04:38', '2025-09-18 04:16:23', NULL),
(81, 'IN', 3, 1, 'Sahil Dhiman', NULL, '8219525633', 0, 'sbdhiman759@gmail.com', '$2y$10$1JJebpExkkd2sxkuuKsZ1uhmQg0KCDzkoTsqT.2QaExkdo.pwbfly', NULL, NULL, 'B.voc.', 'Fresher', 'marg accountant, computer operator, back office executive', '15,000-20,000', 'Chandigarh, Ludhiana, Baddi, Delhi', NULL, 0, 0, 1, 1, '49.36.191.221', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Vill. Kathal, P.O. Ropa, Teh. & Distt. Hamirpur (HP)-177001', '', '58555f701b8842ab146cb9f8b7e673fb', 1, 0, 0, NULL, '2024-07-14 23:15:51', '2025-09-18 04:16:55', NULL),
(82, 'IN', 3, 1, 'Aditya Kumar', NULL, '7876129770', 0, 'sentymehtalak47@gmail.com', '$2y$10$iKND15OFJfXyiuV8gsyua.2VItoyj8sVNRDMUhL4vtfzejGERnOXK', NULL, NULL, 'B.voc', 'Fresher', 'Marg Accountant , computer operator, back office executive', '15,000-20,000', 'baddi , chandigarh, ludhiana, delhi', NULL, 0, 0, 1, 1, '49.36.191.221', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'V.P.O Bohni, Teh. & distt. Hamirpur (hp)-177001', '', 'cdfb35f1c298b67aa729f4ac6294a0cc', 1, 0, 0, NULL, '2024-07-14 23:26:55', '2025-09-18 04:17:41', NULL),
(83, 'IN', 3, 2, 'Shilpa Kumari', NULL, '8629803392', 0, 'anushilpa0612@gmail.com', '$2y$10$b8BZGOGMKVIO/ygeUI2s7.WlWSaVAKCzC2oi2Fe7LD7m1QKTtjCtS', NULL, NULL, 'M.COM', 'Fresher', 'Tally Accountant, Computer operator, back office executive', '10,000-15,000', 'Hamirpur', NULL, 0, 0, 1, 1, '49.36.191.221', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'V.P.O. Samirpur , Teh. Tauni devi , Distt. Hamirpur (HP)', '', '46f22959c36a59a70311b76d5998c491', 1, 0, 0, NULL, '2024-07-15 00:17:05', '2025-09-18 04:18:18', NULL),
(84, 'IN', 3, 2, 'Himakshi Sharma', NULL, '7876632198', 0, 'himakshisharma728@gmail.com', '$2y$10$SN6PkjzleqRJ6TQbElA3G.lQCJ9Vp.foQ5i5rJkGvBpyUfFsGHB1C', NULL, NULL, 'B.COM', 'Fresher', 'Tally Accountant, Marg Accountant , Computer operator, Back office executive', '5,000-10,000', 'HAMIRPUR , CHANDIGARH', NULL, 0, 0, 1, 1, '49.36.191.221', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Vill. Khanehu, p.o. lambloo , distt. & teh. Hamirpur (hp)', '', '5c7b2715322ecddbf203a90700e0f804', 1, 0, 0, NULL, '2024-07-15 00:41:39', '2025-09-18 04:18:56', NULL),
(85, 'IN', 3, 2, 'Ayesha', NULL, '8091105844', 0, 'ayesha28282@gmail.com', '$2y$10$lXXSwiXTW0Jwrzzp9eqXIe9Z8l42R2HRLFsfj65VqE6c7VeWOWp7y', NULL, NULL, 'Ayesha', 'Fresher', 'designer, merchandiser', '10,000-15,000', 'ludhiana', NULL, 0, 0, 1, 1, '49.36.191.221', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'housing board colony , p.o. hamirpur, ward no. 7, hamirpur -177001', '', '8164df8454b82bce697286e6236b74c8', 1, 0, 0, NULL, '2024-07-15 03:17:05', '2025-09-18 04:19:33', NULL),
(86, 'IN', 3, 1, 'Manoj Kumar', NULL, '8580924521', 0, 'himachaliadventure175024@gmail.com', '$2y$10$F/71daddws0tZ5vc4KcymOzsHpProk0cDZbTIx5UDSTG38ZpACc8a', NULL, NULL, 'B.COM', 'Fresher', 'tally accountant, computer operator', '15,000-20,000', 'chandigarh, panchkula, zirakpur', NULL, 0, 0, 1, 1, '49.36.191.221', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 135, 'IN.11', 'IN.11.008', '31.6841', '76.5251', 'vill. reru , p.o. fatehpur , teh. sarkaghat , distt. -mandi (hp)-175024', '', 'c21074fc27e9ad4a896dff793ee577bc', 1, 0, 0, NULL, '2024-07-15 04:01:22', '2025-09-18 04:20:15', NULL),
(87, 'IN', 3, 2, 'Himani Rana', NULL, '8628895943', 0, 'himanirana1601@gmail.com', '$2y$10$amNkZFGHW/j8NnKlofw.k.mTAvUYOqyRXBWDn8hFCsKlZElQ22WDW', NULL, NULL, '12th', 'Fresher', 'designer, merchandiser', '10,000-15,000', 'ludhiana', NULL, 0, 0, 1, 1, '49.36.191.221', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 468, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. asthotha , p.o. nalahi, teh. sujanpur , distt. hamirpur , pin code-176111', '', '95fdec244a55b2069f1eb280cd577fb2', 1, 0, 0, NULL, '2024-07-15 04:15:12', '2025-09-18 04:21:02', NULL),
(88, 'IN', 3, 2, 'payal', NULL, '9805193079', 0, 'pp7769460@gmail.com', '$2y$10$0iiQ6FnOfWcJs2eiNq9eV.1zQMOsw/5D3lALzqACmivs3kmJWc2bC', NULL, NULL, '12th', 'Fresher', 'designer , merchandiser', '10,000-15,000', 'ludhiana', NULL, 0, 0, 1, 1, '49.36.191.221', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. siswan , p.o. barin mandira , teh. tauni devi , distt. hamirpur (hp)-177023', '', '84faf99022e3add5ad7854372fcc9ed1', 1, 0, 0, NULL, '2024-07-15 04:53:08', '2025-09-18 04:21:56', NULL),
(89, 'IN', 3, 2, 'diksha', NULL, '8350976189', 0, 'dikshakumari6950@gmail.com', '$2y$10$GHAC6pvHtkCICmA8zFxNde9XPWegsV67H5WD4UVWi46f1s7J6bwye', NULL, NULL, 'B.COM', 'Fresher', 'tally accountant , marg accountant , computer operator', '10,000-15,000', 'ludhiana , chandigarh , jalandhar', NULL, 0, 0, 1, 1, '49.36.191.221', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 7, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. khas glore , p.o. hareta , teh. galore , distt. hamirpur , pin code-174405', '', '989c264f6dd1a4543772785c9568ed49', 1, 0, 0, NULL, '2024-07-15 05:30:22', '2025-09-18 22:33:46', NULL),
(90, 'IN', 3, 2, 'Sweta Thakur', NULL, '9805907041', 0, 'rnandini763@gmail.com', '$2y$10$GCMrpenp1Wc2lpkOrZ6.9u61/O3MMcQ.YAzpG/321dedqeftL7KNy', NULL, NULL, '12th', 'Fresher', 'tally accountant , marg accountant , computer operator', '5,000-10,000', 'ludhiana , chandigarh , jalandhar', NULL, 0, 0, 1, 1, '49.36.191.221', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. narsin , p.o. kakriar , teh. tauni devi , distt. hamirpur (hp)-177001', '', '2ec6711e0bacd8e3a51de42fe2284912', 1, 0, 0, NULL, '2024-07-15 05:51:37', '2025-09-18 22:34:17', NULL),
(91, 'IN', 3, 1, 'Vishal Singh', NULL, '7018423452', 0, 'vishal111020@gmail.com', '$2y$10$MGbwa4H3XRhi3pq2NeCDuegd9fkGw1W6YoDHGlnNFJUf0grKQgRPK', NULL, NULL, 'B.COM', 'Fresher', 'tally accountant, computer operator, back office executive', '15,000-20,000', 'chandigarh, baddi, panchkula, zirakpur', NULL, 0, 0, 1, 1, '49.36.191.193', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 12, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. chounk, p.o. dhaneta, teh. nadaun ,distt. hamirpur (177041)', '', '2d4bed822290c1edd7a5e23b45e0d857', 1, 0, 0, NULL, '2024-07-20 00:59:40', '2025-09-18 22:34:50', NULL),
(92, 'IN', 3, 2, 'Shiya Kumari', NULL, '7876763374', 0, 'shiyapatial02@gmail.com', '$2y$10$2ci6O3o3uJVjoS/IWcHPLufNNLlkXFaaFI1xLReNmx.51XbdI/4p6', NULL, NULL, '12th', 'Fresher', 'tally accountant , computer operator, back office executive', '15,000-20,000', 'chandigarh, panchkula , baddi, zirakpur', NULL, 0, 0, 1, 1, '49.36.191.193', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 6, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. saryana , p.o. dandwin , teh. dhatwal , distt. hamirpur (hp)-176040', '', 'ae7c6a6e8ac18904300a8fc6e04f0503', 1, 0, 0, NULL, '2024-07-20 01:04:01', '2025-09-18 22:35:31', NULL),
(93, 'IN', 3, 1, 'Puneet Kumar', NULL, '9015233630', 0, 'choudharypuneet19@gmail.com', '$2y$10$/s5rHEvzIQ0vXLez3wtD/emb8f..lOxKdkFmdZmhn96UqqxMXtKn2', NULL, NULL, 'B.COM', 'Fresher', 'tally accountant, computer operator, back office executive', '15,000-20,000', 'HAMIRPUR, chandigarh, panchkula', NULL, 0, 0, 1, 1, '49.36.191.193', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 57, 'IN.11', 'IN.11.004', '31.6841', '76.5251', 'vill. beru tikka, teh. &po jawalamukhi , distt. kangra (hp)-176031', '', 'aae48baf5c8767fbbd67ed65d389af48', 1, 0, 0, NULL, '2024-07-20 01:11:06', '2025-09-18 22:36:16', NULL),
(94, 'IN', 3, 2, 'Riya Thakur', NULL, '7876519659', 0, 'triya4617@gmail.com', '$2y$10$CWjsHGlPFI/arxdrnLMl5eK4DkZZoLYPuaB3BaKUiHJ2TRDTRX8fa', NULL, NULL, 'B.COM', 'Fresher', 'tally accountant, computer operator, back office executive', '15,000-20,000', 'chandigarh , Baddi , panchkula', NULL, 0, 0, 1, 1, '49.36.191.193', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 7, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. gundwin, p.o. dudhana , teh. galore , distt. hamirpur', '', 'dc5ffa6e67d7502d806ed7e7d6ed8365', 1, 0, 0, NULL, '2024-07-20 01:20:32', '2025-09-18 22:37:05', NULL),
(95, 'IN', 3, 2, 'kajal', NULL, '9816865430', 0, 'kajaljaswal1799@gmail.com', '$2y$10$rfsrzCEtZT1jTGieRJQJk.ozXwt3JgieW31.DRdU/ZFqnbGX6yElO', NULL, NULL, 'B.COM', 'Fresher', 'tally accountant, computer operator, back office executive', '15,000-20,000', 'Hamirpur, Ludhiana ,Chandigarh', 'ok4jjlGw3W8B3IZwXNXxhaWsnFRbdNHhni0eCIg9Z9JJSaYeGjfMreFOVp2Z', 0, 0, 1, 1, '49.36.191.193', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 134, 'IN.11', 'IN.11.008', '31.6841', '76.5251', 'Vill. Koon, P.O. Tourkhola TEh. Sandhole, Distt. Mandi(HP)-176090', '', 'a43d2c703827e27ce6b055b1f24872a4', 1, 0, 0, NULL, '2024-07-20 01:26:43', '2025-09-18 22:37:45', NULL),
(96, 'IN', 3, 1, 'Akshay Chouhan', NULL, '8628878794', 0, 'itzakshayhere@gmail.com', '$2y$10$ryoE4Hf7pB72hGjJk6JpZOpv.tq8BzA12NnhnK0PeCNeDpLn4pFMG', NULL, NULL, '12th', 'Fresher', 'tally accountant, computer operator, back office executive', '15,000-20,000', 'baddi, chandigarh, ludhiana,shimla', NULL, 0, 0, 1, 1, '49.36.191.193', NULL, NULL, NULL, '', '', '', '', '', NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill: chhoun, teh. tauni devi , p.o. barara , distt. hamirpur (hp)-177023', '', '3f9478403bd05572968ef8193fa87ff4', 1, 0, 0, NULL, '2024-07-20 01:51:24', '2025-09-18 22:38:22', NULL),
(112, 'IN', 3, 1, 'Vikas Kumar', NULL, '8629072225', 0, 'itsmevikasbtc@outloom.com', '$2y$10$MvetMxTlqRkVO/qsY4mEeu/qp..a0Vnf7yxKTgfrXq6PraQlLEiQu', NULL, NULL, 'bca', '3-4 years', 'teaching', '25,000-30,000', 'Chandigarh, Haryana , Ludhiana', NULL, 0, 0, 1, 1, '49.36.144.36', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 468, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Vill. Tholu Ghian , P.O. bajnol , Teh. Sujanpur, Distt. Hamirpur |(HP)-177028', NULL, 'f737855f56ffa7a0a003deee543c0531', 1, 0, 0, NULL, '2024-07-30 02:29:46', '2025-09-18 22:38:59', NULL),
(113, 'IN', 3, 2, 'Seema', NULL, '9317539162', 0, 'bhardwajseema442@gmail.com', '$2y$10$dG6wn1dJXZpKUNJYXiUFQu4oFn7gFVd7xF1i8Nedt0Dzzo2WJ0B8i', NULL, NULL, 'B.A', 'Fresher', 'computer operator, back office executive, front office executive', '10,000-15,000', 'chandigarh, zirakpur, panchkula', NULL, 0, 0, 1, 1, '49.47.71.184', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 6, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. sudar , p.o. dakhyara, teh. dhatwal, distt. hamirpur(hp)', NULL, 'bdbafaa5e2fc97c15f1faea4f57fb92f', 1, 0, 0, NULL, '2024-08-06 00:08:52', '2025-09-18 22:39:45', NULL),
(114, 'IN', 3, 2, 'Anita Kumari', NULL, '8580965228', 0, 'anitaanita41264@gmail.com', '$2y$10$yj9fTE7KKVMr7zZz.pPbjuSFKPWh.t.4XTEZkX/R8PLVS0FhkPaeO', NULL, NULL, 'B.COM', 'Fresher', 'tally accountant, computer operator, back office executive', '15,000-20,000', 'chandigarh, panchkula, zirakpur', NULL, 0, 0, 1, 1, '49.47.69.47', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 6, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill: changer, post office kulhera, tehsil. dhatwal, distt. hamirpur (hp)', NULL, '3f8ddd4c5edc33cde9660741d7580c14', 1, 0, 0, NULL, '2024-08-06 22:55:12', '2025-09-18 22:40:27', NULL),
(115, 'IN', 3, 2, 'Anamika Khanan', NULL, '9317455539', 0, 'anamikakhan896@gmail.com', '$2y$10$AQc1I/W2gMlcHsuMDMK4beYf6TNe4iPQ7KbDBJXXhAqHn7QOp1GwK', NULL, NULL, 'B.A', 'Fresher', 'computer operator, back office executive, front office executive', '15,000-20,000', 'chandigarh , panchkula, Zirakpur', NULL, 0, 0, 1, 1, '49.47.69.47', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 6, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill: saryana, p.o. dandwin, teh. dhatwal, distt. hamirpur (hp)', NULL, '6712316443a639ede85703edf5400e04', 1, 0, 0, NULL, '2024-08-06 23:04:47', '2025-09-18 22:44:41', NULL),
(116, 'IN', 3, 2, 'Diksha Kumari', NULL, '7018790761', 0, 'dikshabanyal40@gmail.com', '$2y$10$1/5x3kx0BGmxZK70DdIpFOe2CezWmVS73M6kM7RFCyov9eVwrB19u', NULL, NULL, 'B.COM', 'Fresher', 'Tally accountant, cashier, front office executive.', '15,000-20,000', 'Hamirpur, chandigarh,solan', NULL, 0, 0, 1, 1, '49.47.68.5', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Vill. dathwin, p.o. baroh, teh. bhoranj , distt. hamirpur (hp)', NULL, '95b4764d6c98a68f99f4fd465cac3a3f', 1, 0, 0, NULL, '2024-08-07 22:30:53', '2025-09-18 22:45:09', NULL),
(117, 'IN', 3, 1, 'Parveen kaundal', NULL, '7018004024', 0, 'kaundalparveen7@gmail.com', '$2y$10$JC8PnnSDvGFROk5Jy5aDZuNmUoyTPsyYGJcnDKDjuw3ZnDj5lkQa2', NULL, NULL, '12th', 'Fresher', 'tally accountant, computer operator, back office executive', '15,000-20,000', 'chandigarh, baddi, zirakpur, ludhiana', NULL, 0, 0, 1, 1, '49.47.68.5', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. doh, p.o. badhani, teh. bhoranj, distt. hamirpur (hp)', NULL, '421760cf12f3be85ddc1e59f7137ad6d', 1, 0, 0, NULL, '2024-08-07 23:06:36', '2025-09-18 22:45:44', NULL),
(118, 'IN', 3, 1, 'Sahil Singh', NULL, '9459170107', 0, 'singhs4084@gmail.com', '$2y$10$UvyFR4XK42K2vosUHyogKOqm2aOwje3y1h1eygzdiWGnY0Bm1K3Dm', NULL, NULL, '12th', 'Fresher', 'tally accountant, marg accountant, computer operator', '15,000-20,000', 'chandigarh, delhi, baddi', NULL, 0, 0, 1, 1, '49.47.68.5', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 1, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. panjarar, p.o. salouni, teh. barsar, distt. hamirpur (hp)', NULL, 'ddf2ad9ff6bf77e6230a77d7e637481a', 1, 0, 0, NULL, '2024-08-07 23:16:46', '2025-09-18 22:59:25', NULL),
(119, 'IN', 3, 1, 'Rishabh Sharma', NULL, '8278881483', 0, 'rishabhsharma.om@gmail.com', '$2y$10$oVznSQ28fBPZY.n7miXHKuKjcixF./t2pp5Yzk1iRAQep7ca.ixGm', NULL, NULL, '12th', 'Fresher', 'tally accountant, computer operator, back office executive', '15,000-20,000', 'chandigarh, ludhiana, baddi, zirakpur', NULL, 0, 0, 1, 1, '49.47.68.5', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. kehdru, p.o. bhira , teh. & distt. hamirpur', NULL, 'c48f29a75d9ea9aa256791d38706406d', 1, 0, 0, NULL, '2024-08-07 23:38:13', '2025-09-18 23:17:22', NULL),
(120, 'IN', 3, 2, 'Deepika', NULL, '9015423463', 0, 'd4980565@gmail.com', '$2y$10$WxQHOk7PfFRl/3eyoKJSSOx9gulNbjlrxDhCDXRkkVo6Rp9nArwWy', NULL, NULL, '12th', 'Fresher', 'tally accountant , marg accountant , computer operator', '10,000-15,000', 'Hamirpur, sujanpur', NULL, 0, 0, 1, 1, '49.47.68.5', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 468, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. bharthun, p.o. kanerar, teh. sujanpur , distt. hamirpur (hp)', NULL, '5b9361319b44cb338d909bffbd01b375', 1, 0, 0, NULL, '2024-08-07 23:54:17', '2025-09-18 23:18:09', NULL),
(121, 'IN', 3, 1, 'Deepika', NULL, '8580490913', 0, 'divuchauhan405@gmail.com', '$2y$10$WUSdQR8cFJCZ1ZQRg6sKH.HWoXMl0cavbPO0E0a5e36LGsnM/rhi2', NULL, NULL, 'b.sc.', 'Fresher', 'tally accountant, computer operator, backoffice executive', '15,000-20,000', 'chandigarh, panchkula, zirakpur', NULL, 0, 0, 1, 1, '49.47.68.5', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. kadiyar, p.o. lagdevi, teh. bamson tauni devi, distt. hamirpur (hp)', NULL, '2f5736bc26c28fd17884cae1804e7537', 1, 0, 0, NULL, '2024-08-08 00:00:24', '2025-09-18 23:26:17', NULL),
(122, 'IN', 3, 2, 'Shikha Kumari', NULL, '8091173291', 0, 'shikhathakur97180@gmail.com', '$2y$10$A0v/fmr1lrRv5M5blAfFAOwNiY2KKzqVO3AoEaj0NJNvFVN4ZSNUq', NULL, NULL, 'B.COM', 'Fresher', 'TALLY ACCOUNTANT , BILLING OPERATOR , FRONT OFFICE EXECUTIVE', '10,000-15,000', 'Hamirpur,sujanpur', NULL, 0, 0, 1, 1, '49.47.68.5', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. Tikkar Khatrian, teh. tauni devi, distt. Hamirpur', NULL, '86f045cb726293327f5b89db56b768e2', 1, 0, 0, NULL, '2024-08-08 01:14:34', '2025-09-18 23:31:50', NULL),
(123, 'IN', 3, 2, 'Dimple', NULL, '9805859327', 0, 'dimplethakur922@gmail.com', '$2y$10$fMTlobi9zb/XnhNqbu0EI.qT0J4OxK0atNTPGZDwN1591emZ/waEu', NULL, NULL, '12th', '1-2 years', 'tally accountant, marg accountant, computer operator', '10,000-15,000', 'Hamirpur, Ludhiana, Chandigarh', NULL, 0, 0, 1, 1, '49.47.68.5', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 6, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Vill. Bahal Arjun, P.O. Chakmoh, Teh. Dhatwal , Distt. Hamirpur (HP)', NULL, 'c43760e94608447ca3d46089a1087d2b', 1, 0, 0, NULL, '2024-08-08 01:23:38', '2025-09-18 23:32:36', NULL),
(124, 'IN', 3, 2, 'Kanchana Devi', NULL, '7807827412', 0, 'kanchanmandhotra71@gmail.com', '$2y$10$LaX5gSOdeKyQ/zfi5giA7.NBjBIk2UWLlIhlgKbK8V0gXTl6MezTy', NULL, NULL, '12th', 'Fresher', 'Computer operator, back office executive , cashier', '10,000-15,000', 'Hamirpur, Palampur', NULL, 0, 0, 1, 1, '49.47.68.5', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 134, 'IN.11', 'IN.11.008', '31.6841', '76.5251', 'Vill. Tourkhola, P.O. Tourkhola, Teh. Sandhole, Distt. Mandi (HP)-176090', NULL, '1afdc213b364ddf9557c1f292362c4c3', 1, 0, 0, NULL, '2024-08-08 01:36:08', '2025-09-18 23:34:13', NULL),
(125, 'IN', 3, 1, 'Murtaza Ali', NULL, '7807562572', 0, 'mar677515@gmail.com', '$2y$10$/23G5vQiYyftL5b38z6ml.vD754.E4QRH4v6x5gatKGUcu/vGk0me', NULL, NULL, '12th', 'Fresher', 'tally accountant, marg accountant, computer operator, back office executive', '15,000-20,000', 'chandigarh, ludhiana, amritsar, punjab.', NULL, 0, 0, 1, 1, '49.47.68.5', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'krishana nagar hamirpur (hp)', NULL, '4ff9056dae0e7ce364035c9dab178469', 1, 0, 0, NULL, '2024-08-08 01:45:21', '2025-09-18 23:35:10', NULL);
INSERT INTO `JWusers` (`id`, `country_code`, `user_type_id`, `gender_id`, `name`, `about`, `phone`, `phone_hidden`, `email`, `password`, `filename`, `no_resume`, `qualification`, `experience`, `job_type`, `preferred_salary`, `preferred_location`, `remember_token`, `is_admin`, `disable_comments`, `receive_newsletter`, `receive_advice`, `ip_addr`, `provider`, `provider_id`, `designation`, `company_name`, `company_description`, `company_website`, `no_of_employees`, `gst_no`, `gst_no_not`, `other_document`, `industry_type`, `logo`, `city_id`, `location`, `sub_location`, `lat`, `lon`, `address`, `landmark`, `activation_token`, `active`, `blocked`, `closed`, `last_login_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
(126, 'IN', 3, 2, 'Simran', NULL, '7018945759', 0, 'modgilsimran@gmail.com', '$2y$10$TDk1hws8/6E5lP7lJOdEaeyn7XxsIw5QMkXMrVLATl7BmtSB9fdoG', NULL, NULL, '12th', 'Fresher', 'tally accountant, marg accountant, merchandiser', '15,000-20,000', 'chandigarh, zirakpur, ludhiana', NULL, 0, 0, 1, 1, '49.47.68.5', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 7, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. lanjyana, p.o. gahli, teh. galore, distt. hamirpur (hp)', NULL, 'c7d079c36a8be736b11b93ab1f1c804a', 1, 0, 0, NULL, '2024-08-08 01:55:08', '2025-09-18 23:35:59', NULL),
(127, 'IN', 3, 2, 'Ankita Sharma', NULL, '8278843571', 0, 'ankitasharma43627@gmail.com', '$2y$10$RWhWVEpFkmCOVTxJe8QRD.MpwNpP8yFsCscv2QdGaeTOvphn3ft0K', NULL, NULL, '12th', 'Fresher', 'tally accountant, computer operator, designer', '15,000-20,000', 'chandigarh, zirakpur, ludhiana', NULL, 0, 0, 1, 1, '49.47.68.5', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 7, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. mandiyani, p.o. and teh. galore , distt. hamirpur', NULL, 'b498b6f601d129b2804bbe59cde9f85b', 1, 0, 0, NULL, '2024-08-08 02:04:39', '2025-09-18 23:37:06', NULL),
(128, 'IN', 3, 2, 'Kritika', NULL, '8091706326', 0, 'ranaritu69474@gmail.com', '$2y$10$.euvJXPqF5dv5FpygdkpVe6BQpArKfTeMA94/jv00dNiC7xaF6Tsa', NULL, NULL, 'B.A', 'Fresher', 'tally accountant,marg operator, cashier', '15,000-20,000', 'chandigarh, panchkula, zirakpur', NULL, 0, 0, 1, 1, '49.47.68.5', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 12, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. kohla plassari, teh. nadaun, p.o. jol sappar, distt. hamirpur (hp)-177048', NULL, '2b8ef8dff1703274c5607ec303a96dde', 1, 0, 0, NULL, '2024-08-08 02:20:52', '2025-09-18 23:37:46', NULL),
(129, 'IN', 3, 2, 'Shivani Sharma', NULL, '6230772243', 0, 'shivusharma511@gmail.com', '$2y$10$KLGMpVOD8D0xKDD5DpQIVuyE8acG7vULT4zr/vJQjRM4fuuUnNNu2', NULL, NULL, 'B.COM', 'Fresher', 'tally accountant, computer operator, cashier', '15,000-20,000', 'Chandigarh, panchkula, ludhiana', NULL, 0, 0, 1, 1, '49.47.68.5', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 1, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Vill. Tikker, teh. barsar, p.o. salouni, distt. hamirpur (HP)', NULL, '7e1fae1842f274a1e35d8be007733dee', 1, 0, 0, NULL, '2024-08-08 02:28:50', '2025-09-18 23:39:01', NULL),
(130, 'IN', 3, 1, 'Mohit Rana', NULL, '8580448051', 0, 'mr4500784@gmail.com', '$2y$10$clW945ZYYikc5U4b2tmQ.uWUN8TtW2MwhVmRzpBkr/pE/9mDEodbC', NULL, NULL, 'B.COM', 'Fresher', 'tally accountant, computer operator, cashier, back office executive', '15,000-20,000', 'chandigarh, mohali', NULL, 0, 0, 1, 1, '49.47.71.102', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 14, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'v.p.o. samona, bir baghera ,teh. sujanpur tihra, distt. hamirpur (hp)', NULL, 'dca90236a01582b2e49567d2d361e629', 1, 0, 0, NULL, '2024-08-09 00:13:36', '2025-09-18 23:39:51', NULL),
(131, 'IN', 3, 2, 'Tanuja Sharma', NULL, '8091792363', 0, 'sharmatanuja187@gmail.com', '$2y$10$arwgVY77HY.qk/1iAJv/sOPj1kpyUf9bXCxgv/0LKxWxwfAcXYR/e', NULL, NULL, 'B.A., B.ed.', 'Fresher', 'Tally accountant', '15,000-20,000', 'Hamirpur', NULL, 0, 0, 1, 1, '49.47.71.102', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Vill. Mattan sidh, p.o. dugha , teh. & distt. hamirpur (hp)-177001', NULL, '4b5014ab7c0647976879d9016ba3601c', 1, 0, 0, NULL, '2024-08-09 00:59:41', '2025-09-18 23:58:00', NULL),
(132, 'IN', 3, 2, 'Neha kumari', NULL, '7876583951', 0, 'nrthour404@gmail.com', '$2y$10$4yMg.FCad1hmQqMzD/CMu.9ayOWnuGDeb9HSCk8aiU3GoA5Dl2cwO', NULL, NULL, 'B.A', 'Fresher', 'tally accountant, computer operator', '15,000-20,000', 'chandigarh, zirakpur, panchkula', NULL, 0, 0, 1, 1, '49.47.71.102', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. jhandwin changriyan, p.o. ludder mahadev, teh. bhoranj , distt. hamirpur (hp)-177001', NULL, 'de0b249b485d0b0b10f06ff6034a5e4b', 1, 0, 0, NULL, '2024-08-09 01:16:32', '2025-09-19 00:01:20', NULL),
(136, 'IN', 3, 2, 'Nitika', NULL, '9314730158', 0, 'nitika07899@gmail.com', '$2y$10$FU4LGBMbUuAMH9FJziPsFuTUjPM94chI02/vrtt.UBhyjYlpSYesq', NULL, NULL, '12th', '1-2 years', 'designer, merchandiser', '10,000-15,000', 'chandigarh', NULL, 0, 0, 1, 1, '49.36.190.110', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 468, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'V.P.O. Ree, Teh. Sujanpur Distt. Hamirpur (HP)-177007', NULL, '13f3453bd0bbcf2df25260062b6389eb', 1, 0, 0, NULL, '2024-08-12 23:24:08', '2025-09-19 00:21:39', NULL),
(137, 'IN', 3, 2, 'priyanka', NULL, '8091385357', 0, 'priyanka85357@gmail.com', '$2y$10$mbRBTVx8hTcgciYsaLIDHuke2.XkaTjXnbMEVqD2wKz4EeDOWHn2q', NULL, NULL, 'BA', 'Fresher', 'Tally Accountant, Computer Operator , Back office executive', '15,000-20,000', 'Chandigarh, Ludhiana, Mohali, Jalandhar', NULL, 0, 0, 1, 1, '49.36.190.110', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 12, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'V.P.O. Hareta, Teh. Nadaun, Distt. Hamirpur ', NULL, '0069c7fcd8c61ee6a599376ed4149c73', 1, 0, 0, NULL, '2024-08-12 23:53:45', '2025-09-19 00:24:31', NULL),
(138, 'IN', 3, 1, 'Rohit Sharma', NULL, '8219619409', 0, 'tsharma2484@gmail.com', '$2y$10$hExJJOCDu3qtq5FjbL8I2OKBhXSc2Nvx4xYOWCPXMmqCPZdz49ZJ.', NULL, NULL, '12th', 'Fresher', 'tally accountant, computer operator, back office executive', '15,000-20,000', 'Chandigarh, ludhiana, jalandhar, mohali', NULL, 0, 0, 1, 1, '49.36.190.110', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'V.P.O. Bhira, Tehsil Hamirpur, Distt. Hamirpur (HP)-177001', NULL, '5484ae23a931eeb98790014e88f3d700', 1, 0, 0, NULL, '2024-08-13 00:35:38', '2025-09-19 00:26:44', NULL),
(139, 'IN', 3, 2, 'Isha', NULL, '7876839769', 0, 'ishapathania196@gmail.com', '$2y$10$6QDY08/yeq9u161fedOhGexVmhpBd6loEUSyF.PqqyUIozv3E0gF2', NULL, NULL, 'BA', 'Fresher', 'tally accountant, computer operator, backoffice executive', '15,000-20,000', 'chandigarh, mohali, panchkula, ludhiana', NULL, 0, 0, 1, 1, '49.36.190.110', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 1, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. kannar, p.o. kathians, teh. barsar, distt. hamirpur (HP)-176041', NULL, '9377705c35a9434d4586284b4e596908', 1, 0, 0, NULL, '2024-08-13 00:46:04', '2025-09-19 00:27:16', NULL),
(140, 'IN', 3, 2, 'Deeksha Kumari', NULL, '8350915215', 0, 'choudharydeeksha170@gmail.com', '$2y$10$UMfNkYgq2tbzpSbCQdZgN.w/PPPB633I4iKB3CJpopYAFLPp81ZNa', NULL, NULL, '12th', 'Fresher', 'computer operator, back office executive', '10,000-15,000', 'chandigarh , hamirpur , panchkula', NULL, 0, 0, 1, 1, '49.36.190.110', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 12, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. chowk, p.o. dangri, teh. nadaun, distt. hamirpur (HP)-177048', NULL, '699c9244c5e4dfe0ef254ccc80b9e173', 1, 0, 0, NULL, '2024-08-13 00:51:35', '2025-09-19 00:28:44', NULL),
(153, 'IN', 3, 2, 'Shivani Chandel', NULL, '9816133684', 0, 'chandelshivani195@gmail.com', '$2y$10$zoagCnz4KuCEsxT3vUSYB.X7cI8PEl8f7/3I5DGNlvtFrH05j2b52', NULL, NULL, 'B.com', 'Fresher', 'Tally Accountant, Marg Accountant, Back office executive', '20,000-25,000', 'Chandigarh, Mohali , Panchkula, Zirakpur', NULL, 0, 0, 1, 1, '49.36.186.157', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Vill. Samlehra, P.o- Bagwara, Teh. Tauni Devi, Distt. Hamirpur (HP)-177021)', NULL, '6a40bc04fc1a963dd9b42e951ae628d3', 1, 0, 0, NULL, '2024-08-28 22:49:08', '2025-09-19 00:29:25', NULL),
(154, 'IN', 3, 2, 'Sahil Kumar', NULL, '8894369971', 0, 'sahilchandel272@gmail.com', '$2y$10$dWpq4KcbLWGkKLaBYomK3.WxxdINVp.0m1zTZxYFbHgz7J/tixGeK', NULL, NULL, '12th', 'Fresher', 'Tally accountant, Computer operator , Cashier, Back office executive', '15,000-20,000', 'Chandigarh, Haryana, Jalandhar, Punjab', NULL, 0, 0, 1, 1, '49.36.186.157', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 14, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'VPO- Bajrol, Teh. Sujanpur Tihra, Distt. Hamirpur (HP)-177028', NULL, '3011009e4a41f99b3ddb35f204771b0a', 1, 0, 0, NULL, '2024-08-28 22:58:40', '2025-09-19 00:31:25', NULL),
(155, 'IN', 3, 2, 'Riya Rawat', NULL, '7876628185', 0, 'riarawat4647@gmail.com', '$2y$10$aGh1nT/en5RJ.yUKHXjrHemczaMpigepkNLxo.smyjThVRiAYAgmS', NULL, NULL, '12th', 'Fresher', 'Tally Accountant, Cashier, Back office executive', '20,000-25,000', 'Chandigarh, Mohali', NULL, 0, 0, 1, 1, '49.36.186.157', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Vill: Bhakora, P.o- Sulkhan, Teh. Bhoranj, Distt. Hamirpur (HP)_176043', NULL, 'cbe8d6ced5b21254e397d7cd3c31b4b7', 1, 0, 0, NULL, '2024-08-28 23:04:33', '2025-09-19 00:31:53', NULL),
(156, 'IN', 3, 2, 'Pooja Devi', NULL, '7807529369', 0, 'pooja23.thakur@gmail.com', '$2y$10$QiAN9gjVngN6EUMZANgcBu885QpVPQYaezyS8j34sPjcbfLqcZToe', NULL, NULL, 'MBA', 'Fresher', 'Computer operator, front  office executive', '10,000-15,000', 'Hamirpur', NULL, 0, 0, 1, 1, '49.36.186.157', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'VPO- Mundkhar, teh. bhoranj, distt. hamirpur (HP)', NULL, '1627b8315e55b1d87de414dbda9ef794', 1, 0, 0, NULL, '2024-08-28 23:10:46', '2025-09-19 00:37:14', NULL),
(157, 'IN', 3, 1, 'Ajay Kumar', NULL, '8894464914', 0, 'aj2532001@gmail.com', '$2y$10$DuB4Q20334eK88QyFjJrfe5rOpLb14CMJuDYD1TRvDkF4311X/A9W', NULL, NULL, '12th', 'Fresher', 'Tally Accountant,Computer operator, cashier, back office executive', '15,000-20,000', 'Chandigarh, Haryana, Jalandhar, Punjab', NULL, 0, 0, 1, 1, '49.36.186.157', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 135, 'IN.11', 'IN.11.008', '31.6841', '76.5251', 'Vill. Patta, p.o- ghar, Teh. Sarkaghat, Distt. Mandi (HP)', NULL, '1bbb76a55eb2b92f77edb190ae563cfc', 1, 0, 0, NULL, '2024-08-28 23:19:07', '2025-09-19 00:37:48', NULL),
(158, 'IN', 3, 1, 'Prince Rana', NULL, '8265075640', 0, 'princerana12346@gmail.com', '$2y$10$TzOBbaqAS3j/kYEQ0unCC.cJJmjOX/kUeTdjTuzYVj0KXERldcMl.', NULL, NULL, '12th', 'Fresher', 'Tally Accountant,Computer operator, cashier, back office executive', '15,000-20,000', 'Chandigarh, Haryana, Jalandhar, Punjab', NULL, 0, 0, 1, 1, '49.36.186.157', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. Rialari, P.o- Jhaniara. teh. &distt. Hamirpur (HP)', NULL, '70765b11285c705b2c235530caf21bbb', 1, 0, 0, NULL, '2024-08-28 23:28:24', '2025-09-19 00:42:09', NULL),
(159, 'IN', 3, 1, 'Harsh', NULL, '7807904850', 0, 'abhirajput7711@gmail.com', '$2y$10$beyJoA0SiQVVchhMpHEcKORcw42zQQirpEFivMBIUfdQlJ2lUkp1W', NULL, NULL, '12th', 'Fresher', 'Tally accountant, Computer operator , Cashier, Back office executive', '15,000-20,000', 'Chandigarh, Mohali, Ludhiana, Hamirpur', NULL, 0, 0, 1, 1, '49.36.186.157', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 7, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. gundwin, p.o.- dudhana, distt. hamirpur , teh. galore(HP)_177026', NULL, '82148a6828ee942d452d35411bbebc9c', 1, 0, 0, NULL, '2024-08-28 23:33:28', '2025-09-19 00:44:41', NULL),
(160, 'IN', 3, 2, 'Ritika Sharma', NULL, '9015387279', 0, 'ritika.2003garg@gmail.com', '$2y$10$m7z/DAA5x4s8aUfkouoWfu0YYctUiVGRMQglpFCvrA4hj6oNIUGIO', NULL, NULL, '12th', 'Fresher', 'Tally Accountant, Computer operator, cashier, Back office executive', '15,000-20,000', 'Hamirpur , Ludhiana, Amritsar', NULL, 0, 0, 1, 1, '49.36.186.157', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'V.P.O. Chamned, teh. & Distt. Hamirpur (HP)-177029', NULL, '7d7c83ff4ecff8605b3ebe6f5a001a87', 1, 0, 0, NULL, '2024-08-28 23:45:07', '2025-09-19 00:45:06', NULL),
(161, 'IN', 3, 2, 'Shalu Devi', NULL, '9015193202', 0, 'rajputshaluthakur2002@gmail.com', '$2y$10$ZmZqhBQLpUtCXqjKdYJGL.spfqWOQbQnwD5h7WSRLE1fn4S9Pp0M2', NULL, NULL, 'B.sc.', 'Fresher', 'Designer, Merchandiser', '15,000-20,000', 'Ludhiana', NULL, 0, 0, 1, 1, '49.36.186.157', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 18, 'IN.11', 'IN.11.002', '31.3303', '76.7566', 'Vill. Lurhar , Teh. Jhandutta, Distt. Bilaspur (HP)-174034', NULL, 'a72f25eed7956170030bb45eae440360', 1, 0, 0, NULL, '2024-08-28 23:50:47', '2025-09-19 00:45:49', NULL),
(162, 'IN', 3, 2, 'Jagriti', NULL, '6230543910', 0, 'jagriti.panjgain@gmail.com', '$2y$10$YoWnaDSXqi9UoXQWnoB7yudIWYkDEw.zHtGwD3LtoT7C5EDHAUzEy', NULL, NULL, 'B.A', 'Fresher', 'Designer, Merchandiser', '15,000-20,000', 'Ludhiana', NULL, 0, 0, 1, 1, '49.36.186.157', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 16, 'IN.11', 'IN.11.002', '31.6841', '76.5251', 'Vill. Solag-jurasi, P.o- Dofha, teh. sadar, distt. Bilaspur(HP)-174001', NULL, 'b262189bfdae3edd7b84e73b9003fc81', 1, 0, 0, NULL, '2024-08-28 23:56:11', '2025-09-19 00:50:20', NULL),
(163, 'IN', 3, 2, 'Aditi', NULL, '6230918241', 0, 'aditi2004bhardwaj@gmail.com', '$2y$10$04TDfyi4M0aGjMZAwd2q..9uvS7CcaHogDWegeFDWlwTv6fj8.SAK', NULL, NULL, '12th', 'Fresher', 'Designer, Merchandiser', '15,000-20,000', 'Ludhiana', NULL, 0, 0, 1, 1, '49.36.186.157', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 57, 'IN.11', 'IN.11.004', '31.6841', '76.5251', 'vill. Hasol, p.o. Chaukath, Teh. Jwalamukhi, Distt. Kangra (HP)-176036', NULL, '2cd68fe1ba9963840fbe91c909aa7fc8', 1, 0, 0, NULL, '2024-08-29 00:12:51', '2025-09-19 00:53:39', NULL),
(164, 'IN', 3, 1, 'Sandeep Kumar', NULL, '9418363878', 0, 'sk18294972@gmail.com', '$2y$10$aORyzzfqtXWULRGy0RxTH.QBvpmBVXLx6c4eEYuEpv0MYlKR5mPCi', NULL, NULL, 'B.A', 'Fresher', 'Tally Accountant, Computer Operator,Back office executive', '20,000-25,000', 'Chandigarh, Ludhiana, Gurgaon, Hamirpur', NULL, 0, 0, 1, 1, '49.36.184.231', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Vill. Khubau, P.O.- Amru, Teh. & Distt. Hamirpur (HP)-177020', NULL, 'ed7f7ab715852de6af52511ee9710465', 1, 0, 0, NULL, '2024-08-30 23:29:37', '2025-09-19 00:55:14', NULL),
(165, 'IN', 3, 1, 'Vishal Verma', NULL, '8219217322', 0, 'vishalverma816@gmail.com', '$2y$10$mSj16RDMY4bdEUQBPBAHk.Z8QKxInJ48A.yObxUoIrc8iZPDg68AS', NULL, NULL, '12th', 'Fresher', 'Tally Accountant, Computer Operator, Back office executive', '15,000-20,000', 'Chandigarh, Mohali', NULL, 0, 0, 1, 1, '49.36.184.231', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 7, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Vill. Nalwin, P.O. Galore, Teh. Galore, Distt. Hamirpur (HP)', NULL, '798f6f649ea35285b95349bbf6370080', 1, 0, 0, NULL, '2024-08-30 23:38:37', '2025-09-19 00:55:58', NULL),
(166, 'IN', 3, 1, 'Sahil Sharma', NULL, '7807514652', 0, 'sahilmanisharma2003@gmail.com', '$2y$10$RUftbH5edOqOQ5O/Z3RagOhSGpnR.zmQp77bVfND.wLMNBzOdciYe', NULL, NULL, '12th', 'Fresher', 'Tally Accountant, Cashier, Back office executive', '15,000-20,000', 'Chandigarh, Hamirpur, Delhi', NULL, 0, 0, 1, 1, '49.36.184.231', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'V.P.O.- Mair, Teh. & Distt. Hamirpur (HP)-176042', NULL, '9e23febfc3727ba58f0bc874ba678e5b', 1, 0, 0, NULL, '2024-08-30 23:48:08', '2025-09-19 00:57:33', NULL),
(167, 'IN', 3, 1, 'Nishant', NULL, '8580506691', 0, 'rc5633693@gmail.com', '$2y$10$29y5p1/7Rw.qSx9Y/iSayeLIVoosYaaMAiwUJ9KDnSzHboYCTGkQK', NULL, NULL, 'B.com.', 'Fresher', 'Tally Accountant, Computer operator, Cashier', '15,000-20,000', 'Chandigarh', NULL, 0, 0, 1, 1, '49.36.184.231', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 59, 'IN.11', 'IN.11.004', '31.6841', '76.5251', 'VPO- Jwalamukhi, Distt. Kangra (HP)-176031', NULL, '26e7aecb9829adf54d802d55a34eb065', 1, 0, 0, NULL, '2024-08-31 00:37:17', '2025-09-19 01:02:38', NULL),
(168, 'IN', 3, 1, 'Lakhanpal', NULL, '8627855658', 0, 'lakhanpalrana74@gmail.com', '$2y$10$Tne7HykF1k/YCGj1qfbWs.zr1vc4VAv3ygXMgKg/Vv0iKjQ2CWJvW', NULL, NULL, '12th', 'Fresher', 'Tally Accountant, Computer Operator, Cashier', '15,000-20,000', 'Chandigarh', NULL, 0, 0, 1, 1, '49.36.186.241', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Vill:- Daryota, P.O.- Bhira, Teh. & Distt. Hamirpur (HP)-177001', NULL, '428e6e71feab482f397de66e917f3135', 1, 0, 0, NULL, '2024-09-02 00:18:32', '2025-09-19 01:06:09', NULL),
(169, 'IN', 3, 1, 'Karan Kumar', NULL, '8278718905', 0, 'kb967717@gmail.com', '$2y$10$KOC3xy/Mrnp4jP4pQJukse2AlW9tTHNbBz6nZT61gCclBC5zwwuQ2', NULL, NULL, '12th+ ITI', 'Fresher', 'Tally Accountant, Computer Operator, Cashier, Back office executive', '15,000-20,000', 'Chandigarh, Panchkula', NULL, 0, 0, 1, 1, '49.36.186.241', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 468, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'V.P.O.- Kheri, Tehsil. Sujanpur, Distt. Hamirpur (HP).', NULL, 'c2ca4b14943eb30a2c90651bc85364bb', 1, 0, 0, NULL, '2024-09-02 00:39:39', '2025-09-19 01:06:49', NULL),
(170, 'IN', 3, 2, 'Namarta Kumari', NULL, '8091086648', 0, 'namartabanyalhmr@gmail.com', '$2y$10$PJiaOPPnqyJSLfz9HRtuBuBnazQzfSxqvZN68iiRgTI7lBsCh5oVK', NULL, NULL, 'M.A in Economics', 'Fresher', 'Tally Accountant', '10,000-15,000', 'Hamirpur', NULL, 0, 0, 1, 1, '49.36.186.241', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 57, 'IN.11', 'IN.11.004', '31.6841', '76.5251', 'Vill:- Kopra, P.O.- Chaukath, teh. jawalamukhi, Distt. Kangra(HP).', NULL, '412c1671107093ae9c3806bc980712c8', 1, 0, 0, NULL, '2024-09-02 00:46:28', '2025-09-19 01:07:28', NULL),
(171, 'IN', 3, 2, 'Simran ', NULL, '7807776348', 0, 'simranchauhan879@gmail.com', '$2y$10$WXDsZZK9WHnnDKHvwlwNIOU7ukiXFRyY0q2mI.jHyt/vYxp9PLvhO', NULL, NULL, '12th', 'Fresher', 'Assistant Beautician', '10,000-15,000', 'Hamirpur, Chandigarh, Mohali', NULL, 0, 0, 1, 1, '49.36.186.241', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'V.P.O.- Ladraur, Teh. Bhoranj, Distt. Hamirpur (HP)', NULL, '7369cdbe85160b7ae170c90b284864e0', 1, 0, 0, NULL, '2024-09-02 01:15:09', '2025-09-19 01:14:16', NULL),
(172, 'IN', 3, 2, 'Shalini Thakur', NULL, '7876812929', 0, 'shalinithakur811@gmail.com', '$2y$10$JD1Y/37jsmk4kOQSoo.8E.sV3BvPRiUY7pUwGNQhuEuBwAd8gTcWO', NULL, NULL, '12th', 'Fresher', 'Computer operator, Back office executive', '15,000-20,000', 'Chandigarh, Mohali, Panchkula', NULL, 0, 0, 1, 1, '49.36.186.241', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Vill:- Matahni, P.O- Daruhi, Teh. & Distt. Hamirpur (HP)-177001', NULL, '39862d79d37bf1db60204c9498ffd9a6', 1, 0, 0, NULL, '2024-09-02 01:28:24', '2025-09-19 01:14:45', NULL),
(173, 'IN', 3, 2, 'Shilpa Pathania', NULL, '9779454341', 0, 'shilparoyalrajput@gmail.com', '$2y$10$n3c84uvIE9.4uMcDRgogquyNQLd6kCKDZEBdp50JZpymops0LW8Ly', NULL, NULL, 'MBA in HR', '1-2 years', 'Back office executive', '10,000-15,000', 'Hamirpur, Dehra, Nadaun', NULL, 0, 0, 1, 1, '49.36.186.241', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 58, 'IN.11', 'IN.11.004', '31.6841', '76.5251', 'Vill:- Amb Dali, Distt. Kangra, Teh. Jwala ji (HP).', NULL, 'a1995351f700800ffe10be3428ad4f31', 1, 0, 0, NULL, '2024-09-02 01:35:22', '2025-09-19 01:15:27', NULL),
(175, 'IN', 3, 1, 'Anuj', NULL, '9816287745', 0, 'anuj9898rana@gmail.com', '$2y$10$nBmm9U2zD0tl8WfesCj7HOJl1qhOLrs/oTQb2W3t23viFcSr9hQ5a', NULL, NULL, 'B.com', 'Fresher', 'Tally accountant, Computer operator , Cashier, Back office executive', '15,000-20,000', 'Chandigarh, Mohali , Panchkula, Zirakpur', '7sJoGyEw26F3bNpcoGxGfMEUTEHhDuAVzAuqcKMcTzpgDfVyybW8aBMo4eMh', 0, 0, 1, 1, '49.36.144.4', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. gharan , p.o. bari , Teh. & distt. Hamirpur (HP)_177001', NULL, '1349af0c3ae061c35e9a5dff80fce5de', 1, 0, 0, NULL, '2024-09-20 02:06:45', '2026-06-17 00:28:06', NULL),
(176, 'IN', 3, 1, 'YASHVIR SINGH', NULL, '7807263373', 0, 'yashvirattri420@gmail.com', '$2y$10$N9iKKotccFBQ3oyNLYMKuOzicRqmvsXCebjndbNgYj4MaLJDy0t3m', NULL, NULL, 'B.VOC', 'Fresher', 'TALLY ACCOUNTANT, COMPUTER OPERATOR, BACK OFFICE  EXECUTIVE', '15,000-20,000', 'CHANDIGARH, MOHALI, PANCHKULA,ZIRAKPUR', NULL, 0, 0, 1, 1, '49.36.144.200', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'VILL. PATHIANI, P.O. DHANGOTA, HAMIRPUR (HIMACHAL PRADESH).', NULL, '1cd1167ccda52ff6f3a37cc0c8dd9c28', 1, 0, 0, NULL, '2024-09-20 23:16:00', '2025-09-19 01:20:41', NULL),
(182, 'IN', 3, 2, 'Shailza', NULL, '8580762923', 0, 'shailza0905@gmail.com', '$2y$10$0NfKImsNSSstrqRILMkGB.wDrhHeppRFD2mJy18IplgvLgdudNr9m', NULL, NULL, 'M.com', 'Fresher', 'Tally Accountant, Marg Accountant, Computer Operator', '15,000-20,000', 'Chandigarh, Himachal Pradesh', NULL, 0, 0, 1, 1, '49.36.144.230', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 7, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'V.p.o- Dudhana, teh. Galore, Distt. Hamirpur (Himachal  Pradesh)', NULL, '3a3662a9ac70ee9d3464b6a0d890d822', 1, 0, 0, NULL, '2024-09-23 04:33:55', '2025-09-19 01:21:25', NULL),
(192, 'IN', 3, 2, 'palvi Sharma', NULL, '9816581983', 0, 'pallavibhardwaj155@gmail.com', '$2y$10$4S2hY7X6NH.bfueo4J3HvuLSi1EWkFz3ZXDYaAjVRe/LuKXGN8nbq', NULL, 1, 'b.a,b.ed', '1-2 years', 'computer operator, front office executive ', '10,000-15,000', 'Hamirpur ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 1, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. kheri , p.o. Bahina , teh. barsar , distt. hamirpur (hp)', NULL, NULL, 1, 0, 0, NULL, '2024-09-26 00:32:58', '2025-09-19 01:22:03', NULL),
(196, 'IN', 3, 2, 'Kartik Thakur', NULL, '8219686274', 0, 'kartikthakur7261@gmail.com', '$2y$10$iUDur8OSc/Oin77uRkc/6egkTSgqS4wZHon.yClkULp/qB22lhWOW', NULL, NULL, '12th', 'Fresher', 'tally accountant , computer operator , front office executive', '15,000-20,000', 'Chandigarh , panchkula , Mohali, Baddi', NULL, 0, 0, 1, 1, '49.36.144.86', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 12, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'V.P.O. Beha , teh. Nadaun , Distt. Hamirpur (HP)', NULL, '726c0075900b161c05cb18f7d2496d00', 1, 0, 0, NULL, '2024-10-05 00:56:57', '2025-09-19 01:22:35', NULL),
(198, 'IN', 3, 1, 'Harshit ', NULL, '7876590980', 1, 'hharshit590@gmail.com', '$2y$10$U6N5JxLa.sXQD98i0MoH..TtHcknls4.AIMZmKmmWmddXm5vATmam', NULL, NULL, '12th', 'Fresher', 'Tally Accountant, Marg Accountant , Cashier, Computer Operator', '10,000-15,000', 'Hamirpur, Chandigarh, Mohali', NULL, 0, 0, 1, 1, '49.36.144.221', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 12, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Vill:- Bhadroon, P.O.- Dhaneta, Teh. Nadaun, Distt. Hamirpur (HP)', NULL, '6b8c9eed4ad961f3fcff1bce462e4bb1', 1, 0, 0, NULL, '2024-10-07 02:07:17', '2025-09-19 01:23:10', NULL),
(199, 'IN', 3, 2, 'Nidhi Sharma', NULL, '8091112332', 0, 'nidhisharma.kashyap@gmail.com', '$2y$10$eAtEAO46MkukIU07R9LW/utNIwYtJtPo5iERL/Bf/2cDsSrfgIGfO', NULL, NULL, 'b.com', 'Fresher', 'Tally Accountant , Marg Accountant', '15,000-20,000', 'chandigarh, panchkula, zirakpur', NULL, 0, 0, 1, 1, '49.36.144.221', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. Barota, p.o.- Nalti , Teh. & distt. Hamirpur. (HP)-177001', NULL, '7cd0cf11041a24530a716926d3222ea9', 1, 0, 0, NULL, '2024-10-07 03:33:00', '2025-09-19 01:23:52', NULL),
(241, 'IN', 3, 2, 'Priya Sharma ', NULL, '7018117329', 0, 'priyasharma2165536@gmail.com', '$2y$10$HV44csQunwrLjKoDlOdL3.gP4h8pZa.m3acguqc8KhSPrUA55202.', NULL, NULL, 'B.com.', 'Fresher', 'Tally Accountant, Cashier, front office executive', '15,000-20,000', 'Hamirpur', NULL, 0, 0, 1, 1, '49.43.140.79', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill:- Blati, p.o.- mohin, teh. & distt.Hamirpur (HP)-177001', NULL, 'b30aff4eaae23767b37a4f621494dc2b', 1, 0, 0, NULL, '2024-11-12 02:21:16', '2025-09-19 01:24:17', NULL),
(242, 'IN', 3, 2, 'Muskan Verma', NULL, '7876606955', 0, 'verma500muskan@gmail.com', '$2y$10$wWzELuAT0OJ5aXpqnmiMuu27qTE9XXN3z6yibByzxlAH0gU4qnHxG', NULL, NULL, 'B.com', 'Fresher', 'Tally Accountant, Front office executive', '10,000-15,000', 'Hamirpur', NULL, 0, 0, 1, 1, '49.43.140.33', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Vill: Bihar, P.O.- Mehal, Teh. Bhoranj Hamirpur (HP)', NULL, '8cbce8a087c3d7ebe86ca5bbde76c7d9', 1, 0, 0, NULL, '2024-11-15 23:17:29', '2025-09-19 01:24:48', NULL),
(243, 'IN', 3, 1, 'Atul Dhiman', NULL, '8988047108', 0, 'atuld7363@gmail.com', '$2y$10$nfR2wV4afkYmqIE6UHWzUeYakCEFYjGqV2fQZLY.3kbq1Xty0PTJu', NULL, NULL, 'M.com', 'Fresher', 'Tally Accountant, Marg Accountant, Cashier, Front office executive', '15,000-20,000', 'Chandigarh, Baddi', NULL, 0, 0, 1, 1, '49.43.140.33', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 41, 'IN.11', 'IN.11.004', '31.6841', '76.5251', 'V.P.O. Dangharh, Teh. Baroh, Distt. Kangra (HP)-176054', NULL, 'e40e11191d3d00fd2d93576ede26ffea', 1, 0, 0, NULL, '2024-11-15 23:25:41', '2025-09-19 01:37:32', NULL),
(244, 'IN', 3, 2, 'Sakshi Patial', NULL, '9015118459', 0, 'sakshipatialp@gmail.com', '$2y$10$HCiU4uprV1IWLc4NRvAWMuaMg5dc4Uoa.4qZtTUNXp1DtEUAJhgve', NULL, NULL, '12th', 'Fresher', 'Tally Accountant, Computer operator, Cashier, Back office executive', '15,000-20,000', 'Chandigarh, Mohali, Zirakpur', NULL, 0, 0, 1, 1, '49.43.140.33', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Vill: Saryana, P.O.- Dandwin, Teh. Dhatwal(Bijhar), Distt:- Hamirpur (HP)', NULL, 'a96fcfdbc3f731e483f34b5bf4cf4286', 1, 0, 0, NULL, '2024-11-15 23:38:42', '2025-09-19 01:38:24', NULL),
(245, 'IN', 3, 2, 'Muskan Sharma', NULL, '7876771802', 0, 'muskan802sharma@gmail.com', '$2y$10$Frjmy8iMRHvX/ucHWR9zuu05E8HAQdBL5WljejqjkRzIY8uPIoJUy', NULL, NULL, 'B.A', 'Fresher', 'Assistant Beautician', '10,000-15,000', 'Chandigarh, Panchkula', NULL, 0, 0, 1, 1, '49.43.140.33', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'V.P.O- Chamned, Teh. & distt.- Hamirpur (HP)-177029', NULL, 'dc156003619d239b49ae768a18ade0b7', 1, 0, 0, NULL, '2024-11-15 23:47:15', '2025-09-19 01:40:55', NULL),
(247, 'IN', 3, 2, 'Chandani', NULL, '7876839016', 0, 'chikkisuryavanshi@gmail.com', '$2y$10$k7A3kJT8F73708VqF.ko2OHF3TNEePcWMQPEbjmHL08QTMHCct06O', NULL, NULL, 'M.com', '1-2 years', 'Tally Accountant', '10,000-15,000', 'Hamirpur', NULL, 0, 0, 1, 1, '49.43.141.194', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'V. P. O.- Mohin, teh. & distt. Hamirpur (HP)-177001', NULL, '7b1e314854f7288a4f75f6f9b93721e4', 1, 0, 0, NULL, '2024-11-25 23:01:30', '2025-09-19 01:41:31', NULL),
(248, 'IN', 3, 2, 'Diksha Kumari', NULL, '7876129861', 0, 'diksha134759@gmail.com', '$2y$10$VNmTFE8iXTX7mwD0/nF0ouPSdkO6ul42xdY.Dt61CFMgRsou/KuN2', NULL, NULL, 'B.sc.', 'Fresher', 'Designer, Merchandiser', '10,000-15,000', 'Ludhiana', NULL, 0, 0, 1, 1, '49.43.141.34', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 1, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Vill. Marhot, P.O. Kaswar, Teh. Barsar, Distt.- Hamirpur (HP)-174312', NULL, 'a5f547546bcec902be89559cc08a2195', 1, 0, 0, NULL, '2024-11-27 00:14:55', '2025-09-19 01:42:14', NULL),
(249, 'IN', 3, 2, 'Priyanka', NULL, '8580976497', 0, 'priyankarathour567@gmail.com', '$2y$10$VQzy/95RRk9A..LFLmnHhubS4ppTX7xAljZ7d8z5fwD8hHwq8K2zi', NULL, NULL, 'M.A', 'Fresher', 'Designer, Merchandiser', '15,000-20,000', 'Ludhiana', NULL, 0, 0, 1, 1, '49.43.141.34', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Vill. Jhandwin, P.O. Ludder Mahadev, Teh. Bhoranj , Distt. Hamirpur (HP)-176045', NULL, '62d7aef3fdf9e5d7dcd6509bb0b9190a', 1, 0, 0, NULL, '2024-11-27 00:20:20', '2025-09-19 01:43:10', NULL),
(250, 'IN', 3, 2, 'Komal', NULL, '9816191464', 0, 'komalkatwal66@gmail.com', '$2y$10$rRS0FPE9Uqua/t5AeJvbf.IwN0BzB2TMCEw5WT37SzqKL6EF0p0WC', NULL, NULL, 'M.A', 'Fresher', 'Designer, Merchandiser', '15,000-20,000', 'Ludhiana', NULL, 0, 0, 1, 1, '49.43.141.34', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 134, 'IN.11', 'IN.11.008', '31.6841', '76.5251', 'Vill. Chatron, P.O.- Sandhole, Teh. Sandhole, Distt. Mandi (HP)-176090', NULL, 'f9598edb3ad12880b2025cd98864c324', 1, 0, 0, NULL, '2024-11-27 00:36:25', '2025-09-19 01:45:25', NULL),
(251, 'IN', 3, 2, 'Shailza', NULL, '8278710113', 0, 'shailjashailjathakur1196@gmail.com', '$2y$10$c7gNwTXinnqVuhRlcSVx/ejilhN1G5aHu5vHSaw1od5qIcF2b9vN6', NULL, NULL, 'B.sc.', 'Fresher', 'Designer, Merchandiser', '15,000-20,000', 'Ludhiana', NULL, 0, 0, 1, 1, '49.43.141.34', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 39, 'IN.11', 'IN.11.004', '31.6841', '76.5251', 'V.P.O Bheri, Teh. Alampur, Distt. Kangra (HP)-176082', NULL, 'f7505362012ee9227b790f9a4443d2da', 1, 0, 0, NULL, '2024-11-27 00:44:03', '2025-09-19 01:46:12', NULL),
(259, 'IN', 3, 2, 'Ramna Devi', NULL, '8580947948', 0, 'taniyavarun07@gmail.com', '$2y$10$t7PpkkIJr9tPHWjnUy9zUOkobbiajp14FGGWddRk12gMAhhxaR4dK', NULL, NULL, 'M.A', 'Fresher', 'Designer, Merchandiser', '15,000-20,000', 'Ludhiana', NULL, 0, 0, 1, 1, '49.43.141.1', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 135, 'IN.11', 'IN.11.008', '31.6841', '76.5251', 'Vill:- Lunadha, P.O- Fatehpur, Teh. Sarkaghat, Distt.- Mandi (HP)-175024', NULL, 'eddc146875524b6b5799e5eadb32b687', 1, 0, 0, NULL, '2024-12-17 00:25:38', '2025-09-19 01:46:49', NULL),
(260, 'IN', 3, 2, 'Nikita', NULL, '9317680784', 0, 'nikitathakur3931@gmail.com', '$2y$10$MyFwRMRjIu0H/YaU0Udfg.xy1cvTURkPGcWCUc13kRweAKwuG3Qf6', NULL, NULL, 'B.com', '1-2 years', 'Designer, Merchandiser', '15,000-20,000', 'Ludhiana', NULL, 0, 0, 1, 1, '49.43.141.1', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 123, 'IN.11', 'IN.11.008', '31.6841', '76.5251', 'Village Kasan , P.O.- Saigaloo, Teh. Kotli , Distt. Mandi (HP)-175052', NULL, '2522bd32689ee5cbc051000d783f3301', 1, 0, 0, NULL, '2024-12-17 00:32:39', '2025-09-19 01:52:02', NULL),
(261, 'IN', 3, 2, 'Anjali', NULL, '8351873690', 0, 'anjalithakur18022002@gmail.com', '$2y$10$KSPA/f8xZaPav0iCCQehmeEbdVTMr0gCTJSdH9JKqepfkxdossKuW', NULL, NULL, 'BA', 'Fresher', 'Assistant Beautician', '10,000-15,000', 'Palampur , Hamirpur', NULL, 0, 0, 1, 1, '49.43.141.1', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Vill:- Jinderi, P.O. Karohta, Teh. Bhoranj , Distt. Hamirpur (HP)-176044', NULL, 'd21ca884a4d52fdaf994f178b3545c11', 1, 0, 0, NULL, '2024-12-17 00:41:05', '2025-09-19 01:52:43', NULL),
(263, 'IN', 3, 2, 'Neelam kumari', NULL, '8219116533', 0, 'dhatwalianeenu2@gmail.com', '$2y$10$bPoQrsbkJYeKKodmfFU4geOYKWYsX6zY6U/sKFHyFYSUtNBV2n9p6', NULL, 0, 'm.sc(chemistry)', 'Fresher', 'teaching,clerical,admin, reception,backofficeexecutive', '15,000-20,000', 'hamirpur', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'village-bumana,p.o.tal,teh&distt.hamirpur(h.p)', NULL, NULL, 1, 0, 0, NULL, '2024-12-22 23:28:54', '2025-09-19 01:53:26', NULL),
(264, 'IN', 3, 2, 'shivali', NULL, '7807728901', 0, 'shivalishanu2003@gmail.com', '$2y$10$eVS3MJdVd5tSUSD8NcSWSu0TUoivV8M0VXHX7Zr6mOBNEMslCDAh6', NULL, 0, 'B.COM', 'Fresher', 'billing, computer operator, receptionist,tally accountant,', '15,000-20,000', 'hamirpur,mehre,bhota', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 1, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vpo karer teh barsar distt. hamirpur ( h.p)', NULL, NULL, 1, 0, 0, NULL, '2024-12-23 00:14:14', '2025-09-19 02:48:36', NULL),
(265, 'IN', 3, 2, 'Kiran Lata Attri ', NULL, '7876774376', 0, 'kiranattri53@gmail.com', '$2y$10$XojKg5SyaVInfN.sEs.0Ee3LeefnF76rR8UoM7dZ3EUEOYnaxfpeC', NULL, 0, 'B com.', 'Fresher', 'Billing, Computer operater, receptionist, Accountant ', '15,000-20,000', 'Hamirpur, Mehre', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill:-Ser , post office:-dhaned , teh &distt:- Hamirpur ', NULL, NULL, 1, 0, 0, NULL, '2024-12-23 00:14:15', '2025-09-19 02:49:41', NULL),
(266, 'IN', 3, 2, 'Aarti Thakur', NULL, '8375021521', 0, 'aartithakur0199@gmail.com', '$2y$10$dtE6kj1Mm0TIPgYYIsWCN.3bebWSBi8HH9Z6HReN6/98CnQ4mr9Dq', NULL, 1, 'BA', '1-2 years', 'computer operator ', '15,000-20,000', 'Chandighar, Hamirpur, Noida', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 6954929, 'IN.36', 'IN.36.141', '28.4961', '77.536', 'B-69, Delta -1 Gr. Noida', NULL, NULL, 1, 0, 0, NULL, '2024-12-23 00:45:42', '2024-12-23 00:46:45', NULL),
(267, 'IN', 3, 1, 'Ashish Patial', NULL, '6230749120', 0, 'ashishpatial66@gmail.com', '$2y$10$TCGZnoGn0Mleyt8SODVqOO96C.ovM736HrU0xtiSCyrPjFInzKuS6', NULL, 0, '12th , ITI', 'Fresher', 'computer operator ', '10,000-15,000', 'Hamirpur ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'V.P.O-DHANWIN TEH.&DISTT.-HAMIRPUR ', NULL, NULL, 1, 0, 0, NULL, '2024-12-23 00:46:10', '2025-09-19 02:50:18', NULL),
(270, 'IN', 3, 2, 'palvi', NULL, '9015410867', 0, 'palvipalu53@gmail.com', '$2y$10$QJhd0kH.acoXxvHnEgoO1.2cbRYExhlUt2Kgfco/7s23nEuIoBvua', NULL, 0, 'MA(english),b.Ed', 'Fresher', 'teacher ', '10,000-15,000', 'Himachal ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 55, 'IN.11', 'IN.11.004', '32.2201', '76.3201', 'vill harsi(lahar), po harsi,teh jaisinghpur,pincode 176091(hp)', NULL, NULL, 1, 0, 0, NULL, '2024-12-23 03:25:21', '2025-09-19 02:52:53', NULL),
(271, 'IN', 3, 2, 'Shivali', NULL, '7807185261', 0, '301998shivali@gmail.com', '$2y$10$fSIF2DLy8oR2wKN1JHq.puCh5WoCGh.T1.MYWXtsXygo3BoRfyraq', NULL, 0, 'B.Pharmacy', 'Fresher', 'Hospital pharmacist ', 'More than 40,000', 'Himachal Pradesh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 12, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill.chathiar p.o.balduhak teh.nadaun distt.hamirpur pin code-177048', NULL, NULL, 1, 0, 0, NULL, '2024-12-23 03:31:52', '2025-09-19 02:57:30', NULL),
(272, 'IN', 3, 2, 'anchal sharma ', NULL, '7876871376', 0, 'anchalsharma7327@gmail.com', '$2y$10$o4fmr8BAod0o1ubru94YSe2rK0bYQOinpAX1fzI9/tZH7ro8y6z6a', NULL, 1, 'B.com', 'Fresher', 'computer operator ', '15,000-20,000', 'Chandigarh zirkpur ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill nehalwin postoffice changer teh and distt hamirpur pincode -174505', NULL, NULL, 1, 0, 0, NULL, '2024-12-25 23:43:39', '2025-09-19 02:58:19', NULL),
(273, 'IN', 3, 2, 'shivali', NULL, '9015381331', 0, 'sonishivali831@gmail.com', '$2y$10$ZXhe0s8h344oE13M3ObeYedUKrAev2nj8Nx7H7uA7xs9w4JT63w5i', NULL, 1, '12th', 'Fresher', 'assistent beautician , colouring, nail art.', '10,000-15,000', 'Hamirpur ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 12, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'village ghalol , post office _ Dhaneta, tehsil _ nadoun , distt._ Hamirpur ', NULL, NULL, 1, 0, 0, NULL, '2024-12-26 00:20:59', '2025-09-19 02:58:57', NULL),
(274, 'IN', 3, 2, 'Rupali', NULL, '7876732832', 0, 'kangorupali192@gmail.com', '$2y$10$1xxpxsMPyA1ej4cJa9eI/.TlYhj9z.N3OBmr0J.d70a5xKbwskeQa', NULL, 1, '12th', 'Fresher', 'assistant beautician.colouring nail art', '10,000-15,000', 'hamirpur ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 5, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'village bhota.post office.bhota.tehsil.bhota.distt.hamirpur', NULL, NULL, 1, 0, 0, NULL, '2024-12-26 00:21:01', '2025-09-19 03:00:16', NULL),
(275, 'IN', 3, 2, 'Neha sharma', NULL, '8580483041', 0, 'nehasharma86280@gmail.com', '$2y$10$yneNrtcsARg07E2vSIjR3.9JC3/EPzbuAmBE.Tox0cXuLT0cxncgS', NULL, 0, 'M.sc mathematics ', 'Fresher', 'clerk executive,computer operator,teaching,front office executive,tally opeator', '15,000-20,000', 'Himachal pradesh', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 17, 'IN.11', 'IN.11.002', '31.4417', '76.7151', 'vill brahmli, P.O-hatwar, teh.-ghumarwin,distt-bilaspur ', NULL, NULL, 1, 0, 0, NULL, '2024-12-26 23:47:13', '2025-09-19 03:01:24', NULL),
(276, 'IN', 3, 2, 'Riya Thakur', NULL, '8626837284', 0, 'riya99367@gmail.com', '$2y$10$iaYJmB.spmvVa1thNFphnunRzs9nVLNhGMkMAj6juGxYCi/5Xe4hu', NULL, 1, 'm.com', 'Fresher', 'clerk,back office executive,computer operator,front office executive, teaching,tally operator,', '20,000-25,000', 'himachal paradesh, Chandigarh,ludhiana,panchkula', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 12, 'IN.11', 'IN.11.001', '31.8336', '76.5054', 'Vill: karandola, p.o:putriyal Teh:Nadaun,Distt: Hamirpur (H.P) Pin no.: 177045', NULL, NULL, 1, 0, 0, NULL, '2024-12-26 23:50:48', '2025-09-19 03:02:21', NULL),
(277, 'IN', 3, 1, 'Nitin thakur', NULL, 'nt039826@g', 0, 'nt039826@gmail.com', '$2y$10$5.x1fVNdv79Rdz9N9NpUlelI.VjbK/RFVtvxT3mIZr1AzK6q5L.Su', NULL, 1, 'graduate ', 'Fresher', 'back office executive data entry operator ', '30,000-40,000', 'chandigarh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Village Bharin post office ropa tehsil and district Hamirpur Himachal Pradesh ', NULL, NULL, 1, 0, 0, NULL, '2024-12-27 00:31:07', '2025-09-19 03:03:09', NULL),
(278, 'IN', 3, 2, 'Richa kumari', NULL, '7876571315', 0, 'richabhatiya82@gmail.com', '$2y$10$/IvX1523UaOodMQwNbSeOOjxW0zL5ZDj1pTg82.BYlBgBzWHV7DHi', NULL, 0, 'B.a', 'Fresher', 'Assistant beautation', '5,000-10,000', 'Hamirpur ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Vill.kathyawin Po karohta teh bhoranj distt hamirpur pin code 176044', NULL, NULL, 1, 0, 0, NULL, '2024-12-30 00:26:11', '2025-09-19 03:03:55', NULL),
(279, 'IN', 3, 2, 'payal', NULL, '8219328397', 0, 'rajputpayalthakur6@gmail.com', '$2y$10$g1fx0NP18OxysZ3fMjcWRuKBQuS1x938FuH/5n9zHkkitJyLhr4yC', NULL, 0, 'B.A', 'Fresher', ' Assistant beautician ', '5,000-10,000', 'Hmirpur ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 12, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Village plassi p.o phahal teh nadaun distt hmirpur pin code 177026', NULL, NULL, 1, 0, 0, NULL, '2024-12-30 00:27:11', '2025-09-19 03:21:21', NULL),
(280, 'IN', 3, 2, 'Ramna 2', NULL, '8894136245', 0, 'thakurdisu070@gmail.com', '$2y$10$LTcqW1PkPsRGUOYS81Eqcexd2l/a7dnPdxFTqHq9tcgtKSONwzNYK', NULL, 1, 'M.A', 'Fresher', 'Designer, Merchandiser ', '15,000-20,000', 'Chandigarh, Ludhiana ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 6, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Vill. Sudar, p.o. Dekhyora, teh. Dhatwal , Distt. Hamirpur HP (176049)', NULL, NULL, 1, 0, 0, NULL, '2024-12-31 23:22:17', '2025-09-19 03:21:56', NULL),
(281, 'IN', 3, 2, 'Reema Dhiman', NULL, '9876543219', 0, 'reemadhiman@yopmail.com', '$2y$10$TjO8rLLvoaG1EWtkPd2w2uAw5o43sphKGRO2dYwgk1KpMhqX.PHPe', NULL, NULL, 'MBA', '5-6 years', 'Accountant', '30,000-40,000', 'Chandigarh', NULL, 0, 0, 1, 1, '49.43.140.198', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 341, 'IN.05', 'IN.05.013', '30.7363', '76.7884', 'Chandigarh', NULL, '29e561f40d1f013dabf1f999605d0c8c', 1, 0, 0, NULL, '2025-01-06 00:23:58', '2025-09-19 03:22:57', NULL),
(283, 'IN', 3, 1, 'Sanjay kaundal', NULL, '7876494931', 0, 'sanjay9805961997@gmail.com', '$2y$10$o2YYr1r18povtKR5jwqqleuCpu6MGixizfd6NzdUxEDC.hH8yAjQq', NULL, 0, 'b.com', 'Fresher', 'accountant', '5,000-10,000', 'Hamirpur Himachal ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. jhandwin po ludder mahadev teh bhoranj distt. Hamirpur Himachal pradesh.', NULL, NULL, 1, 0, 0, NULL, '2025-01-07 01:30:24', '2025-09-19 03:23:38', NULL),
(284, 'IN', 3, 1, 'Divyank Nandan', NULL, '6201307272', 0, 'divyanknandan75@gmail.com', '$2y$10$mllW7fwIIuvL2mTae93y4OawPMYdeIV6VfaDUZk.A/6urOl2fBbL6', NULL, 1, 'B. Com (Accountancy) Honours ', 'Fresher', 'Sales, Marketing, BPO, Customer support Executive, International calling, Domestic Calling, Telecaller, Telesales, Financial Analyst ', '25,000-30,000', 'Bangalore, Karnataka ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 1277333, 'IN.19', 'IN.19.572', '12.9719', '77.5937', 'Itkhori, Chatra, Jharkhand', NULL, NULL, 1, 0, 0, NULL, '2025-01-08 16:56:43', '2025-02-02 22:48:42', NULL),
(288, 'IN', 3, 2, 'sangavi.J', NULL, '8778625710', 0, 'sangavij2001@gmail.com', '$2y$10$GmGDv6ME5PQoggZ8GolBHeSLKAbggicVPM93Jj7FmkBlktGy/Hqv6', NULL, 1, 'B.A Economics', 'Fresher', 'accounts ', '10,000-15,000', 'local', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 1257629, 'IN.25', 'IN.25.608', '11.6512', '78.1587', '94/37 no .3 new Street siddheswara auto stand ammpet salem-1', NULL, NULL, 1, 0, 0, NULL, '2025-01-17 03:42:05', '2025-02-02 22:48:35', NULL),
(294, 'IN', 3, 2, 'Priyanka', NULL, '9015077568', 0, 'priyanka13799@gmail.com', '$2y$10$vatFboqkF3Kx2YK8em8hzOAePOF1M2g9KOErpqtM/xJ9Qo04Rucze', NULL, 1, 'B. com', '2-3 years', 'Banking', '25,000-30,000', 'Priyanka', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill burnar post office khagal ', NULL, NULL, 1, 0, 0, NULL, '2025-02-07 03:01:20', '2025-09-19 03:32:02', NULL),
(295, 'IN', 3, 2, 'Pooja Thakur ', NULL, '7876649860', 0, 'thakur17pooja@gmail.com', '$2y$10$XKhrqX/0cd9XHn/YCI2yTOSYJC5DquZG/pPBAG3cJb5gGVV2U9zeK', NULL, 1, 'Msc.IT', '7-8 years', 'Computer Faculty', '25,000-30,000', 'hamirpur ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill bharnang p.o &teh. hamirpur ', NULL, NULL, 1, 0, 0, NULL, '2025-02-07 03:01:21', '2025-09-19 03:32:38', NULL),
(296, 'IN', 3, 2, 'Rohini Thakur', NULL, '+917807143', 0, 'rohinitha281810@gmail.com', '$2y$10$8x49A6hGoNETo3mmF6Cwbe.eZm3SrThEapRaH3eiibCWxFyU0A4CW', NULL, 1, 'Bsc', 'Fresher', 'It company, computer operator ', '10,000-15,000', 'Hamirpur ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 11, 'IN.11', 'IN.11.001', '31.8336', '76.5054', 'Vpo Baloh Teh lambloo Distt hamirpur (hp)', NULL, NULL, 1, 0, 0, NULL, '2025-02-07 03:17:44', '2025-09-19 03:34:40', NULL),
(297, 'IN', 3, 2, 'Mandeep Kaur', NULL, '9876543219', 0, 'mandeepk0108@gmail.com', '$2y$10$0usO80MWIRVQL9YuVb8Q4eo4O5/SH91fdZOkHRftIZ/7K7dRTIarW', NULL, NULL, 'MCA', '7-8 years', 'Accountant', '30,000-40,000', 'Chandigarh', '53fej5NiWZxFwxdAGsaFopy4xNYVq3GFxwgWdRDGrw9u6tpZTj1Tk3lXtdAE', 0, 0, 1, 1, '49.43.140.64', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 1274746, 'IN.05', 'IN.05.055', '30.7363', '76.7884', 'Chandigarh', NULL, '9d2d5dfb8b71484ab02e9e7519d46095', 1, 0, 0, NULL, '2025-02-10 03:33:52', '2025-02-11 03:34:39', NULL),
(305, 'IN', 3, 1, 'Aaditya Thakur', NULL, '9816940915', 0, 'at9816940915@gmail.com', '$2y$10$S.K66Sb9yzsNqeLn/9cHeeqSFAwOcTnGmwLg.SU.Ia9EjcAjp.7Pi', NULL, NULL, '10+2', 'Fresher', 'Advisor', '5,000-10,000', 'Himachal', NULL, 0, 0, 1, 1, '49.43.142.30', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 117, 'IN.11', 'IN.11.008', '31.8336', '76.5054', 'Vill. - Gunswai, P.O. - Marhi, Teh. - Dharampur, Distt. - Mandi', NULL, 'e2686dfcfc9888729c68857aedd8579a', 1, 0, 0, NULL, '2025-04-04 01:55:33', '2025-09-19 03:35:34', NULL),
(306, 'IN', 3, 2, 'MRidula', NULL, '8219067748', 0, 'thakurmridula585@gmail.com', '$2y$10$vQ0tBYJa.6vyLVSlOUtyG.NwS4kjPfhQD7MxjYfHY2k3ckPI.L31.', NULL, 1, 'b. com', 'Fresher', 'receptionist', '5,000-10,000', 'Himachal', 'Ug1UHMZqsp0XvMtjvSjAEFEUrxPOJtZaYOG8bk0FsB2Jqs5PB2lhHvdQjxGs', 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 190, 'IN.11', 'IN.11.008', '31.8336', '76.5054', 'vill. hiun post office nalyana teh. dharampur dist mandi. ', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 01:55:37', '2025-09-19 03:51:24', NULL),
(307, 'IN', 3, 2, 'shivani', NULL, '9816898501', 0, 'shivanishivu98168@gmail.com', '$2y$10$CKIETKrbmTFFQ4oZTnWR8uTTaAWOMvhm5.pJIyY.KWeEjcbJpiXqe', NULL, 1, '+2', 'Fresher', 'beauty parlour ', '10,000-15,000', 'himachal', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.8336', '76.5054', 'vill. sapnehra p.o barara ', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 02:17:52', '2025-09-19 03:52:23', NULL),
(308, 'IN', 3, 2, 'muskan ', NULL, '7876621495', 0, 'mc5404393@gmail.com', '$2y$10$hYIRtuDFqjI7VFdPK3wSB.WEpalDO0k2k6Z0oWMhKNAX2BbHdMzh2', NULL, 1, 'graduation ', 'Fresher', 'salon ', '15,000-20,000', 'Himachal ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 12, 'IN.11', 'IN.11.001', '31.8336', '76.5054', 'VPO Karaur Teh.  Nadaun. Distt.  Hamirpur ', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 02:18:35', '2025-09-19 04:07:03', NULL),
(309, 'IN', 3, 2, 'Palak kumari', NULL, '9015317823', 0, 'palakranaa7@gmail.com', '$2y$10$WPE.rc3QnWguypScUAVJRur2FcsB4lk2HoOg1cYWzX5g.yF88FXNm', NULL, 1, 'BA', 'Fresher', 'beautician', '15,000-20,000', 'himachal pardesh', 'u9dzvMF5OGXljT6HxB4NyN6sWca2N5GMuzOspoYgLHwZ1LBjrfQuRhxZofB8', 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 60, 'IN.11', 'IN.11.004', '31.8336', '76.5054', 'vill.aluha p.o.tihri teh.khundian distt.kangra pincode 176032', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 02:22:19', '2025-09-19 04:07:39', NULL),
(310, 'IN', 3, 2, 'shailja kumari', NULL, '6230405648', 0, 'shailjakumari2311@gmail.com', '$2y$10$wnjllYhZhk0wjY2M8gKiR.Gj5o9.E2NeR7FIQW2MIgxQxp43pAQSG', NULL, 1, 'B.A ', 'Fresher', 'saloon', '15,000-20,000', 'Himachal Pradesh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 134, 'IN.11', 'IN.11.008', '31.8336', '76.5054', 'village Neri p.o/teh. sandhole Distt mandi (h.p) 176090', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 02:24:31', '2025-09-19 04:08:21', NULL),
(311, 'IN', 3, 2, 'Diksha Devi ', NULL, '8091126896', 0, 'diksha80911@gmail.com', '$2y$10$pOag7N1EaMtXpk6u.K1vnOBlnjLiPu8Myc1XaPMoxGowiUuXYKXa2', NULL, 1, '10+2', 'Fresher', 'saloon', '15,000-20,000', 'Himachal Pradesh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 468, 'IN.11', 'IN.11.001', '31.8336', '76.5054', 'Vill. Thollu P.O. Bajrol Teh. Sujanpur Distt. Hamirpur 177028', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 02:24:33', '2025-09-19 04:08:58', NULL),
(313, 'IN', 3, 2, 'Diksha Chauhan ', NULL, '8278883753', 0, 'Anchuchauhan4@gmail.com', '$2y$10$VJGwJrOaYZIswWXd.YzgCORmkDvyRuxy/j8G5ndELf5gB.UnMKQy2', NULL, 1, 'B.A ', 'Fresher', 'Hamirpur  chandigarh ', '10,000-15,000', 'chandigarh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 1, 'IN.11', 'IN.11.001', '31.8336', '76.5054', 'mandhter  p.o lagdevi  pena no 177022', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 02:38:23', '2025-09-19 04:09:31', NULL),
(314, 'IN', 3, 2, 'Diksha Chauhan ', NULL, '8278883753', 0, 'anchuchauhan4@gmai.com', '$2y$10$z.LaZA11gmSQXTkk4y/ICet5/oOGJgeKFiLn1hX4frBUzFdzLdM/G', NULL, 1, 'B.A', 'Fresher', 'Hamirpur ', '5,000-10,000', 'Hamirpur ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 1, 'IN.11', 'IN.11.001', '31.8336', '76.5054', 'Mandhter  p.o lagdevi 177022', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 02:48:25', '2025-09-19 04:10:01', NULL),
(316, 'IN', 3, 2, 'muskan pathania ', NULL, '9317670511', 0, 'pathaniamuskan6@gmail.com', '$2y$10$IeOXPuaMceYfCeEtiudwH.kIh7XIB7m7fEYw8PSnm2bN9NzlQb1SC', NULL, 1, '12', 'Fresher', 'accountant', '30,000-40,000', 'Chandigarh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vpodimmi tehsil tauni devi distt hamirpur ', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 03:36:28', '2025-09-19 04:11:14', NULL),
(317, 'IN', 3, 2, 'Kanika Thakur', NULL, '9805399020', 0, 'kanikathakur422@gmail.com', '$2y$10$zIGpRWVoDF02nQZSXmhIFut1WcHakVV7nDDFbwHpTfMkh4FfhTK3m', NULL, 0, 'mcom', 'Fresher', 'Accountant ', '20,000-25,000', 'chandigarh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 1, 'IN.11', 'IN.11.001', '1', '1', 'Vill Makkar,p.o. karer, Tehsil Barsar, District Hamirpur (HP)', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 03:37:14', '2026-05-18 04:20:09', NULL);
INSERT INTO `JWusers` (`id`, `country_code`, `user_type_id`, `gender_id`, `name`, `about`, `phone`, `phone_hidden`, `email`, `password`, `filename`, `no_resume`, `qualification`, `experience`, `job_type`, `preferred_salary`, `preferred_location`, `remember_token`, `is_admin`, `disable_comments`, `receive_newsletter`, `receive_advice`, `ip_addr`, `provider`, `provider_id`, `designation`, `company_name`, `company_description`, `company_website`, `no_of_employees`, `gst_no`, `gst_no_not`, `other_document`, `industry_type`, `logo`, `city_id`, `location`, `sub_location`, `lat`, `lon`, `address`, `landmark`, `activation_token`, `active`, `blocked`, `closed`, `last_login_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
(318, 'IN', 3, 2, 'Neha', NULL, '9317604609', 0, 'n42520565@gmail.com', '$2y$10$cE9LJjpyQdymnCsp3ybSLuiG9dm./jKkNQGZNj7HgVOgl6c0/yj7q', NULL, 1, '12th', 'Fresher', 'computer teacher ', '5,000-10,000', 'hamirpur ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 468, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Village Tikker, P .O Ree, Tehsil Sujanpur Distt Hamirpur (H.P)', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 03:37:47', '2025-09-19 04:12:09', NULL),
(319, 'IN', 3, 2, 'Nidhi', NULL, '7807686061', 0, 's.nidhi1119@gmail.com', '$2y$10$x0T4wVdJWGXCkRTT6c39jOvF2phE/FEP36eqU53SKUawzm33Y9vGm', NULL, 1, 'M.com, B.ed', '1-2 years', 'Teaching, Data entry operator ', '5,000-10,000', 'Hamirpur ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '8', '8', 'Village -Dakohal, p.o. Nalti, Teh.& distt. Hamirpur ', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 03:53:34', '2026-05-16 00:10:49', NULL),
(320, 'IN', 3, 2, 'Nikita', NULL, '9015368574', 0, 'nikitamalhotra026@gmail.com', '$2y$10$uZCx1Wg17W8uKVRAtGpCIeAc5JjVQotpY3hswCO/OUzNdtQjbRgSy', NULL, 0, 'b. com  1 year diploma of EEE', 'Fresher', 'accountant ', '15,000-20,000', 'chandigarh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 468, 'IN.11', 'IN.11.001', '31.8336', '76.5054', 'vpo chauri tehsil sujanpur district hamirpur ', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 23:30:40', '2025-09-19 04:21:38', NULL),
(321, 'IN', 3, 1, 'Aman Thakur', NULL, '6230806105', 0, 'amu9971106105@gmail.com', '$2y$10$n7COSRun5kHvcPdawYC7fe1wSWtwJasvFwtLpJD8ylPFa2SIW.K56', NULL, 1, 'Graduated', 'Fresher', 'clerk', '20,000-25,000', 'Chandigarh', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 4, 'IN.05', 'IN.11.001', '30.7363', '76.7884', 'VPO KHARWAR TEHSIL BHORANJ DISTT HAMIRPUR PIN 176041', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 23:30:53', '2025-09-19 04:22:08', NULL),
(322, 'IN', 3, 1, 'Vishal Jaswal', NULL, '6230147050', 0, 'vishaljaswal1357@gmail.com', '$2y$10$09JP0Fn2uD8zExYeiqKt0.swCVFy7aMZzPGHmlQCS/vvFIBXojmnG', NULL, 1, '10th,12th', 'Fresher', 'data entry operator,', '25,000-30,000', 'Himachal ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 11, 'IN.11', 'IN.11.001', '31.8336', '76.5054', 'vpo baloh sub teh lambloo dist.hamirpur', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 23:31:06', '2025-09-19 04:28:57', NULL),
(323, 'IN', 3, 1, 'abhay ', NULL, '9418200636', 0, 'abhayrana892005@gmail.com', '$2y$10$M/FCwZ8SUQMI7kK0H9/6NeaDJe6pvb.CV9OOVNdzOBGXG3oGGt7Xu', NULL, 1, '10th.      +2.     ', '1-2 years', 'data entry operator ', '20,000-25,000', 'Chandigarh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.8336', '76.5054', 'vill, daryota - post office, - bhira, - teh. Hamirpur ', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 23:31:40', '2025-09-19 04:31:51', NULL),
(324, 'IN', 3, 1, 'Manish Sharma', NULL, '7876136740', 0, 'mk7876136740@gmail.com', '$2y$10$QDkfGylk4h4PDTfqgqLrTejdFnqpRFvtlB3pscV/OwPqDOM99.8by', NULL, 1, 'Bachelor degree', '1-2 years', 'sales associates ', '30,000-40,000', 'Manish Sharma', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.8336', '76.5054', 'V.P.O Jakhyol ', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 23:32:04', '2025-09-19 04:34:26', NULL),
(325, 'IN', 3, 2, 'Rajinu', NULL, '7876761158', 0, 'rajinukhan@gmail.com', '$2y$10$U/VR/YLeiqlACXsK25hPneSwUBxuMK49rf4fFUbwDaUW0gehumb9O', NULL, 0, 'graduation with DICABP diploma ', 'Fresher', 'Finance, Accounts, clerk ', '20,000-25,000', 'himachal pradesh, chandigarh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'village burnar, post office khagal, tehsil and district hamirpur, Himachal Pradesh ', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 23:33:37', '2025-09-19 04:35:43', NULL),
(326, 'IN', 3, 2, 'alisha rani', NULL, '7807796251', 0, 'alisharani73461@gmail.com', '$2y$10$L7SlKiE75SdlatzKhhS6t.eDiOAx9.jknDFctbN3Iyfxu5DYIJfJa', NULL, 0, 'b.com', 'Fresher', 'accountant ', '10,000-15,000', 'himachal ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill. nanot ,p.o. uhal , teh. tauni devi , ', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 23:35:16', '2025-09-19 04:38:09', NULL),
(327, 'IN', 3, 2, 'siya', NULL, '9015344732', 0, 'siyadevi44732@gmail.com', '$2y$10$uVkQKyhBkw47hy30DHH.aumpdQHSlVoA2WVRrowDGpO.Nk0wH9H1K', NULL, 0, 'B com', 'Fresher', 'accountant', '10,000-15,000', 'chandigarh', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'vill Manyana, PO karara, teh Hamirpur', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 23:35:19', '2025-09-19 04:39:19', NULL),
(328, 'IN', 3, 1, 'Virendersingh', NULL, '8091184096', 0, 'g31160701@gmail.com', '$2y$10$8Wvvbt3BVZLZbv1beWbS4ODxXSSB2iQQH/viI/v6u9HE0CRB8onT.', NULL, 1, 'doing dicabp course with my graduation ', 'Fresher', 'banking ', 'More than 40,000', 'chandigarh, Himachal,', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 105, 'IN.11', 'IN.11.008', '31.6841', '76.5251', 'vill -tikri , p.o - smaila , distt - Mandi, tehsil - baldwara ', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 23:36:10', '2025-09-19 04:40:57', NULL),
(329, 'IN', 3, 1, 'Prince Thakur', NULL, '8626846183', 0, 'thakurprince0075555@gmail.com', '$2y$10$F.5Z7sd06cUdGRqNToCbWu2/i8CObZ6aeCvPNIxHfgo71hYNEytwa', NULL, 0, '12th pass', 'Fresher', 'Accounting ', '25,000-30,000', 'chandigarh punjab', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.8336', '76.5054', 'Village Bharin p/o Ropa District Hamirpur Teh Hamirpur ', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 23:41:03', '2025-09-19 04:42:23', NULL),
(330, 'IN', 3, 2, 'Bhumika khanam ', NULL, '7807887095', 0, 'bhumikakhan916@gmail.com', '$2y$10$Fk0DlcyevWuffMmPRbwPiuBIH44rZ6NAJ/wYQc9QBIDJEHuS6MQWS', NULL, 1, 'graduate ', 'Fresher', 'Accountant ', '15,000-20,000', 'Chandigarh', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 6, 'IN.11', 'IN.11.001', '31.8336', '76.5054', 'Vill.Saryana p.o dandwin teh. dhatwal Distt.Hamirpur (H.P)', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 23:45:15', '2025-09-19 04:43:46', NULL),
(331, 'IN', 3, 1, 'Anshul changra ', NULL, '9418282700', 0, 'anshulchangra7028@gmail.com', '$2y$10$cOFCmg3tIEQZ08sQvScXm.49fdgWKfEYpaWSZ9vg.TdaPCayYdI/C', NULL, 1, '12th + Diploma ', 'Fresher', 'Accountant ', '15,000-20,000', 'chandigarh, himachal,delhi', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '31.8336', '76.5054', 'vill. khatarwar P.O. Tikkari Minhasan Teh bhoranj Distt. Hamirpur ', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 23:55:39', '2025-09-19 04:45:33', NULL),
(332, 'IN', 3, 1, 'Vishal Dhatwalia ', NULL, '9188514008', 0, 'dhatwalia207@gmail.com', '$2y$10$3aZRpA.c7Fs2FVnztyRUGOrSGwPpsEt6ObgQERfMZsLtxi1FrqKiO', NULL, 1, 'graduation and diploma ', 'Fresher', 'accounts ', '20,000-25,000', 'himchal chandigarh  punjab ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 6, 'IN.11', 'IN.11.001', '31.8336', '76.5054', 'village ghumarth p.o dhangota teh. dhatwal district Hamirpur ', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 23:55:52', '2025-09-19 04:48:31', NULL),
(333, 'IN', 3, 1, 'Tarun kumar', NULL, '7876706815', 0, 'mrtarun78767@gmail.com', '$2y$10$XYdOe/3s5eee4l54XuW9l.sLWQ6LvZMaSqCXyWqPzbxpzWfZGwLga', NULL, 1, 'b.com', 'Fresher', 'Accountent ', '20,000-25,000', 'chandigarh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '31.8336', '76.5054', 'vill.Dunghi p.o tikkar khatrian teh. tauni Devi dist. Hamirpur ', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 23:56:01', '2025-09-19 04:50:20', NULL),
(334, 'IN', 3, 1, 'varun sharma ', NULL, '8091435119', 0, 'officialvarunsharma54@gmail.com', '$2y$10$hzCNbckzE8NYgpQqr62G7O2Qp9zhHnYcax8d8XIQnDxtDbUi6xdP2', NULL, 1, '12th', 'Fresher', 'accountant', '5,000-10,000', 'Himachal pradesh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 1, 'IN.11', 'IN.11.001', '31.8336', '76.5054', 'vill. sher hardo p.o tipper teh. barsar distt  hamirpur  174312', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 23:56:32', '2025-09-19 04:51:48', NULL),
(335, 'IN', 3, 1, 'Sahil Patial ', NULL, '9882394833', 0, 'patial132004sahil@gmail.com', '$2y$10$AwGMbN2lgwgCBt8nveodpe1w64qdWQFD4wEaG4ElDy2AUvLCaIgPu', NULL, 1, '12th', 'Fresher', 'Accountant Manager', '25,000-30,000', 'Chandigarh Himachal Delhi ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'V.P.O Dhanwin Teh&Distt Hamirpur (H.P.)', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 23:57:54', '2025-09-19 04:52:23', NULL),
(336, 'IN', 3, 1, 'NIKHIL DHIMAN', NULL, '7807724748', 0, 'dgd80962@gmail.com', '$2y$10$JR7UKDd/zdbhOxqOQgp/fOZOZzmlU9hIYe4sUEtuDUQgVftlqsL0u', NULL, 1, 'B.com', 'Fresher', 'Accountent', '20,000-25,000', 'Himachal, Chandigarh, punjab', 'nXAaL88AZeK02F9MvvoJ4H4kwxpyDQWewcd37Y6nlY1Do5w58Tzd4KaCscij', 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '8', '8', 'Near Centre School, Vill. Nadiana P.O Jhaniara Teh/distt. Hamirpur - 177001', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 23:57:56', '2025-09-27 08:20:20', NULL),
(337, 'IN', 3, 1, 'Mohit Sharma', NULL, '6230865232', 0, 'mohitsharma21748@gmail.com', '$2y$10$c6NRxDgL9Vtej119fm7dP.uzy3wVHM/fPhGBJOTJ/xmqZ5neqsUt2', NULL, 1, 'B.com', 'Fresher', 'Accountant ', '20,000-25,000', 'Chandigarh, Himachal Pradesh, Punjab', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '31.8336', '76.5054', 'vill. karha, Po. kharwar, Teh. Bhoranj, Distt. Hamirpur (HP)', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 23:58:14', '2025-09-19 04:53:30', NULL),
(338, 'IN', 3, 1, 'sahil dhariwal', NULL, '9015467070', 0, 'sahildhariwal031@gmail.com', '$2y$10$8tgZW5ddYPF.z.jvfh.Tf.uicWxpM8XdfuRoORBy0krCa3tS1W7Vi', NULL, 1, 'B.COM', 'Fresher', 'accountant ', '10,000-15,000', 'Himachal Pradesh, chandigarh', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 12, 'IN.11', 'IN.11.001', '31.8336', '76.5054', 'vill.sorar po.jolsappar teh.nadaun distt hamirpur (ho)', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 23:58:16', '2025-09-19 04:53:58', NULL),
(339, 'IN', 3, 2, 'priti', NULL, '+918219289', 0, 'preetithakur652002@gmail.com', '$2y$10$cii1UQcKixgDo0ekLErt..ZsGyyBzRfTTcW3GSCpN4p3eB8vrxV4a', NULL, 0, '10+2 and diploma(polytechnic)', 'Fresher', 'manager ', '25,000-30,000', 'Chandigarh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 135, 'IN.11', 'IN.11.008', '31.7119', '76.9327', 'V.P.O. tikker teh sarkaghat distt.mandi (H.P)', NULL, NULL, 1, 0, 0, NULL, '2025-04-04 23:58:20', '2025-09-19 04:54:31', NULL),
(341, 'IN', 3, 2, 'Neha ', NULL, '9459470630', 0, 'n8433011@gmail.com', '$2y$10$LR/kba//85/Pmdcxm87E.uNtQFTrHqhPhBbSrPlF9zNWMVjV6DXta', NULL, 1, '10+2', 'Fresher', 'Manager ', '10,000-15,000', 'Himachal ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '31.8336', '76.5054', 'vill. siswan, p.o. Bari Mandir, Teh. Tauni devi, Distt. Hamirpur ', NULL, NULL, 1, 0, 0, NULL, '2025-04-05 00:00:06', '2025-09-19 04:55:14', NULL),
(342, 'IN', 3, 1, 'Yogesh kumar', NULL, '7876623234', 0, 'nkumar97518@gmail.com', '$2y$10$rhpSvKHTnZbOkK/CXuWZF.K8yGrN5i2OIBxicrVm744LwpxUcNN9e', NULL, 1, '12th', 'Fresher', 'accountant', '15,000-20,000', 'chandigarh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 11, 'IN.11', 'IN.11.001', '11', '11', 'vill.kangru p.o.bohni teh/distt.hamirpur', NULL, NULL, 1, 0, 0, NULL, '2025-04-05 00:00:42', '2026-04-26 22:16:49', NULL),
(343, 'IN', 3, 1, 'Gaurav bhatia', NULL, '6230153559', 0, 'gauravbhatiatanu555@gmail.com', '$2y$10$8.CbQI17k.S/vwtY9/DZ2uS3jKtrX9jQ9rOEYO/SA/FA8kRXyDyxi', NULL, 1, 'b.com', 'Fresher', 'accountant ', '20,000-25,000', 'Chandigarh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '31.8336', '76.5054', 'vpo kharwar teh. bhoranj distt. Hamirpur ', NULL, NULL, 1, 0, 0, NULL, '2025-04-05 00:02:32', '2025-09-19 04:56:11', NULL),
(344, 'IN', 3, 1, 'Ashish Bhatt', NULL, '8219348875', 0, 'bashish506@gmail.com', '$2y$10$qrOIVo2lKHLCzgRLIJt9AO2xhKjtk45gtoBoaOnIJxePqhj3Vv28e', NULL, 1, 'Ashish Bhatt', 'Fresher', 'accountant ', '25,000-30,000', 'Himachal ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Village ghanotla post office masiyana teh and distt hamirpur ', NULL, NULL, 1, 0, 0, NULL, '2025-04-05 00:14:14', '2025-09-19 04:57:43', NULL),
(345, 'IN', 3, 2, 'Diksha Chauhan ', NULL, '8278883753', 0, 'Dikshachauhanhp@gmail.com', '$2y$10$SzCS289/Skwzbe84aRnhOOr7u27ynAqhHIPDxZ9RFhaPxkOF05ef.', NULL, 1, 'BA', 'Fresher', 'beautician ', '10,000-15,000', 'chandigarh himachal pradesh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.8336', '76.5054', 'village mandhter po lag devi district Hamirpur 177022', NULL, NULL, 1, 0, 0, NULL, '2025-04-05 01:12:31', '2025-09-19 04:58:22', NULL),
(353, 'IN', 3, 1, 'Vijay Kumar Dogra ', NULL, '7018826563', 0, 'vijaykdogra889@gmail.com', '$2y$10$.O/UM.sFbAjxSeH//fq8Iu/hnysD9WiCHNasrXJpLXkpjiii1bZfG', NULL, NULL, 'Post graduate', 'Fresher', 'Banking , accounting ', '15,000-20,000', 'Himachal, Chandigarh, Ambala', NULL, 0, 0, 1, 1, '152.58.109.65', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '31.6841', '76.5251', 'Village Anu kalan Ward no. 2 p.o/teh& District Hamirpur ', NULL, 'c6d2f90acab229b8e71f18c32c812e83', 1, 0, 0, NULL, '2025-06-09 22:45:30', '2025-09-19 05:01:44', NULL),
(362, 'IN', 3, 1, 'Gourav Verma', NULL, '8146407156', 0, 'gouravverma@yopmail.com', '$2y$10$TxlTa3TJLlfUpXvcfgJwbufQPBaEdzyED9Tz3CaNb.xyIKKl2E6BG', NULL, NULL, 'BCA, MCA', '6-7 years', 'Software Developer', 'More than,000 50,000', 'Chandigarh', 'P9dM4LvYEzkLIvpqIUhq1ESCPl3hRJEyQW6RsjujsTmKPakHt6FqK6EWRhT6', 0, 0, 1, 1, '223.178.208.2', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 1274746, 'IN.05', 'IN.05.055', '30.7363', '76.7884', 'Chandigarh', NULL, 'a309c8629856b01b6764fe47a9167de8', 1, 0, 0, NULL, '2025-06-25 03:46:52', '2025-06-25 04:27:09', NULL),
(366, 'IN', 3, 1, 'Sachin Seth', NULL, 'sachin', 0, 'sachinseth999999@gmail.com', '$2y$10$PCKKl9g7LVoRQSsrOa66tuKRWhcGSuHGS.Ke3kYTCUaZ4vRaxDIVi', NULL, 0, 'b tech', 'Fresher', 'Full stack developer ', '30,000-40,000', 'chandigarh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 223, 'IN.05', 'IN.05.013', '223', '223', '1435 sec 10', NULL, NULL, 1, 0, 0, NULL, '2025-07-21 13:58:03', '2025-09-06 01:49:47', NULL),
(371, 'IN', 3, 2, 'Kajal Sharma ', NULL, '7018504771', 0, 'kajal21@gmail.com', '$2y$10$.zv/jjuOvH8On78X0rWyzutz5tFEMktxsGfj1filGjxjo0/kl98JG', NULL, NULL, '12th ', 'Fresher', 'Computer operator, Back office executive', '10,000-15,000', 'Chandigarh, Hamirpur', 'T05H8NEVStjHSD7yq1BQPTdEBnj0c330WrMlBsP69yFMzEFex1znztM646Ty', 0, 0, 1, 1, '49.43.142.126', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '8', '8', 'Main Bazar hamirpur (HP)-177001', NULL, 'b27d3c05cb25daf78fbfceaca2a4cba2', 1, 0, 0, NULL, '2025-07-31 00:03:23', '2025-07-31 00:05:14', NULL),
(375, 'IN', 3, 2, 'pooja', NULL, '7018039706', 0, 'poojarana39706@gmail.com', '$2y$10$XmiuaBRTa67x0dTK4A22o.QWQhO8x6wx35FA.bMdATZSO8fMpsrPq', NULL, 1, 'B.A', 'Fresher', 'computer operator, tally Accountant,marg Accountant,front office executive ', '10,000-15,000', 'una,chandigarh, Hamirpur ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 205, 'IN.11', 'IN.11.012', '205', '205', 'village-raipur maidan,p.o-raipur,teh.-bangana,distt-una,pin-177031.', NULL, NULL, 1, 0, 0, NULL, '2025-08-11 22:45:39', '2025-08-11 22:48:11', NULL),
(376, 'IN', 3, 2, 'Komal Thakur', NULL, '6230637003', 0, 'devilkomu@gmail.com', '$2y$10$wmaDn9NKcrjnnVfUFYS9LeQevGj2TVc/a3oksBPJy8pz1VMyuNQc2', NULL, 1, 'bba', '1-2 years', 'computer operator, busy/marg accounting, bank office executive', '15,000-20,000', 'chandigarh, maholi/panchakula', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 1, 'IN.11', 'IN.11.001', '1', '1', 'vill. kathla p. o bairi., teh. barsar distt. hamirpur (h.p) 176041', NULL, NULL, 1, 0, 0, NULL, '2025-09-12 03:46:37', '2025-09-12 03:47:40', NULL),
(377, 'IN', 3, 2, 'shivani', NULL, '8278817191', 0, 'shivanidogra3158@gmail.com', '$2y$10$/Idqz6bPfzADasSUcBd1MO0VxvdY6G8ccylaov8g/ibZQlrndnho2', NULL, 1, 'm. com', 'Fresher', 'computer operator, busy accountant, front office executive', '15,000-20,000', 'chandigarh , mohali, panchkula', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '13', '13', 'village lohakhar p. o guwardu teh. bamson tauni devi distt. hamirpur, hp 177023', NULL, NULL, 1, 0, 0, NULL, '2025-09-12 03:47:18', '2025-09-12 03:47:32', NULL),
(378, 'IN', 2, NULL, 'Sunil Kumar', NULL, '9816040788', 0, 'vtcchowki@gmail.com', '$2y$10$pai9NYnKmvNfuD.3t7RQTuOVuocHovU89mIpYVmI3wLBp52VHXWJ2', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'ipQlg5ZiulxljRsz6ir0FBe7dcoTkSMUrUmK0A2FPovMR7GRjJ8jD3N2J4eP', 0, 0, 1, 1, '49.43.142.16', NULL, NULL, NULL, 'Vashist Trading Company', '', '', '', '', NULL, '', '38', '', 8, 'IN.11', 'IN.11.001', '8', '8', 'Chowki Jamwalan, Hamirpur (HP)-177020', '', 'a6f7019df4cbd797d5193cb434706469', 1, 0, 0, NULL, '2025-09-12 04:18:25', '2025-09-13 04:06:08', NULL),
(379, 'IN', 2, NULL, 'Vinod Kumar', NULL, '9999884426', 0, 'udaanmarketingindia@gmail.com', '$2y$10$I3NqS1JkscHaFk/5jt34.eK3TB54ZlF3PxzE5774hlLlDjCJK7Iti', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'MfYsKllFC8DXQJVx0GqTuDNHx68pMwREjikwHJS5icZfC3A6HQp8L6B8A0Lv', 0, 0, 1, 1, '49.43.142.16', NULL, NULL, NULL, 'Udaan Marketing', '', '', '', '', NULL, '', '38', '', 8, 'IN.11', 'IN.11.001', '8', '8', 'Near Blue star school, chowki jamwaloan, Hamirpur (HP)-177020', '', 'bbf8197a1c7d33ce1507e0ec65769fca', 1, 0, 0, NULL, '2025-09-12 04:21:07', '2025-09-13 03:31:07', NULL),
(380, 'IN', 2, NULL, 'Sanjeev Kumar', NULL, '8628821441', 0, 'lordshiva.hmr@gmail.com', '$2y$10$boCsGIT5pDOkkOMLzTL5AOcx.QNVT2q7nVU/V.Xus7E5zgGITS.Ku', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'w318iujRDtgJlS7B51rp36kEjpNqBo03WkOwS8ZgP7gbRkshEDzdkWeqBxVb', 0, 0, 1, 1, '49.43.142.16', NULL, NULL, NULL, 'Lord Shiva Institute', '', '', '', '', NULL, '', '12', '', 8, 'IN.11', 'IN.11.001', '8', '8', 'Near Canara Bank, Near Bus Stand Hamirpur (HP)-177001', '', '467598812d1ff171f3168cad8e2332fb', 1, 0, 0, NULL, '2025-09-12 04:23:25', '2026-06-17 00:29:09', NULL),
(382, 'IN', 2, NULL, 'Vivek Kumar', NULL, '9417370706', 0, 'info@dukeinfosys.com', '$2y$10$w5uxfUoVBOa4O9oMBZ487ezT2HktQd6HX9TKxetStzg9F4lTOsz6K', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'wQZbhnnDuEXgsLVkz2GR0JwgMBXyFw4h2KurKZSVXzDN0wxCPAD7nmYpNWnF', 0, 0, 1, 1, '49.43.142.16', NULL, NULL, NULL, 'Duke Infosys', '', '', '', '', NULL, '', '31', '', 223, 'IN.05', 'IN.05.013', '223', '223', 'SCO 86-87 Top Floor, Burail, Sector 45C, Sector 45, Chandigarh -160047', '', '0a721e96e47f613bfdcbcfd2bd72ab87', 1, 0, 0, NULL, '2025-09-12 04:35:59', '2025-09-13 04:03:10', NULL),
(383, 'IN', 2, NULL, 'Rajneesh Puri', NULL, '9418060562', 0, 'sajjakaar@gmail.com', '$2y$10$9M2iC6U4a8H6EfsgMoh81.4rDGooqGsQJLYxyrJP7KmGSKS64OBeW', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'JQVad8OYicKRTz7XoKcBYPWFRn7AcBkUPmBq7xBWErrxYq7LCOgAWqWODLd0', 0, 0, 1, 1, '49.43.142.3', NULL, NULL, NULL, 'Sajjakaar Home Decor', '', '', '', '', NULL, '', '41', '', 8, 'IN.11', 'IN.11.001', '8', '8', 'Near Bypass Chowk, Mattansidh Hamirpur (HP)-177001', '', '01a4a7a3c588901f4be288d3e158b401', 1, 0, 0, NULL, '2025-09-13 03:40:43', '2025-09-13 03:55:15', NULL),
(384, 'IN', 2, NULL, 'Bandana Sharma', NULL, '9418956083', 0, 'bandanavj@gmail.com', '$2y$10$4oJyY63BoaptFLLHL5vJMO374lFcOSHrXja7mvK5HpgnHv3Y/iNru', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '7McTzVuPUzjXNr94nuPFCR2Fw4xifewDifcfecOPL6F77h9FHnyTeYPmAgNC', 0, 0, 1, 1, '49.43.141.163', NULL, NULL, NULL, 'Parkash Royal Automobiles', '', '', '', '', NULL, '', '39', '', 8, 'IN.11', 'IN.11.001', '8', '8', 'Duggha, Hamirpur (H.P)', '', 'c8a937593f300f8ad8363067ff56ca0d', 1, 0, 0, NULL, '2025-09-18 01:03:20', '2025-09-23 23:55:58', NULL),
(385, 'IN', 3, 1, 'Anil kumar', NULL, '9506244298', 0, 'anilrajbhar3345@gmail.com', '$2y$10$dkWj90..5vu2uvFlgAYMAumsQahO2vaZ7VLE9iaNjYdu18Dnw.SMC', NULL, 1, '9506244298', '2-3 years', '1', '10,000-15,000', 'Chhattisgarh Raipur', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 225, 'IN.05', 'IN.05.013', '225', '225', 'tatibandh hirapur', NULL, NULL, 1, 0, 0, NULL, '2025-09-30 15:39:45', '2025-10-02 23:47:00', NULL),
(386, 'IN', 3, 2, 'Arju sharma ', NULL, '7876306371', 0, 'sharmaarju617@gmail.com', '$2y$10$nnjowN3Vl.do267ORs5bMusmXLUUa/UGw/ftIiu7LgTH700MeXSQG', NULL, 0, 'B.A ,b.ed & one year DICA diploma ', 'Fresher', 'web developer, Designing ', '20,000-25,000', 'chandigarh, ludhiana', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 12, 'IN.11', 'IN.11.001', '12', '12', 'vill Bairu p.o Putrial teh Nadaun distt Hamirpur ', NULL, NULL, 1, 0, 0, NULL, '2025-10-08 01:31:26', '2025-10-08 01:43:16', NULL),
(387, 'IN', 3, 1, 'Shubham Thakur', NULL, '9805281191', 0, 'subhamthakur980@gmail.com', '$2y$10$wLMbZoTulBWrCbnaedhk1OOXEQZJNljSchOdpWMQEKHzbWLMqoakS', NULL, 0, '3years diploma in electrical engineering from Govt poly hmr , 1 year diploma in DICA in LSI HMR', 'Fresher', 'WEB development ', '20,000-25,000', 'Chandigarh Banglore ludhiana ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '8', '8', 'W/no -1 H/no-258 near vetinary hospital hamirpur krishnanagar ', NULL, NULL, 1, 0, 0, NULL, '2025-10-08 01:37:55', '2025-10-08 01:38:45', NULL),
(388, 'IN', 3, 2, 'Nidhi kumari ', NULL, '9625224711', 0, 'nidhi6thakur@gmail.com', '$2y$10$n1BiryhxFXUo8hJ25N2FyuB1EXX1uu156UB4/BfzVZMmUgiEnCwkC', NULL, 0, 'BA+pgdca+one year DICA diploma ', 'Fresher', 'web developer, designing ', '15,000-20,000', 'Hamirpur , sujanpur ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '8', '8', 'vill muthan p.o kuthera distt Hamirpur teh Hamirpur (Hp)', NULL, NULL, 1, 0, 0, NULL, '2025-10-08 01:38:06', '2025-10-08 01:38:49', NULL),
(389, 'IN', 3, 1, 'Harish Kumar', NULL, '6230941095', 0, 'hk12121209@gmail.com', '$2y$10$mDoO6EXAleJWpy2nV3v8.ud4UCuFeSyK7z6gTOMl7FGeLzyXCovAW', NULL, 0, 'ITI', '1-2 years', 'any', '15,000-20,000', 'chandigarh', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 216, 'IN.05', 'IN.05.013', '216', '216', 'hk12121209@gmail.com', NULL, NULL, 1, 0, 0, NULL, '2025-10-28 09:01:13', '2025-10-29 00:15:55', NULL),
(390, 'IN', 3, 1, 'Harish Kumar', NULL, '6230941095', 0, 'stylox.rishu009@gmail.com', '$2y$10$bk5lLKNTkpOUlhuN3XfOSuVnmLVKT24p06izhDe8EMuDEKGWQT0NW', NULL, 0, 'ITI', '1-2 years', 'any', '15,000-20,000', 'chandigarh', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 216, 'IN.05', 'IN.05.013', '216', '216', 'kishangarh chandigarh 160101', NULL, NULL, 1, 0, 0, NULL, '2025-10-28 09:03:15', '2025-10-29 00:16:19', NULL),
(391, 'IN', 2, NULL, 'Ankit', NULL, '8894566017', 0, 'ankit.kuthera@gmail.com', '$2y$10$xqitS8WxNhXJbHvCA0AvQ.suUZg4p6F7BkF6XZs2cTl2ttoU1El7O', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, 'sanrai mes India pvt ltd', '', '', '', NULL, 1, '', '24', '', 219, 'IN.05', 'IN.05.013', '219', '219', 'plot no 182/44', '', NULL, 1, 0, 0, NULL, '2025-11-19 01:23:25', '2025-12-08 01:37:00', NULL),
(392, 'IN', 2, NULL, 'SUMIT SHAMA', NULL, '8260000015', 0, 'jagdamba.interio@gmail.com', '$2y$10$JyNNcCqoi.QBwQvdq95gJuB/4H9fv4vJnwSUzy5SlXsBUywovaw56', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'GwvX8s9pkZJj9VRRlHWuy8dleelCCZWLs6SO7VqeGJhxo5Rj5IQF961KOQ9Q', 0, 0, 1, 1, '49.43.140.9', NULL, NULL, NULL, 'Jagdamba Interior ', '', '', '', '', NULL, '', '35', '', 8, 'IN.11', 'IN.11.001', '8', '8', 'Chowki jamwala , near Blue star school, Hamirpur (HP) ', '', 'ab0b5c4ac744ad116d0e059ec672cec1', 1, 0, 0, NULL, '2025-12-08 01:36:11', '2025-12-08 01:46:55', NULL),
(393, 'IN', 2, NULL, 'Chanda Rawat', NULL, '9878169010', 0, 'hr@dssols.in', '$2y$10$syGLxYT4x8M0g2UvIzSXXu/9AHWg5le9eC3jtqyn7.uSN8QVEEdH.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'U4STkmX85E13OsY5MKqNTbGKujZlTj7RJDttOQwTzTxn77wqcwHfXuaOWsul', 0, 0, 1, 1, '49.43.140.9', NULL, NULL, NULL, 'DS Solutions', '', '', '', '', NULL, '', '6', '', 219, 'IN.05', 'IN.05.013', '219', '219', 'Industrial area phase-1 , Chandigarh ', '', '2b09f56e49878441daf1b40dff92b863', 1, 0, 0, NULL, '2025-12-08 04:15:33', '2025-12-08 04:31:06', NULL),
(394, 'IN', 2, NULL, 'Sumit', NULL, '9459955298', 0, 'lordshiva.hamirpur@gmail.com', '$2y$10$oTT1/unBgsxPbiZyseNuv.7qM41O2O8SxuTdyiuZTjFd5G45pCQla', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'iRfkIwJgAtatkLgm2jf9dBpDGYTdAJF8B0oOL0Kq3SHCa5Fy531pG6k0cAAQ', 0, 0, 1, 1, '49.43.140.40', NULL, NULL, NULL, 'Neelkamal Homes', '', '', '', '', NULL, '', '22', '', 80, 'IN.11', 'IN.11.004', '80', '80', 'Thakurdwara, Palampur (H.P)', '', '5c079bf129732c36facd01b12fa838cb', 1, 0, 0, NULL, '2025-12-10 03:26:54', '2025-12-10 03:37:25', NULL),
(395, 'IN', 2, NULL, 'Javed Khan', NULL, '9467860020', 0, 'javed.khan@quess.com', '$2y$10$/hstbx6MIq4jCPBG6un8puMpFGsxlOtMoTK9tE/1SbEXQ8EW4Cfii', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'DkTg9OEcPwb5R6aUn12jR5DsEjf7BrQwPVnYRy5KRjpLpEvGvDyjJbpP66T0', 0, 0, 1, 1, '49.43.140.40', NULL, NULL, NULL, 'D-Mart', '', '', '', '', NULL, '', '30', '', 233, 'IN.05', 'IN.05.013', '233', '233', 'QUESS CORP  LIMITED SECTOR 8 C CHANDIGARH', 'NEAR SINDHI SWEETS MAIN MARKET SECTOR 8 C CHANDIGARH', '68e36dd3851190ffbfd78c4d913264c2', 1, 0, 0, NULL, '2025-12-10 04:28:24', '2026-04-17 05:27:59', NULL),
(396, 'IN', 3, 1, 'Vinay Gupta', NULL, '9418810180', 0, 'vgupta.hp@gmail.com', '$2y$10$vQN99gaccK65k5d4.S1y6uYgGFDygmj9qSi6byBOXIVGnIyOEIVda', NULL, NULL, 'BBA', '9-10 years', 'Accountant', '25,000-30,000', 'Hamirpur', NULL, 0, 0, 1, 1, '117.237.13.8', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '4', '4', 'Near bus stand\r\nHamirpur', NULL, '96ab6b9b48111393262780caad23271f', 1, 0, 0, NULL, '2026-01-29 08:51:45', '2026-04-07 00:59:10', NULL),
(397, 'IN', 2, NULL, 'Raman', NULL, '7018523729', 0, 'raman.rajput@nanuantravels.com', '$2y$10$BSYozy/Bdjed/VS7.Am3rO4t2GQyEttnzJLyIrjOxCy33HBtV5Mmu', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '5jyEk3pTXG8eXU90uLyxdWQUfVuBi18iF6WZ9ZOBQFgyIzuSKfkZWy4Sty8g', 0, 0, 1, 1, '49.43.140.71', NULL, NULL, NULL, 'Nanuan\'s ', '', '', '', '', NULL, '', '33', '', 223, 'IN.05', 'IN.05.013', '223', '223', 'Mohali, Punjab', '', '189be3b9b4eb5400f1cb940bd186e464', 1, 0, 0, NULL, '2026-02-20 23:00:16', '2026-04-09 05:28:17', NULL),
(398, 'IN', 3, 1, 'Sahil kumar ', NULL, '8219419126', 0, 'sahiltt876@gmail.com', '$2y$10$ApGqfyMS5aFKfB7iW8MeKulKgHTApPFmBJ/FLzwcyVVxrnOJ983xe', NULL, NULL, 'B.com', 'Fresher', 'Accountant ', '15,000-20,000', 'Chandigarh, delhi, gurugram ', NULL, 0, 0, 1, 1, '47.15.171.236', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 14, 'IN.11', 'IN.11.001', '14', '14', 'Vill.bhog, p.o. karot teh.sujanpur thira', NULL, 'a834fcad56d908c7d8d0848f91b33a09', 1, 0, 0, NULL, '2026-03-20 12:38:31', '2026-04-09 05:28:37', NULL),
(399, 'IN', 3, 2, 'ramita ', NULL, '6398202218', 0, 'ramitasingh7055565803@gmail.com', '$2y$10$GDME/SpbiH5HXRLVcXS/5OUPFT9hFoNkVF6soVKYWiowcwrBi9coO', NULL, 0, '12th ', 'Fresher', 'Telecalling ', '15,000-20,000', 'Uttarakhand ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 830, 'IN.39', 'IN.39.070', '830', '830', 'shivpuram colony ', NULL, NULL, 1, 0, 0, NULL, '2026-04-17 23:46:51', '2026-04-29 00:18:47', NULL),
(400, 'IN', 3, 1, 'Raman Kumar', NULL, '7876877471', 0, 'raman.kumar.mern@gmail.com', '$2y$10$34Ql4jpldfqxfajqS.ddDOuUvIJcnp/rtM3rnwnF/Fyd6V.i0bdTq', NULL, NULL, 'BCA (Pursuing) & MERN Stack', 'Fresher', 'Web Developer / MERN Stack Developer', '10,000-15,000', 'Chandigarh, Himachal', '9xuZjRqmIWHHxgJYBGKihdhB3SFsTSnJ5ovEAAtV6fXE8BgXZE6LrmQecDPU', 0, 0, 1, 1, '152.58.109.162', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 1, 'IN.11', 'IN.11.001', '1', '1', 'Hamirpur', NULL, '8c61493c57352691199daff9ca33a671', 1, 0, 0, NULL, '2026-04-28 08:00:32', '2026-04-29 00:18:50', NULL),
(401, 'IN', 3, 2, 'Sonam Sharma ', NULL, '+449182196', 0, 'sonamsharma82196@gmail.com', '$2y$10$a884wBmdOlelDMxg8Wsx9OVZn2S6FrW7ZTiHsg25KSaXjy.p7CZTC', NULL, 0, 'B.com', 'Fresher', 'computer operator, cashier, tally operator, Back office executive,front office executive ', '15,000-20,000', 'Chandigarh, panchkula, Mohali', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '4', '4', 'Vill. Ramehra, p.o. Jakhyol . Teh. Bhoranj (H.p)', NULL, NULL, 1, 0, 0, NULL, '2026-04-29 01:18:35', '2026-04-29 01:19:05', NULL),
(402, 'IN', 3, 2, 'payal', NULL, '8351087705', 0, 'kumaripayal78k@gmail.com', '$2y$10$pDRp1p4XD9xvstpR.bwIiO9GbLbpSJMq6ApR1hA.aWK126V9VYEIO', NULL, 0, 'b.com', 'Fresher', 'computer operator, tally operator, cashier', '10,000-15,000', 'Nalagarh , baddi Himachal Pradesh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '4', '4', 'vill. - Gadola ,post office - badhani , teh. -bhoranj ', NULL, NULL, 1, 0, 0, NULL, '2026-04-29 01:25:17', '2026-04-29 01:32:21', NULL),
(403, 'IN', 3, 2, 'Kranti Thakur ', NULL, '8219360922', 0, 'kranti10122000@gmail.com', '$2y$10$md4VFGmSSxUucU6z1wSpNOFriAN6LrBc9r6KgiS1ph5ghRVfFBCpi', NULL, NULL, 'M.com', 'Fresher', 'Computer Operater, Tally operater, Cashier ', '15,000-20,000', 'Chandigarh, Zirakpur, Mohali', NULL, 0, 0, 1, 1, '169.149.225.255', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 1, 'IN.11', 'IN.11.001', '1', '1', 'VPO. Ghangot, Teh. Barsar, Distt Hamirpur Himachal Pradesh 176039', NULL, '1e05f79cc3934af5e7ed9e228447303e', 1, 0, 0, NULL, '2026-04-29 01:33:46', '2026-04-29 01:34:16', NULL),
(404, 'IN', 3, 2, 'Tanu Kumari ', NULL, '8894229120', 0, 'chaudharytanu921@gmail.com', '$2y$10$JPTwY3GudeumJMFJiBwDcuRdKGWBzsKqgbYQ7xr4D76KFm8/atRQO', NULL, 1, '12th', 'Fresher', 'computer operator, tally operator, cashier ', '15,000-20,000', 'chandigarh, baddi , Nalagarh', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '13', '13', 'Vill. Darobari, P.o Himmer, Teh. Tauni devi', NULL, NULL, 1, 0, 0, NULL, '2026-04-29 01:39:47', '2026-05-11 06:16:52', NULL),
(405, 'IN', 3, 2, 'Palak Thakur ', NULL, '8627947265', 0, 'palak47265thakur@gmail.com', '$2y$10$ARcrTjRM76alReCKL12drO1ALcAp0YXtio6O1uyYGTAxyip5HvqEC', NULL, 0, '12th pass', 'Fresher', 'Tally accountant, computer operator, cashier/supervisor, Back office executive, Front office executive ', '15,000-20,000', 'Chandigarh, Mohali, Panchkula, Zirakpur', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '4', '4', 'vill. rohwin, p. o. dhirwin teh. bhoranj, distt. hamirpur (H. P.) pin code. 176045', NULL, NULL, 1, 0, 0, NULL, '2026-05-06 00:49:12', '2026-05-06 00:50:08', NULL),
(406, 'IN', 3, 2, 'payal thakur', NULL, '8628822054', 0, 'payal2052415@gmail.com', '$2y$10$.JTncQEhLb1If/1ll2UbRelJbGmp7qKIowHKHo.HhiyT07KkfyJ8y', NULL, 0, '12th pass', 'Fresher', 'Tally accountant, Computer operator, Cashier/Supervisor,Bank office excutive,Front office excutive ', '15,000-20,000', 'Chandigarh,Mohali, Panchkula,ziraikpur', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '4', '4', 'Vill.Rohwin ,Teh. Bhoranj, Distt. Hamirpur HP, pin code - 176045', NULL, NULL, 1, 0, 0, NULL, '2026-05-06 00:49:29', '2026-05-06 00:50:11', NULL),
(407, 'IN', 3, 2, 'Muskan', NULL, '7018587183', 0, 'mc9939422@gmail.com', '$2y$10$lhjgY3hAIZgqtCPWswhb1ulyiKf7V64AjNkAOSTUNUF9tvI6DMWSS', NULL, NULL, '12th', 'Fresher', 'Computer operator, back office executive, front office executive, cashier', '15,000-20,000', 'Chandigarh, Mohali, Panchkula, Zirakpur', '5rsjgLOJRJOfzAsoYobZGZS2FLHrNpWecOcoWWUNgKJlLv493AgwarNCNHsu', 0, 0, 1, 1, '49.43.141.255', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '13', '13', 'V. P. O:- Kot, Teh. Tauni Devi, District Hamirpur (hp) _177027', NULL, 'c940bcb485d4e9cf01b20910103160ff', 1, 0, 0, NULL, '2026-05-07 00:53:53', '2026-06-17 00:30:40', NULL),
(409, 'IN', 3, 2, 'Reeta Devi', NULL, '+917807063', 0, 'rd2005reeta@gmail.com', '$2y$10$Qgcnb3e6r1hUTFl6SZsy0O0U6LBq8uvyeuEKl5P5M2BUJSOKjWGMe', NULL, 1, 'graduation ', 'Fresher', 'casher,billing accountant, computer operator ', '15,000-20,000', 'Chandigarh, punchkulaa, Mohali, zirkpur ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '4', '4', 'vill. kot langsan, p/o awah devi, teh. bhoranj, distt. Hamirpur ', NULL, NULL, 1, 0, 0, NULL, '2026-05-08 01:02:02', '2026-05-08 01:03:26', NULL),
(410, 'IN', 3, 1, 'Rajat Kumar', NULL, '+918091709', 0, 'rajat167kumar1@gmail.com', '$2y$10$2Od448/EJgjjRTw8WfaFFeJVJ1HuiocTd.Dk.YpDZy13tg6msLmLW', NULL, 1, '12', 'Fresher', 'accountant', '15,000-20,000', 'Hamirpur', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '13', '13', 'vill manyana p. o karara teh/distt hamirpur pin vo de 177027', NULL, NULL, 1, 0, 0, NULL, '2026-05-08 02:12:04', '2026-05-08 02:26:59', NULL),
(411, 'IN', 3, 1, 'Pramod Kumar ', NULL, '7876499128', 0, 'pramodkumar99128@gmail.com', '$2y$10$.CsWjV4ILupdyxcpjg1JY.oWBOLmq6ponmJtVT2TH2mQEFJorqJHi', NULL, 0, 'B.com', 'Fresher', 'Accountant ', '20,000-25,000', 'Delhi, Chandigarh , Noida ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '8', '8', 'VPO DANGOTA TEH DHATWAL DITT. HAMIRPUR HP 176040', NULL, NULL, 1, 0, 0, NULL, '2026-05-08 02:13:39', '2026-05-08 02:26:26', NULL),
(412, 'IN', 3, 1, 'keshav patyal', NULL, '9805374286', 0, 'patyalkeshav16@gmail.com', '$2y$10$5PYTZfoscyEArfbfhSx8KO0gZZ7JXr6Auv6DUgTVDUsPHDcb6QRR.', NULL, 1, 'B. com', 'Fresher', 'Accountant', '20,000-25,000', 'chandigarh, Himachal, punjab', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 6, 'IN.11', 'IN.11.001', '6', '6', 'vill- samalia, po - Maharal, dist- hamirpur, Himachal pradesh 176049', NULL, NULL, 1, 0, 0, NULL, '2026-05-08 02:29:52', '2026-05-08 02:30:40', NULL),
(413, 'IN', 2, NULL, 'Arun Test', NULL, '9650771923', 0, 'mukesh.vickeykatoch@gmai.com', '$2y$10$bkPAb7IwJi0UWWOJ50rABePl22KET4SjPL0Dw6LmiSK145eD4P1am', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'gi7H4hcWA2cMWEjw1iWKszeMs79wOXsy5FfZkp1FY4NwQr6vfahU3PsTe4MG', 0, 0, 1, 1, '110.224.71.64', NULL, NULL, NULL, 'Jobs Guru Test', '', '', '', '', NULL, '', '6', '', 189, 'IN.11', 'IN.11.011', '189', '189', 'sai road test', 'na', '78b91a95d214478cbc4e73398b507bb9', 1, 0, 0, NULL, '2026-05-08 02:52:49', '2026-05-20 03:05:37', NULL),
(414, 'IN', 3, 1, 'mukesh kumar', NULL, '9650771923', 0, 'listenraj@gmail.com', '$2y$10$yDy8kdSARkiyNbiXZubIku4/Q1dIXD40g9YTPZk/cxfyv4fCqg79.', NULL, NULL, 'Bcom', '4-5 years', 'Accountant', '15,000-20,000', 'una', 'VwWu3h7jTEhIjv88eoCy0J4yIqXTuBRNEBRb6hvUAdG4v3vaU2mRRgFFLOPo', 0, 0, 1, 1, '110.224.70.64', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 527, 'IN.10', 'IN.10.038', '527', '527', 'kairu test', NULL, '7bc4e84b42b170819251bc395e3cb8d6', 1, 0, 0, NULL, '2026-05-08 03:16:15', '2026-05-21 23:47:08', NULL),
(415, 'IN', 3, 1, 'Vishal ', NULL, '7876028653', 0, 'vishalsubha2024@gmail.com', '$2y$10$9EMQap9Yiv0DrtpbRNeiZuPSJ1PAPhxG2eDJp8ZulpeZ8tpX0YiqG', NULL, 1, 'Iti Electrition', 'Fresher', 'packing', '10,000-15,000', 'hamirpur', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '8', '8', 'vill manyana po karra teh /distt hamirpur pin code 177027', NULL, NULL, 1, 0, 0, NULL, '2026-05-08 07:56:20', '2026-05-09 01:05:49', NULL),
(416, 'IN', 3, 2, 'sanjana thakur ', NULL, '7650083111', 0, 'sanjanathakur52690@gmail.com', '$2y$10$IGxXnRB2gKR2TNipAiOQPu5eQE15g67XOQKeFZdOrOhSF7D2vyr2m', NULL, 1, '12th', 'Fresher', 'basic computer, registeration,', '15,000-20,000', 'chandigarh, himachal, punjab', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '8', '8', 'v/p.o bari,teh. hamirpur,distt. hamirpur ', NULL, NULL, 1, 0, 0, NULL, '2026-05-09 01:04:56', '2026-05-11 03:00:42', NULL),
(417, 'IN', 3, 2, 'Rajni Bala', NULL, '8219840552', 0, 'devansh332015@gmail.com', '$2y$10$QSL0qmO2ajkxC.4KspndC.OooeaPUQEWKTSRv940A.QHX8pWpz1ce', NULL, NULL, 'M.A, B.ed', 'Fresher', 'Data entry operator, billing executive, back office executive, front office executive, ', '10,000-15,000', 'Hamirpur (HP)', NULL, 0, 0, 1, 1, '49.43.142.54', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '8', '8', 'House no. 194, Brij nagar , ward no. 5 Hamirpur (HP)', NULL, '1e98715facac6218f1f6d97b2ff1c556', 1, 0, 0, NULL, '2026-05-11 23:43:51', '2026-05-11 23:44:14', NULL),
(418, 'IN', 3, 1, 'Amit Rajput', NULL, '8219279637', 0, 'amitr48000@gmail.com', '$2y$10$1U8v/jcjlsDaMMmmgnuLheR6hgczY2Cw63l4y14J.O.kkTxPcG1Q6', NULL, 1, 'BCA', 'Fresher', 'back office executive, clerk, cashier, tally operator', '15,000-20,000', 'chandigarh, Hamirpur, Panchkula, Baddi, Zirakpur', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '4', '4', 'vill - tikker  p. o -kharwar teh - bhoranj dist -Hamirpur', NULL, NULL, 1, 0, 0, NULL, '2026-05-12 01:04:10', '2026-05-18 22:35:09', NULL),
(419, 'IN', 3, 2, 'Priya', NULL, '8894995205', 0, 'chaudharypihuu@gmail.com', '$2y$10$VmcWd3MJNm5824iZ7Ml/iO1Kojy2uKQrRSViM.2q0c3p0R4yaYrjy', NULL, NULL, '12th', 'Fresher', 'Tally accountant, Computer operator , Cashier, Back office executive', '15,000-20,000', 'Chandigarh, Mohali , Zirakpur', NULL, 0, 0, 1, 1, '49.43.143.200', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '13', '13', 'Vill:- BDrobari, P.O.- Himmer, Teh. tauni Devi, Distt. hamirpur (HP)', NULL, '1f203c5df3ace01e746508c74135f8e1', 1, 0, 0, NULL, '2026-05-18 22:46:38', '2026-05-18 22:47:18', NULL),
(420, 'IN', 3, 2, 'Bandna', NULL, '7018413318', 0, 'bansalbandna318@gmail.com', '$2y$10$MOowi6N3wOT.WzfCpNadgud5w91vGoB8PlSIuRsEWh2l42.NQOLXG', NULL, NULL, 'B.com, Dicabp', 'Fresher', 'Tally accountant, Computer operator , Cashier, Back office executive', '15,000-20,000', 'Chandigarh, Mohali, Zirakpur, Panchkula', NULL, 0, 0, 1, 1, '49.43.143.200', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 6, 'IN.11', 'IN.11.001', '6', '6', 'Village Jamli, P.O.:- Latran, Teh. Dhatwal, Distt. Hamirpur (HP)-176049', NULL, '4253e0e9a9f532f5010022ac541b258d', 1, 0, 0, NULL, '2026-05-18 22:51:32', '2026-05-18 23:09:40', NULL),
(421, 'IN', 3, 1, 'mukesh kumar Test2', NULL, '9650771923', 0, 'mukesh.vickeykatoch@gmail.com', '$2y$10$NQ0FPSAt/eT/Ykm/j6Mk1.3DU1mrQg3gb75.Q09vfnN7m/hIoltXe', NULL, NULL, 'B.com Test', '1-2 years', 'Billing ', '20,000-25,000', 'chandigarh', 'YRZPWRnZgKkDkzB0wQwYK2JKAbVSQ8fV0SheTpBBi4iiW5ed6e0sSPY99gYq', 0, 0, 1, 1, '223.178.212.112', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 219, 'IN.05', 'IN.05.013', '219', '219', 'this is testing ', NULL, 'aa05bd54ab74e0a1f65cbd57928e9319', 1, 0, 0, NULL, '2026-05-21 11:48:51', '2026-06-18 06:20:03', NULL),
(423, 'IN', 3, 2, 'Riya', NULL, '8580705691', 0, 'pathaniariya010@gmail.com', '$2y$10$HdL.ZfFfrRTQ2Uh.7jIYr.JIGWdX5X0pWpIZK9jU2VS4vyZlrPXx.', NULL, 1, 'BBA graduated', 'Fresher', 'computer opreater', '20,000-25,000', 'mohali, chandigarh hp', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '8', '8', 'vill. gasota p.o bohni teh distt. Hamirpur (Hp) 177001', NULL, NULL, 1, 0, 0, NULL, '2026-05-21 23:24:01', '2026-05-21 23:26:18', NULL),
(424, 'IN', 3, 2, 'Riya', NULL, '8580705691', 0, 'pathaniariya010@gmail.com', '$2y$10$Qc9hfl3HBVL00Ezr8SWw9eVDVbizXvcgAxvXcdF/wFjuVSYS2GTuC', NULL, 1, 'BBA graduated', 'Fresher', 'computer opreater', '20,000-25,000', 'mohali, chandigarh hp', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '8', '8', 'vill. gasota p.o bohni teh distt. Hamirpur (Hp) 177001', NULL, NULL, 1, 0, 0, NULL, '2026-05-21 23:24:01', '2026-05-22 00:49:42', NULL),
(426, 'IN', 3, 1, 'eren ', NULL, '945968852', 0, 'adityakatoch0120@gamil.com', '$2y$10$7ZhoIDcrRzNs6J3eflI6tO8.9poYcEGGiTTRN5OsnemBzI4YbpNEi', NULL, 0, 'null', 'Fresher', 'null', '10,000-15,000', 'Chandigarh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 85, 'IN.11', 'IN.11.005', '85', '85', 'i don\'t know ', NULL, NULL, 0, 0, 0, NULL, '2026-05-22 00:29:53', '2026-05-22 00:29:53', NULL),
(427, 'IN', 3, 1, 'Homelander ', NULL, '12345678', 0, 'adityakatoch012@gmail.com', '$2y$10$SrRu79xeRFFYSeS7LBO8YOI5J9UwsoYH/U9E2NucMuSA78WvttS7K', NULL, 0, 'null hypothesis ', 'Fresher', 'null hypothesis ', '5,000-10,000', 'Chandigarh  ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 133, 'IN.11', 'IN.11.008', '133', '133', 'idonnu ', NULL, NULL, 1, 0, 0, NULL, '2026-05-22 00:44:24', '2026-05-22 01:03:00', NULL),
(428, 'IN', 3, 1, 'Homelander ', NULL, '5469595', 0, 'adityakatoch0120@gamit.com', '$2y$10$ZpRLh6Ct9ZnUnloRGK.oKeGGntLhtmGO8dZznfy3Gto6X74hzozVO', NULL, 0, 'null hypothesis ', 'Fresher', 'null hypothesis ', '5,000-10,000', 'Chandigarh  ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 133, 'IN.11', 'IN.11.008', '133', '133', 'idonnu ', NULL, NULL, 1, 0, 0, NULL, '2026-05-22 00:44:24', '2026-05-22 00:54:09', NULL),
(429, 'IN', 3, 2, 'pooja sharma', NULL, '9418029035', 0, 'Poojasharma2822005@gmail.com', '$2y$10$4dGprnCRLEnJ5YcnKw3qmOkdPxp.Tq5MlSva94sPeyJJl4XQlBBum', NULL, 0, 'bcom', 'Fresher', 'tally operator computer operator ', '15,000-20,000', 'chandigarh mohali jirkapur hamirpur', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 7, 'IN.11', 'IN.11.001', '7', '7', 'v.p.o mair tehsil galore dist hamirpur', NULL, NULL, 1, 0, 0, NULL, '2026-05-26 23:10:37', '2026-05-26 23:11:50', NULL),
(432, 'IN', 3, 2, 'vaishali kaushal', NULL, '8627098969', 0, 'vaishalikaushal969@gmail.com', '$2y$10$H5uROi9ggd52xW0hlrhNqu0F.9JGFSiO6eqXdk81tIaa4j5kmgmEC', NULL, 0, '10th ,12th,B.A ,M.A PGDCA, dica ', 'Fresher', 'tally accountant ,computer operator,front office executive ', '10,000-15,000', 'Hamirpur, chandigarh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 12, 'IN.11', 'IN.11.001', '12', '12', 'vill tikkru brota p.o choru teh. nadaun dist Hamirpur hp', NULL, NULL, 1, 0, 0, NULL, '2026-05-29 03:05:50', '2026-05-29 03:08:50', NULL),
(434, 'IN', 3, 2, 'Anshita ', NULL, '90150798', 0, 'anshitaa016@gmail.com', '$2y$10$DXQIN.Yftb1yYB2yVj6.eeCWvRe3MNILUU.04PA6xhUN0J2.YjIYS', NULL, 0, 'BBA , DICABP', 'Fresher', 'Tally,Marg , Finance ', '15,000-20,000', 'Chandigarh, Mohali, Zirakpur ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 11, 'IN.11', 'IN.11.001', '11', '11', 'Hamirpur, Himachal Pradesh ', NULL, NULL, 1, 0, 0, NULL, '2026-05-30 00:05:47', '2026-05-30 00:09:16', NULL),
(438, 'IN', 3, 1, 'Chandan Thakur', NULL, '9805307714', 0, 'thakurchandan345@gmail.com', '$2y$10$CWbXomXcnIfsXuiwG1D0S.ikdS8ucDAC4mSO3sUXHY1GaqrFrq8Wu', NULL, NULL, 'Post Graduation ', 'Fresher', 'Back office Executive ', '20,000-25,000', 'Chandigarh, Himachal Pradesh ', NULL, 0, 0, 1, 1, '47.15.183.96', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 16, 'IN.11', 'IN.11.002', '16', '16', 'Kharsi, Sai-Kharsi, ', NULL, '171e4102324ede539106be91334737b3', 1, 0, 0, NULL, '2026-05-31 13:18:35', '2026-06-02 00:43:10', NULL),
(439, 'IN', 3, 2, 'khushboo ', NULL, '8219790446', 0, 'khushichangra446@gmail.com', '$2y$10$EsiWfU77KWHW67Bb4DQb3O2wR6aM9iFIxPpD7B0jgUi7wMhSI4wWy', NULL, 1, 'bcom', 'Fresher', 'banking industry ', '20,000-25,000', 'himachal pradesh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 3, 'IN.11', 'IN.11.001', '3', '3', 'village changar ,post office kulhera, tehsil dhatwal , himachal pradesh hamirpur ', NULL, NULL, 1, 0, 0, NULL, '2026-05-31 23:40:17', '2026-06-02 00:42:44', NULL),
(445, 'IN', 3, 2, 'Isha', NULL, '9317521238', 0, 'isha90798@gmail.com', '$2y$10$qzlGtdQFoKAwCFhVFj1pmOPW60in3sc79SrmbuyvMj83PKMUMQZii', NULL, 0, '12th, fashion designing', 'Fresher', 'Fashion designing/merchandise', '15,000-20,000', 'ludiyana punjab(india) ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 57, 'IN.11', 'IN.11.004', '57', '57', 'v. p. o. - amb pathiar, distt. - kangra, teh. - jwalamukhi', NULL, NULL, 1, 0, 0, NULL, '2026-06-02 00:49:06', '2026-06-02 00:51:30', NULL),
(446, 'IN', 3, 2, 'Manshu ', NULL, 'thakurmans', 0, 'thakurmanshu13@gmail.com', '$2y$10$5oP9KH1n8Gakx2cmGOjVT.ObB.8Aq/UakSAboBcBkrng7NYaVnCdi', NULL, 1, 'B.A', 'Fresher', 'tally, computer operater, busy', '10,000-15,000', 'hamirpur', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 7, 'IN.11', 'IN.11.001', '7', '7', 'vill nara, teh&p.o galore, dist hamirpur', NULL, NULL, 1, 0, 0, NULL, '2026-06-02 04:26:29', '2026-06-02 04:33:39', NULL),
(449, 'IN', 3, 1, 'narayan', NULL, '8544713021', 0, 'nakshkumar1313@gmail.com', '$2y$10$2qbX1clLM6afi18SqPtMH.Jzb6m8z8lxLYeM.q7CelG2le7lDdHne', NULL, 1, 'b.a', 'Fresher', 'tally ', '5,000-10,000', 'hamirpur ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 1, 'IN.11', 'IN.11.001', '1', '1', 'awah p/o salouni teh barsar distt hamirpur ', NULL, NULL, 1, 0, 0, NULL, '2026-06-02 23:28:57', '2026-06-02 23:31:44', NULL),
(451, 'IN', 3, 1, 'Akshay Kumar', NULL, '7018921847', 0, 'ak0184705@gmail.com', '$2y$10$XxqgYuUb29l1sXzN32xnK.WLJkCpDRtv8engtrR2wT1t6msOA2HFy', NULL, NULL, '12th ', 'Fresher', 'computer operator, back office executive', '15,000-20,000', 'Chandigarh', NULL, 0, 0, 1, 1, '49.43.143.151', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 1, 'IN.11', 'IN.11.001', '1', '1', 'Village Jamna , P.O.- Didwin Tikker, Tehsil Barsar, District Hamirpur (HP)-177401', NULL, '333880040d71fd794e46ac6a378f10dd', 1, 0, 0, NULL, '2026-06-03 04:58:56', '2026-06-03 05:01:55', NULL),
(452, 'IN', 3, 1, 'Ayush Verma ', NULL, '8278816578', 0, 'ayushverma8278816578@gmail.com', '$2y$10$e6QnIdWqsEZNXpU/KrHex..jEDePuCNSEIORWRqNJ8KFtoX37MXfu', NULL, 1, 'B.A', 'Fresher', 'full time ', '15,000-20,000', 'chandigarh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '8', '8', 'vill. Daghun, p.o majhog sultani,', NULL, NULL, 1, 0, 0, NULL, '2026-06-04 23:30:13', '2026-06-04 23:30:32', NULL),
(453, 'IN', 3, 1, 'mukesh kumar Test', NULL, '9650771923', 0, 'mukesh.vickeykatoch@gmail.com1', '$2y$10$Cfblc/O23anj1vNgYe7x1.I3zo2p3O.i/38TzgmdPzmdbmQ5EKgLC', NULL, NULL, 'BCA', 'Fresher', 'Billing ', '5,000-10,000', 'chandigarh', NULL, 0, 0, 1, 1, '49.43.143.33', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 225, 'IN.05', 'IN.05.013', '225', '225', 'Test', NULL, '91753ea7352e5d94656513270889d732', 1, 0, 0, NULL, '2026-06-06 04:07:28', '2026-06-08 22:26:36', NULL),
(454, 'IN', 3, 2, 'Muskan saroch ', NULL, '+918629075', 0, 'msaroch770@gmail.com', '$2y$10$WliWZweggKJYmqOchvaDGeCB47XeanBq/jo00gz./zY0uWGnOpm.2', NULL, 1, '10th and 12th', 'Fresher', 'designer and merchandiser', '10,000-15,000', 'Ludhiana ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 1, 'IN.11', 'IN.11.001', '1', '1', 'vill. sharwin,p/o. uttap,teh. galore', NULL, NULL, 1, 0, 0, NULL, '2026-06-08 23:44:43', '2026-06-09 01:06:29', NULL),
(455, 'IN', 3, 2, 'sapna kumari', NULL, '9015926103', 0, '1512kumari.sapna@gmail.com', '$2y$10$VBB4/l.6aIZzp/tFJXjJbOLJKeEiwZc3LBZUMVETvwTtV7G/iMXVy', NULL, 0, '10th 12th ', 'Fresher', 'designing ', '10,000-15,000', 'ludhiana ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 13, 'IN.11', 'IN.11.001', '13', '13', 'v.P.O guwardu tahsil tauni devi ', NULL, NULL, 1, 0, 0, NULL, '2026-06-08 23:45:59', '2026-06-08 23:50:13', NULL);
INSERT INTO `JWusers` (`id`, `country_code`, `user_type_id`, `gender_id`, `name`, `about`, `phone`, `phone_hidden`, `email`, `password`, `filename`, `no_resume`, `qualification`, `experience`, `job_type`, `preferred_salary`, `preferred_location`, `remember_token`, `is_admin`, `disable_comments`, `receive_newsletter`, `receive_advice`, `ip_addr`, `provider`, `provider_id`, `designation`, `company_name`, `company_description`, `company_website`, `no_of_employees`, `gst_no`, `gst_no_not`, `other_document`, `industry_type`, `logo`, `city_id`, `location`, `sub_location`, `lat`, `lon`, `address`, `landmark`, `activation_token`, `active`, `blocked`, `closed`, `last_login_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
(456, 'IN', 3, 2, 'Ankita', NULL, '7876846334', 0, 'ankita78768@gmail.com', '$2y$10$e8BOw0J9LJQlCRNT2httkOw6VvwqWLuNKE3vi3MGoqYhk5uAtoO5a', NULL, 0, 'Graduation ', 'Fresher', 'Fashion designer, Merchandiser ', '15,000-20,000', 'Ludhiana ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 7, 'IN.11', 'IN.11.001', '7', '7', 'vill_kahi di bahal ,p.o_panyali. Teh_Nadaun ,Distt_Hamirpur(H.P)', NULL, NULL, 1, 0, 0, NULL, '2026-06-09 00:10:11', '2026-06-09 00:10:38', NULL),
(457, 'IN', 3, 2, 'Ankita ', NULL, '7876145283', 0, 'ankitathakur00005@gmail.com', '$2y$10$lHz85NW4GQok8ZpSrGCOBeK9nRtQDaoyZ2qcvRcOrPUpuZef5/9N.', NULL, 0, 'b.a.', 'Fresher', 'computer operator data entry operator casher tally ', '5,000-10,000', 'Hamirpur ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '8', '8', 'vill.baffrin p.o. baffrin. teh Hamirpur district Hamirpur Himachal Pradesh ', NULL, NULL, 1, 0, 0, NULL, '2026-06-10 00:22:59', '2026-06-10 00:24:24', NULL),
(458, 'IN', 3, 2, 'Kanchana', NULL, '8219275467', 0, 'kanchanapatiyal6@gmail.com', '$2y$10$3hevSdnK8CmlmeNsvcOtfu4p9y5i4fHYy5/Vqf.ndAtB1cddvLKZS', NULL, 0, 'BA, DICA course in lord Shiva institute hamirpur ', 'Fresher', 'tally oprater ', '15,000-20,000', 'chandigarh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 1, 'IN.11', 'IN.11.001', '1', '1', 'vpo sour teh barsar distt.hamirpur', NULL, NULL, 1, 0, 0, NULL, '2026-06-11 23:19:41', '2026-06-11 23:20:04', NULL),
(459, 'IN', 3, 2, 'komal dogra ', NULL, '9805259056', 0, 'komudogra3@gmail.com', '$2y$10$m/qqbgz5RUcAscOfEXtBhuil0eFjTIsFU0vo3w53vWifW59d9B.4S', NULL, 0, '12th and 2 years diploma in fashion designing ', 'Fresher', 'feshion designer ', '10,000-15,000', 'ludhiyana , chandigarh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 12, 'IN.11', 'IN.11.001', '12', '12', 'V.P.O kitpal, tehsil- nadaun , distt.- Hamirpur, pin code - 177038', NULL, NULL, 1, 0, 0, NULL, '2026-06-12 00:17:19', '2026-06-12 00:18:16', NULL),
(460, 'IN', 3, 2, 'Anamika kumari ', NULL, '9015085972', 0, 'anamikarana7046@gmail.com', '$2y$10$AMHEykdjLiOK0MvjfDz4X.0Dw8FLaM48QgVzNtmmC946VUhAAHLFG', NULL, 0, '10th and 12th 2year diploma', 'Fresher', 'fashion Designer', '10,000-15,000', 'ludhina', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 55, 'IN.11', 'IN.11.004', '55', '55', 'vill Gulana ,post office kuhan,teh Jaisinghpur,dist kangra HP 176098', NULL, NULL, 1, 0, 0, NULL, '2026-06-12 00:17:44', '2026-06-14 02:39:26', NULL),
(461, 'IN', 3, 2, 'deeksha', NULL, '+918219764', 0, 'deekshagoswami098765@gmail.com', '$2y$10$AfbWnpN8xx1xCAPtdTdTgOFO06Y8ADb3frawf.8tcBuHoKu582Vlu', NULL, 0, '10th hp bose dharmshala 12th hp bose dharmshala BA IGNOU ', 'Fresher', 'designer ', '10,000-15,000', 'ludhiana ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 55, 'IN.11', 'IN.11.004', '55', '55', 'village umri post office marera tahsil jaisinghpur district Kangra Himachal Pradesh 176097', NULL, NULL, 1, 0, 0, NULL, '2026-06-18 01:30:13', '2026-06-18 22:39:51', NULL),
(462, 'IN', 3, 2, 'khushboo', NULL, '7807984064', 0, 'patiyalkhushi713@gmail.com', '$2y$10$e43QxBiOZd4/AqjWB5g0r.DIEaKUPzy4zKyRkVWnpGvIFusGDX3dG', NULL, 1, '10th/12th hp board dharamshala', 'Fresher', 'designer', '10,000-15,000', 'ludhiana', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 14, 'IN.11', 'IN.11.001', '14', '14', 'vill. tapladhar p. o. khanuali. teh. sujanpur. pin. 177028', NULL, NULL, 1, 0, 0, NULL, '2026-06-18 01:31:22', '2026-06-18 22:39:53', NULL),
(463, 'IN', 3, 2, 'shilpa Rana', NULL, '9805663638', 0, 'tshivi732@gmail.com', '$2y$10$sIGWy7IIwNeSSUJu88M6Wemp4murwI3Gj/mifOaGE21QlwTXG0TMm', NULL, 1, '12th from HPBOSE DHARAMSHALA ', 'Fresher', 'Assistant beautician ', '5,000-10,000', 'Hamirpur ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 12, 'IN.11', 'IN.11.001', '12', '12', 'vill.musanbahal,P.O pansai,Teh.Nadaun,Distt.Hamirpur(H.P) Pin code- 177041', NULL, NULL, 1, 0, 0, NULL, '2026-06-24 00:58:41', '2026-06-24 01:01:34', NULL),
(464, 'IN', 3, 1, 'Suraj Kaundal', NULL, '7876221881', 0, 'surajkaundal912@gmail.com', '$2y$10$puQqjpbAD1BBRsBvYs6IaewoYNf20EsMv8xE5pvVnHknRJgIqZ.D2', NULL, 1, 'M.A', 'Fresher', 'accountant, computer operater ', '15,000-20,000', 'chandighar,baddi, Mohali, Himachal Pradesh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '8', '8', 'vill bag chowki po kuthera', NULL, NULL, 1, 0, 0, NULL, '2026-06-27 02:49:19', '2026-07-04 05:13:29', NULL),
(465, 'IN', 3, 2, 'Tamnna', NULL, '7876216447', 0, 'rajputtamnna20@gmail.com', '$2y$10$NJNoyUJ/H1IwGi/05FfsReYTba5AkdzYMC4M1hKSBoEw.VltKJ/ly', NULL, 0, '12', 'Fresher', 'accountant, Data entry operator, tally ', '15,000-20,000', 'chandigarh, mohali zirakpur, ludhiana, Hamirpur, Himachal Pradesh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 1, 'IN.11', 'IN.11.001', '1', '1', 'VPO Baragram Tehsil Dhatwal Distt Hamirpur Himachal Pradesh 176049', NULL, NULL, 1, 0, 0, NULL, '2026-07-03 01:25:31', '2026-07-03 01:59:30', NULL),
(466, 'IN', 3, 2, 'Kumari neha', NULL, '9015260765', 0, 'kn6294456@gmail.com', '$2y$10$OzMkxE21MBCq31zfw9i3b.y4kijusAew1zWOfWpKMs3JwaK6BLTpO', NULL, 0, 'B.COM', 'Fresher', 'Computer operator, Tally, Busy & Marg', '20,000-25,000', 'Hamirpur, Bilaspur , sujanpur ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '8', '8', 'Vill. pacca bharo, p.o. jhanyara, teh&distt. Hamirpur ', NULL, NULL, 1, 0, 0, NULL, '2026-07-03 02:56:13', '2026-07-06 00:31:46', NULL),
(467, 'IN', 3, 2, 'shabnam bharti', NULL, '7876067604', 0, 'shabushabnam491@gmail.com', '$2y$10$Hu8V1Yx4R630WOT9clDVwOUYkrUsa.iaEjFzqQeYuj5SqLAelEPru', NULL, 0, 'Bcom', 'Fresher', 'computer operator', '25,000-30,000', 'hamirpur bilaspur sujanpur nadaun', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '4', '4', 'vpo bhoranj tehsil bhoranj distt hamirpur hp', NULL, NULL, 1, 0, 0, NULL, '2026-07-03 02:56:33', '2026-07-06 00:31:51', NULL),
(468, 'IN', 3, 2, 'Shivani thakur ', NULL, '8091821907', 0, 'st6703832@gmail.com', '$2y$10$JTQmJiKkCbo372p5/Irdq.kIsOeICvjdAc0aESStyCyDCI.jxVrZW', NULL, 0, 'i have done +2 in HP board and I am doing 1 year DICABP course in Lord Shiva institute ', 'Fresher', 'Tally accountant, Data operator, Office executive ', '10,000-15,000', 'baddi ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 7, 'IN.11', 'IN.11.001', '7', '7', 'Vill - jharmani , P.O - galore ,Teh.- galore ,Distt - Hamirpur (H.P)', NULL, NULL, 1, 0, 0, NULL, '2026-07-06 00:31:15', '2026-07-06 00:31:56', NULL),
(469, 'IN', 3, 1, 'Ayush Thakur ', NULL, '6230256219', 0, 'atayush48@gmail.com', '$2y$10$XNS7jKvwQaFNom6mM4TO4umKaaD85sT.jssm2ykJ0NzuR2YGR30aC', NULL, 0, 'MBA ', 'Fresher', 'Human resources ', '20,000-25,000', 'chandigarh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '8', '8', 'village kuhal post office Amroh', NULL, NULL, 1, 0, 0, NULL, '2026-07-06 02:25:30', '2026-07-06 02:28:51', NULL),
(470, 'IN', 3, 2, 'Anjli ', NULL, '9805551039', 0, 'anjlidhiman163@gmail.com', '$2y$10$BGU45ju3ff38.fKLxGo2QOAmsoJm5IYNcHQ5sLO7hKUAPWaQAZIyq', NULL, 0, 'b com ', 'Fresher', 'data entry operator ', '15,000-20,000', 'Hamirpur ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '8', '8', 'Village Sasan post office jhaniari teh and distt. Hamirpur (h.p)', NULL, NULL, 1, 0, 0, NULL, '2026-07-06 02:33:35', '2026-07-06 02:42:37', NULL),
(471, 'IN', 3, 2, 'Sejal Gautam', NULL, '7559679253', 0, 'sejalgautam387@gmail.com', '$2y$10$rdCQ72cfbDV4h0p9qXLI4OuoW4lYS9J5h0Z/5tyGANqNx4PoTRl.a', NULL, NULL, 'Bcom', 'Fresher', 'Data entry oprater', '15,000-20,000', 'Chandigarh, hamirpur', NULL, 0, 0, 1, 1, '205.253.125.203', NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 4, 'IN.11', 'IN.11.001', '4', '4', 'Village kasor teh bhoranj distt. Hamirpur', NULL, 'b1eb7bdaadf610fbcff12ce3e3dafc70', 1, 0, 0, NULL, '2026-07-06 02:42:34', '2026-07-06 02:43:09', NULL),
(472, 'IN', 3, 1, 'Ritin dohar', NULL, '8360082120', 0, 'ritindohar87@gmail.com', '$2y$10$cNHU6fkbcAKstg2NZ7pW4uGXAd1o0WHo7t7o5AgoYkbrES3my0rMK', NULL, 1, '+2', 'Fresher', 'Tally ', '15,000-20,000', 'chandigarh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 204, 'IN.11', 'IN.11.012', '204', '204', 'vpo andora teh amb vic andora upperla distt.una H.P.', NULL, NULL, 0, 0, 0, NULL, '2026-07-06 03:08:59', '2026-07-06 03:08:59', NULL),
(473, 'IN', 3, 1, 'Raman Choudhary', NULL, '8580516744', 0, 'ramanchoudhary716@gmail.com', '$2y$10$gXJC3VgbWufIUJdrHOQsIO4x0/.vBXkYIWUmKoRzEhT4wy/2zjwIa', NULL, 1, '12', 'Fresher', 'tally ', '15,000-20,000', 'Chandigarh', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 204, 'IN.11', 'IN.11.012', '204', '204', 'Andora ', NULL, NULL, 0, 0, 0, NULL, '2026-07-06 03:09:23', '2026-07-06 03:09:23', NULL),
(474, 'IN', 3, 1, 'Anuj Kumar ', NULL, '8263869810', 0, 'anujkumar1111hh@gmail.com', '$2y$10$.EJ5Witt162/qNj9hGcRDeMVKrZOaFvfXHPSmgniiLGFSLzrrGO3y', NULL, 0, '+2', 'Fresher', 'tally ', '15,000-20,000', 'chandigarh ', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 204, 'IN.11', 'IN.11.012', '204', '204', 'UPPER ANDORA, TEHSIL AMB,  District: Una, State: Himachal Pradesh,', NULL, NULL, 0, 0, 0, NULL, '2026-07-06 03:10:26', '2026-07-06 03:10:26', NULL),
(475, 'IN', 3, 1, 'Prince Thakur', NULL, '9882330985', 0, 'www.princethakur780@gmail.com', '$2y$10$kNXg0Kxaku9kUvA4GsznwOXs1iTbBjjER1CiV0y4zZRTHDaih7tQm', NULL, 1, '12th', 'Fresher', 'marg', '15,000-20,000', 'chandigarh', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 8, 'IN.11', 'IN.11.001', '8', '8', 'vill.gajoh post office ropa', NULL, NULL, 0, 0, 0, NULL, '2026-07-07 01:31:32', '2026-07-07 01:31:32', NULL),
(476, 'IN', 3, 1, 'Rishabh Dhiman ', NULL, '8278713074', 0, 'rishabhdhiman090@gmail.com', '$2y$10$5NPdnzeGnbystSDiEwpDlOMznfGdmedvleCE.0ng23zU/FfuiVHb6', NULL, 0, 'B.A. Graduate ', 'Fresher', 'Tally accountent, Computer oprater,cashier', '15,000-20,000', 'chandigarh,Mohali, panchkula', NULL, 0, 0, 1, 1, NULL, NULL, NULL, NULL, '', '', NULL, '', NULL, NULL, '', '', '', 12, 'IN.11', 'IN.11.001', '12', '12', 'vill-dehi, p.o. Rangas, teh. Nadaun, distt. Hamirpur (h.p.) 177048', NULL, NULL, 0, 0, 0, NULL, '2026-07-07 01:32:03', '2026-07-07 01:32:03', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `JWuser_tokens`
--

CREATE TABLE `JWuser_tokens` (
  `id` int UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWuser_tokens`
--

INSERT INTO `JWuser_tokens` (`id`, `user_id`, `token`, `expires_at`, `created_at`, `updated_at`) VALUES
(32, 47, 'DqZgJRuAZLxuHqAaj1Dcytn7pmCyeitqaPaYYkSiWxY6Z0zOFzZlFg08bVmC', NULL, '2024-08-17 04:50:42', '2024-08-17 04:50:42'),
(14, 133, 'BealPZG4SDtwtBGsAvLz6dDlYAOK7yp0fRFhOaPJolQI7oDUJJ9BfmmRDX2j', NULL, '2024-08-12 00:22:21', '2024-08-12 00:22:21'),
(175, 110, 'xNo6EqIfnW9qlXn9zlS1Ukgim7MaRSA35qCDYcQRkynSwu8hqDMQdSQ2B6kH', NULL, '2024-11-26 00:16:18', '2024-11-26 00:16:18'),
(20, 105, 'qcC9TfH3LgQiP2a2PgkSqdDeSJQ7B5c1Zq3vfeWUePuktWXqlOLirRzBq2W9', NULL, '2024-08-14 07:26:29', '2024-08-14 07:26:29'),
(147, 146, 'FvWGG8sJtECpbmno8AH16KHsU7UPDLP163HBu8IuVvwVxR3nHSQh2dSHpGJO', NULL, '2024-11-07 00:29:57', '2024-11-07 00:29:57'),
(28, 131, 'opGh2zJ9vA0CUUwzAi7BLEgs7rcilag2BPSYRT10YJg24IJXXyxdu8khXUyx', NULL, '2024-08-16 23:47:53', '2024-08-16 23:47:53'),
(31, 117, 'peuAQaRetUMOBuxsFjdHk1CN7SLh3Uujzg6ZhXWTORyhol8ZdZPrs9h970o0', NULL, '2024-08-16 23:55:24', '2024-08-16 23:55:24'),
(55, 85, 'G60cgKdgzThPohvz0WjMCH6CHn0MuD0CrZxGpOSUZGA2P1bi8ToThIOh5kRH', NULL, '2024-08-28 01:34:30', '2024-08-28 01:34:30'),
(61, 143, 'oqb95wniINDPnZnYGuL44fgxn9OhjyRNsvCDyfgn3CpUR87vti5pxDE9eQBz', NULL, '2024-08-29 23:21:58', '2024-08-29 23:21:58'),
(58, 84, 'vdgQJiy02QfCANGOdKdizN5BJ0iRjLd7wGb53h4NLV3WreFmU0mVSjaQWmPG', NULL, '2024-08-29 03:44:35', '2024-08-29 03:44:35'),
(62, 95, 'bGMPxvVKlK5by7Rl6IwyMyX6Ohl3Tls5JBC6kcWicx3iHEzqCNg4C6dLa7xU', NULL, '2024-09-01 23:09:38', '2024-09-01 23:09:38'),
(94, 177, 'pzJEIS5DZkNJq1YVnlvZkDqlUbOPTfybVZn2yZwD3TRxv2jjWF5lZuLG67C2', NULL, '2024-09-27 07:07:27', '2024-09-27 07:07:27'),
(233, 175, 'qQuULVfFtFbUwBV3F2KRN1o4rnhrf5IaNNJoxGCW1Z9Mr9jpbVeCcx0CnizB', NULL, '2024-12-19 01:05:17', '2024-12-19 01:05:17'),
(89, 176, '6nsj0tWZMeP7ZKBTMYh0XasPrXrXFHK40FaB2iji0twCPYIE623JY8WQveEk', NULL, '2024-09-26 01:49:20', '2024-09-26 01:49:20'),
(208, 194, 'Ks7xwcG6qVh7Ac4KlXfUYqBUcPpd01mRcHtHW8w2BPJQRKQg1OAlVJICb9NF', NULL, '2024-12-05 08:15:56', '2024-12-05 08:15:56'),
(121, 201, 'ytfNictqWkREp7ON9smrfeuGASFEsr85jGU2QP3qdKt3nDnCR3dmevMPoJbG', NULL, '2024-10-16 23:27:48', '2024-10-16 23:27:48'),
(170, 246, 'Z6zbhg6SDnLfLQ4CBYyrBzKyR75po6XJaHzhfCuu0eBzlBhHvBOtH4zqpdUF', NULL, '2024-11-22 00:42:23', '2024-11-22 00:42:23'),
(177, 197, 'd3nYfWQynR2VCoaqrlTfujoOgUnxZ192Y6kGy3iM9BdjsoOyrBw9AUdT6hVp', NULL, '2024-11-28 03:47:12', '2024-11-28 03:47:12'),
(182, 252, 'XA6dyYtJw8JLEcAF4yHXHXHvZmcXXDGTDU6kHgtfPxjfP37ZEfg4HBzGTvZt', NULL, '2024-11-29 03:05:15', '2024-11-29 03:05:15'),
(181, 190, 'KPrlTmxDklImvlDfNZyxgnjD51S0DgNEXH7bgAZKwSKFYXkwNDiHTAqKZl8c', NULL, '2024-11-29 03:04:56', '2024-11-29 03:04:56'),
(184, 255, '0N3sed6bDA5dXm3JhvsIE4NxjFaNNlRmF2qpcOgpMKrFKR3o00inbDKQ1NQ8', NULL, '2024-11-29 03:35:38', '2024-11-29 03:35:38'),
(186, 256, 'osyE2wRPi5poPnnWzSJuWTcLQRRqHX3a862rhn5fB22GzKaCPFM49nxs88G5', NULL, '2024-11-29 05:16:04', '2024-11-29 05:16:04'),
(227, 241, 'a6ztqIKqO6ZmIUZ5br22NiD61znnXaCc8ey4hfKulEI9FgB318CGwlqzsSZF', NULL, '2024-12-10 00:43:00', '2024-12-10 00:43:00'),
(221, 163, 'GvO4ATyyMRjPoQisL7hwu8LoboMDdyAJvUgryOKt8RmDpAXo5gu3esFLPZdi', NULL, '2024-12-06 05:24:56', '2024-12-06 05:24:56'),
(270, 257, 'k1I4XFRIRn9yexJGxuEBeSDi17XjeoG5oLMeLGvS6bBHckcVilP4Fdq4f8ao', NULL, '2025-01-26 22:38:32', '2025-01-26 22:38:32'),
(219, 258, '2kl1RKzaeYuVbZ1BPyob1mcL5ayd1drKygnXx4L2JPRkTObdsNXbAjPnnM5Y', NULL, '2024-12-06 05:17:25', '2024-12-06 05:17:25'),
(235, 263, 'uBEkC6BATTS5XsWGuIm72pGjrQ3CnUKs1xvdsYV6BVh00KKdmeKJ76Sa1tSo', NULL, '2024-12-22 23:32:36', '2024-12-22 23:32:36'),
(236, 265, '6l1eGYzb0zFTRpBDXfxAjyQQsxjGgj85lMJtSfWatcDKlhGok7YAn3ruTe28', NULL, '2024-12-23 00:15:44', '2024-12-23 00:15:44'),
(237, 264, 'm4iPNnbXeGgdpeXnReiE9YfbqOXVCxvLTxNeXSVC6NNYBUA00BXkMeInYm0V', NULL, '2024-12-23 00:15:45', '2024-12-23 00:15:45'),
(238, 267, 'o9sI1vgLiORiYk7CJ9ZCxtoawmzZXaU5bdrOXnTMr8JeLGYwDo6wb7rNdyhj', NULL, '2024-12-23 00:47:08', '2024-12-23 00:47:08'),
(239, 266, 'X7HvdPfbQJ6tYQ0pYyA0BscB8QOFmg2nFTXsS3ej5DdITnyVkdcCSnYY7E54', NULL, '2024-12-23 00:47:37', '2024-12-23 00:47:37'),
(240, 270, 'Wgtq33xzqhnIfzVBkHdXlX8gpp1CbTSdR8biyBZyzKVijo2PDIfNyNoW34ud', NULL, '2024-12-23 03:25:49', '2024-12-23 03:25:49'),
(241, 271, '0zoX8kAhGwqyS5BFPYk0nlpEfHBzl0fxaU2EkLzPBpySvQtUIYDmO25ZUrDF', NULL, '2024-12-23 03:37:35', '2024-12-23 03:37:35'),
(262, 272, 'KSUso7Oot6kIsV9zYaujK5ruq19TYaDpFWetbNvmZfGRjWC78bDbPjmAv4dC', NULL, '2025-01-11 01:40:08', '2025-01-11 01:40:08'),
(243, 274, 'Jq4yvheVYBlgk6mAYUxBk4vl7MSI5FHNmCvq0XxPlNcjZLkyymtsM0T8BYPi', NULL, '2024-12-26 00:22:21', '2024-12-26 00:22:21'),
(245, 273, 'Kxn6ySGBhLIAsXeKkrW3UyL8dTxuvDbTstRKYSYkAf2EUKHjtbsLYsMW4vJ2', NULL, '2024-12-26 00:24:45', '2024-12-26 00:24:45'),
(246, 275, '6kdLueit8noCxlqzvzaiRcwnSSRjdbxKRS15u1nyU8FKPepSCTqpokWjO3Vg', NULL, '2024-12-26 23:50:41', '2024-12-26 23:50:41'),
(247, 276, '7MpyrmI27SgGvfM8PiD2CfFO0YefWjTZ6XqQ1qgCLHZElUvqoZQB2kPIdlh9', NULL, '2024-12-26 23:53:15', '2024-12-26 23:53:15'),
(248, 278, '3vLI7aTjXkWoa24zCtuDPKhjLskNwxLY2LfHKmHKXRR7qesVFsZ4W8fL42Vc', NULL, '2024-12-30 00:27:42', '2024-12-30 00:27:42'),
(251, 259, 'yd0doXMqEw2FCPQ2A5Zhb23c3Lv4WTTSw5yzaeIjySCqIelisvk8UDwvUHh1', NULL, '2025-01-06 00:37:09', '2025-01-06 00:37:09'),
(250, 280, 'xdIqMx14Unypo0Tj6k5JENpX8qNvXfCvgy9n4cLx5gcTjq3WnoPbXHgyh3aV', NULL, '2024-12-31 23:26:05', '2024-12-31 23:26:05'),
(260, 282, 'SYTGPZ5r8g9CiwhzUkyHZu3mi7pYLalUWuEEnlm3DT8TgmLgZsX79mChBLCS', NULL, '2025-01-07 03:35:38', '2025-01-07 03:35:38'),
(257, 283, 'ZMKdGX5zoaLzFTKHW3RLPHfpdS9YbeGmJfcXKaxDmZtzYccIm9ianuS1cbLv', NULL, '2025-01-07 01:51:46', '2025-01-07 01:51:46'),
(261, 285, 'Si0Be9HZOYlD96uAZaimh3JhQhj2uSoiBt2LKqja8Ukuxdh4TQ52kywYBE6H', NULL, '2025-01-10 05:58:56', '2025-01-10 05:58:56'),
(267, 286, 'cHv6ZgLjUjNuAfOfD8zS815fR5ndolGwbsst86ZaTKVdHDWIUMs8hyayPVra', NULL, '2025-01-15 00:00:38', '2025-01-15 00:00:38'),
(264, 281, 'Xl0ZkzlJcuQ4tJM7PgykmeiVSknIS6cMrPYtuOn06mvzNWzYlDw9VQUYYWRI', NULL, '2025-01-14 01:52:49', '2025-01-14 01:52:49'),
(268, 287, 'Rl5u7L3rRBcuUhlQjmZA9sYri6yPfXLMe5c9Q6mYDnEMMbkFSKqhODebyK8P', NULL, '2025-01-16 22:36:40', '2025-01-16 22:36:40'),
(308, 289, '0P0Gr1FOkUIawzc2JoNksU8Bei8BXM3n1Rq5jwqlWECnDuPeFGY8aW4fpzZG', NULL, '2025-03-11 23:39:53', '2025-03-11 23:39:53'),
(306, 290, 'SCWIA1qHDmwvMs3ab7AHZb9hORdyv4U5PReusuxyxMtaZOuOtzxqSvLpib7q', NULL, '2025-03-06 01:52:19', '2025-03-06 01:52:19'),
(301, 291, 'xsBhflaRdbtd0OSH42eeemGhNfQNE27DJS4onLiDh0Hlg354Cj71v8SrPiDi', NULL, '2025-03-05 05:04:14', '2025-03-05 05:04:14'),
(280, 292, 'Q6cjW2KKf6qbFIxXryOOQAeUw71ANREGCUhwcUgqCTE5OqVKQOQIJiqUC5Lx', NULL, '2025-02-07 00:43:40', '2025-02-07 00:43:40'),
(285, 49, 'vHT0Oq68niqAn4SmfZRRgrDh7Tjw7fBOB1DDxRKOpYvEsWUNeVcL0p3zYK3Q', NULL, '2025-02-07 01:04:53', '2025-02-07 01:04:53'),
(288, 294, 'Iuks79yfZolMEjHItYE4NUIdZur8L7DXP33pjgsP50KpSe1WyLdMdEzKvzwR', NULL, '2025-02-07 03:02:25', '2025-02-07 03:02:25'),
(289, 295, '0Xtn1Z80rlWJn3haeAkZWfTPWSJgM31gZcze1tGXhdErDFl5UOhPKWlj5mzf', NULL, '2025-02-07 03:02:27', '2025-02-07 03:02:27'),
(291, 296, 'Do4BVBxpkVVQHAzEhO910OEsOygu3Yvc8jx5bfIAcgrExyBxzMCDuNfm1syT', NULL, '2025-02-07 03:18:19', '2025-02-07 03:18:19'),
(292, 243, 'CYWCXcOyBYYYrkxJvu2qMR6PfeUf8iJOxQFEmCrRnRq97NhQq3NIq5OFdaPF', NULL, '2025-02-09 23:20:24', '2025-02-09 23:20:24'),
(293, 250, 'rdE2tzhv2OoiPPCgKwyGIiVbAQT4yOpLuNkBFXiMeColSDG97Z4aP56xOc3s', NULL, '2025-02-09 23:21:06', '2025-02-09 23:21:06'),
(299, 298, '3s5PYNf9lp51wfhrsXz4RnavWuEgaBp2DwG3J7cZJjx9MFgIS2En1FBLKY5Q', NULL, '2025-03-05 04:45:13', '2025-03-05 04:45:13'),
(304, 299, 'WuIFPW0uZLb9v9uOjD8LBFDgq601tBbyQ3I8Gl33L0SWapPZHdpoHWnZqurO', NULL, '2025-03-05 22:57:10', '2025-03-05 22:57:10'),
(309, 301, 'jPR2d2bIIKIYrINmBMcgf3BXu8IAsbDk6hVZt8D0KsrvccE1SdaND3zSNBXW', NULL, '2025-04-02 04:57:35', '2025-04-02 04:57:35'),
(310, 303, 'GIIRcGguSvjnscb1JnjRMqS83yUKkEyBITDnSk03x96bFacpTJbGGVHMcMey', NULL, '2025-04-04 01:31:38', '2025-04-04 01:31:38'),
(313, 304, 'IMxvdhdDUa8XsaIWYJpcHYroEsIrzfAPumTkgSdihRP8zWJeNwGSgKKkZaS4', NULL, '2025-04-04 02:25:41', '2025-04-04 02:25:41'),
(320, 312, 'rvjEy5pH7P1dMQXmk0gpvncZS2ifXPuSu80pidouAR5UcBc1RHuaFck9Y3PD', NULL, '2025-04-04 02:47:46', '2025-04-04 02:47:46'),
(315, 308, '7hYyDziWEMrU1D4LfQyFbIh3aW5ioQtD48x0yOhZ8WnYB6mS0ts8L2UubJGY', NULL, '2025-04-04 02:38:13', '2025-04-04 02:38:13'),
(316, 310, 'Hxhxhm1aXW1ChJh8wuRE8TtbbLKlNWaI6Hbz7JmHQkN1zHaqP6H2RNbKi1kp', NULL, '2025-04-04 02:38:18', '2025-04-04 02:38:18'),
(317, 307, 'v2rd68o2Q8I6CyxtpccK4JasvrW0CbdDiDFjTvwAXLkK68O9XMjVYPq2cMEn', NULL, '2025-04-04 02:38:25', '2025-04-04 02:38:25'),
(318, 311, '0OATUPCtCs8bpHgyNzHlIQPejyK1f8tHfz0JmeBhDa7nAtlTmdY7b8kzqo7s', NULL, '2025-04-04 02:38:37', '2025-04-04 02:38:37'),
(390, 309, 'v6EXzngP0GHpmd1dJhZTM0cFWHoL04kNX4Hr1sSflWaVOGmSRsNqb3oAzaTn', NULL, '2025-06-10 08:03:17', '2025-06-10 08:03:17'),
(326, 315, 'Hb7yQcEA7JnH7u4AHxCFsfPddvjuWGNEKjQPCirM4XltHxFmHvII0rOTmbb5', NULL, '2025-04-04 03:47:00', '2025-04-04 03:47:00'),
(323, 318, 'IO2n5V3jvM5VuTyBdgVoZ7oE6C75C76D5JocA0G0X8ONSD9fcmaFZ8tA13MK', NULL, '2025-04-04 03:38:42', '2025-04-04 03:38:42'),
(479, 317, 'iOcLmsZpS7NowVUal2jPtOorylYrZyrXIIqZ6wQrQ9uzZopeI1IkrDldCYeV', NULL, '2026-05-18 04:12:21', '2026-05-18 04:12:21'),
(325, 316, 'ruBgrvxNiCxdBP6Z2rg5HSjfiWCGYfjr8Kb0ODjWi5aWBrIjIb5akugvJxL5', NULL, '2025-04-04 03:39:06', '2025-04-04 03:39:06'),
(327, 319, 'IGmooGHeRAYm4LUmh1egOz8p2jcuzMzYnpzgDLuwxqP3gZKHWviORAJmhKGy', NULL, '2025-04-04 03:56:31', '2025-04-04 03:56:31'),
(328, 322, 'Mvwv10Omf66erVQyvsrmN4InUPdcFVFbn81yR4bIo0BZIzRdLALW0gSBBHzh', NULL, '2025-04-04 23:32:04', '2025-04-04 23:32:04'),
(329, 321, 'JkTQozSiqAgsumlOH87fwI1Am8NHBi4mDxAXbWdpUf1N86fhuuhvD30p6fBU', NULL, '2025-04-04 23:32:10', '2025-04-04 23:32:10'),
(330, 320, '8WMWPYyb56WheSRJ8xc8fUlthdCXEjawQ3YZL3wf9m0PEVJHCSTf0Qk9X3hd', NULL, '2025-04-04 23:32:14', '2025-04-04 23:32:14'),
(331, 324, '9hQvynk8T9psQy3NH3hWt6wPnogx1cqpl0ysRHQi95AG2wITLg9sd7Z7t78V', NULL, '2025-04-04 23:32:25', '2025-04-04 23:32:25'),
(332, 323, 'uVsb76wSym3LhmcQm4ZsUgmuOo7BM26pmRVCuOOuC7ZxJXThRmNscFGZC482', NULL, '2025-04-04 23:33:08', '2025-04-04 23:33:08'),
(333, 325, 'b4Lo0GizPsKx9wEIARIGMT3ZYnYpconTygWel3wf9DuO5zBEOJXNlWjK5nEw', NULL, '2025-04-04 23:34:58', '2025-04-04 23:34:58'),
(334, 328, 'G8GNgL9ZXJniamdnFmuqKt3AhNCbG1kKXQpabNHea6geZlFiFy3o8JuI5fuO', NULL, '2025-04-04 23:38:13', '2025-04-04 23:38:13'),
(335, 326, 'iaOuAVfeERoVJe8bk9IhOU8cVFdCVWyDim5LntuIOqrmjGTLy9qtB7BOfhUc', NULL, '2025-04-04 23:39:57', '2025-04-04 23:39:57'),
(336, 327, 'HwByO4WV3rkRmoADlKJ13ms99xp6r1VTcZVVvjCIreYvRLE4TPPUCMFW5gIv', NULL, '2025-04-04 23:40:35', '2025-04-04 23:40:35'),
(337, 329, 'mx7sIIojbl50gShxPhjqwSUfYBqhDm2JiX60Fzr3d7V4gsxnD2YRdo2GKliy', NULL, '2025-04-04 23:42:30', '2025-04-04 23:42:30'),
(338, 330, 'xFPk3pketCZ8eUxuwXwj812xk3aPJ9VpuyjYjmSsFXJSXA7uo5PnhiQY1NC3', NULL, '2025-04-04 23:46:01', '2025-04-04 23:46:01'),
(339, 331, 'n7VnMKZuGFgYD3ujnaKOgj2JXEjria6wHHofW4HzMBrcnf0HfQ7tAjgwfSMX', NULL, '2025-04-04 23:58:31', '2025-04-04 23:58:31'),
(340, 333, 'rS1Yd46wQPoW8DL9Jg708Qfb5kMaiFl6w7hYF3DW2ecHF0NGiBHhdmsx5vZX', NULL, '2025-04-04 23:58:36', '2025-04-04 23:58:36'),
(341, 335, 'nEspjZ0UeY1VEGJeCy55ceokfYIj96KgAvtzFJGSbED7XKTM6oIiWXu2Trbe', NULL, '2025-04-04 23:58:39', '2025-04-04 23:58:39'),
(352, 336, 'Pr1NXJIMB0FgGggdHgwBTaU8Q9DPTUpOkXCxuoKHrIm8zTfKXkZQZGjqcHVL', NULL, '2025-04-07 10:27:17', '2025-04-07 10:27:17'),
(343, 334, '3Fqibbe40jE3brlKsXLEIvzYCRPZ6Rso3HiNXc7r2uqHn6aiyNNKPSDYMYL6', NULL, '2025-04-04 23:58:43', '2025-04-04 23:58:43'),
(344, 332, '1ynigc00TMVJ9bESBeb8DuGTMdArTKTMjg5UxucCtap4mQdxEP1sm24U1HJh', NULL, '2025-04-04 23:58:44', '2025-04-04 23:58:44'),
(345, 337, 'mXpwyvbfv2smkyHPfMjAIqdeUHm7NKmBDffiHofAc5uvXFeXAZXBxvJGayJ8', NULL, '2025-04-04 23:58:48', '2025-04-04 23:58:48'),
(346, 338, 'tQoMPs3laAdVB65x4qQPBrWh24J0Cp55u19aF1gdVBzKgaaK0iPWrwrJoSjS', NULL, '2025-04-04 23:58:51', '2025-04-04 23:58:51'),
(347, 339, 'MOUaOUzP8PBg7J8ZnTzv3dKpkuckOawLitNZXWXEpRJCyLdJuPZgD4q1ruJX', NULL, '2025-04-05 00:01:38', '2025-04-05 00:01:38'),
(348, 341, 'y5t565fhXoohMdq0VebVdrRN0D7l7bciavVDOrpvW2W17BpNH4pm16MQIzMP', NULL, '2025-04-05 00:02:28', '2025-04-05 00:02:28'),
(349, 343, 'tahNQ55xDpDt713OICaikgg8wL9KrzAwVM94EG3XwuAWsDbQCWmtLdWWZjzp', NULL, '2025-04-05 00:02:57', '2025-04-05 00:02:57'),
(463, 342, 'q5mHlSmihZdJp5QYuO7zXMmzdNFmIzK1Bbv2JloCcKfbOQLFn6WXmvGGHHCf', NULL, '2026-04-24 11:39:17', '2026-04-24 11:39:17'),
(351, 306, '2s8F3g3dN4LWQpY134msuurZdMog8MdhegMNSIHTtf7ByRAJRA9kCZe1KRob', NULL, '2025-04-06 07:21:06', '2025-04-06 07:21:06'),
(402, 302, 'ChICqmWd0DNmm7Dy8xgsqP4PiELLNKjn1UauKN31Oi5gKxHhWUQhZqhit7wt', NULL, '2025-06-16 10:52:29', '2025-06-16 10:52:29'),
(376, 346, 'JNBL1jJ3aq2OyhaRGLTKhmGT94wfFpaA3wU5JpNOoN8HqoYNZAvzaYyAX3s9', NULL, '2025-06-05 06:51:03', '2025-06-05 06:51:03'),
(396, 349, 'mKuMD7Fa42uRH4gm9NwZITZt0fUG1WwUbM2cbaYRFA6NKSv4yYgeA3ptVSTN', NULL, '2025-06-11 05:35:01', '2025-06-11 05:35:01'),
(373, 293, '0gmIaCpZXIuCjyMAM6noBxSuvYIR729Jg8LVHdOhNVcPsh4OlLviouFzFASN', NULL, '2025-06-05 06:48:37', '2025-06-05 06:48:37'),
(385, 352, 'HxRItZWwCM4dfmJieNGvdYXT5FUZvFGn0g5nkj9Sy6KYwyt9K9A6lI3arno0', NULL, '2025-06-06 05:18:02', '2025-06-06 05:18:02'),
(393, 348, 'E1nGkYiXakP5jexx9qpn70PtjKLX1QVyFO2rYsNOKpRqUQMSK5gwgyQIcb03', NULL, '2025-06-11 02:43:58', '2025-06-11 02:43:58'),
(398, 347, 's9sTPYA3nGsBlMQjNuLWMuHNRhPSrEgsgcUKpkq6NzBf8nVy2R6oBxh6ydjW', NULL, '2025-06-12 01:44:13', '2025-06-12 01:44:13'),
(401, 356, 'vLe1M00gZ2bStSwWttWYowJVNgNGC4jwHKkNwf4J6ZSjmLq2F4ptGUYtWiTL', NULL, '2025-06-16 05:43:42', '2025-06-16 05:43:42'),
(403, 358, 'TYH8jcqqYOlJlQlcYi2t86nyhJzIbHRzDemuoMWrW5Uya3G07VgAEFPuEanF', NULL, '2025-06-16 23:56:41', '2025-06-16 23:56:41'),
(432, 357, 'pgT9yDvDwIsAEF8OQ3JiCBMYcsvF6BDLp2AC8zJwuMQKVcmJrNuA4zpd0W9p', NULL, '2025-06-29 07:08:11', '2025-06-29 07:08:11'),
(422, 359, 'QrIrAWas4W0NDyV2tq2QwNgvBZc6d4tNaXFzStUobrWcsQAUgNj9drJSFQLE', NULL, '2025-06-17 02:27:21', '2025-06-17 02:27:21'),
(428, 360, 'qh7V7JwR56SrUU79pvSi7OBRPt73uwGixBzmQdv3kV1Jl77BjjLN6MuHUvkC', NULL, '2025-06-19 23:28:17', '2025-06-19 23:28:17'),
(429, 354, 'MpfGRPnk5s95yiLDcJxVaWUv8ezLUc9rNwqGKXvlYLDNonEmVhLzcMQ9kmrb', NULL, '2025-06-23 04:55:35', '2025-06-23 04:55:35'),
(431, 361, 'ZMqWaD4jPvPRD8qRHGEOs4stMAUJnfZdBcuP5XpdHxfKcc3G6mr4OicGPOAa', NULL, '2025-06-29 07:07:48', '2025-06-29 07:07:48'),
(437, 363, 'CC3JNvIcbpLwrSHYl8NaJEN0p174B88dTiPJwhQPdQmUPbVIjcd5bZSUWlNL', NULL, '2025-07-19 10:19:19', '2025-07-19 10:19:19'),
(434, 364, 'KnS5BliGzi8CrEEvDlgnAqIcDPU7NSkfVHiWewuA0Bno3K2PsZHUSxuE7n2b', NULL, '2025-07-19 10:10:22', '2025-07-19 10:10:22'),
(438, 365, 'HsCoNSorCAgGsj0IMs7a2Wsbifp9MvDgKT7WGmj5wqYSnTyTW9DD7Mx8RZhJ', NULL, '2025-07-22 23:40:34', '2025-07-22 23:40:34'),
(452, 367, 'WgSVVlhG8Z4oAKuhWbD71bet3oybLksVunx9kItozNejLtyrVN2FOGQkdnDM', NULL, '2025-07-31 02:41:40', '2025-07-31 02:41:40'),
(456, 370, 'Po5umL1ATdGXATtugB2HvyIsxpg1b9rLCkHSWTOLKCxVPlK0HRSXrkgiuRTa', NULL, '2025-08-08 00:45:33', '2025-08-08 00:45:33'),
(453, 369, 'hAPDRvQcS9jr9XzKGpqKjS3sjagzhFPH6x9imezTOms0WeCswN6ES0SrvRhT', NULL, '2025-07-31 04:49:13', '2025-07-31 04:49:13'),
(454, 372, '0nQMDMPw0bzOQIJnnFTRo5hxptcwGikFovn0bwSv8QRbbAyOUbuthBcyGy2P', NULL, '2025-07-31 04:59:35', '2025-07-31 04:59:35'),
(457, 375, 'TCIuq6yf0pZ41gz00RQmnyVPy34V9ZQ4FLZWfpKuZL7D3DRbu0W4sBcUlZZn', NULL, '2025-08-11 22:49:28', '2025-08-11 22:49:28'),
(458, 377, 'JjsdqscbPCJzfgRmFgBF8TdDPv24trOe2OdxJAS3tdFlHXnqbJN3QsuRdcfw', NULL, '2025-09-12 03:47:59', '2025-09-12 03:47:59'),
(459, 376, 'n9zuyCfEi613zmb7ZzV1Kz8eUFZF2sjBih6nMvFSDq2tbKWcXKdC9lG5j6jN', NULL, '2025-09-12 03:48:26', '2025-09-12 03:48:26'),
(460, 386, 'So1Ps6CKvQkpat8T6g6XMUaOx7TSwnhxQA7iTaJJSTrItzn0ZFSIxWbWqcIW', NULL, '2025-10-08 01:36:59', '2025-10-08 01:36:59'),
(461, 387, 'yo9Zcp8MvCDKJPo4QGcXwduKfKYOIbDt4EanLsbXo78TOePIAVOePgpAFEzr', NULL, '2025-10-08 01:39:01', '2025-10-08 01:39:01'),
(462, 388, 'nrh0tiVMmONLJ40FlKg1UvpUUfguWvUj9ei7KN6ejujBYyRCno3XEJcUMysD', NULL, '2025-10-08 01:39:22', '2025-10-08 01:39:22'),
(464, 401, 'Cnpe5s2nSP5njXGD2ziX3yUr9yfr7PZCtmr6crcmhMc3BnHikA4jFajNVO73', NULL, '2026-04-29 01:20:10', '2026-04-29 01:20:10'),
(465, 402, '5ejOSNnS0Wds6Qq3PVSG6bGg8CEkUdYw3wgS6oiXIlCj4faFykDLiqqjJkOM', NULL, '2026-04-29 01:32:26', '2026-04-29 01:32:26'),
(466, 405, 'CUuW1V0VspHr0LmZ93vxQgw9v15UR3b3jlBASg4u31FCrSuN8KZtywExds5w', NULL, '2026-05-06 00:50:30', '2026-05-06 00:50:30'),
(467, 406, 'XXmF3pBGV3ElRJnYrbwSV9VorExh0SGSzVrUIXF7XZyjAUcA0fWdA3Tm5IxR', NULL, '2026-05-06 01:00:20', '2026-05-06 01:00:20'),
(468, 404, 'Ob91JNs2snGKttN7DDuZsnS3f9sDlxvJEHiCtjqtpSeSruy9SFJsc6KepTX3', NULL, '2026-05-07 05:29:46', '2026-05-07 05:29:46'),
(469, 409, 'pVOR9plgHQgMhUlFzha2eoBNBdksJuI2zggcDPI4l6k665zuryKi3RZqc0OF', NULL, '2026-05-08 01:03:41', '2026-05-08 01:03:41'),
(470, 411, 'uc0QfHuiwEcONhSW1cR6GA3oMqmE7zuJjvoSLDDWyWSSCYAx5y4RUa1rk6dP', NULL, '2026-05-08 02:26:43', '2026-05-08 02:26:43'),
(471, 410, 'QVKw4GhmLUODgOYViKrE1TjyN3RLhDgCazV6qMX1f189TLElVb544XupRCQL', NULL, '2026-05-08 02:27:15', '2026-05-08 02:27:15'),
(472, 416, 'WLIYwXcasipwFmBn9LDufO2cQ01V2OvZX6QvIkck874LAb2qnnbnVOJzHN3r', NULL, '2026-05-09 01:06:05', '2026-05-09 01:06:05'),
(473, 412, 'sqtZs7Qht9NwOVtwPiItUYIRELhxwSGj7bpT50z1BMLmg2jirXRX3QGrDtRD', NULL, '2026-05-09 08:30:26', '2026-05-09 08:30:26'),
(474, 414, 'KxxKtqORFtpLC20MoTIp0RfJGlW2vpoc3j0zORhIABJG2JOU86DfculL7wV8', NULL, '2026-05-11 03:48:05', '2026-05-11 03:48:05'),
(476, 407, 'ithVmfwoLVUzRPtbMUFMqPa5nfjBeIyieHFkNXapgePZM91LsPff3QO79C46', NULL, '2026-05-11 03:56:39', '2026-05-11 03:56:39'),
(477, 418, 'zH3xvrVR18V9pvzod3shv1TkJGy1WQtdlTaOXGQ3EepbDX8QESZNjKYnuuIa', NULL, '2026-05-12 01:05:25', '2026-05-12 01:05:25'),
(480, 423, 'jDzquOC6n7lspoSVu6ozH7GFq67LLdIy7Xoueb5E2rTfqZGLB6qSmK0O5ZZT', NULL, '2026-05-21 23:27:32', '2026-05-21 23:27:32'),
(481, 421, 'kCNBlce0HjUDGafruTqBahOVmaRhkTDaX7KmqhrUJ5yDESaTsACzUPgfj2fY', NULL, '2026-05-21 23:44:47', '2026-05-21 23:44:47'),
(482, 422, 'AgUoTWVK23JoTbh24F1snho6AQs3BxjvD51DASb3mTCDpmAUOHxWRe4wVPOE', NULL, '2026-05-21 23:45:52', '2026-05-21 23:45:52'),
(483, 429, 'q71fFcv1JNTKKGvl1iNTqbw283s9qaNDqNvdApEa62hFBjFED4UoM1NY0yrp', NULL, '2026-05-26 23:12:25', '2026-05-26 23:12:25'),
(484, 432, 'jYcxKslDuGD3g8j7e41VYjdupXbvtqTbRG3BM2TwCA6LAdb46uO7Da4DVrzw', NULL, '2026-05-29 03:08:57', '2026-05-29 03:08:57'),
(485, 434, 'VjqIAsNKzFbUVcNH74AHLHnjLTluaK2Nhx6w2OoNdUPQwXYMlHbghOf4IdmC', NULL, '2026-05-30 00:09:54', '2026-05-30 00:09:54'),
(486, 445, '2ll1LZvCV9dpCMe2SAcqMTzTm6DCoGgf588obmvCqrVbt89XpTXAA4gzUZ4n', NULL, '2026-06-02 00:57:09', '2026-06-02 00:57:09'),
(487, 446, 'CL1sVTq9NqOmZhJXPb4qtTSda7H5jDUhw7rEHNFgshWr5XK3FZCwRcer7lSO', NULL, '2026-06-02 04:34:09', '2026-06-02 04:34:09'),
(488, 449, 'diy3BOg7AdSlyaUsddITMlNIcoZyNqzqVqi6ryjByQKEaOYs0g1EqYTpfem1', NULL, '2026-06-02 23:31:48', '2026-06-02 23:31:48'),
(489, 452, 'eLlr7ZEjt6pRpBNKO2WVmwHb7Fl4GS76VHQZwS2KBTcv5OLi3iE3jqJCvl7f', NULL, '2026-06-04 23:30:36', '2026-06-04 23:30:36'),
(490, 454, 'pMNqc4DxT3c3gryJt2EDvmEsYA1MHN9osgqCOxdrqvPoQZaefWBbU9b4oK0x', NULL, '2026-06-08 23:45:48', '2026-06-08 23:45:48'),
(491, 455, 'M1DlozoX3ikdKL6No5EFQBYG8Rb8fc0PAKSEhu0UImiq2X87Bjz0icQb9HK6', NULL, '2026-06-08 23:50:57', '2026-06-08 23:50:57'),
(492, 456, 'dIbxbNAj6uJnmz59lxjPz26eBuNFNZO4tL58mjBH95RvhWrOgLgDr58YyFXj', NULL, '2026-06-09 00:10:59', '2026-06-09 00:10:59'),
(493, 457, 'kJXEbsWOEtdne4owpV6ReSgn0b3hjhp17x8Q0uV5RXzDCMlUgpL9v1x9DXIW', NULL, '2026-06-10 00:24:27', '2026-06-10 00:24:27'),
(494, 458, 'oyacKzeg372ITST1PKtUAAnZF0uDeiHQGA4FLB9tdCS76uJygrE4cLzVzR6o', NULL, '2026-06-11 23:20:18', '2026-06-11 23:20:18'),
(495, 460, 'BTJALQYV85FR6B8epFqYFnWhW6e1hVXC7tKRQmt6qBYqEzjyTjF9vfG7ebT1', NULL, '2026-06-12 00:18:36', '2026-06-12 00:18:36'),
(496, 459, 'NcJf556fVRw0NmtjOzfAaY5002TdPg3HA24Mqs9OM5jiIp6dqM1Yh3LsTVUN', NULL, '2026-06-12 00:18:43', '2026-06-12 00:18:43'),
(497, 463, '4hewMPmsKLfVhyTmSCkH5qMd3KxStbMpDnwshhSyOzXdkBzXGd7GNs0fqzBJ', NULL, '2026-06-24 01:01:55', '2026-06-24 01:01:55'),
(498, 464, 'f7UnXZP9LITE3xerd1ekIrbdITzloOuwZH40ENR5CYaLlZozBci7nqABcKT1', NULL, '2026-06-27 02:50:48', '2026-06-27 02:50:48'),
(499, 465, 'tbRIExU1ngDyc6CnS4ZK2cAw6G8G9FB1NrmYHDnTq0ArRf9fLq2cm9YU663Q', NULL, '2026-07-03 01:26:06', '2026-07-03 01:26:06'),
(500, 468, 'bQmN8ktYQAIxFdomFKW8kyr3uzpapcs3JjgiehVkgAA4isBMgY8vUhND1EYW', NULL, '2026-07-06 00:32:13', '2026-07-06 00:32:13'),
(501, 469, '5BANJ0jNnYvYp5UgTdyaZLSnpR4lZsnVWIh3PFJ5ROcoa5RDSjki1T9287Zt', NULL, '2026-07-06 02:28:53', '2026-07-06 02:28:53'),
(502, 470, 'AsflVZDKon2rFfC9AVuw8dCqUm3XQUAfr1xFxaHBnkXy9lDYcze4Y8dwZCtA', NULL, '2026-07-06 02:42:43', '2026-07-06 02:42:43');

-- --------------------------------------------------------

--
-- Table structure for table `JWuser_type`
--

CREATE TABLE `JWuser_type` (
  `id` tinyint UNSIGNED NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `active` tinyint UNSIGNED DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `JWuser_type`
--

INSERT INTO `JWuser_type` (`id`, `name`, `active`) VALUES
(1, 'Admin', 0),
(2, 'Employer', 1),
(3, 'Job seeker', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `JWads`
--
ALTER TABLE `JWads`
  ADD PRIMARY KEY (`id`),
  ADD KEY `lat` (`lat`,`lon`),
  ADD KEY `country_code` (`country_code`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `ad_type_id` (`ad_type_id`),
  ADD KEY `title` (`title`),
  ADD KEY `contact_name` (`contact_name`),
  ADD KEY `address` (`address`),
  ADD KEY `city_id` (`city_id`),
  ADD KEY `active` (`active`),
  ADD KEY `reviewed` (`reviewed`),
  ADD KEY `salary` (`salary_min`,`salary_max`);

--
-- Indexes for table `JWadvertising`
--
ALTER TABLE `JWadvertising`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `JWad_type`
--
ALTER TABLE `JWad_type`
  ADD PRIMARY KEY (`id`),
  ADD KEY `translation_lang` (`translation_lang`),
  ADD KEY `translation_of` (`translation_of`);

--
-- Indexes for table `JWapply`
--
ALTER TABLE `JWapply`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `post_id` (`post_id`,`user_id`);

--
-- Indexes for table `JWblacklist`
--
ALTER TABLE `JWblacklist`
  ADD PRIMARY KEY (`id`),
  ADD KEY `type` (`type`,`entry`);

--
-- Indexes for table `JWcache`
--
ALTER TABLE `JWcache`
  ADD UNIQUE KEY `key` (`key`);

--
-- Indexes for table `JWcategories`
--
ALTER TABLE `JWcategories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `translation_lang` (`translation_lang`),
  ADD KEY `translation_of` (`translation_of`),
  ADD KEY `parent_id` (`parent_id`);

--
-- Indexes for table `JWcities`
--
ALTER TABLE `JWcities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `country_code` (`country_code`),
  ADD KEY `name` (`name`);

--
-- Indexes for table `JWcontact`
--
ALTER TABLE `JWcontact`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `JWContactNew`
--
ALTER TABLE `JWContactNew`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `JWcontinents`
--
ALTER TABLE `JWcontinents`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `JWcountries`
--
ALTER TABLE `JWcountries`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `JWcurrencies`
--
ALTER TABLE `JWcurrencies`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `JWgender`
--
ALTER TABLE `JWgender`
  ADD PRIMARY KEY (`id`),
  ADD KEY `translation_lang` (`translation_lang`),
  ADD KEY `translation_of` (`translation_of`);

--
-- Indexes for table `JWindustry_types`
--
ALTER TABLE `JWindustry_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `JWlanguages`
--
ALTER TABLE `JWlanguages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `abbr` (`abbr`);

--
-- Indexes for table `JWmessages`
--
ALTER TABLE `JWmessages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `JWotps`
--
ALTER TABLE `JWotps`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `JWpackages`
--
ALTER TABLE `JWpackages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `JWpages`
--
ALTER TABLE `JWpages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `translation_lang` (`translation_lang`),
  ADD KEY `translation_of` (`translation_of`),
  ADD KEY `parent_id` (`parent_id`);

--
-- Indexes for table `JWpayments`
--
ALTER TABLE `JWpayments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ad_id` (`ad_id`),
  ADD KEY `package_id` (`package_id`),
  ADD KEY `payment_method_id` (`payment_method_id`);

--
-- Indexes for table `JWpayment_methods`
--
ALTER TABLE `JWpayment_methods`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `JWpermissions`
--
ALTER TABLE `JWpermissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_unique` (`name`);

--
-- Indexes for table `JWpermission_role`
--
ALTER TABLE `JWpermission_role`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `permission_role_role_id_foreign` (`role_id`);

--
-- Indexes for table `JWpictures`
--
ALTER TABLE `JWpictures`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ad_id` (`ad_id`);

--
-- Indexes for table `JWreport_type`
--
ALTER TABLE `JWreport_type`
  ADD PRIMARY KEY (`id`),
  ADD KEY `translation_lang` (`translation_lang`),
  ADD KEY `translation_of` (`translation_of`);

--
-- Indexes for table `JWresumes`
--
ALTER TABLE `JWresumes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `country_code` (`country_code`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `active` (`active`);

--
-- Indexes for table `JWroles`
--
ALTER TABLE `JWroles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_unique` (`name`);

--
-- Indexes for table `JWrole_users`
--
ALTER TABLE `JWrole_users`
  ADD PRIMARY KEY (`role_id`,`user_id`),
  ADD KEY `role_users_user_id_foreign` (`user_id`);

--
-- Indexes for table `JWsalary_type`
--
ALTER TABLE `JWsalary_type`
  ADD PRIMARY KEY (`id`),
  ADD KEY `translation_lang` (`translation_lang`),
  ADD KEY `translation_of` (`translation_of`);

--
-- Indexes for table `JWsaved_ads`
--
ALTER TABLE `JWsaved_ads`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `ad_id` (`ad_id`);

--
-- Indexes for table `JWsaved_search`
--
ALTER TABLE `JWsaved_search`
  ADD PRIMARY KEY (`id`),
  ADD KEY `country_code` (`country_code`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `JWsessions`
--
ALTER TABLE `JWsessions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `JWsettings`
--
ALTER TABLE `JWsettings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `key` (`key`);

--
-- Indexes for table `JWsubadmin1`
--
ALTER TABLE `JWsubadmin1`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `name` (`name`);

--
-- Indexes for table `JWsubadmin1kk`
--
ALTER TABLE `JWsubadmin1kk`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `name` (`name`);

--
-- Indexes for table `JWsubadmin2`
--
ALTER TABLE `JWsubadmin2`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `name` (`name`);

--
-- Indexes for table `JWsubadmin2kk`
--
ALTER TABLE `JWsubadmin2kk`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `name` (`name`);

--
-- Indexes for table `JWtime_zones`
--
ALTER TABLE `JWtime_zones`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `time_zone_id` (`time_zone_id`),
  ADD KEY `country_code` (`country_code`);

--
-- Indexes for table `JWusers`
--
ALTER TABLE `JWusers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `country_code` (`country_code`),
  ADD KEY `gender_id` (`gender_id`),
  ADD KEY `user_type_id` (`user_type_id`);

--
-- Indexes for table `JWuser_tokens`
--
ALTER TABLE `JWuser_tokens`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `JWuser_type`
--
ALTER TABLE `JWuser_type`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `JWads`
--
ALTER TABLE `JWads`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `JWadvertising`
--
ALTER TABLE `JWadvertising`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `JWad_type`
--
ALTER TABLE `JWad_type`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `JWapply`
--
ALTER TABLE `JWapply`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `JWblacklist`
--
ALTER TABLE `JWblacklist`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `JWcategories`
--
ALTER TABLE `JWcategories`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=118;

--
-- AUTO_INCREMENT for table `JWcities`
--
ALTER TABLE `JWcities`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=843;

--
-- AUTO_INCREMENT for table `JWcontact`
--
ALTER TABLE `JWcontact`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `JWContactNew`
--
ALTER TABLE `JWContactNew`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT for table `JWcontinents`
--
ALTER TABLE `JWcontinents`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `JWcountries`
--
ALTER TABLE `JWcountries`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=253;

--
-- AUTO_INCREMENT for table `JWcurrencies`
--
ALTER TABLE `JWcurrencies`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=170;

--
-- AUTO_INCREMENT for table `JWgender`
--
ALTER TABLE `JWgender`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `JWindustry_types`
--
ALTER TABLE `JWindustry_types`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `JWlanguages`
--
ALTER TABLE `JWlanguages`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `JWmessages`
--
ALTER TABLE `JWmessages`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `JWotps`
--
ALTER TABLE `JWotps`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `JWpackages`
--
ALTER TABLE `JWpackages`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `JWpages`
--
ALTER TABLE `JWpages`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `JWpayments`
--
ALTER TABLE `JWpayments`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `JWpayment_methods`
--
ALTER TABLE `JWpayment_methods`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `JWpermissions`
--
ALTER TABLE `JWpermissions`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `JWpictures`
--
ALTER TABLE `JWpictures`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `JWreport_type`
--
ALTER TABLE `JWreport_type`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `JWresumes`
--
ALTER TABLE `JWresumes`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=385;

--
-- AUTO_INCREMENT for table `JWroles`
--
ALTER TABLE `JWroles`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `JWsalary_type`
--
ALTER TABLE `JWsalary_type`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `JWsaved_ads`
--
ALTER TABLE `JWsaved_ads`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `JWsaved_search`
--
ALTER TABLE `JWsaved_search`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `JWsettings`
--
ALTER TABLE `JWsettings`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT for table `JWsubadmin1`
--
ALTER TABLE `JWsubadmin1`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1317;

--
-- AUTO_INCREMENT for table `JWsubadmin1kk`
--
ALTER TABLE `JWsubadmin1kk`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1316;

--
-- AUTO_INCREMENT for table `JWsubadmin2`
--
ALTER TABLE `JWsubadmin2`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=73;

--
-- AUTO_INCREMENT for table `JWsubadmin2kk`
--
ALTER TABLE `JWsubadmin2kk`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15321;

--
-- AUTO_INCREMENT for table `JWtime_zones`
--
ALTER TABLE `JWtime_zones`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=248;

--
-- AUTO_INCREMENT for table `JWusers`
--
ALTER TABLE `JWusers`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=477;

--
-- AUTO_INCREMENT for table `JWuser_tokens`
--
ALTER TABLE `JWuser_tokens`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=503;

--
-- AUTO_INCREMENT for table `JWuser_type`
--
ALTER TABLE `JWuser_type`
  MODIFY `id` tinyint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `JWrole_users`
--
ALTER TABLE `JWrole_users`
  ADD CONSTRAINT `role_users_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `JWroles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `JWusers` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
