-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1:3306
-- Üretim Zamanı: 22 Ara 2025, 14:04:01
-- Sunucu sürümü: 8.0.31
-- PHP Sürümü: 8.0.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `retail_dss`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `employees`
--

DROP TABLE IF EXISTS `employees`;
CREATE TABLE IF NOT EXISTS `employees` (
  `employee_id` bigint NOT NULL AUTO_INCREMENT,
  `store_id` int NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `position` varchar(50) DEFAULT 'Satış Danışmanı',
  `salary` decimal(10,2) NOT NULL COMMENT 'Aylık Maliyet',
  `revenue_generated` decimal(10,2) NOT NULL COMMENT 'Aylık Kazandırdığı Ciro',
  `hire_date` date DEFAULT NULL,
  PRIMARY KEY (`employee_id`),
  KEY `fk_employee_store` (`store_id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `employees`
--

INSERT INTO `employees` (`employee_id`, `store_id`, `first_name`, `last_name`, `position`, `salary`, `revenue_generated`, `hire_date`) VALUES
(1, 1, 'Ahmet', 'Yılmaz', 'Satış Danışmanı', '32000.00', '185000.00', '2023-01-15'),
(2, 1, 'Ayşe', 'Kaya', 'Satış Danışmanı', '34000.00', '210000.00', '2022-05-20'),
(3, 1, 'Mehmet', 'Demir', 'Satış Danışmanı', '31500.00', '160000.00', '2023-03-10'),
(4, 1, 'Fatma', 'Çelik', 'Satış Danışmanı', '33000.00', '195000.00', '2022-11-01'),
(5, 1, 'Mustafa', 'Şahin', 'Satış Danışmanı', '29000.00', '140000.00', '2024-01-05'),
(6, 1, 'Zeynep', 'Yıldız', 'Satış Danışmanı', '35000.00', '230000.00', '2021-08-15'),
(7, 1, 'Emre', 'Özdemir', 'Satış Danışmanı', '30000.00', '155000.00', '2023-06-20'),
(8, 1, 'Selin', 'Arslan', 'Satış Danışmanı', '32500.00', '175000.00', '2022-09-12'),
(9, 1, 'Burak', 'Doğan', 'Satış Danışmanı', '28500.00', '130000.00', '2024-02-14'),
(10, 1, 'Elif', 'Kılıç', 'Satış Danışmanı', '36000.00', '250000.00', '2021-03-30'),
(11, 1, 'Can', 'Aslan', 'Satış Danışmanı', '31000.00', '165000.00', '2023-04-18'),
(12, 1, 'Gamze', 'Çetin', 'Satış Danışmanı', '33500.00', '200000.00', '2022-07-22'),
(13, 1, 'Oğuz', 'Kara', 'Satış Danışmanı', '29500.00', '145000.00', '2023-12-01'),
(14, 1, 'Esra', 'Koç', 'Satış Danışmanı', '32000.00', '180000.00', '2022-10-10'),
(15, 1, 'Hakan', 'Kurt', 'Satış Danışmanı', '30500.00', '150000.00', '2023-08-05'),
(16, 1, 'Deniz', 'Özkan', 'Satış Danışmanı', '34500.00', '220000.00', '2021-12-15'),
(17, 1, 'Pınar', 'Şimşek', 'Satış Danışmanı', '31500.00', '170000.00', '2023-02-25'),
(18, 1, 'Cem', 'Polat', 'Satış Danışmanı', '28000.00', '125000.00', '2024-03-01'),
(19, 1, 'Merve', 'Korkmaz', 'Satış Danışmanı', '35500.00', '240000.00', '2021-06-18'),
(20, 1, 'Serkan', 'Bulut', 'Satış Danışmanı', '30000.00', '158000.00', '2023-09-09'),
(21, 2, 'Gökhan', 'Aydın', 'Satış Danışmanı', '26000.00', '110000.00', '2023-05-12'),
(22, 2, 'Büşra', 'Yavuz', 'Satış Danışmanı', '27500.00', '135000.00', '2022-08-20'),
(23, 2, 'Volkan', 'Yüksel', 'Satış Danışmanı', '25000.00', '95000.00', '2024-01-10'),
(24, 2, 'İrem', 'Güler', 'Satış Danışmanı', '28000.00', '150000.00', '2022-04-15'),
(25, 2, 'Tolga', 'Çakır', 'Satış Danışmanı', '25500.00', '105000.00', '2023-11-20'),
(26, 2, 'Seda', 'Erdoğan', 'Satış Danışmanı', '29000.00', '165000.00', '2021-09-05'),
(27, 2, 'Uğur', 'Tekin', 'Satış Danışmanı', '26500.00', '120000.00', '2023-02-28'),
(28, 2, 'Gizem', 'Avcı', 'Satış Danışmanı', '27000.00', '130000.00', '2022-12-12'),
(29, 2, 'Onur', 'Coşkun', 'Satış Danışmanı', '24500.00', '90000.00', '2024-03-15'),
(30, 2, 'Ece', 'Taş', 'Satış Danışmanı', '28500.00', '155000.00', '2021-11-30'),
(31, 2, 'Mert', 'Ünal', 'Satış Danışmanı', '25000.00', '100000.00', '2023-07-07'),
(32, 2, 'Hande', 'Aksoy', 'Satış Danışmanı', '29500.00', '170000.00', '2022-03-25'),
(33, 2, 'Kaan', 'Duman', 'Satış Danışmanı', '26000.00', '115000.00', '2023-10-10'),
(34, 2, 'Derya', 'Gürbüz', 'Satış Danışmanı', '27500.00', '140000.00', '2022-06-14'),
(35, 2, 'Sinan', 'Kaplan', 'Satış Danışmanı', '25500.00', '108000.00', '2023-01-20'),
(36, 2, 'Kübra', 'Sarı', 'Satış Danışmanı', '28000.00', '148000.00', '2022-01-18'),
(37, 2, 'Fatih', 'Bozkurt', 'Satış Danışmanı', '26500.00', '125000.00', '2023-04-05'),
(38, 2, 'Aslı', 'Keskin', 'Satış Danışmanı', '27000.00', '132000.00', '2022-10-30'),
(39, 2, 'Barış', 'Güneş', 'Satış Danışmanı', '24800.00', '92000.00', '2024-02-01'),
(40, 2, 'Tuğçe', 'Altun', 'Satış Danışmanı', '29200.00', '168000.00', '2021-07-22'),
(41, 3, 'Ceren', 'Akar', 'Satış Danışmanı', '25500.00', '115000.00', '2023-06-15'),
(42, 3, 'Arda', 'Uçar', 'Satış Danışmanı', '26500.00', '128000.00', '2022-09-01'),
(43, 3, 'Yasemin', 'Turan', 'Satış Danışmanı', '24500.00', '98000.00', '2024-01-25'),
(44, 3, 'Kerem', 'Kocaman', 'Satış Danışmanı', '27000.00', '138000.00', '2022-05-10'),
(45, 3, 'Ezgi', 'Sönmez', 'Satış Danışmanı', '25000.00', '105000.00', '2023-12-05'),
(46, 3, 'Okan', 'Yalçın', 'Satış Danışmanı', '28000.00', '155000.00', '2021-10-15'),
(47, 3, 'Melis', 'Karaca', 'Satış Danışmanı', '26000.00', '122000.00', '2023-03-20'),
(48, 3, 'Eren', 'Çetin', 'Satış Danışmanı', '27500.00', '145000.00', '2022-07-08'),
(49, 3, 'Nazlı', 'Aktaş', 'Satış Danışmanı', '24800.00', '100000.00', '2024-02-10'),
(50, 3, 'Levent', 'Şen', 'Satış Danışmanı', '28500.00', '160000.00', '2021-12-20'),
(51, 3, 'Beren', 'Kurt', 'Satış Danışmanı', '25500.00', '112000.00', '2023-08-30'),
(52, 3, 'Koray', 'Ateş', 'Satış Danışmanı', '26500.00', '130000.00', '2022-04-22'),
(53, 3, 'Damla', 'Işık', 'Satış Danışmanı', '24000.00', '95000.00', '2024-03-05'),
(54, 3, 'Metin', 'Ergin', 'Satış Danışmanı', '27200.00', '142000.00', '2022-11-15'),
(55, 3, 'Şule', 'Toprak', 'Satış Danışmanı', '25800.00', '118000.00', '2023-01-10'),
(56, 3, 'Tarık', 'Özer', 'Satış Danışmanı', '28200.00', '158000.00', '2022-02-28'),
(57, 3, 'Funda', 'Kaya', 'Satış Danışmanı', '26200.00', '125000.00', '2023-05-25'),
(58, 3, 'Haluk', 'Demir', 'Satış Danışmanı', '27800.00', '150000.00', '2022-09-18'),
(59, 3, 'Simge', 'Yılmaz', 'Satış Danışmanı', '24600.00', '97000.00', '2024-01-15'),
(60, 3, 'Cihan', 'Çelik', 'Satış Danışmanı', '28800.00', '165000.00', '2021-08-05'),
(61, 4, 'Yiğit', 'Can', 'Satış Danışmanı', '22500.00', '75000.00', '2023-09-01'),
(62, 4, 'Eylül', 'Su', 'Satış Danışmanı', '23000.00', '85000.00', '2022-10-15'),
(63, 4, 'Umut', 'Dağ', 'Satış Danışmanı', '22000.00', '68000.00', '2024-02-20'),
(64, 4, 'İpek', 'Gül', 'Satış Danışmanı', '23500.00', '92000.00', '2022-06-05'),
(65, 4, 'Sarp', 'Ekinci', 'Satış Danışmanı', '22200.00', '72000.00', '2023-11-10'),
(66, 4, 'Defne', 'Öz', 'Satış Danışmanı', '24000.00', '105000.00', '2021-12-01'),
(67, 4, 'Ege', 'Tunç', 'Satış Danışmanı', '22800.00', '82000.00', '2023-04-15'),
(68, 4, 'Nil', 'Soylu', 'Satış Danışmanı', '23200.00', '89000.00', '2022-08-25'),
(69, 4, 'Kuzey', 'Acar', 'Satış Danışmanı', '21800.00', '65000.00', '2024-03-10'),
(70, 4, 'Ada', 'Şimşek', 'Satış Danışmanı', '24500.00', '115000.00', '2021-09-20'),
(71, 4, 'Poyraz', 'Mutlu', 'Satış Danışmanı', '22600.00', '78000.00', '2023-07-30'),
(72, 4, 'Doğa', 'Er', 'Satış Danışmanı', '23400.00', '95000.00', '2022-05-12'),
(73, 4, 'Rüzgar', 'Baş', 'Satış Danışmanı', '22100.00', '69000.00', '2024-01-05'),
(74, 4, 'Maya', 'Koçak', 'Satış Danışmanı', '23800.00', '102000.00', '2022-03-18'),
(75, 4, 'Çınar', 'Duru', 'Satış Danışmanı', '22900.00', '86000.00', '2023-10-25'),
(76, 4, 'Lara', 'Genç', 'Satış Danışmanı', '23300.00', '94000.00', '2022-01-30'),
(77, 4, 'Atlas', 'Yener', 'Satış Danışmanı', '21900.00', '66000.00', '2024-02-15'),
(78, 4, 'Bora', 'Aral', 'Satış Danışmanı', '24200.00', '110000.00', '2021-11-05'),
(79, 4, 'Alya', 'Tezel', 'Satış Danışmanı', '22700.00', '80000.00', '2023-06-10'),
(80, 4, 'Pars', 'Ulu', 'Satış Danışmanı', '23600.00', '98000.00', '2022-07-01'),
(81, 5, 'Serap', 'Kandemir', 'Satış Danışmanı', '28000.00', '145000.00', '2023-05-20'),
(82, 5, 'Nihat', 'Erbil', 'Satış Danışmanı', '29000.00', '160000.00', '2022-09-15'),
(83, 5, 'Filiz', 'Gök', 'Satış Danışmanı', '27000.00', '125000.00', '2024-01-30'),
(84, 5, 'Taner', 'Bal', 'Satış Danışmanı', '29500.00', '175000.00', '2022-04-10'),
(85, 5, 'Banu', 'Sezer', 'Satış Danışmanı', '27500.00', '135000.00', '2023-11-05'),
(86, 5, 'İsmail', 'Akın', 'Satış Danışmanı', '30000.00', '190000.00', '2021-10-20'),
(87, 5, 'Gül', 'Esen', 'Satış Danışmanı', '28500.00', '155000.00', '2023-03-12'),
(88, 5, 'Erdem', 'Sarı', 'Satış Danışmanı', '29200.00', '168000.00', '2022-08-01'),
(89, 5, 'Hülya', 'Polat', 'Satış Danışmanı', '26800.00', '120000.00', '2024-02-25'),
(90, 5, 'Mesut', 'Çınar', 'Satış Danışmanı', '30500.00', '200000.00', '2021-12-05'),
(91, 5, 'Dilek', 'Tuncer', 'Satış Danışmanı', '28200.00', '148000.00', '2023-07-20'),
(92, 5, 'Orhan', 'Köse', 'Satış Danışmanı', '29400.00', '172000.00', '2022-05-30'),
(93, 5, 'Neşe', 'Ünver', 'Satış Danışmanı', '27300.00', '130000.00', '2024-01-15'),
(94, 5, 'Kenan', 'Aydın', 'Satış Danışmanı', '29800.00', '185000.00', '2022-02-10'),
(95, 5, 'Selma', 'Bakır', 'Satış Danışmanı', '28600.00', '158000.00', '2023-09-25'),
(96, 5, 'Cüneyt', 'Arı', 'Satış Danışmanı', '29100.00', '165000.00', '2022-01-20'),
(97, 5, 'Ebru', 'Saka', 'Satış Danışmanı', '26900.00', '122000.00', '2024-03-05'),
(98, 5, 'Tamer', 'Durmaz', 'Satış Danışmanı', '31000.00', '210000.00', '2021-08-15'),
(99, 5, 'Sevgi', 'Tuna', 'Satış Danışmanı', '28800.00', '162000.00', '2023-06-01'),
(100, 5, 'Yasin', 'Kartal', 'Satış Danışmanı', '29600.00', '178000.00', '2022-11-12');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `hr_monthly`
--

DROP TABLE IF EXISTS `hr_monthly`;
CREATE TABLE IF NOT EXISTS `hr_monthly` (
  `hr_id` bigint NOT NULL AUTO_INCREMENT,
  `store_id` int NOT NULL,
  `ym` char(7) NOT NULL,
  `staff_count` int NOT NULL DEFAULT '0',
  `fte` decimal(8,2) NOT NULL DEFAULT '0.00',
  `labor_hours` decimal(12,2) NOT NULL DEFAULT '0.00',
  `avg_wage` decimal(12,2) NOT NULL DEFAULT '0.00',
  `labor_cost` decimal(14,2) NOT NULL DEFAULT '0.00',
  `overtime_hours` decimal(12,2) NOT NULL DEFAULT '0.00',
  `turnover_rate` decimal(5,2) NOT NULL DEFAULT '0.00',
  `hires` int NOT NULL DEFAULT '0',
  `separations` int NOT NULL DEFAULT '0',
  `recruitment_cost` decimal(14,2) NOT NULL DEFAULT '0.00',
  `training_cost` decimal(14,2) NOT NULL DEFAULT '0.00',
  `absenteeism_rate` decimal(5,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`hr_id`),
  UNIQUE KEY `uq_hr_store_ym` (`store_id`,`ym`),
  KEY `idx_hr_ym` (`ym`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `market_factors_monthly`
--

DROP TABLE IF EXISTS `market_factors_monthly`;
CREATE TABLE IF NOT EXISTS `market_factors_monthly` (
  `market_id` bigint NOT NULL AUTO_INCREMENT,
  `store_id` int NOT NULL,
  `ym` char(7) NOT NULL,
  `rent_cost` decimal(14,2) NOT NULL DEFAULT '0.00',
  `competition_index` decimal(5,2) NOT NULL DEFAULT '0.00',
  `income_index` decimal(8,2) NOT NULL DEFAULT '0.00',
  `population` int NOT NULL DEFAULT '0',
  `footfall_index` decimal(8,2) NOT NULL DEFAULT '0.00',
  `accessibility_index` decimal(5,2) NOT NULL DEFAULT '0.00',
  `competitor_count` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`market_id`),
  UNIQUE KEY `uq_market_store_ym` (`store_id`,`ym`),
  KEY `idx_market_ym` (`ym`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `model_predictions`
--

DROP TABLE IF EXISTS `model_predictions`;
CREATE TABLE IF NOT EXISTS `model_predictions` (
  `prediction_id` bigint NOT NULL AUTO_INCREMENT,
  `store_id` int DEFAULT NULL,
  `for_ym` char(7) NOT NULL,
  `model_name` varchar(80) NOT NULL,
  `model_version` varchar(40) NOT NULL,
  `run_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `predicted_revenue` decimal(14,2) DEFAULT NULL,
  `predicted_profit` decimal(14,2) DEFAULT NULL,
  `predicted_traffic` int DEFAULT NULL,
  `risk_label` varchar(40) DEFAULT NULL,
  `risk_score` decimal(5,2) DEFAULT NULL,
  `cluster_label` varchar(60) DEFAULT NULL,
  `recommended_staff` int DEFAULT NULL,
  `expected_revenue_per_staff` decimal(14,2) DEFAULT NULL,
  `features_json` json DEFAULT NULL,
  `output_json` json DEFAULT NULL,
  PRIMARY KEY (`prediction_id`),
  KEY `idx_pred_for_ym` (`for_ym`),
  KEY `idx_pred_store` (`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `sales_monthly`
--

DROP TABLE IF EXISTS `sales_monthly`;
CREATE TABLE IF NOT EXISTS `sales_monthly` (
  `sales_id` bigint NOT NULL AUTO_INCREMENT,
  `store_id` int NOT NULL,
  `ym` char(7) NOT NULL,
  `gross_sales` decimal(14,2) NOT NULL DEFAULT '0.00',
  `net_sales` decimal(14,2) NOT NULL DEFAULT '0.00',
  `cogs` decimal(14,2) NOT NULL DEFAULT '0.00',
  `other_opex` decimal(14,2) NOT NULL DEFAULT '0.00',
  `gross_profit` decimal(14,2) NOT NULL DEFAULT '0.00',
  `net_profit` decimal(14,2) NOT NULL DEFAULT '0.00',
  `customer_traffic` int NOT NULL DEFAULT '0',
  `transactions` int NOT NULL DEFAULT '0',
  `avg_basket` decimal(10,2) NOT NULL DEFAULT '0.00',
  `online_share` decimal(5,2) NOT NULL DEFAULT '0.00',
  `online_orders` int NOT NULL DEFAULT '0',
  `instore_orders` int NOT NULL DEFAULT '0',
  `click_collect_orders` int NOT NULL DEFAULT '0',
  `marketing_spend` decimal(14,2) NOT NULL DEFAULT '0.00',
  `return_rate` decimal(5,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`sales_id`),
  UNIQUE KEY `uq_sales_store_ym` (`store_id`,`ym`),
  KEY `idx_sales_ym` (`ym`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `stores`
--

DROP TABLE IF EXISTS `stores`;
CREATE TABLE IF NOT EXISTS `stores` (
  `store_id` int NOT NULL AUTO_INCREMENT,
  `store_code` varchar(30) NOT NULL,
  `store_name` varchar(150) NOT NULL,
  `brand_name` varchar(120) DEFAULT NULL,
  `channel_type` enum('physical','online','omnichannel') NOT NULL DEFAULT 'physical',
  `city` varchar(80) NOT NULL,
  `district` varchar(80) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `lat` decimal(10,6) NOT NULL,
  `lng` decimal(10,6) NOT NULL,
  `open_date` date DEFAULT NULL,
  `close_date` date DEFAULT NULL,
  `status` enum('active','closed','planned') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`store_id`),
  UNIQUE KEY `store_code` (`store_code`),
  KEY `idx_city` (`city`),
  KEY `idx_channel` (`channel_type`),
  KEY `idx_latlng` (`lat`,`lng`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `stores`
--

INSERT INTO `stores` (`store_id`, `store_code`, `store_name`, `brand_name`, `channel_type`, `city`, `district`, `address`, `lat`, `lng`, `open_date`, `close_date`, `status`, `created_at`, `updated_at`) VALUES
(1, 'TR-35-001', 'Alsancak Şube', NULL, 'physical', 'İzmir', NULL, NULL, '38.438200', '27.141900', NULL, NULL, 'active', '2025-12-22 11:56:52', NULL),
(2, 'TR-35-002', 'Bornova AVM', NULL, 'physical', 'İzmir', NULL, NULL, '38.462200', '27.217000', NULL, NULL, 'active', '2025-12-22 11:56:52', NULL),
(3, 'TR-35-003', 'Karşıyaka Çarşı', NULL, 'physical', 'İzmir', NULL, NULL, '38.457800', '27.112400', NULL, NULL, 'active', '2025-12-22 11:56:52', NULL),
(4, 'TR-35-004', 'Buca Hub', NULL, 'physical', 'İzmir', NULL, NULL, '38.389500', '27.170600', NULL, NULL, 'active', '2025-12-22 11:56:52', NULL),
(5, 'TR-35-005', 'Balçova Marina', NULL, 'physical', 'İzmir', NULL, NULL, '38.390000', '27.060000', NULL, NULL, 'active', '2025-12-22 11:56:52', NULL);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `store_hr_monthly`
--

DROP TABLE IF EXISTS `store_hr_monthly`;
CREATE TABLE IF NOT EXISTS `store_hr_monthly` (
  `hr_id` int NOT NULL AUTO_INCREMENT,
  `store_id` int NOT NULL,
  `ym` char(7) NOT NULL,
  `staff_count` int NOT NULL DEFAULT '0',
  `turnover_rate` decimal(5,2) NOT NULL DEFAULT '0.00',
  `recruitment_cost` decimal(14,2) NOT NULL DEFAULT '0.00',
  `training_cost` decimal(14,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`hr_id`),
  KEY `fk_store_hr_relation` (`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `store_monthly_metrics`
--

DROP TABLE IF EXISTS `store_monthly_metrics`;
CREATE TABLE IF NOT EXISTS `store_monthly_metrics` (
  `metric_id` int NOT NULL AUTO_INCREMENT,
  `store_id` int NOT NULL,
  `ym` char(7) NOT NULL,
  `revenue` decimal(14,2) NOT NULL DEFAULT '0.00',
  `profit` decimal(14,2) NOT NULL DEFAULT '0.00',
  `customer_traffic` int NOT NULL DEFAULT '0',
  `avg_basket` decimal(10,2) NOT NULL DEFAULT '0.00',
  `online_share` decimal(5,2) NOT NULL DEFAULT '0.00',
  `rent_cost` decimal(14,2) NOT NULL DEFAULT '0.00',
  `other_cost` decimal(14,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`metric_id`),
  KEY `fk_metrics_store` (`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Görünüm yapısı durumu `vw_employee_performance`
-- (Asıl görünüm için aşağıya bakın)
--
DROP VIEW IF EXISTS `vw_employee_performance`;
CREATE TABLE IF NOT EXISTS `vw_employee_performance` (
`ciro_katkisi` decimal(10,2)
,`employee_id` bigint
,`full_name` varchar(101)
,`maliyet` decimal(10,2)
,`performans_durumu` varchar(15)
,`store_id` int
,`verimlilik_orani` decimal(13,2)
);

-- --------------------------------------------------------

--
-- Görünüm yapısı durumu `vw_store_monthly_kpi`
-- (Asıl görünüm için aşağıya bakın)
--
DROP VIEW IF EXISTS `vw_store_monthly_kpi`;
CREATE TABLE IF NOT EXISTS `vw_store_monthly_kpi` (
`avg_basket` decimal(10,2)
,`channel_type` enum('physical','online','omnichannel')
,`city` varchar(80)
,`competition_index` decimal(5,2)
,`customer_traffic` int
,`footfall_index` decimal(8,2)
,`fte` decimal(8,2)
,`income_index` decimal(8,2)
,`labor_cost` decimal(14,2)
,`labor_hours` decimal(12,2)
,`marketing_spend` decimal(14,2)
,`net_profit` decimal(14,2)
,`net_sales` decimal(14,2)
,`online_share` decimal(5,2)
,`profit_per_staff` decimal(15,2)
,`recruitment_cost` decimal(14,2)
,`rent_cost` decimal(14,2)
,`revenue_per_labor_hour` decimal(17,2)
,`revenue_per_staff` decimal(15,2)
,`staff_count` int
,`store_code` varchar(30)
,`store_id` int
,`store_name` varchar(150)
,`transactions` int
,`turnover_rate` decimal(5,2)
,`ym` char(7)
);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `whatif_scenarios`
--

DROP TABLE IF EXISTS `whatif_scenarios`;
CREATE TABLE IF NOT EXISTS `whatif_scenarios` (
  `scenario_id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `scenario_name` varchar(120) DEFAULT NULL,
  `created_by` varchar(80) DEFAULT NULL,
  `lat` decimal(10,6) NOT NULL,
  `lng` decimal(10,6) NOT NULL,
  `ym_target` char(7) NOT NULL,
  `rent_cost` decimal(14,2) NOT NULL DEFAULT '0.00',
  `expected_traffic` int NOT NULL DEFAULT '0',
  `avg_wage` decimal(12,2) NOT NULL DEFAULT '0.00',
  `staff_count` int NOT NULL DEFAULT '0',
  `online_share` decimal(5,2) NOT NULL DEFAULT '0.00',
  `competition_index` decimal(5,2) NOT NULL DEFAULT '0.00',
  `extra_features_json` json DEFAULT NULL,
  `predicted_revenue` decimal(14,2) DEFAULT NULL,
  `predicted_profit` decimal(14,2) DEFAULT NULL,
  `risk_label` varchar(40) DEFAULT NULL,
  `risk_score` decimal(5,2) DEFAULT NULL,
  `cluster_label` varchar(60) DEFAULT NULL,
  `recommended_staff` int DEFAULT NULL,
  `action_recommendation` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`scenario_id`),
  KEY `idx_scn_created_at` (`created_at`),
  KEY `idx_scn_target` (`ym_target`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Görünüm yapısı `vw_employee_performance`
--
DROP TABLE IF EXISTS `vw_employee_performance`;

DROP VIEW IF EXISTS `vw_employee_performance`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_employee_performance`  AS SELECT `e`.`employee_id` AS `employee_id`, `e`.`store_id` AS `store_id`, concat(`e`.`first_name`,' ',`e`.`last_name`) AS `full_name`, `e`.`salary` AS `maliyet`, `e`.`revenue_generated` AS `ciro_katkisi`, round((`e`.`revenue_generated` / `e`.`salary`),2) AS `verimlilik_orani`, (case when ((`e`.`revenue_generated` / `e`.`salary`) >= 6) then 'Yıldız Personel' when ((`e`.`revenue_generated` / `e`.`salary`) >= 4) then 'Verimli' else 'Geliştirilmeli' end) AS `performans_durumu` FROM `employees` AS `e` ORDER BY round((`e`.`revenue_generated` / `e`.`salary`),2) DESC  ;

-- --------------------------------------------------------

--
-- Görünüm yapısı `vw_store_monthly_kpi`
--
DROP TABLE IF EXISTS `vw_store_monthly_kpi`;

DROP VIEW IF EXISTS `vw_store_monthly_kpi`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_store_monthly_kpi`  AS SELECT `s`.`store_id` AS `store_id`, `s`.`store_code` AS `store_code`, `s`.`store_name` AS `store_name`, `s`.`city` AS `city`, `s`.`channel_type` AS `channel_type`, `sm`.`ym` AS `ym`, `sm`.`net_sales` AS `net_sales`, `sm`.`net_profit` AS `net_profit`, `sm`.`customer_traffic` AS `customer_traffic`, `sm`.`transactions` AS `transactions`, `sm`.`avg_basket` AS `avg_basket`, `sm`.`online_share` AS `online_share`, `sm`.`marketing_spend` AS `marketing_spend`, `hm`.`staff_count` AS `staff_count`, `hm`.`fte` AS `fte`, `hm`.`labor_hours` AS `labor_hours`, `hm`.`labor_cost` AS `labor_cost`, `hm`.`turnover_rate` AS `turnover_rate`, `hm`.`recruitment_cost` AS `recruitment_cost`, `mf`.`rent_cost` AS `rent_cost`, `mf`.`competition_index` AS `competition_index`, `mf`.`income_index` AS `income_index`, `mf`.`footfall_index` AS `footfall_index`, round((`sm`.`net_sales` / nullif(`hm`.`staff_count`,0)),2) AS `revenue_per_staff`, round((`sm`.`net_profit` / nullif(`hm`.`staff_count`,0)),2) AS `profit_per_staff`, round((`sm`.`net_sales` / nullif(`hm`.`labor_hours`,0)),2) AS `revenue_per_labor_hour` FROM (((`stores` `s` join `sales_monthly` `sm` on((`sm`.`store_id` = `s`.`store_id`))) left join `hr_monthly` `hm` on(((`hm`.`store_id` = `s`.`store_id`) and (`hm`.`ym` = `sm`.`ym`)))) left join `market_factors_monthly` `mf` on(((`mf`.`store_id` = `s`.`store_id`) and (`mf`.`ym` = `sm`.`ym`))))  ;

--
-- Dökümü yapılmış tablolar için kısıtlamalar
--

--
-- Tablo kısıtlamaları `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `fk_employee_store` FOREIGN KEY (`store_id`) REFERENCES `stores` (`store_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Tablo kısıtlamaları `hr_monthly`
--
ALTER TABLE `hr_monthly`
  ADD CONSTRAINT `fk_hr_store` FOREIGN KEY (`store_id`) REFERENCES `stores` (`store_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Tablo kısıtlamaları `market_factors_monthly`
--
ALTER TABLE `market_factors_monthly`
  ADD CONSTRAINT `fk_market_store` FOREIGN KEY (`store_id`) REFERENCES `stores` (`store_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Tablo kısıtlamaları `model_predictions`
--
ALTER TABLE `model_predictions`
  ADD CONSTRAINT `fk_pred_store` FOREIGN KEY (`store_id`) REFERENCES `stores` (`store_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Tablo kısıtlamaları `sales_monthly`
--
ALTER TABLE `sales_monthly`
  ADD CONSTRAINT `fk_sales_store` FOREIGN KEY (`store_id`) REFERENCES `stores` (`store_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Tablo kısıtlamaları `store_hr_monthly`
--
ALTER TABLE `store_hr_monthly`
  ADD CONSTRAINT `fk_store_hr_relation` FOREIGN KEY (`store_id`) REFERENCES `stores` (`store_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Tablo kısıtlamaları `store_monthly_metrics`
--
ALTER TABLE `store_monthly_metrics`
  ADD CONSTRAINT `fk_metrics_store` FOREIGN KEY (`store_id`) REFERENCES `stores` (`store_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
