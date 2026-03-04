-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 04, 2026 at 10:48 PM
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
-- Database: `database_lab_inventory`
--

-- --------------------------------------------------------

--
-- Table structure for table `booking`
--

CREATE TABLE `booking` (
  `booking_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `components_id` int(10) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL,
  `status` enum('requested','approved','rejected','returned','return_pending','overdue') DEFAULT 'requested',
  `reason` varchar(255) DEFAULT NULL,
  `requested_date` datetime NOT NULL,
  `expected_return_date` datetime NOT NULL,
  `is_overdue` tinyint(1) NOT NULL DEFAULT 0,
  `actual_return_date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `booking`
--

INSERT INTO `booking` (`booking_id`, `user_id`, `components_id`, `quantity`, `status`, `reason`, `requested_date`, `expected_return_date`, `is_overdue`, `actual_return_date`) VALUES
(2, 1, 2, 1, 'approved', 'aaa', '2026-01-18 23:55:31', '2026-01-19 00:00:00', 0, NULL),
(3, 2, 1, 1, 'rejected', 'asdasd - asda | Rejection: sry', '2026-01-19 00:00:55', '2026-01-15 00:00:00', 0, NULL),
(4, 2, 3, 1, 'approved', 'hjjj - jjj', '2026-01-19 00:05:36', '2026-01-22 00:00:00', 0, NULL),
(5, 2, 3, 1, 'rejected', 'hhh | Rejection: sry', '2026-01-19 00:05:53', '2026-01-14 00:00:00', 0, NULL),
(6, 5, 3, 1, 'approved', 'aa', '2026-01-19 02:36:31', '2026-01-19 00:00:00', 0, NULL),
(7, 6, 3, 1, 'returned', 'aa', '2026-01-19 02:57:44', '2026-01-26 00:00:00', 0, NULL),
(8, 6, 3, 1, 'returned', 'ASAS', '2026-01-21 23:13:51', '2026-01-27 00:00:00', 0, NULL),
(9, 4, 5, 5, 'returned', 'aaa', '2026-01-21 23:49:11', '2026-01-22 00:00:00', 0, '2026-01-24 20:03:47'),
(10, 4, 3, 1, 'returned', 'bb - bb', '2026-01-22 00:10:10', '2026-01-23 00:00:00', 0, '2026-01-22 00:19:17'),
(11, 4, 2, 1, 'returned', 'aa', '2026-01-22 00:28:53', '2026-01-23 00:00:00', 0, '2026-01-24 20:05:04'),
(12, 4, 7, 5, 'returned', 'aa - aa', '2026-01-24 20:08:27', '2026-01-22 00:00:00', 0, '2026-01-24 20:08:52'),
(13, 1, 1, 2, 'returned', 'lab', '2026-01-24 21:15:33', '2026-01-25 00:00:00', 0, '2026-01-24 21:22:28'),
(14, 1, 1, 1, 'returned', 'lab', '2026-01-24 21:23:48', '2026-01-25 00:00:00', 0, '2026-01-24 21:24:41'),
(15, 1, 1, 1, 'approved', 'lan', '2026-01-24 21:26:32', '2026-01-25 00:00:00', 0, NULL),
(16, 4, 1, 1, 'approved', 'project', '2026-01-24 21:39:24', '2026-01-25 00:00:00', 0, NULL),
(17, 4, 1, 1, 'approved', 'lab', '2026-01-24 21:40:14', '2026-01-25 00:00:00', 0, NULL),
(18, 4, 1, 1, 'approved', 'lab', '2026-01-24 21:40:29', '2026-01-18 00:00:00', 0, NULL),
(19, 1, 1, 2, 'returned', 'lab', '2026-01-25 01:16:28', '2026-01-26 00:00:00', 0, '2026-01-25 01:17:02'),
(20, 1, 1, 1, 'approved', 'ecletronic - g', '2026-01-25 12:24:55', '2026-01-25 00:00:00', 0, NULL),
(21, 1, 1, 2, 'returned', 'lab', '2026-01-25 15:55:27', '2026-01-26 00:00:00', 0, '2026-01-25 15:56:00'),
(22, 1, 1, 1, 'returned', 'lab', '2026-01-25 16:07:33', '2026-01-27 00:00:00', 0, '2026-01-25 16:08:11');

-- --------------------------------------------------------

--
-- Table structure for table `components`
--

CREATE TABLE `components` (
  `components_id` int(10) UNSIGNED NOT NULL,
  `component_name` varchar(100) NOT NULL,
  `component_code` varchar(50) NOT NULL,
  `category` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `images` varchar(255) DEFAULT NULL,
  `total_quantity` int(11) DEFAULT NULL,
  `available_quantity` int(11) DEFAULT NULL,
  `damaged_quantity` int(11) DEFAULT NULL,
  `under_maintenance_quantity` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `components`
--

INSERT INTO `components` (`components_id`, `component_name`, `component_code`, `category`, `description`, `status`, `images`, `total_quantity`, `available_quantity`, `damaged_quantity`, `under_maintenance_quantity`) VALUES
(1, 'esp32', '7', 'Microcontroller', 'The ESP32 is a series of low-cost, low-power system-on-chip microcontrollers with integrated Wi-Fi and dual-mode Bluetooth. Developed by Espressif Systems, the ESP32 series is a successor to the ESP8266 microcontroller and offers a range of features and c', 'active', 'component-1769267686473-112489708.jpg', 21, 16, NULL, NULL),
(2, 'uno', '02', 'Microcontroller', NULL, 'active', '', 50, 49, 0, 0),
(3, 'Resistance', '05', 'Passive Component', NULL, 'active', '', 100, 98, 0, 0),
(5, 'esp323', '8', 'Microcontroller', NULL, 'active', '?PNG\r\n\Z\n\0\0\0\rIHDR\0\0\0\0\"\0\0\0??q?\0\0\0	pHYs\0\0\0\0\0??\0\0\0?PLTEGpLB;8LGD+%#??????5/,?????????YSP??????\Zf`\\qkh\0\0???zvsȽ?	????????ı????}??⡕???¿????????????h??ngM7??9˥8?|l?؊շ???Y?mL?֥?\0\0\0\ntRNS\0???????0a????\0\0 \0IDATx??]k??8?$#_?x???t??/?????dg', 20, 20, 0, 0),
(7, 'aa', '9', 'Sensor', NULL, 'active', 'component-1769263113382-503109269.png', 20, 20, 0, 0),
(8, 'adjb', 'bkgfhj', 'Microcontroller', NULL, 'active', '', 1, 1, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `damage_reports`
--

CREATE TABLE `damage_reports` (
  `damage_report_id` int(10) UNSIGNED NOT NULL,
  `components_id` int(10) UNSIGNED NOT NULL,
  `booking_id` int(10) UNSIGNED NOT NULL,
  `reported_by_user_id` int(10) UNSIGNED NOT NULL,
  `damage_type` varchar(50) NOT NULL,
  `severity` enum('low','medium','high') NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `damage_date` datetime NOT NULL,
  `reported_date` datetime NOT NULL,
  `is_verified` tinyint(1) NOT NULL DEFAULT 0,
  `verified_by_user_id` int(10) UNSIGNED DEFAULT NULL,
  `verification_date` datetime DEFAULT NULL,
  `replacement_required` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `penalties`
--

CREATE TABLE `penalties` (
  `penalty_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `booking_id` int(10) UNSIGNED NOT NULL,
  `damage_report_id` int(10) UNSIGNED DEFAULT NULL,
  `penalty_type` enum('overdue','damage','lost','other') NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `status` enum('pending','paid','waived') NOT NULL DEFAULT 'pending',
  `due_date` datetime DEFAULT NULL,
  `paid_date` datetime DEFAULT NULL,
  `notes` varchar(255) DEFAULT NULL,
  `penalty_date` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `penalties`
--

INSERT INTO `penalties` (`penalty_id`, `user_id`, `booking_id`, `damage_report_id`, `penalty_type`, `amount`, `status`, `due_date`, `paid_date`, `notes`, `penalty_date`) VALUES
(1, 4, 2, NULL, 'damage', 10.00, 'paid', '2026-01-26 00:00:00', '2026-01-19 02:54:11', 'as', '2026-01-19 02:49:03'),
(2, 4, 8, NULL, 'damage', 20.00, 'pending', '2026-01-22 00:00:00', NULL, 'lll', '2026-01-21 23:55:39'),
(3, 1, 14, NULL, 'damage', 100.00, 'paid', '2026-01-31 00:00:00', '2026-01-24 21:27:25', NULL, '2026-01-24 21:25:39'),
(4, 1, 19, NULL, 'damage', 1000.00, 'paid', '2026-01-31 00:00:00', '2026-01-25 01:18:22', NULL, '2026-01-25 01:17:46'),
(5, 1, 21, NULL, 'damage', 1000.00, 'paid', '2026-02-01 00:00:00', '2026-01-25 15:57:06', NULL, '2026-01-25 15:56:41');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `id` varchar(20) NOT NULL,
  `role` enum('student','admin') NOT NULL,
  `department` varchar(50) DEFAULT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `total_penalties` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `email`, `password_hash`, `full_name`, `id`, `role`, `department`, `phone_number`, `total_penalties`) VALUES
(1, '123@gmail.com', '1234', 'mabrur', '101', 'student', 'CSE', '1234', 0.00),
(2, '1234@gmail.com', '123', 'qwe', '102', 'admin', NULL, NULL, NULL),
(4, 'user1@gmail.com', '1234', 'Alice', '104', 'student', 'CSE', '12345', 20.00),
(5, 'user2@gmail.com', '1234', 'Bob', '105', 'student', 'CSE', '1234', 20.00),
(6, 'admin@gmail.com', '123456', 'mabrur', '2', 'admin', 'EEE', '1234', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `waitlist`
--

CREATE TABLE `waitlist` (
  `waitlist_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `components_id` int(10) UNSIGNED NOT NULL,
  `requested_quantity` int(11) NOT NULL,
  `status` enum('waiting','notified','cancelled') NOT NULL DEFAULT 'waiting',
  `requested_date` datetime NOT NULL,
  `notification_sent_date` datetime DEFAULT NULL,
  `estimated_availability_date` datetime NOT NULL,
  `notes` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `booking`
--
ALTER TABLE `booking`
  ADD PRIMARY KEY (`booking_id`),
  ADD KEY `fk_booking_user` (`user_id`),
  ADD KEY `fk_booking_component` (`components_id`);

--
-- Indexes for table `components`
--
ALTER TABLE `components`
  ADD PRIMARY KEY (`components_id`),
  ADD UNIQUE KEY `component_code` (`component_code`);

--
-- Indexes for table `damage_reports`
--
ALTER TABLE `damage_reports`
  ADD PRIMARY KEY (`damage_report_id`),
  ADD KEY `fk_damage_component` (`components_id`),
  ADD KEY `fk_damage_booking` (`booking_id`),
  ADD KEY `fk_damage_reported_by` (`reported_by_user_id`),
  ADD KEY `fk_damage_verified_by` (`verified_by_user_id`);

--
-- Indexes for table `penalties`
--
ALTER TABLE `penalties`
  ADD PRIMARY KEY (`penalty_id`),
  ADD KEY `fk_penalty_user` (`user_id`),
  ADD KEY `fk_penalty_booking` (`booking_id`),
  ADD KEY `fk_penalty_damage` (`damage_report_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `student_id` (`id`),
  ADD UNIQUE KEY `id` (`id`);

--
-- Indexes for table `waitlist`
--
ALTER TABLE `waitlist`
  ADD PRIMARY KEY (`waitlist_id`),
  ADD KEY `fk_waitlist_user` (`user_id`),
  ADD KEY `fk_waitlist_component` (`components_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `booking`
--
ALTER TABLE `booking`
  MODIFY `booking_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `components`
--
ALTER TABLE `components`
  MODIFY `components_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `damage_reports`
--
ALTER TABLE `damage_reports`
  MODIFY `damage_report_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `penalties`
--
ALTER TABLE `penalties`
  MODIFY `penalty_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `waitlist`
--
ALTER TABLE `waitlist`
  MODIFY `waitlist_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `booking`
--
ALTER TABLE `booking`
  ADD CONSTRAINT `fk_booking_component` FOREIGN KEY (`components_id`) REFERENCES `components` (`components_id`),
  ADD CONSTRAINT `fk_booking_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `damage_reports`
--
ALTER TABLE `damage_reports`
  ADD CONSTRAINT `fk_damage_booking` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`booking_id`),
  ADD CONSTRAINT `fk_damage_component` FOREIGN KEY (`components_id`) REFERENCES `components` (`components_id`),
  ADD CONSTRAINT `fk_damage_reported_by` FOREIGN KEY (`reported_by_user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `fk_damage_verified_by` FOREIGN KEY (`verified_by_user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `penalties`
--
ALTER TABLE `penalties`
  ADD CONSTRAINT `fk_penalty_booking` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`booking_id`),
  ADD CONSTRAINT `fk_penalty_damage` FOREIGN KEY (`damage_report_id`) REFERENCES `damage_reports` (`damage_report_id`),
  ADD CONSTRAINT `fk_penalty_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `waitlist`
--
ALTER TABLE `waitlist`
  ADD CONSTRAINT `fk_waitlist_component` FOREIGN KEY (`components_id`) REFERENCES `components` (`components_id`),
  ADD CONSTRAINT `fk_waitlist_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
