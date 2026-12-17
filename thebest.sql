-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 17, 2026 at 04:06 AM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `thebest`
--

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `id` int(10) UNSIGNED NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `attendance_date` date NOT NULL,
  `status` enum('present','absent') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`id`, `student_id`, `attendance_date`, `status`) VALUES
(1, 2, '2026-10-07', 'present'),
(2, 1, '2026-10-07', 'present');

-- --------------------------------------------------------

--
-- Table structure for table `classes`
--

CREATE TABLE `classes` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `classes`
--

INSERT INTO `classes` (`id`, `name`, `created_at`) VALUES
(1, '1', '2026-11-19 12:41:02'),
(2, '2', '2026-11-19 12:42:33'),
(3, 'class 3', '2026-11-20 01:24:06'),
(4, 'class 10', '2026-11-26 22:30:22'),
(5, '10', '2026-11-27 10:52:38');

-- --------------------------------------------------------

--
-- Table structure for table `fee_payments`
--

CREATE TABLE `fee_payments` (
  `id` int(10) UNSIGNED NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `fee_month` char(7) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `paid_on` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fee_payments`
--

INSERT INTO `fee_payments` (`id`, `student_id`, `fee_month`, `amount`, `paid_on`) VALUES
(1, 2, '2026-11', 500.00, '2026-11-19'),
(2, 1, '2026-11', 5000.00, '2026-11-19'),
(3, 3, '2026-11', 5000.00, '2026-11-20'),
(4, 4, '2026-11', 5000.00, '2026-11-20'),
(5, 3, '2026-12', 5000.00, '2026-11-20'),
(6, 4, '2026-12', 5000.00, '2026-11-20'),
(7, 1, '2026-12', 5000.00, '2026-11-20'),
(8, 6, '2026-12', 5000.00, '2026-11-20'),
(9, 2, '2026-12', 500.00, '2026-11-20'),
(10, 6, '2026-10', 5000.00, '2026-11-20'),
(14, 9, '2026-11', 5000.00, '2026-11-27'),
(15, 8, '2026-11', 10000.00, '2026-11-27');

-- --------------------------------------------------------

--
-- Table structure for table `fee_payment_transactions`
--

CREATE TABLE `fee_payment_transactions` (
  `id` int(10) UNSIGNED NOT NULL,
  `payment_id` int(10) UNSIGNED NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `fee_month` char(7) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `paid_on` date NOT NULL,
  `note` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fee_payment_transactions`
--

INSERT INTO `fee_payment_transactions` (`id`, `payment_id`, `student_id`, `fee_month`, `amount`, `paid_on`, `note`, `created_at`) VALUES
(4, 14, 9, '2026-11', 5000.00, '2026-11-27', '', '2026-11-27 10:58:31'),
(5, 15, 8, '2026-11', 10000.00, '2026-11-27', 'bank', '2026-11-27 10:59:28');

-- --------------------------------------------------------

--
-- Table structure for table `fee_settings`
--

CREATE TABLE `fee_settings` (
  `id` tinyint(3) UNSIGNED NOT NULL,
  `due_day` tinyint(3) UNSIGNED NOT NULL DEFAULT 10,
  `late_fee_per_day` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fee_settings`
--

INSERT INTO `fee_settings` (`id`, `due_day`, `late_fee_per_day`) VALUES
(1, 11, 100.00);

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` int(10) UNSIGNED NOT NULL,
  `class_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `roll_number` varchar(50) NOT NULL,
  `parent_phone` varchar(20) DEFAULT NULL,
  `monthly_fee` decimal(10,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `class_id`, `name`, `roll_number`, `parent_phone`, `monthly_fee`, `created_at`) VALUES
(1, 1, 'zax', '00001', NULL, 5000.00, '2026-11-19 12:42:09'),
(2, 2, 'zai', '0002', NULL, 500.00, '2026-11-19 12:42:55'),
(3, 3, 'moiz', '0003', NULL, 5000.00, '2026-11-20 01:25:27'),
(4, 3, 'zain', '0004', NULL, 5000.00, '2026-11-20 01:35:05'),
(6, 3, 'anas', '789', '+923432504974', 5000.00, '2026-11-20 01:55:27'),
(7, 3, 'faizan khan', '999', '+923002609689', 5000.00, '2026-11-23 02:21:11'),
(8, 4, 'umer zubair', '898', '+9234567898', 10000.00, '2026-11-26 22:31:26'),
(9, 4, 'anas azeem', '5252', '', 5000.00, '2026-11-26 22:35:55'),
(10, 4, 'jahanzaib', '8888', '', 12000.00, '2026-11-26 22:36:30'),
(11, 2, 'sa,kh haha', '8877', '', 7800.00, '2026-11-26 22:37:21');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password_hash`, `created_at`) VALUES
(2, 'Anas66', 'anasharry60@gmail.com', '$2y$10$8yJzYrG717b3CW333yHJwO69h.6T.7.krb02amnygL78pj9jD3Auu', '2026-12-17 02:40:19');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_student_attendance` (`student_id`,`attendance_date`);

--
-- Indexes for table `classes`
--
ALTER TABLE `classes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `fee_payments`
--
ALTER TABLE `fee_payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_student_fee_month` (`student_id`,`fee_month`);

--
-- Indexes for table `fee_payment_transactions`
--
ALTER TABLE `fee_payment_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_fee_transaction_payment` (`payment_id`),
  ADD KEY `fk_fee_transaction_student` (`student_id`);

--
-- Indexes for table `fee_settings`
--
ALTER TABLE `fee_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roll_number` (`roll_number`),
  ADD KEY `fk_students_class` (`class_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `classes`
--
ALTER TABLE `classes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `fee_payments`
--
ALTER TABLE `fee_payments`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `fee_payment_transactions`
--
ALTER TABLE `fee_payment_transactions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `attendance`
--
ALTER TABLE `attendance`
  ADD CONSTRAINT `fk_attendance_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `fee_payments`
--
ALTER TABLE `fee_payments`
  ADD CONSTRAINT `fk_fee_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `fee_payment_transactions`
--
ALTER TABLE `fee_payment_transactions`
  ADD CONSTRAINT `fk_fee_transaction_payment` FOREIGN KEY (`payment_id`) REFERENCES `fee_payments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_fee_transaction_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `students`
--
ALTER TABLE `students`
  ADD CONSTRAINT `fk_students_class` FOREIGN KEY (`class_id`) REFERENCES `classes` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
