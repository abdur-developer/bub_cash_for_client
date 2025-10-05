-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 03, 2024 at 11:24 AM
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
-- Database: `tbearn`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(1) NOT NULL,
  `username` varchar(11) NOT NULL,
  `password` varchar(225) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`) VALUES
(1, 'abdurrahman', '$2y$10$DovzLhjA9jrLtJcR/Yg9FuFhkRfbNagWl.wEHPaLUMbTR2LtQhaUm');

-- --------------------------------------------------------

--
-- Table structure for table `buy_plans`
--

CREATE TABLE `buy_plans` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `plan_id` int(11) NOT NULL,
  `amount` int(5) NOT NULL,
  `create_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `comp_task`
--

CREATE TABLE `comp_task` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `task_id` int(11) NOT NULL,
  `amount` int(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `deposit`
--

CREATE TABLE `deposit` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `trx_id` varchar(20) NOT NULL,
  `amount` int(5) NOT NULL,
  `method` varchar(10) NOT NULL,
  `status` int(1) NOT NULL DEFAULT 0 COMMENT '0=>pending, 1=>approve, 2=>reject',
  `time` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `method`
--

CREATE TABLE `method` (
  `id` int(1) NOT NULL,
  `b_number` varchar(11) NOT NULL,
  `n_number` varchar(11) NOT NULL,
  `r_number` varchar(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `method`
--

INSERT INTO `method` (`id`, `b_number`, `n_number`, `r_number`) VALUES
(1, '01709409266', '01709409266', '01709409266');

-- --------------------------------------------------------

--
-- Table structure for table `plans`
--

CREATE TABLE `plans` (
  `id` int(11) NOT NULL,
  `name` varchar(225) NOT NULL,
  `price` int(5) NOT NULL,
  `daily_income` int(10) NOT NULL,
  `daily_limit` int(3) NOT NULL,
  `status` int(1) NOT NULL DEFAULT 1 COMMENT '0=>pending, 1=>approved',
  `ref_level` int(2) NOT NULL DEFAULT 0,
  `validity` int(3) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `plans`
--

INSERT INTO `plans` (`id`, `name`, `price`, `daily_income`, `daily_limit`, `status`, `ref_level`, `validity`, `created_at`) VALUES
(1, 'Gold', 300, 200, 3, 1, 0, 30, '2024-06-29 14:30:09');

-- --------------------------------------------------------

--
-- Table structure for table `refer`
--

CREATE TABLE `refer` (
  `id` int(1) NOT NULL,
  `one` int(2) NOT NULL,
  `two` int(2) NOT NULL,
  `three` int(2) NOT NULL,
  `four` int(2) NOT NULL,
  `five` int(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `refer`
--

INSERT INTO `refer` (`id`, `one`, `two`, `three`, `four`, `five`) VALUES
(1, 50, 7, 5, 3, 1);

-- --------------------------------------------------------

--
-- Table structure for table `slider`
--

CREATE TABLE `slider` (
  `id` int(2) NOT NULL,
  `link` varchar(225) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `slider`
--

INSERT INTO `slider` (`id`, `link`) VALUES
(1, 'img/upload/ban1.webp'),
(2, 'img/upload/firebase database rouls.jpg'),
(3, 'img/upload/ban2.webp');

-- --------------------------------------------------------

--
-- Table structure for table `submit_task`
--

CREATE TABLE `submit_task` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `task_id` int(11) NOT NULL,
  `amount` int(5) NOT NULL,
  `status` int(11) NOT NULL DEFAULT 1,
  `submit_time` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `system_set`
--

CREATE TABLE `system_set` (
  `id` int(1) NOT NULL,
  `name` varchar(100) NOT NULL,
  `base_link` varchar(225) NOT NULL,
  `logo` varchar(225) NOT NULL,
  `tg_channel` varchar(225) NOT NULL,
  `tg_group` varchar(225) NOT NULL,
  `tg_support` varchar(225) NOT NULL,
  `tg_ceo` varchar(225) NOT NULL,
  `register_bonus` int(5) NOT NULL,
  `notice` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `system_set`
--

INSERT INTO `system_set` (`id`, `name`, `base_link`, `logo`, `tg_channel`, `tg_group`, `tg_support`, `tg_ceo`, `register_bonus`, `notice`) VALUES
(1, 'TB Earn', 'http://localhost/tbearn/', '../img/upload/bg.jpeg', 'http://localhost/tbearn/', 'http://localhost/tbearn/', 'http://localhost/tbearn/', 'http://localhost/tbearn/', 20, 'Lorem, ipsum dolor sit amet consectetur adipisicing elit. Nemo perferendis ducimus ab amet, illo a facilis fugit eaque officiis vero quod, voluptas commodi itaque tempore molestiae nam alias! Non cum vel corrupti veritatis rerum nulla possimus, in dignissimos vitae aut voluptatibus consequuntur veniam quasi facere, quae hic blanditiis ullam asperiores?');

-- --------------------------------------------------------

--
-- Table structure for table `task`
--

CREATE TABLE `task` (
  `id` int(11) NOT NULL,
  `time_s` int(3) NOT NULL,
  `link` varchar(225) NOT NULL,
  `amount` int(3) NOT NULL,
  `describtion` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `task`
--

INSERT INTO `task` (`id`, `time_s`, `link`, `amount`, `describtion`) VALUES
(1, 7, 'https://facebook.com/', 100, 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Doloribus temporibus labore aperiam accusamus molestiae. Laboriosam, veniam ipsum! Quod tempore molestias vitae recusandae accusantium vel consequuntur animi, excepturi, porro hic soluta rem delectus tempora eveniet quaerat praesentium fugit dolorum, dignissimos dicta cumque qui? Necessitatibus sapiente at incidunt laborum assumenda. Excepturi, explicabo.');

-- --------------------------------------------------------

--
-- Table structure for table `transaction`
--

CREATE TABLE `transaction` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `is_add` int(1) NOT NULL DEFAULT 0,
  `amount` int(5) NOT NULL DEFAULT 0,
  `massage` varchar(225) NOT NULL,
  `trx_id` varchar(10) NOT NULL,
  `time` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `plan_id` int(11) NOT NULL DEFAULT 0,
  `ref_by` int(8) UNSIGNED NOT NULL DEFAULT 0,
  `ref_code` int(8) NOT NULL,
  `daily_limit` int(11) NOT NULL DEFAULT 0,
  `name` varchar(50) DEFAULT NULL,
  `number` varchar(40) DEFAULT NULL,
  `balance` int(10) NOT NULL DEFAULT 0,
  `deposit` int(10) NOT NULL DEFAULT 0,
  `withdraw` int(10) NOT NULL DEFAULT 0,
  `total_refer` int(5) NOT NULL DEFAULT 0,
  `buy_first_plan` int(1) NOT NULL DEFAULT 0 COMMENT '0 => plan kine nai,\r\n1 => plan kinche',
  `password` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '0: banned, 1: active',
  `profile_complete` tinyint(1) NOT NULL DEFAULT 0,
  `ban_reason` varchar(255) DEFAULT NULL,
  `expire_date` datetime DEFAULT NULL,
  `remember_token` varchar(255) DEFAULT NULL,
  `today_complete_task` int(5) NOT NULL DEFAULT 0,
  `last_task_submit` timestamp NOT NULL DEFAULT '2020-12-31 19:07:22',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `withdraw`
--

CREATE TABLE `withdraw` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `number` varchar(11) NOT NULL,
  `amount` int(5) NOT NULL,
  `status` int(1) NOT NULL DEFAULT 0 COMMENT '0 => pending, 1 => approved, 2 => reject',
  `method` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `buy_plans`
--
ALTER TABLE `buy_plans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `comp_task`
--
ALTER TABLE `comp_task`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `deposit`
--
ALTER TABLE `deposit`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `method`
--
ALTER TABLE `method`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `plans`
--
ALTER TABLE `plans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `refer`
--
ALTER TABLE `refer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `slider`
--
ALTER TABLE `slider`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `submit_task`
--
ALTER TABLE `submit_task`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `system_set`
--
ALTER TABLE `system_set`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `task`
--
ALTER TABLE `task`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transaction`
--
ALTER TABLE `transaction`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `withdraw`
--
ALTER TABLE `withdraw`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(1) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `buy_plans`
--
ALTER TABLE `buy_plans`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `comp_task`
--
ALTER TABLE `comp_task`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `deposit`
--
ALTER TABLE `deposit`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `plans`
--
ALTER TABLE `plans`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `refer`
--
ALTER TABLE `refer`
  MODIFY `id` int(1) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `slider`
--
ALTER TABLE `slider`
  MODIFY `id` int(2) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `submit_task`
--
ALTER TABLE `submit_task`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `task`
--
ALTER TABLE `task`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `transaction`
--
ALTER TABLE `transaction`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `withdraw`
--
ALTER TABLE `withdraw`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
