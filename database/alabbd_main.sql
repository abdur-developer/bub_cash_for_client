-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jul 03, 2024 at 04:18 PM
-- Server version: 8.0.37-cll-lve
-- PHP Version: 8.1.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `alabbd_main`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int NOT NULL,
  `username` varchar(11) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(225) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`) VALUES
(1, 'alabbd', '$2y$10$.mtA9wZe9ZBodbafyLelr.ex/PFrJLUM4.ayPhmDYldyF.Lv44OKi');

-- --------------------------------------------------------

--
-- Table structure for table `buy_plans`
--

CREATE TABLE `buy_plans` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `plan_id` int NOT NULL,
  `amount` int NOT NULL,
  `create_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `buy_plans`
--

INSERT INTO `buy_plans` (`id`, `user_id`, `plan_id`, `amount`, `create_at`) VALUES
(7, 3, 4, 500, '2024-07-03 11:10:11');

-- --------------------------------------------------------

--
-- Table structure for table `comp_task`
--

CREATE TABLE `comp_task` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `task_id` int NOT NULL,
  `amount` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `deposit`
--

CREATE TABLE `deposit` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `trx_id` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `amount` int NOT NULL,
  `method` varchar(10) COLLATE utf8mb4_general_ci NOT NULL,
  `status` int NOT NULL DEFAULT '0' COMMENT '0=>pending, 1=>approve, 2=>reject',
  `time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `deposit`
--

INSERT INTO `deposit` (`id`, `user_id`, `trx_id`, `amount`, `method`, `status`, `time`) VALUES
(3, 3, 'Thafgtdt', 5000, 'bkash', 1, '2024-07-03 11:09:14');

-- --------------------------------------------------------

--
-- Table structure for table `method`
--

CREATE TABLE `method` (
  `id` int NOT NULL,
  `b_number` varchar(11) COLLATE utf8mb4_general_ci NOT NULL,
  `n_number` varchar(11) COLLATE utf8mb4_general_ci NOT NULL,
  `r_number` varchar(11) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `method`
--

INSERT INTO `method` (`id`, `b_number`, `n_number`, `r_number`) VALUES
(1, '01862648779', '01862648779', '01862648779');

-- --------------------------------------------------------

--
-- Table structure for table `plans`
--

CREATE TABLE `plans` (
  `id` int NOT NULL,
  `name` varchar(225) COLLATE utf8mb4_general_ci NOT NULL,
  `price` int NOT NULL,
  `daily_income` int NOT NULL,
  `daily_limit` int NOT NULL,
  `status` int NOT NULL DEFAULT '1' COMMENT '0=>pending, 1=>approved',
  `ref_level` int NOT NULL DEFAULT '0',
  `validity` int NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `plans`
--

INSERT INTO `plans` (`id`, `name`, `price`, `daily_income`, `daily_limit`, `status`, `ref_level`, `validity`, `created_at`) VALUES
(1, 'Gold', 300, 200, 3, 1, 0, 30, '2024-06-29 14:30:09'),
(4, 'A For Anamul', 500, 20, 2, 1, 0, 20, '2024-07-03 10:54:49');

-- --------------------------------------------------------

--
-- Table structure for table `refer`
--

CREATE TABLE `refer` (
  `id` int NOT NULL,
  `one` int NOT NULL,
  `two` int NOT NULL,
  `three` int NOT NULL,
  `four` int NOT NULL,
  `five` int NOT NULL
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
  `id` int NOT NULL,
  `link` varchar(225) COLLATE utf8mb4_general_ci NOT NULL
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
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `task_id` int NOT NULL,
  `amount` int NOT NULL,
  `status` int NOT NULL DEFAULT '1',
  `submit_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `system_set`
--

CREATE TABLE `system_set` (
  `id` int NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `base_link` varchar(225) COLLATE utf8mb4_general_ci NOT NULL,
  `logo` varchar(225) COLLATE utf8mb4_general_ci NOT NULL,
  `tg_channel` varchar(225) COLLATE utf8mb4_general_ci NOT NULL,
  `tg_group` varchar(225) COLLATE utf8mb4_general_ci NOT NULL,
  `tg_support` varchar(225) COLLATE utf8mb4_general_ci NOT NULL,
  `tg_ceo` varchar(225) COLLATE utf8mb4_general_ci NOT NULL,
  `register_bonus` int NOT NULL,
  `notice` text COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `system_set`
--

INSERT INTO `system_set` (`id`, `name`, `base_link`, `logo`, `tg_channel`, `tg_group`, `tg_support`, `tg_ceo`, `register_bonus`, `notice`) VALUES
(1, 'A Lab BD', 'https://t.me/a_Lab_BD', '../img/upload/A Lab BD.png', 'https://t.me/a_Lab_BD', 'https://t.me/a_Lab_BD', 'https://t.me/aforanamul', 'https://t.me/aforanamul', 50, 'আপনাদের যাদের ইনভেস্টমেন্ট সাইট লাগবে তারা (A Lab BD) এই চ্যানেল এর সাথে যোগাযোগ করুন!!!');

-- --------------------------------------------------------

--
-- Table structure for table `task`
--

CREATE TABLE `task` (
  `id` int NOT NULL,
  `time_s` int NOT NULL,
  `link` varchar(225) COLLATE utf8mb4_general_ci NOT NULL,
  `amount` int NOT NULL,
  `describtion` text COLLATE utf8mb4_general_ci NOT NULL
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
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `is_add` int NOT NULL DEFAULT '0',
  `amount` int NOT NULL DEFAULT '0',
  `massage` varchar(225) COLLATE utf8mb4_general_ci NOT NULL,
  `trx_id` varchar(10) COLLATE utf8mb4_general_ci NOT NULL,
  `time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transaction`
--

INSERT INTO `transaction` (`id`, `user_id`, `is_add`, `amount`, `massage`, `trx_id`, `time`) VALUES
(17, 3, 1, 20, 'Register Bonus', 'bq1TXxlwdg', '2024-07-03 10:35:14'),
(18, 3, 1, 5000, 'deposite', 'DTECl8Y0Tg', '2024-07-03 11:09:31'),
(19, 3, 0, 500, 'buy package', 'gNpPeUoJLA', '2024-07-03 11:10:11');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `plan_id` int NOT NULL DEFAULT '0',
  `ref_by` int UNSIGNED NOT NULL DEFAULT '0',
  `ref_code` int NOT NULL,
  `daily_limit` int NOT NULL DEFAULT '0',
  `name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `number` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `balance` int NOT NULL DEFAULT '0',
  `deposit` int NOT NULL DEFAULT '0',
  `withdraw` int NOT NULL DEFAULT '0',
  `total_refer` int NOT NULL DEFAULT '0',
  `buy_first_plan` int NOT NULL DEFAULT '0' COMMENT '0 => plan kine nai,\r\n1 => plan kinche',
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '0: banned, 1: active',
  `profile_complete` tinyint(1) NOT NULL DEFAULT '0',
  `ban_reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expire_date` datetime DEFAULT NULL,
  `remember_token` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `today_complete_task` int NOT NULL DEFAULT '0',
  `last_task_submit` timestamp NOT NULL DEFAULT '2020-12-31 19:07:22',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `plan_id`, `ref_by`, `ref_code`, `daily_limit`, `name`, `number`, `balance`, `deposit`, `withdraw`, `total_refer`, `buy_first_plan`, `password`, `status`, `profile_complete`, `ban_reason`, `expire_date`, `remember_token`, `today_complete_task`, `last_task_submit`, `created_at`) VALUES
(3, 0, 0, 87791211, 0, 'A For Anamul ', '01862648779', 4520, 5000, 0, 0, 1, '$2y$10$E/eIlMboD5HvOaeQSNUCieoSsqlFtpAilxTCn8HdPOMFP3hLBrOsu', 1, 0, NULL, NULL, NULL, 0, '2020-12-31 19:07:22', '2024-07-03 10:35:14');

-- --------------------------------------------------------

--
-- Table structure for table `withdraw`
--

CREATE TABLE `withdraw` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `number` varchar(11) COLLATE utf8mb4_general_ci NOT NULL,
  `amount` int NOT NULL,
  `status` int NOT NULL DEFAULT '0' COMMENT '0 => pending, 1 => approved, 2 => reject',
  `method` varchar(10) COLLATE utf8mb4_general_ci NOT NULL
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
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `buy_plans`
--
ALTER TABLE `buy_plans`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `comp_task`
--
ALTER TABLE `comp_task`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `deposit`
--
ALTER TABLE `deposit`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `plans`
--
ALTER TABLE `plans`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `refer`
--
ALTER TABLE `refer`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `slider`
--
ALTER TABLE `slider`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `submit_task`
--
ALTER TABLE `submit_task`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `task`
--
ALTER TABLE `task`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `transaction`
--
ALTER TABLE `transaction`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `withdraw`
--
ALTER TABLE `withdraw`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
