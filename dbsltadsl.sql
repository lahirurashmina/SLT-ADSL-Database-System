-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 19, 2025 at 10:53 PM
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
-- Database: `dbsltadsl`
--

-- --------------------------------------------------------

--
-- Table structure for table `bill`
--

CREATE TABLE `bill` (
  `bill_id` varchar(50) NOT NULL,
  `customer_id` varchar(20) NOT NULL,
  `bill_date` date NOT NULL,
  `billing_period_start` date NOT NULL,
  `billing_period_end` date NOT NULL,
  `previous_balance` decimal(10,2) DEFAULT NULL,
  `total_charges` decimal(10,2) NOT NULL,
  `outstanding_balance` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bill`
--

INSERT INTO `bill` (`bill_id`, `customer_id`, `bill_date`, `billing_period_start`, `billing_period_end`, `previous_balance`, `total_charges`, `outstanding_balance`) VALUES
('0123456789X-0246', '0123456789X', '2022-12-23', '2022-11-01', '2022-11-30', 7736.02, 1807.60, 7543.62);

-- --------------------------------------------------------

--
-- Table structure for table `bill_services`
--

CREATE TABLE `bill_services` (
  `bill_id` varchar(50) NOT NULL,
  `service_name` varchar(200) NOT NULL,
  `charge_amount` decimal(10,2) NOT NULL,
  `service_period_start` date DEFAULT NULL,
  `service_period_end` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bill_services`
--

INSERT INTO `bill_services` (`bill_id`, `service_name`, `charge_amount`, `service_period_start`, `service_period_end`) VALUES
('0123456789X-0246', 'Megaline Home Double Play BB with My Phone [Rental]', 250.00, NULL, NULL),
('0123456789X-0246', 'Double VAS Bundle Charge Free [Rental]', 100.00, NULL, NULL),
('0123456789X-0246', 'Telehealth Bronze [Rental]', 100.00, '2022-11-18', '2022-12-17'),
('0123456789X-0246', 'Domestic Voice Usage', 2.70, NULL, NULL),
('0123456789X-0246', 'SLT BroadBand Service Web Starter', 696.67, '2022-11-01', '2022-11-22'),
('0123456789X-0246', 'SLT BroadBand Service Web Starter [Rental]', 221.67, '2022-11-24', '2022-11-30'),
('0123456789X-0246', 'Meet Lite 30 GB [One Time]', 195.00, '2022-11-17', '2022-11-17');

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `customer_id` varchar(20) NOT NULL,
  `customer_name` varchar(100) NOT NULL,
  `address` varchar(100) DEFAULT NULL,
  `postal_code` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`customer_id`, `customer_name`, `address`, `postal_code`) VALUES
('0123456789X', 'Mr P Ranjith', 'No 123 B, Max Watta, Boralukada, Baddegama', '80200');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `service_name` varchar(200) NOT NULL,
  `charge_type` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`service_name`, `charge_type`) VALUES
('Domestic Voice Usage', 'Usage'),
('Double VAS Bundle Charge Free [Rental]', 'Rental'),
('Meet Lite 30 GB [One Time]', 'One Time'),
('Megaline Home Double Play BB with My Phone [Rental]', 'Rental'),
('SLT BroadBand Service Web Starter', 'Rental'),
('SLT BroadBand Service Web Starter [Rental]', 'Rental'),
('Telehealth Bronze [Rental]', 'Rental');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bill`
--
ALTER TABLE `bill`
  ADD PRIMARY KEY (`bill_id`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Indexes for table `bill_services`
--
ALTER TABLE `bill_services`
  ADD KEY `bill_id` (`bill_id`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`customer_id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`service_name`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bill`
--
ALTER TABLE `bill`
  ADD CONSTRAINT `bill_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`);

--
-- Constraints for table `bill_services`
--
ALTER TABLE `bill_services`
  ADD CONSTRAINT `bill_services_ibfk_1` FOREIGN KEY (`bill_id`) REFERENCES `bill` (`bill_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
