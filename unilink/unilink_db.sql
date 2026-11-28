CREATE DATABASE IF NOT EXISTS unilink_db
CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE unilink_db;

-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 28, 2026 at 09:22 PM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.4.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `unilink_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `groups_table`
--

CREATE TABLE `groups_table` (
  `id` int(11) NOT NULL,
  `university` varchar(150) NOT NULL,
  `college` varchar(150) DEFAULT '',
  `level` varchar(50) DEFAULT '',
  `group_name` varchar(150) NOT NULL,
  `course_code` varchar(80) NOT NULL,
  `leader_name` varchar(150) NOT NULL,
  `meeting_time` varchar(150) DEFAULT '',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `invite_link` varchar(500) NOT NULL DEFAULT '',
  `owner_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `groups_table`
--

INSERT INTO `groups_table` (`id`, `university`, `college`, `level`, `group_name`, `course_code`, `leader_name`, `meeting_time`, `created_at`, `invite_link`, `owner_id`) VALUES
(1, 'جامعة الأمير سطام بن عبدالعزيز', 'كلية الهندسة وعلوم الحاسب', '8', 'برمجة ويب', 'WOW11', 'جنان', 'الاثنين 9 مساء', '2026-11-28 18:43:41', 'https://chat.whatsapp.com/UniLinkTestGroup12345', 1),
(2, 'جامعة الأمير سطام بن عبدالعزيز', 'كلية الهندسة وعلوم الحاسب', '1', 'أساسيات الذكاء الاصطناعي ( مع الدكتورة )', 'aid3', 'شهد', '', '2026-11-28 19:29:13', 'https://t.me/+UniLinkTestGroup123', 3),
(3, 'جامعة الأمير سطام بن عبدالعزيز', 'كلية الصيدلة', '3', 'دفعة 2025', 'الصيدلة', 'ريم', '', '2026-11-28 19:44:20', 'https://chat.whatsapp.com/UniLinkTestGroup12345', 8),
(4, 'جامعة الأمير سطام بن عبدالعزيز', 'كلية الهندسة وعلوم الحاسب', '1', 'كلية الهندسة وعلوم الحاسب', 'مشترك', 'خالد', '', '2026-11-28 19:45:44', 'https://chat.whatsapp.com/UniLinkTestGroup12345', 8),
(5, 'جامعة الأميرة نورة بنت عبدالرحمن', 'كلية الطب', '6', 'مجتمع طالبات كلية الطب', '2', 'نورة , حنين', '', '2026-11-28 19:54:00', 'https://chat.whatsapp.com/UniLinkTestGroup12345', 5),
(6, 'جامعة الملك سعود', 'كلية إدارة الأعمال', '6', 'قانون سياسي', 'ks3', 'دانة و الجوهرة', '', '2026-11-28 19:56:35', 'https://chat.whatsapp.com/UniLinkTestGroup12345', 6),
(7, 'جامعة الملك سعود', 'كلية العلوم', '5', 'فيزياء2 بدون الدكتورة', 'FF202', 'سارة', '', '2026-11-28 20:19:28', 'https://chat.whatsapp.com/UniLinkTestGroup12345', 2);

-- --------------------------------------------------------

--
-- Table structure for table `shares_table`
--

CREATE TABLE `shares_table` (
  `id` int(11) NOT NULL,
  `university` varchar(150) NOT NULL,
  `course_code` varchar(80) NOT NULL,
  `title` varchar(200) NOT NULL,
  `content_type` varchar(80) DEFAULT 'ملخص',
  `text_body` longtext DEFAULT NULL,
  `summary` text DEFAULT NULL,
  `file_name` varchar(255) DEFAULT '',
  `file_path` varchar(255) DEFAULT '',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `shares_table`
--

INSERT INTO `shares_table` (`id`, `university`, `course_code`, `title`, `content_type`, `text_body`, `summary`, `file_name`, `file_path`, `created_at`) VALUES
(1, 'جامعة الأمير سطام بن عبدالعزيز', 'برمجة2', 'تنبيهات مهمة', 'نص', 'دكتور الاولاد يقول فيه بونس', 'مهم', '', '', '2026-11-28 19:20:30');

-- --------------------------------------------------------

--
-- Table structure for table `university_verifications`
--

CREATE TABLE `university_verifications` (
  `user_id` int(11) NOT NULL,
  `university` varchar(150) NOT NULL,
  `university_email` varchar(150) NOT NULL,
  `verified_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `university_verifications`
--

INSERT INTO `university_verifications` (`user_id`, `university`, `university_email`, `verified_at`) VALUES
(1, 'جامعة الأمير سطام بن عبدالعزيز', '123456@std.psau.edu.sa', '2026-11-28 19:31:45'),
(1, 'جامعة الملك سعود', 'd@student.ksu.edu.sa', '2026-11-28 20:13:55'),
(6, 'جامعة الأمير سطام بن عبدالعزيز', 's@std.psau.edu.sa', '2026-11-28 19:57:19'),
(7, 'جامعة الأمير سطام بن عبدالعزيز', 's@std.psau.edu.sa', '2026-11-28 20:21:26'),
(7, 'جامعة الملك سعود', 'd@student.ksu.edu.sa', '2026-11-28 20:21:04');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `student_name` varchar(150) NOT NULL,
  `university` varchar(150) NOT NULL,
  `major` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `verified` tinyint(1) DEFAULT 0,
  `otp_code` varchar(10) DEFAULT NULL,
  `role` varchar(30) DEFAULT 'student',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `student_name`, `university`, `major`, `email`, `password_hash`, `verified`, `otp_code`, `role`, `created_at`) VALUES
(1, 'جنان خالد', 'جامعة الأمير سطام بن عبدالعزيز', 'هندسة برمجيات', 'jinan@gmail.com', '$2y$12$JW3smUdZ0Imota5jzYOsMu6C7BYF/xhZ3FdY1ALGH9Jiy7xZiE912', 0, NULL, 'student', '2026-11-28 18:25:59'),
(2, 'محمد فهد', 'جامعة الملك سعود', 'مشرف', 'admin@unilink.com', '$2y$12$QlnvQg4uyyuxhQiv6w8fBOIXXLCfKasxTkzcmGGkaMYLX/2hhoYuu', 0, NULL, 'leader', '2026-11-28 19:07:46'),
(3, 'شهد', 'جامعة الأمير سطام بن عبدالعزيز', 'هندسة برمجيات', 'shahad@unilink.edu.sa', '$2y$12$/rUJfjavfvpyLb1yRGT/7O5gcjRW3MWgw7Y6gFlQ9kaK1tYvy.VI.', 0, NULL, 'student', '2026-11-28 19:21:52'),
(4, 'أروى', 'جامعة الملك سعود', 'تقنية معلومات', 'arwa@example.com', '$2y$12$yH6sbh3mq65Nha4g9OL0BORJX.xZh3b66ZFnWMrls0w1.U03e0Z9W', 0, NULL, 'student', '2026-11-28 19:38:56'),
(5, 'نورة', 'جامعة الأميرة نورة بنت عبدالرحمن', 'طب وجراحة', 'noura@example.com', '$2y$12$4zec.6x2V3CgPURCXx90EuV0Ld9I.GLeW3OpzrWXNee3kueyWQcfe', 0, NULL, 'student', '2026-11-28 19:40:21'),
(6, 'دانة سعد', 'جامعة الملك سعود', 'قانون', 'dana@example.com', '$2y$12$qbaLcapy04Wfp.knFY8OPOUOOl9.fSP6wvsA.zg4H5QjAIcPjMnou', 0, NULL, 'student', '2026-11-28 19:41:06'),
(7, 'حنين', 'جامعة الملك سعود', 'طب وجراحة', 'haneen@example.com', '$2y$12$Pzbr0txodHOu7.KoHEeqH.QXAhDSn/E3BKofIAbKfCmsJHSHDBxae', 0, NULL, 'student', '2026-11-28 19:41:50'),
(8, 'ريم', 'جامعة الأمير سطام بن عبدالعزيز', 'صيدلة', 'reem@example.com', '$2y$12$3DdQrDX3BH3lWvhZDB3o7OnLh0sNkMBXhbd2JbNpTLhH.1onTEyAO', 0, NULL, 'student', '2026-11-28 19:42:25');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `groups_table`
--
ALTER TABLE `groups_table`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `shares_table`
--
ALTER TABLE `shares_table`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `university_verifications`
--
ALTER TABLE `university_verifications`
  ADD PRIMARY KEY (`user_id`,`university`);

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
-- AUTO_INCREMENT for table `groups_table`
--
ALTER TABLE `groups_table`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `shares_table`
--
ALTER TABLE `shares_table`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `university_verifications`
--
ALTER TABLE `university_verifications`
  ADD CONSTRAINT `university_verifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
