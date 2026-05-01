-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 01, 2026 at 05:48 PM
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
-- Database: `tesda_attendance`
--

-- --------------------------------------------------------

--
-- Table structure for table `advisors`
--

CREATE TABLE `advisors` (
  `id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `title` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` enum('admin','advisor','supervisor','super_admin') DEFAULT 'advisor',
  `is_super_admin` tinyint(4) DEFAULT 0,
  `created_by` int(11) DEFAULT NULL,
  `is_archived` tinyint(4) DEFAULT 0,
  `department` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `advisors`
--

INSERT INTO `advisors` (`id`, `full_name`, `title`, `email`, `password`, `role`, `is_super_admin`, `created_by`, `is_archived`, `department`, `is_active`, `created_at`) VALUES
(9, 'JM L Dominguiano', 'Sir', 'jm.dominguiano@tesda.edu', '$2y$10$CvVuROOEnNE9hWZqnJRnsO8YUHtHcoo04VbKmLf14oCzsJHaQgKZW', 'advisor', 0, NULL, 0, 'DTC Liaison Officer TVI Representative', 1, '2026-02-26 10:24:53'),
(10, 'Carlo M Bautista', 'Sir', 'carlo.bautista@tesda.edu', '$2y$10$tkizutYypycoR19SzIjAFu/kbRZ5BbJSXu/0xh6w6TIZEogjCCIfe', 'advisor', 0, NULL, 0, 'DTC Laboratory Technician Tool Keeper', 1, '2026-02-26 10:24:53'),
(11, 'James Lorenz Feraer Lesanque', 'Sir', 'james.lesanque@tesda.edu', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'advisor', 0, NULL, 0, 'DTC Processing Officer TVI Register', 1, '2026-02-26 10:24:53'),
(14, 'Cecil B. Cajandab', 'Super Administrator', 'cecil.cajandab@tesda.edu', '$2y$10$P97y3xqPWZ6rRr5Y7oTma.rlJ/fNfxhPzjqYTPPqg8wXH0dQ1IS3.', 'super_admin', 1, NULL, 0, NULL, 1, '2026-04-30 10:31:10'),
(15, 'testadvisor', NULL, 'testadvisor@tesda.edu', '$2y$10$/Nbiulo76RrI6fj6tirm0evZkIWmIUGepiwpBgLrGid/zKJxUgKKG', 'advisor', 0, NULL, 0, NULL, 1, '2026-05-01 12:57:25');

-- --------------------------------------------------------

--
-- Table structure for table `advisor_schedule_patterns`
--

CREATE TABLE `advisor_schedule_patterns` (
  `id` int(11) NOT NULL,
  `advisor_id` int(11) NOT NULL,
  `week_number` int(11) NOT NULL,
  `day_of_week` int(11) NOT NULL,
  `work_type` varchar(20) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `advisor_schedule_patterns`
--

INSERT INTO `advisor_schedule_patterns` (`id`, `advisor_id`, `week_number`, `day_of_week`, `work_type`, `created_at`) VALUES
(121, 9, 1, 1, 'Onsite', '2026-03-30 06:21:05'),
(122, 9, 1, 2, 'Onsite', '2026-03-30 06:21:05'),
(123, 9, 1, 3, 'Onsite', '2026-03-30 06:21:05'),
(124, 9, 1, 4, 'Rest', '2026-03-30 06:21:05'),
(125, 9, 1, 5, 'WFH', '2026-03-30 06:21:05'),
(126, 9, 1, 6, 'WFH', '2026-03-30 06:21:05'),
(127, 9, 2, 1, 'WFH', '2026-03-30 06:21:05'),
(128, 9, 2, 2, 'Onsite', '2026-03-30 06:21:05'),
(129, 9, 2, 3, 'Onsite', '2026-03-30 06:21:05'),
(130, 9, 2, 4, 'Onsite', '2026-03-30 06:21:05'),
(131, 9, 2, 5, 'Rest', '2026-03-30 06:21:05'),
(132, 9, 2, 6, 'WFH', '2026-03-30 06:21:05'),
(133, 9, 3, 1, 'WFH', '2026-03-30 06:21:05'),
(134, 9, 3, 2, 'WFH', '2026-03-30 06:21:05'),
(135, 9, 3, 3, 'Onsite', '2026-03-30 06:21:05'),
(136, 9, 3, 4, 'Onsite', '2026-03-30 06:21:05'),
(137, 9, 3, 5, 'Onsite', '2026-03-30 06:21:05'),
(138, 9, 3, 6, 'Rest', '2026-03-30 06:21:05'),
(139, 9, 4, 1, 'Rest', '2026-03-30 06:21:05'),
(140, 9, 4, 2, 'WFH', '2026-03-30 06:21:05'),
(141, 9, 4, 3, 'WFH', '2026-03-30 06:21:05'),
(142, 9, 4, 4, 'Onsite', '2026-03-30 06:21:05'),
(143, 9, 4, 5, 'Onsite', '2026-03-30 06:21:05'),
(144, 9, 4, 6, 'Onsite', '2026-03-30 06:21:05'),
(145, 10, 1, 1, 'WFH', '2026-03-30 06:21:05'),
(146, 10, 1, 2, 'Onsite', '2026-03-30 06:21:05'),
(147, 10, 1, 3, 'Rest', '2026-03-30 06:21:05'),
(148, 10, 1, 4, 'Onsite', '2026-03-30 06:21:05'),
(149, 10, 1, 5, 'WFH', '2026-03-30 06:21:05'),
(150, 10, 1, 6, 'Onsite', '2026-03-30 06:21:05'),
(151, 10, 2, 1, 'Onsite', '2026-03-30 06:21:05'),
(152, 10, 2, 2, 'WFH', '2026-03-30 06:21:05'),
(153, 10, 2, 3, 'Onsite', '2026-03-30 06:21:05'),
(154, 10, 2, 4, 'Rest', '2026-03-30 06:21:05'),
(155, 10, 2, 5, 'Onsite', '2026-03-30 06:21:05'),
(156, 10, 2, 6, 'WFH', '2026-03-30 06:21:05'),
(157, 10, 3, 1, 'WFH', '2026-03-30 06:21:05'),
(158, 10, 3, 2, 'Onsite', '2026-03-30 06:21:05'),
(159, 10, 3, 3, 'WFH', '2026-03-30 06:21:05'),
(160, 10, 3, 4, 'Onsite', '2026-03-30 06:21:05'),
(161, 10, 3, 5, 'Rest', '2026-03-30 06:21:05'),
(162, 10, 3, 6, 'Onsite', '2026-03-30 06:21:05'),
(163, 10, 4, 1, 'Onsite', '2026-03-30 06:21:05'),
(164, 10, 4, 2, 'Rest', '2026-03-30 06:21:05'),
(165, 10, 4, 3, 'Onsite', '2026-03-30 06:21:05'),
(166, 10, 4, 4, 'WFH', '2026-03-30 06:21:05'),
(167, 10, 4, 5, 'Onsite', '2026-03-30 06:21:05'),
(168, 10, 4, 6, 'WFH', '2026-03-30 06:21:05'),
(169, 11, 1, 1, 'Rest', '2026-03-30 06:21:06'),
(170, 11, 1, 2, 'WFH', '2026-03-30 06:21:06'),
(171, 11, 1, 3, 'WFH', '2026-03-30 06:21:06'),
(172, 11, 1, 4, 'Onsite', '2026-03-30 06:21:06'),
(173, 11, 1, 5, 'Onsite', '2026-03-30 06:21:06'),
(174, 11, 1, 6, 'Onsite', '2026-03-30 06:21:06'),
(175, 11, 2, 1, 'Onsite', '2026-03-30 06:21:06'),
(176, 11, 2, 2, 'Rest', '2026-03-30 06:21:06'),
(177, 11, 2, 3, 'WFH', '2026-03-30 06:21:06'),
(178, 11, 2, 4, 'WFH', '2026-03-30 06:21:06'),
(179, 11, 2, 5, 'Onsite', '2026-03-30 06:21:06'),
(180, 11, 2, 6, 'Onsite', '2026-03-30 06:21:06'),
(181, 11, 3, 1, 'Onsite', '2026-03-30 06:21:06'),
(182, 11, 3, 2, 'Onsite', '2026-03-30 06:21:06'),
(183, 11, 3, 3, 'Rest', '2026-03-30 06:21:06'),
(184, 11, 3, 4, 'WFH', '2026-03-30 06:21:06'),
(185, 11, 3, 5, 'WFH', '2026-03-30 06:21:06'),
(186, 11, 3, 6, 'Onsite', '2026-03-30 06:21:06'),
(187, 11, 4, 1, 'WFH', '2026-03-30 06:21:06'),
(188, 11, 4, 2, 'Onsite', '2026-03-30 06:21:06'),
(189, 11, 4, 3, 'Onsite', '2026-03-30 06:21:06'),
(190, 11, 4, 4, 'Rest', '2026-03-30 06:21:06'),
(191, 11, 4, 5, 'WFH', '2026-03-30 06:21:06'),
(192, 11, 4, 6, 'Onsite', '2026-03-30 06:21:06');

-- --------------------------------------------------------

--
-- Table structure for table `attendance_logs`
--

CREATE TABLE `attendance_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `log_date` date NOT NULL,
  `time_in` time DEFAULT NULL,
  `time_out` time DEFAULT NULL,
  `status` varchar(20) DEFAULT 'Present',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_late` tinyint(1) DEFAULT 0,
  `late_minutes` int(11) DEFAULT 0,
  `total_hours_rendered` decimal(5,2) DEFAULT 0.00,
  `total_minutes` int(11) DEFAULT 0,
  `schedule_start_time` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `attendance_logs`
--

INSERT INTO `attendance_logs` (`id`, `user_id`, `log_date`, `time_in`, `time_out`, `status`, `created_at`, `is_late`, `late_minutes`, `total_hours_rendered`, `total_minutes`, `schedule_start_time`) VALUES
(10, 2, '2026-03-30', '12:33:53', '12:47:40', 'Completed (Partial)', '2026-03-30 04:33:53', 1, 273, 0.23, 14, '08:00:00'),
(11, 2, '2026-05-01', '22:34:52', '22:35:00', 'Completed (Partial)', '2026-05-01 14:34:52', 1, 874, 0.00, 0, '08:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `calendar_days`
--

CREATE TABLE `calendar_days` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `month` varchar(20) DEFAULT NULL,
  `year` int(11) DEFAULT NULL,
  `day_number` int(11) DEFAULT NULL,
  `has_activity` tinyint(1) DEFAULT 0,
  `activity_type` varchar(50) DEFAULT NULL,
  `activity_color` varchar(20) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_work_day` tinyint(1) DEFAULT 0,
  `work_type` varchar(50) DEFAULT 'Onsite'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `calendar_days`
--

INSERT INTO `calendar_days` (`id`, `user_id`, `month`, `year`, `day_number`, `has_activity`, `activity_type`, `activity_color`, `notes`, `created_at`, `is_work_day`, `work_type`) VALUES
(41, 2, 'February', 2026, 1, 0, NULL, NULL, NULL, '2026-02-26 10:52:42', 0, 'Onsite'),
(42, 2, 'February', 2026, 2, 0, NULL, NULL, NULL, '2026-02-26 10:52:42', 0, 'Onsite'),
(43, 2, 'February', 2026, 3, 0, NULL, NULL, NULL, '2026-02-26 10:52:42', 0, 'Onsite'),
(44, 2, 'February', 2026, 4, 0, NULL, NULL, NULL, '2026-02-26 10:52:42', 0, 'Onsite'),
(45, 2, 'February', 2026, 5, 0, NULL, NULL, NULL, '2026-02-26 10:52:42', 0, 'Onsite'),
(46, 2, 'February', 2026, 6, 0, NULL, NULL, NULL, '2026-02-26 10:52:42', 0, 'Onsite'),
(47, 2, 'February', 2026, 7, 0, NULL, NULL, NULL, '2026-02-26 10:52:42', 0, 'Onsite'),
(48, 2, 'February', 2026, 8, 0, NULL, NULL, NULL, '2026-02-26 10:52:42', 0, 'Onsite'),
(49, 2, 'February', 2026, 9, 0, NULL, NULL, NULL, '2026-02-26 10:52:42', 0, 'Onsite'),
(50, 2, 'February', 2026, 10, 0, NULL, NULL, NULL, '2026-02-26 10:52:42', 0, 'Onsite'),
(51, 2, 'February', 2026, 11, 0, NULL, NULL, NULL, '2026-02-26 10:52:42', 0, 'Onsite'),
(52, 2, 'February', 2026, 12, 0, NULL, NULL, NULL, '2026-02-26 10:52:42', 0, 'Onsite'),
(53, 2, 'February', 2026, 13, 0, NULL, NULL, NULL, '2026-02-26 10:52:42', 0, 'Onsite'),
(54, 2, 'February', 2026, 14, 0, NULL, NULL, NULL, '2026-02-26 10:52:42', 0, 'Onsite'),
(55, 2, 'February', 2026, 15, 0, NULL, NULL, NULL, '2026-02-26 10:52:42', 0, 'Onsite'),
(56, 2, 'February', 2026, 16, 0, NULL, NULL, NULL, '2026-02-26 10:52:42', 0, 'Onsite'),
(57, 2, 'February', 2026, 17, 0, NULL, NULL, NULL, '2026-02-26 10:52:42', 0, 'Onsite'),
(58, 2, 'February', 2026, 18, 0, NULL, NULL, NULL, '2026-02-26 10:52:42', 0, 'Onsite'),
(59, 2, 'February', 2026, 19, 0, NULL, NULL, NULL, '2026-02-26 10:52:42', 0, 'Onsite'),
(60, 2, 'February', 2026, 20, 0, NULL, NULL, NULL, '2026-02-26 10:52:42', 0, 'Onsite'),
(61, 2, 'February', 2026, 21, 0, NULL, NULL, NULL, '2026-02-26 10:52:42', 0, 'Onsite'),
(62, 2, 'February', 2026, 22, 1, NULL, NULL, NULL, '2026-02-26 10:52:42', 1, 'Onsite'),
(63, 2, 'February', 2026, 23, 1, NULL, NULL, NULL, '2026-02-26 10:52:42', 1, 'Onsite'),
(64, 2, 'February', 2026, 24, 1, NULL, NULL, NULL, '2026-02-26 10:52:42', 1, 'Onsite'),
(65, 2, 'February', 2026, 25, 0, NULL, NULL, NULL, '2026-02-26 10:52:42', 0, 'Onsite'),
(66, 2, 'February', 2026, 26, 0, NULL, NULL, NULL, '2026-02-26 10:52:42', 0, 'Onsite'),
(67, 2, 'February', 2026, 27, 0, NULL, NULL, NULL, '2026-02-26 10:52:42', 0, 'Onsite'),
(68, 2, 'February', 2026, 28, 0, NULL, NULL, NULL, '2026-02-26 10:52:42', 0, 'Onsite'),
(69, 2, 'April', 2026, 1, 1, NULL, NULL, NULL, '2026-03-10 13:37:23', 1, 'Onsite'),
(70, 2, 'April', 2026, 2, 0, NULL, NULL, NULL, '2026-03-10 13:37:23', 0, 'Rest'),
(71, 2, 'April', 2026, 3, 1, NULL, NULL, NULL, '2026-03-10 13:37:23', 1, 'WFH'),
(72, 2, 'April', 2026, 4, 1, NULL, NULL, NULL, '2026-03-10 13:37:23', 1, 'WFH'),
(73, 2, 'April', 2026, 5, 0, NULL, NULL, NULL, '2026-03-10 13:37:23', 0, 'Sunday'),
(74, 2, 'April', 2026, 6, 1, NULL, NULL, NULL, '2026-03-10 13:37:23', 1, 'Onsite'),
(75, 2, 'April', 2026, 7, 1, NULL, NULL, NULL, '2026-03-10 13:37:23', 1, 'Onsite'),
(76, 2, 'April', 2026, 8, 1, NULL, NULL, NULL, '2026-03-10 13:37:23', 1, 'Onsite'),
(77, 2, 'April', 2026, 9, 1, NULL, NULL, NULL, '2026-03-10 13:37:23', 1, 'Onsite'),
(78, 2, 'April', 2026, 10, 0, NULL, NULL, NULL, '2026-03-10 13:37:24', 0, 'Rest'),
(79, 2, 'April', 2026, 11, 1, NULL, NULL, NULL, '2026-03-10 13:37:24', 1, 'WFH'),
(80, 2, 'April', 2026, 12, 0, NULL, NULL, NULL, '2026-03-10 13:37:24', 0, 'Sunday'),
(81, 2, 'April', 2026, 13, 1, NULL, NULL, NULL, '2026-03-10 13:37:24', 1, 'WFH'),
(82, 2, 'April', 2026, 14, 1, NULL, NULL, NULL, '2026-03-10 13:37:24', 1, 'Onsite'),
(83, 2, 'April', 2026, 15, 1, NULL, NULL, NULL, '2026-03-10 13:37:24', 1, 'Onsite'),
(84, 2, 'April', 2026, 16, 1, NULL, NULL, NULL, '2026-03-10 13:37:24', 1, 'Onsite'),
(85, 2, 'April', 2026, 17, 1, NULL, NULL, NULL, '2026-03-10 13:37:24', 1, 'Onsite'),
(86, 2, 'April', 2026, 18, 0, NULL, NULL, NULL, '2026-03-10 13:37:24', 0, 'Rest'),
(87, 2, 'April', 2026, 19, 0, NULL, NULL, NULL, '2026-03-10 13:37:24', 0, 'Sunday'),
(88, 2, 'April', 2026, 20, 1, NULL, NULL, NULL, '2026-03-10 13:37:24', 1, 'WFH'),
(89, 2, 'April', 2026, 21, 1, NULL, NULL, NULL, '2026-03-10 13:37:24', 1, 'WFH'),
(90, 2, 'April', 2026, 22, 1, NULL, NULL, NULL, '2026-03-10 13:37:24', 1, 'WFH'),
(91, 2, 'April', 2026, 23, 1, NULL, NULL, NULL, '2026-03-10 13:37:24', 1, 'Onsite'),
(92, 2, 'April', 2026, 24, 1, NULL, NULL, NULL, '2026-03-10 13:37:24', 1, 'Onsite'),
(93, 2, 'April', 2026, 25, 1, NULL, NULL, NULL, '2026-03-10 13:37:24', 1, 'Onsite'),
(94, 2, 'April', 2026, 26, 0, NULL, NULL, NULL, '2026-03-10 13:37:24', 0, 'Sunday'),
(95, 2, 'April', 2026, 27, 0, NULL, NULL, NULL, '2026-03-10 13:37:24', 0, 'Rest'),
(96, 2, 'April', 2026, 28, 1, NULL, NULL, NULL, '2026-03-10 13:37:24', 1, 'WFH'),
(97, 2, 'April', 2026, 29, 1, NULL, NULL, NULL, '2026-03-10 13:37:24', 1, 'Onsite'),
(98, 2, 'April', 2026, 30, 0, NULL, NULL, NULL, '2026-03-10 13:37:24', 0, 'Rest'),
(99, 2, 'May', 2026, 1, 1, NULL, NULL, NULL, '2026-03-10 13:38:32', 1, 'WFH'),
(100, 2, 'May', 2026, 2, 1, NULL, NULL, NULL, '2026-03-10 13:38:32', 1, 'WFH'),
(101, 2, 'May', 2026, 3, 0, NULL, NULL, NULL, '2026-03-10 13:38:32', 0, 'Sunday'),
(102, 2, 'May', 2026, 4, 1, NULL, NULL, NULL, '2026-03-10 13:38:32', 1, 'Onsite'),
(103, 2, 'May', 2026, 5, 1, NULL, NULL, NULL, '2026-03-10 13:38:32', 1, 'Onsite'),
(104, 2, 'May', 2026, 6, 1, NULL, NULL, NULL, '2026-03-10 13:38:32', 1, 'Onsite'),
(105, 2, 'May', 2026, 7, 0, NULL, NULL, NULL, '2026-03-10 13:38:32', 0, 'Rest'),
(106, 2, 'May', 2026, 8, 0, NULL, NULL, NULL, '2026-03-10 13:38:32', 0, 'Rest'),
(107, 2, 'May', 2026, 9, 1, NULL, NULL, NULL, '2026-03-10 13:38:32', 1, 'WFH'),
(108, 2, 'May', 2026, 10, 0, NULL, NULL, NULL, '2026-03-10 13:38:32', 0, 'Sunday'),
(109, 2, 'May', 2026, 11, 1, NULL, NULL, NULL, '2026-03-10 13:38:32', 1, 'WFH'),
(110, 2, 'May', 2026, 12, 1, NULL, NULL, NULL, '2026-03-10 13:38:32', 1, 'Onsite'),
(111, 2, 'May', 2026, 13, 1, NULL, NULL, NULL, '2026-03-10 13:38:32', 1, 'Onsite'),
(112, 2, 'May', 2026, 14, 1, NULL, NULL, NULL, '2026-03-10 13:38:32', 1, 'Onsite'),
(113, 2, 'May', 2026, 15, 1, NULL, NULL, NULL, '2026-03-10 13:38:32', 1, 'Onsite'),
(114, 2, 'May', 2026, 16, 0, NULL, NULL, NULL, '2026-03-10 13:38:32', 0, 'Rest'),
(115, 2, 'May', 2026, 17, 0, NULL, NULL, NULL, '2026-03-10 13:38:32', 0, 'Sunday'),
(116, 2, 'May', 2026, 18, 1, NULL, NULL, NULL, '2026-03-10 13:38:32', 1, 'WFH'),
(117, 2, 'May', 2026, 19, 1, NULL, NULL, NULL, '2026-03-10 13:38:32', 1, 'WFH'),
(118, 2, 'May', 2026, 20, 1, NULL, NULL, NULL, '2026-03-10 13:38:32', 1, 'Onsite'),
(119, 2, 'May', 2026, 21, 1, NULL, NULL, NULL, '2026-03-10 13:38:32', 1, 'Onsite'),
(120, 2, 'May', 2026, 22, 1, NULL, NULL, NULL, '2026-03-10 13:38:32', 1, 'Onsite'),
(121, 2, 'May', 2026, 23, 1, NULL, NULL, NULL, '2026-03-10 13:38:32', 1, 'Onsite'),
(122, 2, 'May', 2026, 24, 0, NULL, NULL, NULL, '2026-03-10 13:38:32', 0, 'Sunday'),
(123, 2, 'May', 2026, 25, 0, NULL, NULL, NULL, '2026-03-10 13:38:32', 0, 'Rest'),
(124, 2, 'May', 2026, 26, 1, NULL, NULL, NULL, '2026-03-10 13:38:32', 1, 'WFH'),
(125, 2, 'May', 2026, 27, 1, NULL, NULL, NULL, '2026-03-10 13:38:32', 1, 'WFH'),
(126, 2, 'May', 2026, 28, 1, NULL, NULL, NULL, '2026-03-10 13:38:32', 1, 'Onsite'),
(127, 2, 'May', 2026, 29, 1, NULL, NULL, NULL, '2026-03-10 13:38:32', 1, 'WFH'),
(128, 2, 'May', 2026, 30, 1, NULL, NULL, NULL, '2026-03-10 13:38:32', 1, 'WFH'),
(129, 2, 'May', 2026, 31, 0, NULL, NULL, NULL, '2026-03-10 13:38:32', 0, 'Sunday'),
(130, 2, 'March', 2026, 1, 0, NULL, NULL, NULL, '2026-03-10 14:05:13', 0, 'Weekend'),
(131, 2, 'March', 2026, 2, 1, NULL, NULL, NULL, '2026-03-10 14:05:13', 1, 'Onsite'),
(132, 2, 'March', 2026, 3, 1, NULL, NULL, NULL, '2026-03-10 14:05:13', 1, 'Onsite'),
(133, 2, 'March', 2026, 4, 1, NULL, NULL, NULL, '2026-03-10 14:05:13', 1, 'Onsite'),
(134, 2, 'March', 2026, 5, 0, NULL, NULL, NULL, '2026-03-10 14:05:13', 0, 'Rest'),
(135, 2, 'March', 2026, 6, 1, NULL, NULL, NULL, '2026-03-10 14:05:13', 1, 'WFH'),
(136, 2, 'March', 2026, 7, 1, NULL, NULL, NULL, '2026-03-10 14:05:13', 1, 'WFH'),
(137, 2, 'March', 2026, 8, 0, NULL, NULL, NULL, '2026-03-10 14:05:13', 0, 'Weekend'),
(138, 2, 'March', 2026, 9, 1, NULL, NULL, NULL, '2026-03-10 14:05:13', 1, 'WFH'),
(139, 2, 'March', 2026, 10, 1, NULL, NULL, NULL, '2026-03-10 14:05:13', 1, 'Onsite'),
(140, 2, 'March', 2026, 11, 1, NULL, NULL, NULL, '2026-03-10 14:05:13', 1, 'Onsite'),
(141, 2, 'March', 2026, 12, 1, NULL, NULL, NULL, '2026-03-10 14:05:13', 1, 'Onsite'),
(142, 2, 'March', 2026, 13, 0, NULL, NULL, NULL, '2026-03-10 14:05:13', 0, 'Rest'),
(143, 2, 'March', 2026, 14, 1, NULL, NULL, NULL, '2026-03-10 14:05:13', 1, 'WFH'),
(144, 2, 'March', 2026, 15, 0, NULL, NULL, NULL, '2026-03-10 14:05:13', 0, 'Weekend'),
(145, 2, 'March', 2026, 16, 1, NULL, NULL, NULL, '2026-03-10 14:05:13', 1, 'WFH'),
(146, 2, 'March', 2026, 17, 1, NULL, NULL, NULL, '2026-03-10 14:05:13', 1, 'WFH'),
(147, 2, 'March', 2026, 18, 1, NULL, NULL, NULL, '2026-03-10 14:05:13', 1, 'Onsite'),
(148, 2, 'March', 2026, 19, 1, NULL, NULL, NULL, '2026-03-10 14:05:13', 1, 'Onsite'),
(149, 2, 'March', 2026, 20, 1, NULL, NULL, NULL, '2026-03-10 14:05:13', 1, 'Onsite'),
(150, 2, 'March', 2026, 21, 0, NULL, NULL, NULL, '2026-03-10 14:05:13', 0, 'Rest'),
(151, 2, 'March', 2026, 22, 0, NULL, NULL, NULL, '2026-03-10 14:05:13', 0, 'Weekend'),
(152, 2, 'March', 2026, 23, 0, NULL, NULL, NULL, '2026-03-10 14:05:13', 0, 'Rest'),
(153, 2, 'March', 2026, 24, 1, NULL, NULL, NULL, '2026-03-10 14:05:13', 1, 'WFH'),
(154, 2, 'March', 2026, 25, 1, NULL, NULL, NULL, '2026-03-10 14:05:13', 1, 'WFH'),
(155, 2, 'March', 2026, 26, 1, NULL, NULL, NULL, '2026-03-10 14:05:13', 1, 'Onsite'),
(156, 2, 'March', 2026, 27, 1, NULL, NULL, NULL, '2026-03-10 14:05:13', 1, 'Onsite'),
(157, 2, 'March', 2026, 28, 1, NULL, NULL, NULL, '2026-03-10 14:05:13', 1, 'Onsite'),
(158, 2, 'March', 2026, 29, 0, NULL, NULL, NULL, '2026-03-10 14:05:13', 0, 'Weekend'),
(159, 2, 'March', 2026, 30, 1, NULL, NULL, NULL, '2026-03-10 14:05:13', 1, 'Onsite'),
(160, 2, 'March', 2026, 31, 1, NULL, NULL, NULL, '2026-03-10 14:05:13', 1, 'Onsite'),
(161, 2, 'June', 2026, 1, 1, NULL, NULL, NULL, '2026-03-10 14:05:28', 1, 'Onsite'),
(162, 2, 'June', 2026, 2, 1, NULL, NULL, NULL, '2026-03-10 14:05:28', 1, 'Onsite'),
(163, 2, 'June', 2026, 3, 1, NULL, NULL, NULL, '2026-03-10 14:05:28', 1, 'Onsite'),
(164, 2, 'June', 2026, 4, 0, NULL, NULL, NULL, '2026-03-10 14:05:28', 0, 'Rest'),
(165, 2, 'June', 2026, 5, 1, NULL, NULL, NULL, '2026-03-10 14:05:28', 1, 'WFH'),
(166, 2, 'June', 2026, 6, 1, NULL, NULL, NULL, '2026-03-10 14:05:28', 1, 'WFH'),
(167, 2, 'June', 2026, 7, 0, NULL, NULL, NULL, '2026-03-10 14:05:28', 0, 'Weekend'),
(168, 2, 'June', 2026, 8, 1, NULL, NULL, NULL, '2026-03-10 14:05:28', 1, 'WFH'),
(169, 2, 'June', 2026, 9, 1, NULL, NULL, NULL, '2026-03-10 14:05:28', 1, 'Onsite'),
(170, 2, 'June', 2026, 10, 1, NULL, NULL, NULL, '2026-03-10 14:05:28', 1, 'Onsite'),
(171, 2, 'June', 2026, 11, 1, NULL, NULL, NULL, '2026-03-10 14:05:28', 1, 'Onsite'),
(172, 2, 'June', 2026, 12, 0, NULL, NULL, NULL, '2026-03-10 14:05:28', 0, 'Rest'),
(173, 2, 'June', 2026, 13, 1, NULL, NULL, NULL, '2026-03-10 14:05:28', 1, 'WFH'),
(174, 2, 'June', 2026, 14, 0, NULL, NULL, NULL, '2026-03-10 14:05:28', 0, 'Weekend'),
(175, 2, 'June', 2026, 15, 1, NULL, NULL, NULL, '2026-03-10 14:05:28', 1, 'WFH'),
(176, 2, 'June', 2026, 16, 1, NULL, NULL, NULL, '2026-03-10 14:05:28', 1, 'WFH'),
(177, 2, 'June', 2026, 17, 1, NULL, NULL, NULL, '2026-03-10 14:05:28', 1, 'Onsite'),
(178, 2, 'June', 2026, 18, 1, NULL, NULL, NULL, '2026-03-10 14:05:28', 1, 'Onsite'),
(179, 2, 'June', 2026, 19, 1, NULL, NULL, NULL, '2026-03-10 14:05:28', 1, 'Onsite'),
(180, 2, 'June', 2026, 20, 0, NULL, NULL, NULL, '2026-03-10 14:05:28', 0, 'Rest'),
(181, 2, 'June', 2026, 21, 0, NULL, NULL, NULL, '2026-03-10 14:05:28', 0, 'Weekend'),
(182, 2, 'June', 2026, 22, 0, NULL, NULL, NULL, '2026-03-10 14:05:28', 0, 'Rest'),
(183, 2, 'June', 2026, 23, 1, NULL, NULL, NULL, '2026-03-10 14:05:28', 1, 'WFH'),
(184, 2, 'June', 2026, 24, 1, NULL, NULL, NULL, '2026-03-10 14:05:28', 1, 'WFH'),
(185, 2, 'June', 2026, 25, 1, NULL, NULL, NULL, '2026-03-10 14:05:28', 1, 'Onsite'),
(186, 2, 'June', 2026, 26, 1, NULL, NULL, NULL, '2026-03-10 14:05:28', 1, 'Onsite'),
(187, 2, 'June', 2026, 27, 1, NULL, NULL, NULL, '2026-03-10 14:05:28', 1, 'Onsite'),
(188, 2, 'June', 2026, 28, 0, NULL, NULL, NULL, '2026-03-10 14:05:28', 0, 'Weekend'),
(189, 2, 'June', 2026, 29, 1, NULL, NULL, NULL, '2026-03-10 14:05:28', 1, 'Onsite'),
(190, 2, 'June', 2026, 30, 1, NULL, NULL, NULL, '2026-03-10 14:05:28', 1, 'Onsite'),
(191, 2, 'July', 2026, 1, 1, NULL, NULL, NULL, '2026-03-10 14:05:30', 1, 'Onsite'),
(192, 2, 'July', 2026, 2, 0, NULL, NULL, NULL, '2026-03-10 14:05:30', 0, 'Rest'),
(193, 2, 'July', 2026, 3, 1, NULL, NULL, NULL, '2026-03-10 14:05:30', 1, 'WFH'),
(194, 2, 'July', 2026, 4, 1, NULL, NULL, NULL, '2026-03-10 14:05:30', 1, 'WFH'),
(195, 2, 'July', 2026, 5, 0, NULL, NULL, NULL, '2026-03-10 14:05:30', 0, 'Weekend'),
(196, 2, 'July', 2026, 6, 1, NULL, NULL, NULL, '2026-03-10 14:05:30', 1, 'Onsite'),
(197, 2, 'July', 2026, 7, 1, NULL, NULL, NULL, '2026-03-10 14:05:30', 1, 'Onsite'),
(198, 2, 'July', 2026, 8, 1, NULL, NULL, NULL, '2026-03-10 14:05:30', 1, 'Onsite'),
(199, 2, 'July', 2026, 9, 1, NULL, NULL, NULL, '2026-03-10 14:05:30', 1, 'Onsite'),
(200, 2, 'July', 2026, 10, 0, NULL, NULL, NULL, '2026-03-10 14:05:30', 0, 'Rest'),
(201, 2, 'July', 2026, 11, 1, NULL, NULL, NULL, '2026-03-10 14:05:30', 1, 'WFH'),
(202, 2, 'July', 2026, 12, 0, NULL, NULL, NULL, '2026-03-10 14:05:30', 0, 'Weekend'),
(203, 2, 'July', 2026, 13, 1, NULL, NULL, NULL, '2026-03-10 14:05:30', 1, 'WFH'),
(204, 2, 'July', 2026, 14, 1, NULL, NULL, NULL, '2026-03-10 14:05:30', 1, 'Onsite'),
(205, 2, 'July', 2026, 15, 1, NULL, NULL, NULL, '2026-03-10 14:05:30', 1, 'Onsite'),
(206, 2, 'July', 2026, 16, 1, NULL, NULL, NULL, '2026-03-10 14:05:30', 1, 'Onsite'),
(207, 2, 'July', 2026, 17, 1, NULL, NULL, NULL, '2026-03-10 14:05:30', 1, 'Onsite'),
(208, 2, 'July', 2026, 18, 0, NULL, NULL, NULL, '2026-03-10 14:05:30', 0, 'Rest'),
(209, 2, 'July', 2026, 19, 0, NULL, NULL, NULL, '2026-03-10 14:05:30', 0, 'Weekend'),
(210, 2, 'July', 2026, 20, 1, NULL, NULL, NULL, '2026-03-10 14:05:30', 1, 'WFH'),
(211, 2, 'July', 2026, 21, 1, NULL, NULL, NULL, '2026-03-10 14:05:30', 1, 'WFH'),
(212, 2, 'July', 2026, 22, 1, NULL, NULL, NULL, '2026-03-10 14:05:30', 1, 'WFH'),
(213, 2, 'July', 2026, 23, 1, NULL, NULL, NULL, '2026-03-10 14:05:30', 1, 'Onsite'),
(214, 2, 'July', 2026, 24, 1, NULL, NULL, NULL, '2026-03-10 14:05:30', 1, 'Onsite'),
(215, 2, 'July', 2026, 25, 1, NULL, NULL, NULL, '2026-03-10 14:05:30', 1, 'Onsite'),
(216, 2, 'July', 2026, 26, 0, NULL, NULL, NULL, '2026-03-10 14:05:30', 0, 'Weekend'),
(217, 2, 'July', 2026, 27, 0, NULL, NULL, NULL, '2026-03-10 14:05:30', 0, 'Rest'),
(218, 2, 'July', 2026, 28, 1, NULL, NULL, NULL, '2026-03-10 14:05:30', 1, 'WFH'),
(219, 2, 'July', 2026, 29, 1, NULL, NULL, NULL, '2026-03-10 14:05:30', 1, 'Onsite'),
(220, 2, 'July', 2026, 30, 0, NULL, NULL, NULL, '2026-03-10 14:05:30', 0, 'Rest'),
(221, 2, 'July', 2026, 31, 1, NULL, NULL, NULL, '2026-03-10 14:05:30', 1, 'WFH'),
(222, 2, 'August', 2026, 1, 1, NULL, NULL, NULL, '2026-03-10 14:05:32', 1, 'WFH'),
(223, 2, 'August', 2026, 2, 0, NULL, NULL, NULL, '2026-03-10 14:05:32', 0, 'Weekend'),
(224, 2, 'August', 2026, 3, 1, NULL, NULL, NULL, '2026-03-10 14:05:32', 1, 'Onsite'),
(225, 2, 'August', 2026, 4, 1, NULL, NULL, NULL, '2026-03-10 14:05:32', 1, 'Onsite'),
(226, 2, 'August', 2026, 5, 1, NULL, NULL, NULL, '2026-03-10 14:05:32', 1, 'Onsite'),
(227, 2, 'August', 2026, 6, 0, NULL, NULL, NULL, '2026-03-10 14:05:32', 0, 'Rest'),
(228, 2, 'August', 2026, 7, 1, NULL, NULL, NULL, '2026-03-10 14:05:32', 1, 'WFH'),
(229, 2, 'August', 2026, 8, 1, NULL, NULL, NULL, '2026-03-10 14:05:32', 1, 'WFH'),
(230, 2, 'August', 2026, 9, 0, NULL, NULL, NULL, '2026-03-10 14:05:32', 0, 'Weekend'),
(231, 2, 'August', 2026, 10, 1, NULL, NULL, NULL, '2026-03-10 14:05:32', 1, 'WFH'),
(232, 2, 'August', 2026, 11, 1, NULL, NULL, NULL, '2026-03-10 14:05:32', 1, 'Onsite'),
(233, 2, 'August', 2026, 12, 1, NULL, NULL, NULL, '2026-03-10 14:05:32', 1, 'Onsite'),
(234, 2, 'August', 2026, 13, 1, NULL, NULL, NULL, '2026-03-10 14:05:32', 1, 'Onsite'),
(235, 2, 'August', 2026, 14, 0, NULL, NULL, NULL, '2026-03-10 14:05:32', 0, 'Rest'),
(236, 2, 'August', 2026, 15, 0, NULL, NULL, NULL, '2026-03-10 14:05:32', 0, 'Rest'),
(237, 2, 'August', 2026, 16, 0, NULL, NULL, NULL, '2026-03-10 14:05:32', 0, 'Weekend'),
(238, 2, 'August', 2026, 17, 1, NULL, NULL, NULL, '2026-03-10 14:05:32', 1, 'WFH'),
(239, 2, 'August', 2026, 18, 1, NULL, NULL, NULL, '2026-03-10 14:05:32', 1, 'WFH'),
(240, 2, 'August', 2026, 19, 1, NULL, NULL, NULL, '2026-03-10 14:05:32', 1, 'Onsite'),
(241, 2, 'August', 2026, 20, 1, NULL, NULL, NULL, '2026-03-10 14:05:32', 1, 'Onsite'),
(242, 2, 'August', 2026, 21, 1, NULL, NULL, NULL, '2026-03-10 14:05:32', 1, 'Onsite'),
(243, 2, 'August', 2026, 22, 1, NULL, NULL, NULL, '2026-03-10 14:05:32', 1, 'Onsite'),
(244, 2, 'August', 2026, 23, 0, NULL, NULL, NULL, '2026-03-10 14:05:32', 0, 'Weekend'),
(245, 2, 'August', 2026, 24, 0, NULL, NULL, NULL, '2026-03-10 14:05:32', 0, 'Rest'),
(246, 2, 'August', 2026, 25, 1, NULL, NULL, NULL, '2026-03-10 14:05:32', 1, 'WFH'),
(247, 2, 'August', 2026, 26, 1, NULL, NULL, NULL, '2026-03-10 14:05:32', 1, 'WFH'),
(248, 2, 'August', 2026, 27, 1, NULL, NULL, NULL, '2026-03-10 14:05:32', 1, 'Onsite'),
(249, 2, 'August', 2026, 28, 1, NULL, NULL, NULL, '2026-03-10 14:05:32', 1, 'Onsite'),
(250, 2, 'August', 2026, 29, 1, NULL, NULL, NULL, '2026-03-10 14:05:32', 1, 'WFH'),
(251, 2, 'August', 2026, 30, 0, NULL, NULL, NULL, '2026-03-10 14:05:32', 0, 'Weekend'),
(252, 2, 'August', 2026, 31, 1, NULL, NULL, NULL, '2026-03-10 14:05:32', 1, 'Onsite'),
(253, 2, 'January', 2026, 1, 0, NULL, NULL, NULL, '2026-03-10 14:10:49', 0, 'Rest'),
(254, 2, 'January', 2026, 2, 1, NULL, NULL, NULL, '2026-03-10 14:10:49', 1, 'WFH'),
(255, 2, 'January', 2026, 3, 1, NULL, NULL, NULL, '2026-03-10 14:10:49', 1, 'WFH'),
(256, 2, 'January', 2026, 4, 0, NULL, NULL, NULL, '2026-03-10 14:10:49', 0, 'Weekend'),
(257, 2, 'January', 2026, 5, 1, NULL, NULL, NULL, '2026-03-10 14:10:49', 1, 'Onsite'),
(258, 2, 'January', 2026, 6, 1, NULL, NULL, NULL, '2026-03-10 14:10:49', 1, 'Onsite'),
(259, 2, 'January', 2026, 7, 1, NULL, NULL, NULL, '2026-03-10 14:10:49', 1, 'Onsite'),
(260, 2, 'January', 2026, 8, 1, NULL, NULL, NULL, '2026-03-10 14:10:49', 1, 'Onsite'),
(261, 2, 'January', 2026, 9, 0, NULL, NULL, NULL, '2026-03-10 14:10:49', 0, 'Rest'),
(262, 2, 'January', 2026, 10, 1, NULL, NULL, NULL, '2026-03-10 14:10:49', 1, 'WFH'),
(263, 2, 'January', 2026, 11, 0, NULL, NULL, NULL, '2026-03-10 14:10:49', 0, 'Weekend'),
(264, 2, 'January', 2026, 12, 1, NULL, NULL, NULL, '2026-03-10 14:10:49', 1, 'WFH'),
(265, 2, 'January', 2026, 13, 1, NULL, NULL, NULL, '2026-03-10 14:10:49', 1, 'Onsite'),
(266, 2, 'January', 2026, 14, 1, NULL, NULL, NULL, '2026-03-10 14:10:49', 1, 'Onsite'),
(267, 2, 'January', 2026, 15, 1, NULL, NULL, NULL, '2026-03-10 14:10:49', 1, 'Onsite'),
(268, 2, 'January', 2026, 16, 1, NULL, NULL, NULL, '2026-03-10 14:10:49', 1, 'Onsite'),
(269, 2, 'January', 2026, 17, 0, NULL, NULL, NULL, '2026-03-10 14:10:49', 0, 'Rest'),
(270, 2, 'January', 2026, 18, 0, NULL, NULL, NULL, '2026-03-10 14:10:49', 0, 'Weekend'),
(271, 2, 'January', 2026, 19, 1, NULL, NULL, NULL, '2026-03-10 14:10:49', 1, 'WFH'),
(272, 2, 'January', 2026, 20, 1, NULL, NULL, NULL, '2026-03-10 14:10:49', 1, 'WFH'),
(273, 2, 'January', 2026, 21, 1, NULL, NULL, NULL, '2026-03-10 14:10:49', 1, 'Onsite'),
(274, 2, 'January', 2026, 22, 1, NULL, NULL, NULL, '2026-03-10 14:10:49', 1, 'Onsite'),
(275, 2, 'January', 2026, 23, 1, NULL, NULL, NULL, '2026-03-10 14:10:49', 1, 'Onsite'),
(276, 2, 'January', 2026, 24, 1, NULL, NULL, NULL, '2026-03-10 14:10:49', 1, 'Onsite'),
(277, 2, 'January', 2026, 25, 0, NULL, NULL, NULL, '2026-03-10 14:10:50', 0, 'Weekend'),
(278, 2, 'January', 2026, 26, 0, NULL, NULL, NULL, '2026-03-10 14:10:50', 0, 'Rest'),
(279, 2, 'January', 2026, 27, 1, NULL, NULL, NULL, '2026-03-10 14:10:50', 1, 'WFH'),
(280, 2, 'January', 2026, 28, 1, NULL, NULL, NULL, '2026-03-10 14:10:50', 1, 'WFH'),
(281, 2, 'January', 2026, 29, 0, NULL, NULL, NULL, '2026-03-10 14:10:50', 0, 'Rest'),
(282, 2, 'January', 2026, 30, 1, NULL, NULL, NULL, '2026-03-10 14:10:50', 1, 'WFH'),
(283, 2, 'January', 2026, 31, 1, NULL, NULL, NULL, '2026-03-10 14:10:50', 1, 'WFH'),
(284, 2, 'December', 2025, 1, 1, NULL, NULL, NULL, '2026-03-10 14:10:51', 1, 'Onsite'),
(285, 2, 'December', 2025, 2, 1, NULL, NULL, NULL, '2026-03-10 14:10:51', 1, 'Onsite'),
(286, 2, 'December', 2025, 3, 1, NULL, NULL, NULL, '2026-03-10 14:10:51', 1, 'Onsite'),
(287, 2, 'December', 2025, 4, 0, NULL, NULL, NULL, '2026-03-10 14:10:51', 0, 'Rest'),
(288, 2, 'December', 2025, 5, 1, NULL, NULL, NULL, '2026-03-10 14:10:51', 1, 'WFH'),
(289, 2, 'December', 2025, 6, 1, NULL, NULL, NULL, '2026-03-10 14:10:51', 1, 'WFH'),
(290, 2, 'December', 2025, 7, 0, NULL, NULL, NULL, '2026-03-10 14:10:51', 0, 'Weekend'),
(291, 2, 'December', 2025, 8, 1, NULL, NULL, NULL, '2026-03-10 14:10:51', 1, 'WFH'),
(292, 2, 'December', 2025, 9, 1, NULL, NULL, NULL, '2026-03-10 14:10:51', 1, 'Onsite'),
(293, 2, 'December', 2025, 10, 1, NULL, NULL, NULL, '2026-03-10 14:10:51', 1, 'Onsite'),
(294, 2, 'December', 2025, 11, 1, NULL, NULL, NULL, '2026-03-10 14:10:52', 1, 'Onsite'),
(295, 2, 'December', 2025, 12, 0, NULL, NULL, NULL, '2026-03-10 14:10:52', 0, 'Rest'),
(296, 2, 'December', 2025, 13, 1, NULL, NULL, NULL, '2026-03-10 14:10:52', 1, 'WFH'),
(297, 2, 'December', 2025, 14, 0, NULL, NULL, NULL, '2026-03-10 14:10:52', 0, 'Weekend'),
(298, 2, 'December', 2025, 15, 1, NULL, NULL, NULL, '2026-03-10 14:10:52', 1, 'WFH'),
(299, 2, 'December', 2025, 16, 1, NULL, NULL, NULL, '2026-03-10 14:10:52', 1, 'WFH'),
(300, 2, 'December', 2025, 17, 1, NULL, NULL, NULL, '2026-03-10 14:10:52', 1, 'Onsite'),
(301, 2, 'December', 2025, 18, 1, NULL, NULL, NULL, '2026-03-10 14:10:52', 1, 'Onsite'),
(302, 2, 'December', 2025, 19, 1, NULL, NULL, NULL, '2026-03-10 14:10:52', 1, 'Onsite'),
(303, 2, 'December', 2025, 20, 0, NULL, NULL, NULL, '2026-03-10 14:10:52', 0, 'Rest'),
(304, 2, 'December', 2025, 21, 0, NULL, NULL, NULL, '2026-03-10 14:10:52', 0, 'Weekend'),
(305, 2, 'December', 2025, 22, 0, NULL, NULL, NULL, '2026-03-10 14:10:52', 0, 'Rest'),
(306, 2, 'December', 2025, 23, 1, NULL, NULL, NULL, '2026-03-10 14:10:52', 1, 'WFH'),
(307, 2, 'December', 2025, 24, 1, NULL, NULL, NULL, '2026-03-10 14:10:52', 1, 'WFH'),
(308, 2, 'December', 2025, 25, 1, NULL, NULL, NULL, '2026-03-10 14:10:52', 1, 'Onsite'),
(309, 2, 'December', 2025, 26, 1, NULL, NULL, NULL, '2026-03-10 14:10:52', 1, 'Onsite'),
(310, 2, 'December', 2025, 27, 1, NULL, NULL, NULL, '2026-03-10 14:10:52', 1, 'Onsite'),
(311, 2, 'December', 2025, 28, 0, NULL, NULL, NULL, '2026-03-10 14:10:52', 0, 'Weekend'),
(312, 2, 'December', 2025, 29, 1, NULL, NULL, NULL, '2026-03-10 14:10:52', 1, 'Onsite'),
(313, 2, 'December', 2025, 30, 1, NULL, NULL, NULL, '2026-03-10 14:10:52', 1, 'Onsite'),
(314, 2, 'December', 2025, 31, 1, NULL, NULL, NULL, '2026-03-10 14:10:52', 1, 'Onsite'),
(315, 8, 'March', 2026, 1, 0, NULL, NULL, NULL, '2026-03-30 06:01:00', 0, 'Weekend'),
(316, 8, 'March', 2026, 2, 1, NULL, NULL, NULL, '2026-03-30 06:01:00', 1, 'Onsite'),
(317, 8, 'March', 2026, 3, 1, NULL, NULL, NULL, '2026-03-30 06:01:00', 1, 'Onsite'),
(318, 8, 'March', 2026, 4, 1, NULL, NULL, NULL, '2026-03-30 06:01:00', 1, 'Onsite'),
(319, 8, 'March', 2026, 5, 0, NULL, NULL, NULL, '2026-03-30 06:01:00', 0, 'Rest'),
(320, 8, 'March', 2026, 6, 1, NULL, NULL, NULL, '2026-03-30 06:01:00', 1, 'WFH'),
(321, 8, 'March', 2026, 7, 1, NULL, NULL, NULL, '2026-03-30 06:01:00', 1, 'WFH'),
(322, 8, 'March', 2026, 8, 0, NULL, NULL, NULL, '2026-03-30 06:01:00', 0, 'Weekend'),
(323, 8, 'March', 2026, 9, 1, NULL, NULL, NULL, '2026-03-30 06:01:00', 1, 'WFH'),
(324, 8, 'March', 2026, 10, 1, NULL, NULL, NULL, '2026-03-30 06:01:00', 1, 'Onsite'),
(325, 8, 'March', 2026, 11, 1, NULL, NULL, NULL, '2026-03-30 06:01:00', 1, 'Onsite'),
(326, 8, 'March', 2026, 12, 1, NULL, NULL, NULL, '2026-03-30 06:01:00', 1, 'Onsite'),
(327, 8, 'March', 2026, 13, 0, NULL, NULL, NULL, '2026-03-30 06:01:00', 0, 'Rest'),
(328, 8, 'March', 2026, 14, 1, NULL, NULL, NULL, '2026-03-30 06:01:00', 1, 'WFH'),
(329, 8, 'March', 2026, 15, 0, NULL, NULL, NULL, '2026-03-30 06:01:00', 0, 'Weekend'),
(330, 8, 'March', 2026, 16, 1, NULL, NULL, NULL, '2026-03-30 06:01:00', 1, 'WFH'),
(331, 8, 'March', 2026, 17, 1, NULL, NULL, NULL, '2026-03-30 06:01:00', 1, 'WFH'),
(332, 8, 'March', 2026, 18, 1, NULL, NULL, NULL, '2026-03-30 06:01:00', 1, 'Onsite'),
(333, 8, 'March', 2026, 19, 1, NULL, NULL, NULL, '2026-03-30 06:01:00', 1, 'Onsite'),
(334, 8, 'March', 2026, 20, 1, NULL, NULL, NULL, '2026-03-30 06:01:00', 1, 'Onsite'),
(335, 8, 'March', 2026, 21, 0, NULL, NULL, NULL, '2026-03-30 06:01:00', 0, 'Rest'),
(336, 8, 'March', 2026, 22, 0, NULL, NULL, NULL, '2026-03-30 06:01:00', 0, 'Weekend'),
(337, 8, 'March', 2026, 23, 0, NULL, NULL, NULL, '2026-03-30 06:01:00', 0, 'Rest'),
(338, 8, 'March', 2026, 24, 1, NULL, NULL, NULL, '2026-03-30 06:01:00', 1, 'WFH'),
(339, 8, 'March', 2026, 25, 1, NULL, NULL, NULL, '2026-03-30 06:01:00', 1, 'WFH'),
(340, 8, 'March', 2026, 26, 1, NULL, NULL, NULL, '2026-03-30 06:01:00', 1, 'Onsite'),
(341, 8, 'March', 2026, 27, 1, NULL, NULL, NULL, '2026-03-30 06:01:00', 1, 'Onsite'),
(342, 8, 'March', 2026, 28, 1, NULL, NULL, NULL, '2026-03-30 06:01:00', 1, 'Onsite'),
(343, 8, 'March', 2026, 29, 0, NULL, NULL, NULL, '2026-03-30 06:01:00', 0, 'Weekend'),
(344, 8, 'March', 2026, 30, 1, NULL, NULL, NULL, '2026-03-30 06:01:00', 1, 'Onsite'),
(345, 8, 'March', 2026, 31, 1, NULL, NULL, NULL, '2026-03-30 06:01:00', 1, 'Onsite'),
(346, 8, 'April', 2026, 1, 1, NULL, NULL, NULL, '2026-03-30 06:01:15', 1, 'Onsite'),
(347, 8, 'April', 2026, 2, 0, NULL, NULL, NULL, '2026-03-30 06:01:15', 0, 'Rest'),
(348, 8, 'April', 2026, 3, 1, NULL, NULL, NULL, '2026-03-30 06:01:15', 1, 'WFH'),
(349, 8, 'April', 2026, 4, 1, NULL, NULL, NULL, '2026-03-30 06:01:15', 1, 'WFH'),
(350, 8, 'April', 2026, 5, 0, NULL, NULL, NULL, '2026-03-30 06:01:15', 0, 'Weekend'),
(351, 8, 'April', 2026, 6, 1, NULL, NULL, NULL, '2026-03-30 06:01:15', 1, 'Onsite'),
(352, 8, 'April', 2026, 7, 1, NULL, NULL, NULL, '2026-03-30 06:01:15', 1, 'Onsite'),
(353, 8, 'April', 2026, 8, 1, NULL, NULL, NULL, '2026-03-30 06:01:15', 1, 'Onsite'),
(354, 8, 'April', 2026, 9, 1, NULL, NULL, NULL, '2026-03-30 06:01:15', 1, 'Onsite'),
(355, 8, 'April', 2026, 10, 0, NULL, NULL, NULL, '2026-03-30 06:01:15', 0, 'Rest'),
(356, 8, 'April', 2026, 11, 1, NULL, NULL, NULL, '2026-03-30 06:01:15', 1, 'WFH'),
(357, 8, 'April', 2026, 12, 0, NULL, NULL, NULL, '2026-03-30 06:01:15', 0, 'Weekend'),
(358, 8, 'April', 2026, 13, 1, NULL, NULL, NULL, '2026-03-30 06:01:15', 1, 'WFH'),
(359, 8, 'April', 2026, 14, 1, NULL, NULL, NULL, '2026-03-30 06:01:15', 1, 'Onsite'),
(360, 8, 'April', 2026, 15, 1, NULL, NULL, NULL, '2026-03-30 06:01:15', 1, 'Onsite'),
(361, 8, 'April', 2026, 16, 1, NULL, NULL, NULL, '2026-03-30 06:01:15', 1, 'Onsite'),
(362, 8, 'April', 2026, 17, 1, NULL, NULL, NULL, '2026-03-30 06:01:15', 1, 'Onsite'),
(363, 8, 'April', 2026, 18, 0, NULL, NULL, NULL, '2026-03-30 06:01:15', 0, 'Rest'),
(364, 8, 'April', 2026, 19, 0, NULL, NULL, NULL, '2026-03-30 06:01:15', 0, 'Weekend'),
(365, 8, 'April', 2026, 20, 1, NULL, NULL, NULL, '2026-03-30 06:01:15', 1, 'WFH'),
(366, 8, 'April', 2026, 21, 1, NULL, NULL, NULL, '2026-03-30 06:01:15', 1, 'WFH'),
(367, 8, 'April', 2026, 22, 1, NULL, NULL, NULL, '2026-03-30 06:01:15', 1, 'WFH'),
(368, 8, 'April', 2026, 23, 1, NULL, NULL, NULL, '2026-03-30 06:01:15', 1, 'Onsite'),
(369, 8, 'April', 2026, 24, 1, NULL, NULL, NULL, '2026-03-30 06:01:15', 1, 'Onsite'),
(370, 8, 'April', 2026, 25, 1, NULL, NULL, NULL, '2026-03-30 06:01:15', 1, 'Onsite'),
(371, 8, 'April', 2026, 26, 0, NULL, NULL, NULL, '2026-03-30 06:01:15', 0, 'Weekend'),
(372, 8, 'April', 2026, 27, 0, NULL, NULL, NULL, '2026-03-30 06:01:15', 0, 'Rest'),
(373, 8, 'April', 2026, 28, 1, NULL, NULL, NULL, '2026-03-30 06:01:15', 1, 'WFH'),
(374, 8, 'April', 2026, 29, 1, NULL, NULL, NULL, '2026-03-30 06:01:15', 1, 'Onsite'),
(375, 8, 'April', 2026, 30, 0, NULL, NULL, NULL, '2026-03-30 06:01:15', 0, 'Rest'),
(376, 2, 'September', 2026, 1, 1, NULL, NULL, NULL, '2026-03-30 06:22:44', 1, 'Onsite'),
(377, 2, 'September', 2026, 2, 1, NULL, NULL, NULL, '2026-03-30 06:22:44', 1, 'Onsite'),
(378, 2, 'September', 2026, 3, 0, NULL, NULL, NULL, '2026-03-30 06:22:44', 0, 'Rest'),
(379, 2, 'September', 2026, 4, 1, NULL, NULL, NULL, '2026-03-30 06:22:44', 1, 'WFH'),
(380, 2, 'September', 2026, 5, 1, NULL, NULL, NULL, '2026-03-30 06:22:44', 1, 'WFH'),
(381, 2, 'September', 2026, 6, 0, NULL, NULL, NULL, '2026-03-30 06:22:44', 0, 'Weekend'),
(382, 2, 'September', 2026, 7, 1, NULL, NULL, NULL, '2026-03-30 06:22:44', 1, 'Onsite'),
(383, 2, 'September', 2026, 8, 1, NULL, NULL, NULL, '2026-03-30 06:22:44', 1, 'Onsite'),
(384, 2, 'September', 2026, 9, 1, NULL, NULL, NULL, '2026-03-30 06:22:44', 1, 'Onsite'),
(385, 2, 'September', 2026, 10, 1, NULL, NULL, NULL, '2026-03-30 06:22:44', 1, 'Onsite'),
(386, 2, 'September', 2026, 11, 0, NULL, NULL, NULL, '2026-03-30 06:22:44', 0, 'Rest'),
(387, 2, 'September', 2026, 12, 1, NULL, NULL, NULL, '2026-03-30 06:22:44', 1, 'WFH'),
(388, 2, 'September', 2026, 13, 0, NULL, NULL, NULL, '2026-03-30 06:22:44', 0, 'Weekend'),
(389, 2, 'September', 2026, 14, 1, NULL, NULL, NULL, '2026-03-30 06:22:44', 1, 'WFH'),
(390, 2, 'September', 2026, 15, 1, NULL, NULL, NULL, '2026-03-30 06:22:44', 1, 'WFH'),
(391, 2, 'September', 2026, 16, 1, NULL, NULL, NULL, '2026-03-30 06:22:44', 1, 'Onsite'),
(392, 2, 'September', 2026, 17, 1, NULL, NULL, NULL, '2026-03-30 06:22:44', 1, 'Onsite'),
(393, 2, 'September', 2026, 18, 1, NULL, NULL, NULL, '2026-03-30 06:22:44', 1, 'Onsite'),
(394, 2, 'September', 2026, 19, 0, NULL, NULL, NULL, '2026-03-30 06:22:44', 0, 'Rest'),
(395, 2, 'September', 2026, 20, 0, NULL, NULL, NULL, '2026-03-30 06:22:44', 0, 'Weekend'),
(396, 2, 'September', 2026, 21, 1, NULL, NULL, NULL, '2026-03-30 06:22:44', 1, 'WFH'),
(397, 2, 'September', 2026, 22, 1, NULL, NULL, NULL, '2026-03-30 06:22:44', 1, 'WFH'),
(398, 2, 'September', 2026, 23, 1, NULL, NULL, NULL, '2026-03-30 06:22:44', 1, 'WFH'),
(399, 2, 'September', 2026, 24, 1, NULL, NULL, NULL, '2026-03-30 06:22:44', 1, 'Onsite'),
(400, 2, 'September', 2026, 25, 1, NULL, NULL, NULL, '2026-03-30 06:22:44', 1, 'Onsite'),
(401, 2, 'September', 2026, 26, 1, NULL, NULL, NULL, '2026-03-30 06:22:44', 1, 'Onsite'),
(402, 2, 'September', 2026, 27, 0, NULL, NULL, NULL, '2026-03-30 06:22:44', 0, 'Weekend'),
(403, 2, 'September', 2026, 28, 0, NULL, NULL, NULL, '2026-03-30 06:22:44', 0, 'Rest'),
(404, 2, 'September', 2026, 29, 1, NULL, NULL, NULL, '2026-03-30 06:22:44', 1, 'Onsite'),
(405, 2, 'September', 2026, 30, 1, NULL, NULL, NULL, '2026-03-30 06:22:44', 1, 'Onsite'),
(406, 2, 'October', 2026, 1, 0, NULL, NULL, NULL, '2026-03-30 06:22:48', 0, 'Rest'),
(407, 2, 'October', 2026, 2, 1, NULL, NULL, NULL, '2026-03-30 06:22:48', 1, 'WFH'),
(408, 2, 'October', 2026, 3, 1, NULL, NULL, NULL, '2026-03-30 06:22:48', 1, 'WFH'),
(409, 2, 'October', 2026, 4, 0, NULL, NULL, NULL, '2026-03-30 06:22:48', 0, 'Weekend'),
(410, 2, 'October', 2026, 5, 1, NULL, NULL, NULL, '2026-03-30 06:22:48', 1, 'Onsite'),
(411, 2, 'October', 2026, 6, 1, NULL, NULL, NULL, '2026-03-30 06:22:48', 1, 'Onsite'),
(412, 2, 'October', 2026, 7, 1, NULL, NULL, NULL, '2026-03-30 06:22:48', 1, 'Onsite'),
(413, 2, 'October', 2026, 8, 1, NULL, NULL, NULL, '2026-03-30 06:22:48', 1, 'Onsite'),
(414, 2, 'October', 2026, 9, 0, NULL, NULL, NULL, '2026-03-30 06:22:48', 0, 'Rest'),
(415, 2, 'October', 2026, 10, 1, NULL, NULL, NULL, '2026-03-30 06:22:48', 1, 'WFH'),
(416, 2, 'October', 2026, 11, 0, NULL, NULL, NULL, '2026-03-30 06:22:48', 0, 'Weekend'),
(417, 2, 'October', 2026, 12, 1, NULL, NULL, NULL, '2026-03-30 06:22:48', 1, 'WFH'),
(418, 2, 'October', 2026, 13, 1, NULL, NULL, NULL, '2026-03-30 06:22:48', 1, 'Onsite'),
(419, 2, 'October', 2026, 14, 1, NULL, NULL, NULL, '2026-03-30 06:22:48', 1, 'Onsite'),
(420, 2, 'October', 2026, 15, 1, NULL, NULL, NULL, '2026-03-30 06:22:48', 1, 'Onsite'),
(421, 2, 'October', 2026, 16, 1, NULL, NULL, NULL, '2026-03-30 06:22:48', 1, 'Onsite'),
(422, 2, 'October', 2026, 17, 0, NULL, NULL, NULL, '2026-03-30 06:22:48', 0, 'Rest'),
(423, 2, 'October', 2026, 18, 0, NULL, NULL, NULL, '2026-03-30 06:22:48', 0, 'Weekend'),
(424, 2, 'October', 2026, 19, 1, NULL, NULL, NULL, '2026-03-30 06:22:48', 1, 'WFH'),
(425, 2, 'October', 2026, 20, 1, NULL, NULL, NULL, '2026-03-30 06:22:48', 1, 'WFH'),
(426, 2, 'October', 2026, 21, 1, NULL, NULL, NULL, '2026-03-30 06:22:48', 1, 'Onsite'),
(427, 2, 'October', 2026, 22, 1, NULL, NULL, NULL, '2026-03-30 06:22:48', 1, 'Onsite'),
(428, 2, 'October', 2026, 23, 1, NULL, NULL, NULL, '2026-03-30 06:22:48', 1, 'Onsite'),
(429, 2, 'October', 2026, 24, 1, NULL, NULL, NULL, '2026-03-30 06:22:48', 1, 'Onsite'),
(430, 2, 'October', 2026, 25, 0, NULL, NULL, NULL, '2026-03-30 06:22:48', 0, 'Weekend'),
(431, 2, 'October', 2026, 26, 0, NULL, NULL, NULL, '2026-03-30 06:22:48', 0, 'Rest'),
(432, 2, 'October', 2026, 27, 1, NULL, NULL, NULL, '2026-03-30 06:22:48', 1, 'WFH'),
(433, 2, 'October', 2026, 28, 1, NULL, NULL, NULL, '2026-03-30 06:22:48', 1, 'WFH'),
(434, 2, 'October', 2026, 29, 0, NULL, NULL, NULL, '2026-03-30 06:22:48', 0, 'Rest'),
(435, 2, 'October', 2026, 30, 1, NULL, NULL, NULL, '2026-03-30 06:22:48', 1, 'WFH'),
(436, 2, 'October', 2026, 31, 1, NULL, NULL, NULL, '2026-03-30 06:22:48', 1, 'WFH');

-- --------------------------------------------------------

--
-- Table structure for table `notification_logs`
--

CREATE TABLE `notification_logs` (
  `id` int(11) NOT NULL,
  `recipient_id` int(11) NOT NULL,
  `recipient_type` enum('student','advisor','superadmin') NOT NULL,
  `type` varchar(50) NOT NULL,
  `message` text DEFAULT NULL,
  `request_id` int(11) DEFAULT NULL,
  `is_read` tinyint(4) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notification_logs`
--

INSERT INTO `notification_logs` (`id`, `recipient_id`, `recipient_type`, `type`, `message`, `request_id`, `is_read`, `created_at`) VALUES
(1, 9, 'advisor', 'password_reset', 'Password reset request from Kirk Hammet L. Dela Cruz (kirkkhammetdelacruz@gmail.com) - Student under your supervision', NULL, 0, '2026-04-30 08:34:45'),
(2, 9, 'advisor', 'password_reset', 'Password reset request from Kirk Hammet L. Dela Cruz (kirkkhammetdelacruz@gmail.com) - Student under your supervision', NULL, 0, '2026-04-30 08:39:54'),
(3, 9, 'advisor', 'password_reset', 'Password reset request from Kirk Hammet L. Dela Cruz (kirkkhammetdelacruz@gmail.com) - Student under your supervision', NULL, 0, '2026-04-30 08:45:34'),
(4, 9, 'advisor', 'password_reset', 'Kirk Hammet L. Dela Cruz requested a password reset', 4, 0, '2026-04-30 08:50:10'),
(5, 9, 'advisor', 'password_reset', 'Kirk Hammet L. Dela Cruz requested a password reset', 5, 0, '2026-04-30 09:20:37'),
(6, 9, 'advisor', 'password_reset', 'Kirk Hammet L. Dela Cruz requested a password reset', 6, 0, '2026-04-30 09:28:22'),
(7, 9, 'advisor', 'password_reset', 'Kirk Hammet L. Dela Cruz requested a password reset', 7, 0, '2026-04-30 09:33:18'),
(8, 9, 'advisor', 'password_reset', 'Kirk Hammet L. Dela Cruz requested a password reset', 8, 0, '2026-04-30 10:07:47'),
(9, 9, 'advisor', 'password_reset', 'Kirk Hammet L. Dela Cruz requested a password reset', 9, 0, '2026-04-30 11:11:55'),
(10, 14, '', 'password_reset', 'Carlo M Bautista (advisor) requested a password reset', 10, 0, '2026-04-30 11:32:19'),
(11, 9, 'advisor', 'requirement', 'Student uploaded Endorsement', NULL, 0, '2026-04-30 13:34:34'),
(12, 9, 'advisor', 'requirement', 'Student uploaded Endorsement', NULL, 0, '2026-04-30 13:35:14'),
(13, 9, 'advisor', 'requirement', 'Student uploaded Endorsement', NULL, 0, '2026-04-30 13:37:14'),
(14, 9, 'advisor', 'requirement', 'Student uploaded Endorsement', NULL, 0, '2026-04-30 13:44:10'),
(15, 2, 'student', 'requirement', 'Your Moa has been rejected', NULL, 1, '2026-04-30 14:41:49'),
(16, 2, 'student', 'requirement', 'Your Endorsement has been rejected', NULL, 1, '2026-04-30 14:41:51'),
(17, 2, 'student', 'requirement', 'Your Intent has been rejected', NULL, 1, '2026-04-30 14:41:52'),
(18, 2, 'student', 'requirement', 'Your Endorsement was rejected. Reason: . Please upload a new file.', NULL, 1, '2026-04-30 14:45:11'),
(19, 2, 'student', 'requirement', 'Your Moa was rejected. Reason: . Please upload a new file.', NULL, 1, '2026-04-30 14:45:13'),
(20, 2, 'student', 'requirement', 'Your Intent was rejected. Reason: . Please upload a new file.', NULL, 1, '2026-04-30 14:45:14'),
(21, 2, 'student', 'requirement', 'Your Endorsement has been approved!', NULL, 1, '2026-05-01 12:29:47'),
(22, 14, '', 'password_reset', 'Cecil B. Cajandab (super_admin) requested a password reset', 11, 0, '2026-05-01 12:44:25'),
(23, 9, 'advisor', 'password_reset', 'Student Kirk Hammet L. Dela Cruz requested a password reset', 12, 0, '2026-05-01 12:45:02'),
(24, 2, 'student', 'requirement', 'Your Endorsement was rejected. Reason: . Please upload a new file.', NULL, 1, '2026-05-01 14:38:57'),
(25, 2, 'student', 'requirement', 'Your Intent was rejected. Reason: . Please upload a new file.', NULL, 1, '2026-05-01 14:38:59'),
(26, 2, 'student', 'requirement', 'Your Endorsement has been approved!', NULL, 1, '2026-05-01 14:47:04'),
(27, 2, 'student', 'requirement', 'Your Endorsement has been approved!', NULL, 1, '2026-05-01 14:51:43'),
(28, 2, 'student', 'requirement', 'Your Endorsement has been approved!', NULL, 1, '2026-05-01 14:54:04'),
(29, 2, 'student', 'requirement', 'Your Endorsement has been approved!', NULL, 1, '2026-05-01 14:57:39'),
(30, 2, 'student', 'requirement', 'Your Endorsement has been approved!', NULL, 1, '2026-05-01 14:57:42'),
(31, 9, 'advisor', 'requirement_upload', '???? Kirk Hammet L. Dela Cruz uploaded: Memorandum of Agreement (MOA)', NULL, 0, '2026-05-01 15:06:28'),
(32, 9, 'advisor', 'requirement_upload', '???? Kirk Hammet L. Dela Cruz uploaded: Letter of Intent', NULL, 0, '2026-05-01 15:15:25'),
(33, 9, 'advisor', 'requirement_upload', '???? Kirk Hammet L. Dela Cruz uploaded: Endorsement Letter', NULL, 0, '2026-05-01 15:19:50'),
(34, 9, 'advisor', 'requirement_upload', '???? Kirk Hammet L. Dela Cruz uploaded: Endorsement Letter', NULL, 0, '2026-05-01 15:20:31'),
(35, 2, 'student', 'requirement', 'Your Endorsement was rejected. Reason: . Please upload a new file.', NULL, 1, '2026-05-01 15:34:21'),
(36, 9, 'advisor', 'requirement_upload', '???? Kirk Hammet L. Dela Cruz uploaded: Endorsement Letter', NULL, 0, '2026-05-01 15:45:23'),
(37, 2, 'student', 'requirement', 'Your Endorsement has been approved!', NULL, 0, '2026-05-01 15:45:52');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_requests`
--

CREATE TABLE `password_reset_requests` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `user_type` enum('student','advisor') NOT NULL,
  `reset_key` varchar(64) DEFAULT NULL,
  `reset_token` varchar(64) DEFAULT NULL,
  `status` enum('pending','approved','expired','used') DEFAULT 'pending',
  `requested_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `expires_at` timestamp NULL DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `approved_by` int(11) DEFAULT NULL,
  `notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_reset_requests`
--

INSERT INTO `password_reset_requests` (`id`, `user_id`, `user_type`, `reset_key`, `reset_token`, `status`, `requested_at`, `expires_at`, `approved_at`, `approved_by`, `notes`) VALUES
(11, 14, 'advisor', '390869b1f8c713d8a8c7a7d82a4eae6f56415ec286d28d5a7f559ca30984f8ad', NULL, 'pending', '2026-05-01 12:44:25', '2026-05-02 12:44:25', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pattern_details`
--

CREATE TABLE `pattern_details` (
  `id` int(11) NOT NULL,
  `pattern_id` int(11) NOT NULL,
  `week_number` int(11) NOT NULL,
  `day_of_week` int(11) NOT NULL,
  `work_type` enum('Onsite','WFH','Rest') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pattern_details`
--

INSERT INTO `pattern_details` (`id`, `pattern_id`, `week_number`, `day_of_week`, `work_type`) VALUES
(1, 1, 1, 1, 'Onsite'),
(2, 1, 1, 2, 'Onsite'),
(3, 1, 1, 3, 'Onsite'),
(4, 1, 1, 4, 'Rest'),
(5, 1, 1, 5, 'WFH'),
(6, 1, 1, 6, 'WFH'),
(7, 1, 2, 1, 'WFH'),
(8, 1, 2, 2, 'Onsite'),
(9, 1, 2, 3, 'Onsite'),
(10, 1, 2, 4, 'Onsite'),
(11, 1, 2, 5, 'Rest'),
(12, 1, 2, 6, 'WFH'),
(13, 1, 3, 1, 'WFH'),
(14, 1, 3, 2, 'WFH'),
(15, 1, 3, 3, 'Onsite'),
(16, 1, 3, 4, 'Onsite'),
(17, 1, 3, 5, 'Onsite'),
(18, 1, 3, 6, 'Rest'),
(19, 1, 4, 1, 'Rest'),
(20, 1, 4, 2, 'WFH'),
(21, 1, 4, 3, 'WFH'),
(22, 1, 4, 4, 'Onsite'),
(23, 1, 4, 5, 'Onsite'),
(24, 1, 4, 6, 'Onsite');

-- --------------------------------------------------------

--
-- Table structure for table `positions`
--

CREATE TABLE `positions` (
  `id` int(11) NOT NULL,
  `position_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `positions`
--

INSERT INTO `positions` (`id`, `position_name`, `description`, `department`, `is_active`, `created_at`) VALUES
(1, 'Graphic Designer', 'Create visual concepts and designs', 'Creative', 1, '2026-02-23 10:24:21'),
(2, 'Web Developer', 'Develop and maintain websites', 'IT', 1, '2026-02-23 10:24:21'),
(3, 'Mobile Developer', 'Create mobile applications', 'IT', 1, '2026-02-23 10:24:21'),
(4, 'Data Analyst', 'Analyze and interpret data', 'Analytics', 1, '2026-02-23 10:24:21'),
(5, 'Network Technician', 'Maintain network infrastructure', 'IT', 1, '2026-02-23 10:24:21'),
(6, 'Technical Support', 'Provide technical assistance', 'IT Support', 1, '2026-02-23 10:24:21');

-- --------------------------------------------------------

--
-- Table structure for table `professor_schedules`
--

CREATE TABLE `professor_schedules` (
  `id` int(11) NOT NULL,
  `advisor_id` int(11) NOT NULL,
  `pattern_id` int(11) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `professor_schedules`
--

INSERT INTO `professor_schedules` (`id`, `advisor_id`, `pattern_id`, `start_date`, `end_date`, `is_active`, `created_at`) VALUES
(1, 9, 1, '2026-01-01', NULL, 1, '2026-03-10 12:49:15'),
(2, 10, 1, '2026-01-01', NULL, 1, '2026-03-10 12:49:16'),
(3, 11, 1, '2026-01-01', NULL, 1, '2026-03-10 12:49:16');

-- --------------------------------------------------------

--
-- Table structure for table `quick_actions`
--

CREATE TABLE `quick_actions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `action_name` varchar(100) NOT NULL,
  `is_completed` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `quick_actions`
--

INSERT INTO `quick_actions` (`id`, `user_id`, `action_name`, `is_completed`, `created_at`) VALUES
(1, 1, 'Required Hours', 0, '2026-02-23 11:01:41'),
(2, 2, 'Required Hours', 0, '2026-02-23 11:01:41'),
(4, 1, 'Required Hours', 1, '2026-02-23 11:01:41'),
(5, 2, 'Required Hours', 1, '2026-02-23 11:01:41');

-- --------------------------------------------------------

--
-- Table structure for table `recent_records`
--

CREATE TABLE `recent_records` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `date` varchar(20) DEFAULT NULL,
  `record_type` varchar(50) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `recent_records`
--

INSERT INTO `recent_records` (`id`, `user_id`, `date`, `record_type`, `status`, `created_at`) VALUES
(1, 1, '02/05/26', 'Attendance', 'Present', '2026-02-23 11:01:41'),
(2, 2, '02/05/26', 'Attendance', 'Present', '2026-02-23 11:01:41');

-- --------------------------------------------------------

--
-- Table structure for table `requirements`
--

CREATE TABLE `requirements` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `requirement_type` enum('endorsement','moa','intent','endorsement_letter','intent_letter') NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `file_size` int(11) DEFAULT NULL,
  `file_type` varchar(100) DEFAULT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `reviewed_by` int(11) DEFAULT NULL,
  `comments` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `requirements`
--

INSERT INTO `requirements` (`id`, `user_id`, `requirement_type`, `file_name`, `file_path`, `file_size`, `file_type`, `status`, `uploaded_at`, `reviewed_at`, `reviewed_by`, `comments`) VALUES
(28, 2, 'endorsement', 'endorsement.pdf', 'uploads/requirements/2/endorsement_1777650323_69f4ca938df2a.pdf', 522470, '0', 'approved', '2026-05-01 15:45:23', '2026-05-01 15:45:52', 9, '');

-- --------------------------------------------------------

--
-- Table structure for table `requirements_settings`
--

CREATE TABLE `requirements_settings` (
  `id` int(11) NOT NULL,
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `requirements_settings`
--

INSERT INTO `requirements_settings` (`id`, `setting_key`, `setting_value`, `description`) VALUES
(1, 'max_file_size', '5242880', 'Maximum file size in bytes (5MB)'),
(2, 'allowed_file_types', 'pdf,doc,docx,jpg,jpeg,png', 'Allowed file extensions');

-- --------------------------------------------------------

--
-- Table structure for table `schedule_patterns`
--

CREATE TABLE `schedule_patterns` (
  `id` int(11) NOT NULL,
  `pattern_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `schedule_patterns`
--

INSERT INTO `schedule_patterns` (`id`, `pattern_name`, `description`, `is_active`, `created_at`) VALUES
(1, '3-1-2 Monday-Saturday Pattern', '3 days onsite, 1 day rest, 2 days WFH - Monday to Saturday', 1, '2026-03-10 12:49:15');

-- --------------------------------------------------------

--
-- Table structure for table `schools`
--

CREATE TABLE `schools` (
  `id` int(11) NOT NULL,
  `school_name` varchar(200) NOT NULL,
  `abbreviation` varchar(50) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `contact_email` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `schools`
--

INSERT INTO `schools` (`id`, `school_name`, `abbreviation`, `address`, `contact_email`, `is_active`, `created_at`) VALUES
(1, 'Kolehiyo ng Lungsod ng Dasmarinas', 'KLD', 'Dasmarinas City, Cavite', NULL, 1, '2026-02-23 10:24:21'),
(2, 'National College of Science and Technology', 'NCST', 'Dasmarinas City, Cavite', NULL, 1, '2026-02-23 10:24:21'),
(3, 'De La Salle University - Dasmarinas', 'DLSU-D', 'Dasmarinas City, Cavite', NULL, 1, '2026-02-23 10:24:21'),
(4, 'University of Perpetual Help', 'UPH', 'Dasmarinas City, Cavite', NULL, 1, '2026-02-23 10:24:21'),
(5, 'Emilio Aguinaldo College', 'EAC', 'Dasmarinas City, Cavite', NULL, 1, '2026-02-23 10:24:21');

-- --------------------------------------------------------

--
-- Table structure for table `system_settings`
--

CREATE TABLE `system_settings` (
  `id` int(11) NOT NULL,
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `mode` enum('automatic','manual') DEFAULT 'automatic',
  `description` varchar(255) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `system_settings`
--

INSERT INTO `system_settings` (`id`, `setting_key`, `setting_value`, `mode`, `description`, `updated_at`) VALUES
(1, 'schedule_start_time_month_3', '08:00', 'automatic', NULL, '2026-03-30 06:06:09'),
(2, 'schedule_end_time_month_3', '17:00', 'automatic', NULL, '2026-03-30 06:06:09'),
(11, 'schedule_mode_month_1', 'automatic', 'automatic', 'Schedule mode for month', '2026-03-30 06:24:05'),
(12, 'schedule_mode_month_2', 'automatic', 'automatic', 'Schedule mode for month', '2026-03-30 06:24:05'),
(13, 'schedule_mode_month_3', 'automatic', 'automatic', 'Schedule mode for month', '2026-03-30 06:24:05'),
(14, 'schedule_mode_month_4', 'automatic', 'automatic', 'Schedule mode for month', '2026-03-30 06:24:05'),
(15, 'schedule_mode_month_5', 'automatic', 'automatic', 'Schedule mode for month', '2026-03-30 06:24:05'),
(16, 'schedule_mode_month_6', 'automatic', 'automatic', 'Schedule mode for month', '2026-03-30 06:24:05'),
(17, 'schedule_mode_month_7', 'automatic', 'automatic', 'Schedule mode for month', '2026-03-30 06:24:05'),
(18, 'schedule_mode_month_8', 'automatic', 'automatic', 'Schedule mode for month', '2026-03-30 06:24:05'),
(19, 'schedule_mode_month_9', 'automatic', 'automatic', 'Schedule mode for month', '2026-03-30 06:24:05'),
(20, 'schedule_mode_month_10', 'automatic', 'automatic', 'Schedule mode for month', '2026-03-30 06:24:05'),
(21, 'schedule_mode_month_11', 'automatic', 'automatic', 'Schedule mode for month', '2026-03-30 06:24:05'),
(22, 'schedule_mode_month_12', 'automatic', 'automatic', 'Schedule mode for month', '2026-03-30 06:24:05'),
(23, 'schedule_start_time_month_4', '09:00', 'automatic', 'Start time for month 4 (set by JM L Dominguiano)', '2026-04-30 09:54:25'),
(24, 'schedule_end_time_month_4', '18:00', 'automatic', 'End time for month 4 (set by JM L Dominguiano)', '2026-04-30 09:54:25');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `advisor` varchar(50) DEFAULT NULL,
  `position` varchar(50) DEFAULT NULL,
  `required_hours` int(11) DEFAULT 500,
  `school` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `username`, `email`, `password`, `advisor`, `position`, `required_hours`, `school`, `created_at`) VALUES
(1, 'Admin User', 'admin', 'admin@tesda.edu', '$2y$10$YourHashedPasswordHere', 'Sir Carlo', 'Developer', 486, 'DLSU', '2026-02-23 10:08:08'),
(2, 'Kirk Hammet L. Dela Cruz', 'kirk_hammet_l_dela_c_756', 'kirkkhammetdelacruz@gmail.com', '$2y$10$1rAQ5slfINfaiX32DtG4oun/S7gtHMVeT5AkL3EYce9DJaBYXPNbK', 'JM L Dominguiano', 'Graphic Designer', 486, 'Kolehiyo ng Lungsod ng Dasmarinas', '2026-02-23 10:52:40'),
(4, 'testhuman', 'testhuman_432', 'testing@gmail.com', '$2y$10$HTGivbE9/ijwZAUXU3vS/OVVjTjVw3aCnIZL5N3e5zo4HVlajp/Dm', 'Carlo M Bautista', 'Developer', 486, 'Kolehiyo ng Lungsod ng Dasmarinas', '2026-02-26 10:08:23'),
(5, 'John Michael', 'john_michael_290', 'johnmichaeltamundong@gmail.com', '$2y$10$JWHNWDKNwczmmpmv886LK.vj2lJJ32uaqT.UC0ZyhoOWX9AdDs0yu', 'JM L Dominguiano', 'Data Analyst', 486, 'Kolehiyo ng Lungsod ng Dasmarinas', '2026-02-27 03:32:20'),
(6, 'Ronielyn Sarmiento', 'ronielyn_sarmiento_232', 'ronielynsarmiento@gmail.com', '$2y$10$zuyJ.nYXd8y1tNNg5GUUROtyJ1KWr4h.08.lcQCDxAp98JJgKeAQu', 'JM L Dominguiano', 'Developer', 486, 'Kolehiyo ng Lungsod ng Dasmarinas', '2026-02-28 11:46:11'),
(7, 'Ronielyn', 'ronielyn_560', 'ronielyn@gmail.com', '$2y$10$4lM1Cp301jUobp5OZzMNPu5JpKk6CsqNkYtuo6CFw/NO0OsSDZ9/C', 'JM L Dominguiano', 'Data Analyst', 486, 'Kolehiyo ng Lungsod ng Dasmarinas', '2026-02-28 11:48:32'),
(8, 'Jam', 'jam_130', 'jam@tesda.edu.ph', '$2y$10$SEU9j1Y3CxBIgC0W6prdPOqgUqV0hqp1sP.513nkyY3mKtApIK4wq', 'Carlo M Bautista', 'Graphic Designer', 500, 'Kolehiyo ng Lungsod ng Dasmarinas', '2026-03-30 06:00:51');

-- --------------------------------------------------------

--
-- Table structure for table `user_assignments`
--

CREATE TABLE `user_assignments` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `work_days` varchar(50) DEFAULT '5 days',
  `assigned_company` varchar(100) DEFAULT NULL,
  `position` varchar(100) DEFAULT NULL,
  `supervisor_id` int(11) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_assignments`
--

INSERT INTO `user_assignments` (`id`, `user_id`, `work_days`, `assigned_company`, `position`, `supervisor_id`, `start_date`, `end_date`, `created_at`, `updated_at`) VALUES
(1, 2, '5 days', 'DTC Liaison Officer TVI Representative', 'Graphic Designer', 9, '2026-02-01', NULL, '2026-02-26 08:29:21', '2026-02-26 10:33:31'),
(2, 1, '5 days', 'DTAC', 'Developer', NULL, NULL, NULL, '2026-02-26 09:51:43', '2026-02-26 09:51:43'),
(4, 4, '5 days', 'DTC Laboratory Technician Tool Keeper', 'Developer', 10, NULL, NULL, '2026-02-26 10:08:35', '2026-02-26 10:33:31'),
(5, 5, '5 days', 'DTC Liaison Officer TVI Representative', 'Data Analyst', 9, NULL, NULL, '2026-02-27 03:33:07', '2026-02-27 03:33:07'),
(6, 7, '5 days', 'DTC Liaison Officer TVI Representative', 'Data Analyst', 9, NULL, NULL, '2026-02-28 11:49:04', '2026-02-28 11:49:04'),
(7, 8, 'Monday-Saturday', 'DTC Laboratory Technician Tool Keeper', 'Graphic Designer', 10, NULL, NULL, '2026-03-30 06:01:00', '2026-03-30 06:01:00');

-- --------------------------------------------------------

--
-- Table structure for table `user_requirements`
--

CREATE TABLE `user_requirements` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `requirement_name` varchar(200) NOT NULL,
  `requirement_type` varchar(100) DEFAULT NULL,
  `file_name` varchar(255) DEFAULT NULL,
  `file_path` varchar(500) DEFAULT NULL,
  `file_size` int(11) DEFAULT NULL,
  `file_type` varchar(50) DEFAULT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `admin_comment` text DEFAULT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_requirements`
--

INSERT INTO `user_requirements` (`id`, `user_id`, `requirement_name`, `requirement_type`, `file_name`, `file_path`, `file_size`, `file_type`, `status`, `admin_comment`, `uploaded_at`, `updated_at`) VALUES
(1, 2, 'OJT Agreement Form', 'document', NULL, NULL, NULL, NULL, 'approved', NULL, '2026-02-26 08:29:21', '2026-02-26 08:29:21'),
(2, 2, 'Endorsement Letter', 'document', NULL, NULL, NULL, NULL, 'pending', NULL, '2026-02-26 08:29:21', '2026-02-26 08:29:21'),
(3, 2, 'Company Acceptance', 'document', NULL, NULL, NULL, NULL, 'pending', NULL, '2026-02-26 08:29:21', '2026-02-26 08:29:21');

-- --------------------------------------------------------

--
-- Table structure for table `weekly_schedule`
--

CREATE TABLE `weekly_schedule` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `day_of_week` varchar(20) DEFAULT NULL,
  `date_number` int(11) DEFAULT NULL,
  `month` varchar(20) DEFAULT NULL,
  `year` int(11) DEFAULT NULL,
  `time_slot` varchar(50) DEFAULT NULL,
  `shift_type` varchar(50) DEFAULT NULL,
  `work_type` enum('Onsite','WFH','Rest','Weekend') DEFAULT 'Onsite',
  `status` varchar(50) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `weekly_schedule`
--

INSERT INTO `weekly_schedule` (`id`, `user_id`, `day_of_week`, `date_number`, `month`, `year`, `time_slot`, `shift_type`, `work_type`, `status`, `notes`, `created_at`) VALUES
(1, 2, 'Monday', 22, 'February', 2026, '8 AM - 5 PM', 'Regular', 'Onsite', 'Regular', NULL, '2026-02-26 08:29:21'),
(2, 2, 'Tuesday', 23, 'February', 2026, '8 AM - 5 PM', 'Regular', 'Onsite', 'Half-day', NULL, '2026-02-26 08:29:21'),
(3, 2, 'Wednesday', 24, 'February', 2026, '8 AM - 5 PM', 'Regular', 'Onsite', 'Regular', NULL, '2026-02-26 08:29:21'),
(4, 2, 'Monday', 22, 'February', 2026, '8 AM - 5 PM', 'Regular', 'Onsite', 'Regular', NULL, '2026-02-26 09:41:31'),
(5, 2, 'Tuesday', 23, 'February', 2026, '8 AM - 5 PM', 'Regular', 'Onsite', 'Half-day', NULL, '2026-02-26 09:41:31'),
(6, 2, 'Wednesday', 24, 'February', 2026, '8 AM - 5 PM', 'Regular', 'Onsite', 'Regular', NULL, '2026-02-26 09:41:31'),
(33, 2, 'Wednesday', 1, 'April', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:18:50'),
(34, 2, 'Thursday', 2, 'April', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 13:18:50'),
(35, 2, 'Friday', 3, 'April', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:18:50'),
(36, 2, 'Saturday', 4, 'April', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:18:50'),
(37, 2, 'Monday', 6, 'April', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:18:50'),
(38, 2, 'Tuesday', 7, 'April', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:18:50'),
(39, 2, 'Wednesday', 8, 'April', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:18:50'),
(40, 2, 'Thursday', 9, 'April', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:18:50'),
(41, 2, 'Friday', 10, 'April', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 13:18:50'),
(42, 2, 'Saturday', 11, 'April', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:18:50'),
(43, 2, 'Monday', 13, 'April', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:18:50'),
(44, 2, 'Tuesday', 14, 'April', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:18:50'),
(45, 2, 'Wednesday', 15, 'April', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:18:50'),
(46, 2, 'Thursday', 16, 'April', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:18:50'),
(47, 2, 'Friday', 17, 'April', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:18:50'),
(48, 2, 'Saturday', 18, 'April', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 13:18:50'),
(49, 2, 'Monday', 20, 'April', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:18:50'),
(50, 2, 'Tuesday', 21, 'April', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:18:50'),
(51, 2, 'Wednesday', 22, 'April', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:18:50'),
(52, 2, 'Thursday', 23, 'April', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:18:50'),
(53, 2, 'Friday', 24, 'April', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:18:50'),
(54, 2, 'Saturday', 25, 'April', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:18:50'),
(55, 2, 'Monday', 27, 'April', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 13:18:50'),
(56, 2, 'Tuesday', 28, 'April', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:18:50'),
(57, 2, 'Wednesday', 29, 'April', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:18:50'),
(58, 2, 'Thursday', 30, 'April', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 13:18:50'),
(59, 2, 'Friday', 1, 'May', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:18:53'),
(60, 2, 'Saturday', 2, 'May', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:18:53'),
(61, 2, 'Monday', 4, 'May', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:18:53'),
(62, 2, 'Tuesday', 5, 'May', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:18:53'),
(63, 2, 'Wednesday', 6, 'May', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:18:53'),
(64, 2, 'Thursday', 7, 'May', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 13:18:53'),
(65, 2, 'Friday', 8, 'May', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 13:18:53'),
(66, 2, 'Saturday', 9, 'May', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:18:53'),
(67, 2, 'Monday', 11, 'May', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:18:53'),
(68, 2, 'Tuesday', 12, 'May', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:18:53'),
(69, 2, 'Wednesday', 13, 'May', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:18:53'),
(70, 2, 'Thursday', 14, 'May', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:18:53'),
(71, 2, 'Friday', 15, 'May', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:18:53'),
(72, 2, 'Saturday', 16, 'May', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 13:18:53'),
(73, 2, 'Monday', 18, 'May', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:18:53'),
(74, 2, 'Tuesday', 19, 'May', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:18:53'),
(75, 2, 'Wednesday', 20, 'May', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:18:53'),
(76, 2, 'Thursday', 21, 'May', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:18:53'),
(77, 2, 'Friday', 22, 'May', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:18:53'),
(78, 2, 'Saturday', 23, 'May', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:18:53'),
(79, 2, 'Monday', 25, 'May', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 13:18:53'),
(80, 2, 'Tuesday', 26, 'May', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:18:53'),
(81, 2, 'Wednesday', 27, 'May', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:18:53'),
(82, 2, 'Thursday', 28, 'May', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:18:53'),
(83, 2, 'Friday', 29, 'May', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:18:53'),
(84, 2, 'Saturday', 30, 'May', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:18:53'),
(85, 2, 'Monday', 1, 'June', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:12'),
(86, 2, 'Tuesday', 2, 'June', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:12'),
(87, 2, 'Wednesday', 3, 'June', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:12'),
(88, 2, 'Thursday', 4, 'June', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 13:19:12'),
(89, 2, 'Friday', 5, 'June', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:19:12'),
(90, 2, 'Saturday', 6, 'June', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:19:12'),
(91, 2, 'Monday', 8, 'June', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:19:12'),
(92, 2, 'Tuesday', 9, 'June', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:12'),
(93, 2, 'Wednesday', 10, 'June', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:12'),
(94, 2, 'Thursday', 11, 'June', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:12'),
(95, 2, 'Friday', 12, 'June', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 13:19:12'),
(96, 2, 'Saturday', 13, 'June', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:19:12'),
(97, 2, 'Monday', 15, 'June', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:19:12'),
(98, 2, 'Tuesday', 16, 'June', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:19:12'),
(99, 2, 'Wednesday', 17, 'June', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:12'),
(100, 2, 'Thursday', 18, 'June', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:12'),
(101, 2, 'Friday', 19, 'June', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:12'),
(102, 2, 'Saturday', 20, 'June', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 13:19:12'),
(103, 2, 'Monday', 22, 'June', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 13:19:12'),
(104, 2, 'Tuesday', 23, 'June', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:19:12'),
(105, 2, 'Wednesday', 24, 'June', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:19:12'),
(106, 2, 'Thursday', 25, 'June', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:12'),
(107, 2, 'Friday', 26, 'June', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:12'),
(108, 2, 'Saturday', 27, 'June', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:12'),
(109, 2, 'Monday', 29, 'June', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:12'),
(110, 2, 'Tuesday', 30, 'June', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:12'),
(111, 2, 'Wednesday', 1, 'July', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:16'),
(112, 2, 'Thursday', 2, 'July', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 13:19:16'),
(113, 2, 'Friday', 3, 'July', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:19:16'),
(114, 2, 'Saturday', 4, 'July', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:19:16'),
(115, 2, 'Monday', 6, 'July', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:16'),
(116, 2, 'Tuesday', 7, 'July', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:16'),
(117, 2, 'Wednesday', 8, 'July', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:16'),
(118, 2, 'Thursday', 9, 'July', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:16'),
(119, 2, 'Friday', 10, 'July', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 13:19:16'),
(120, 2, 'Saturday', 11, 'July', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:19:16'),
(121, 2, 'Monday', 13, 'July', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:19:16'),
(122, 2, 'Tuesday', 14, 'July', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:16'),
(123, 2, 'Wednesday', 15, 'July', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:16'),
(124, 2, 'Thursday', 16, 'July', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:16'),
(125, 2, 'Friday', 17, 'July', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:16'),
(126, 2, 'Saturday', 18, 'July', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 13:19:16'),
(127, 2, 'Monday', 20, 'July', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:19:16'),
(128, 2, 'Tuesday', 21, 'July', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:19:16'),
(129, 2, 'Wednesday', 22, 'July', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:19:16'),
(130, 2, 'Thursday', 23, 'July', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:16'),
(131, 2, 'Friday', 24, 'July', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:16'),
(132, 2, 'Saturday', 25, 'July', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:16'),
(133, 2, 'Monday', 27, 'July', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 13:19:16'),
(134, 2, 'Tuesday', 28, 'July', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:19:16'),
(135, 2, 'Wednesday', 29, 'July', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 13:19:16'),
(136, 2, 'Thursday', 30, 'July', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 13:19:16'),
(137, 2, 'Friday', 31, 'July', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 13:19:16'),
(138, 2, 'Monday', 2, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:12'),
(139, 2, 'Tuesday', 3, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:12'),
(140, 2, 'Wednesday', 4, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:12'),
(141, 2, 'Thursday', 5, 'March', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 14:05:12'),
(142, 2, 'Friday', 6, 'March', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:05:13'),
(143, 2, 'Saturday', 7, 'March', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:05:13'),
(144, 2, 'Monday', 9, 'March', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:05:13'),
(145, 2, 'Tuesday', 10, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:13'),
(146, 2, 'Wednesday', 11, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:13'),
(147, 2, 'Thursday', 12, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:13'),
(148, 2, 'Friday', 13, 'March', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 14:05:13'),
(149, 2, 'Saturday', 14, 'March', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:05:13'),
(150, 2, 'Monday', 16, 'March', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:05:13'),
(151, 2, 'Tuesday', 17, 'March', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:05:13'),
(152, 2, 'Wednesday', 18, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:13'),
(153, 2, 'Thursday', 19, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:13'),
(154, 2, 'Friday', 20, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:13'),
(155, 2, 'Saturday', 21, 'March', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 14:05:13'),
(156, 2, 'Monday', 23, 'March', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 14:05:13'),
(157, 2, 'Tuesday', 24, 'March', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:05:13'),
(158, 2, 'Wednesday', 25, 'March', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:05:13'),
(159, 2, 'Thursday', 26, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:13'),
(160, 2, 'Friday', 27, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:13'),
(161, 2, 'Saturday', 28, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:13'),
(162, 2, 'Monday', 30, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:13'),
(163, 2, 'Tuesday', 31, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:13'),
(164, 2, 'Saturday', 1, 'August', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:05:32'),
(165, 2, 'Monday', 3, 'August', 2026, '9', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:32'),
(166, 2, 'Tuesday', 4, 'August', 2026, '9', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:32'),
(167, 2, 'Wednesday', 5, 'August', 2026, '9', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:32'),
(168, 2, 'Thursday', 6, 'August', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 14:05:32'),
(169, 2, 'Friday', 7, 'August', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:05:32'),
(170, 2, 'Saturday', 8, 'August', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:05:32'),
(171, 2, 'Monday', 10, 'August', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:05:32'),
(172, 2, 'Tuesday', 11, 'August', 2026, '9', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:32'),
(173, 2, 'Wednesday', 12, 'August', 2026, '9', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:32'),
(174, 2, 'Thursday', 13, 'August', 2026, '9', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:32'),
(175, 2, 'Friday', 14, 'August', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 14:05:32'),
(176, 2, 'Saturday', 15, 'August', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 14:05:32'),
(177, 2, 'Monday', 17, 'August', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:05:32'),
(178, 2, 'Tuesday', 18, 'August', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:05:32'),
(179, 2, 'Wednesday', 19, 'August', 2026, '9', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:32'),
(180, 2, 'Thursday', 20, 'August', 2026, '9', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:32'),
(181, 2, 'Friday', 21, 'August', 2026, '9', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:32'),
(182, 2, 'Saturday', 22, 'August', 2026, '9', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:32'),
(183, 2, 'Monday', 24, 'August', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 14:05:32'),
(184, 2, 'Tuesday', 25, 'August', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:05:32'),
(185, 2, 'Wednesday', 26, 'August', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:05:32'),
(186, 2, 'Thursday', 27, 'August', 2026, '9', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:32'),
(187, 2, 'Friday', 28, 'August', 2026, '9', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:32'),
(188, 2, 'Saturday', 29, 'August', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:05:32'),
(189, 2, 'Monday', 31, 'August', 2026, '9', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:05:32'),
(190, 2, 'Thursday', 1, 'January', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 14:10:49'),
(191, 2, 'Friday', 2, 'January', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:10:49'),
(192, 2, 'Saturday', 3, 'January', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:10:49'),
(193, 2, 'Monday', 5, 'January', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:49'),
(194, 2, 'Tuesday', 6, 'January', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:49'),
(195, 2, 'Wednesday', 7, 'January', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:49'),
(196, 2, 'Thursday', 8, 'January', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:49'),
(197, 2, 'Friday', 9, 'January', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 14:10:49'),
(198, 2, 'Saturday', 10, 'January', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:10:49'),
(199, 2, 'Monday', 12, 'January', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:10:49'),
(200, 2, 'Tuesday', 13, 'January', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:49'),
(201, 2, 'Wednesday', 14, 'January', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:49'),
(202, 2, 'Thursday', 15, 'January', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:49'),
(203, 2, 'Friday', 16, 'January', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:49'),
(204, 2, 'Saturday', 17, 'January', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 14:10:49'),
(205, 2, 'Monday', 19, 'January', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:10:49'),
(206, 2, 'Tuesday', 20, 'January', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:10:49'),
(207, 2, 'Wednesday', 21, 'January', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:49'),
(208, 2, 'Thursday', 22, 'January', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:49'),
(209, 2, 'Friday', 23, 'January', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:49'),
(210, 2, 'Saturday', 24, 'January', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:49'),
(211, 2, 'Monday', 26, 'January', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 14:10:49'),
(212, 2, 'Tuesday', 27, 'January', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:10:49'),
(213, 2, 'Wednesday', 28, 'January', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:10:49'),
(214, 2, 'Thursday', 29, 'January', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 14:10:49'),
(215, 2, 'Friday', 30, 'January', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:10:49'),
(216, 2, 'Saturday', 31, 'January', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:10:49'),
(217, 2, 'Monday', 1, 'December', 2025, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:51'),
(218, 2, 'Tuesday', 2, 'December', 2025, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:51'),
(219, 2, 'Wednesday', 3, 'December', 2025, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:51'),
(220, 2, 'Thursday', 4, 'December', 2025, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 14:10:51'),
(221, 2, 'Friday', 5, 'December', 2025, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:10:51'),
(222, 2, 'Saturday', 6, 'December', 2025, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:10:51'),
(223, 2, 'Monday', 8, 'December', 2025, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:10:51'),
(224, 2, 'Tuesday', 9, 'December', 2025, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:51'),
(225, 2, 'Wednesday', 10, 'December', 2025, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:51'),
(226, 2, 'Thursday', 11, 'December', 2025, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:51'),
(227, 2, 'Friday', 12, 'December', 2025, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 14:10:51'),
(228, 2, 'Saturday', 13, 'December', 2025, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:10:51'),
(229, 2, 'Monday', 15, 'December', 2025, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:10:51'),
(230, 2, 'Tuesday', 16, 'December', 2025, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:10:51'),
(231, 2, 'Wednesday', 17, 'December', 2025, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:51'),
(232, 2, 'Thursday', 18, 'December', 2025, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:51'),
(233, 2, 'Friday', 19, 'December', 2025, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:51'),
(234, 2, 'Saturday', 20, 'December', 2025, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 14:10:51'),
(235, 2, 'Monday', 22, 'December', 2025, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-10 14:10:51'),
(236, 2, 'Tuesday', 23, 'December', 2025, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:10:51'),
(237, 2, 'Wednesday', 24, 'December', 2025, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-10 14:10:51'),
(238, 2, 'Thursday', 25, 'December', 2025, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:51'),
(239, 2, 'Friday', 26, 'December', 2025, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:51'),
(240, 2, 'Saturday', 27, 'December', 2025, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:51'),
(241, 2, 'Monday', 29, 'December', 2025, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:51'),
(242, 2, 'Tuesday', 30, 'December', 2025, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:51'),
(243, 2, 'Wednesday', 31, 'December', 2025, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-10 14:10:51'),
(244, 8, 'Monday', 2, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:00'),
(245, 8, 'Tuesday', 3, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:00'),
(246, 8, 'Wednesday', 4, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:00'),
(247, 8, 'Thursday', 5, 'March', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-30 06:01:00'),
(248, 8, 'Friday', 6, 'March', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:01:00'),
(249, 8, 'Saturday', 7, 'March', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:01:00'),
(250, 8, 'Monday', 9, 'March', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:01:00'),
(251, 8, 'Tuesday', 10, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:00'),
(252, 8, 'Wednesday', 11, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:00'),
(253, 8, 'Thursday', 12, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:00'),
(254, 8, 'Friday', 13, 'March', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-30 06:01:00'),
(255, 8, 'Saturday', 14, 'March', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:01:00'),
(256, 8, 'Monday', 16, 'March', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:01:00'),
(257, 8, 'Tuesday', 17, 'March', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:01:00'),
(258, 8, 'Wednesday', 18, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:00'),
(259, 8, 'Thursday', 19, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:00'),
(260, 8, 'Friday', 20, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:00'),
(261, 8, 'Saturday', 21, 'March', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-30 06:01:00'),
(262, 8, 'Monday', 23, 'March', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-30 06:01:00'),
(263, 8, 'Tuesday', 24, 'March', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:01:00'),
(264, 8, 'Wednesday', 25, 'March', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:01:00'),
(265, 8, 'Thursday', 26, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:00'),
(266, 8, 'Friday', 27, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:00'),
(267, 8, 'Saturday', 28, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:00'),
(268, 8, 'Monday', 30, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:00'),
(269, 8, 'Tuesday', 31, 'March', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:00'),
(270, 8, 'Wednesday', 1, 'April', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:15'),
(271, 8, 'Thursday', 2, 'April', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-30 06:01:15'),
(272, 8, 'Friday', 3, 'April', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:01:15'),
(273, 8, 'Saturday', 4, 'April', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:01:15'),
(274, 8, 'Monday', 6, 'April', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:15'),
(275, 8, 'Tuesday', 7, 'April', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:15'),
(276, 8, 'Wednesday', 8, 'April', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:15'),
(277, 8, 'Thursday', 9, 'April', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:15'),
(278, 8, 'Friday', 10, 'April', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-30 06:01:15'),
(279, 8, 'Saturday', 11, 'April', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:01:15'),
(280, 8, 'Monday', 13, 'April', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:01:15'),
(281, 8, 'Tuesday', 14, 'April', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:15'),
(282, 8, 'Wednesday', 15, 'April', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:15'),
(283, 8, 'Thursday', 16, 'April', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:15'),
(284, 8, 'Friday', 17, 'April', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:15'),
(285, 8, 'Saturday', 18, 'April', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-30 06:01:15'),
(286, 8, 'Monday', 20, 'April', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:01:15'),
(287, 8, 'Tuesday', 21, 'April', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:01:15'),
(288, 8, 'Wednesday', 22, 'April', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:01:15'),
(289, 8, 'Thursday', 23, 'April', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:15'),
(290, 8, 'Friday', 24, 'April', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:15'),
(291, 8, 'Saturday', 25, 'April', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:15'),
(292, 8, 'Monday', 27, 'April', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-30 06:01:15'),
(293, 8, 'Tuesday', 28, 'April', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:01:15'),
(294, 8, 'Wednesday', 29, 'April', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:01:15'),
(295, 8, 'Thursday', 30, 'April', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-30 06:01:15'),
(296, 2, 'Tuesday', 1, 'September', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:44'),
(297, 2, 'Wednesday', 2, 'September', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:44'),
(298, 2, 'Thursday', 3, 'September', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-30 06:22:44'),
(299, 2, 'Friday', 4, 'September', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:22:44'),
(300, 2, 'Saturday', 5, 'September', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:22:44'),
(301, 2, 'Monday', 7, 'September', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:44'),
(302, 2, 'Tuesday', 8, 'September', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:44'),
(303, 2, 'Wednesday', 9, 'September', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:44'),
(304, 2, 'Thursday', 10, 'September', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:44'),
(305, 2, 'Friday', 11, 'September', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-30 06:22:44'),
(306, 2, 'Saturday', 12, 'September', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:22:44'),
(307, 2, 'Monday', 14, 'September', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:22:44'),
(308, 2, 'Tuesday', 15, 'September', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:22:44'),
(309, 2, 'Wednesday', 16, 'September', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:44'),
(310, 2, 'Thursday', 17, 'September', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:44'),
(311, 2, 'Friday', 18, 'September', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:44'),
(312, 2, 'Saturday', 19, 'September', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-30 06:22:44'),
(313, 2, 'Monday', 21, 'September', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:22:44'),
(314, 2, 'Tuesday', 22, 'September', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:22:44'),
(315, 2, 'Wednesday', 23, 'September', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:22:44'),
(316, 2, 'Thursday', 24, 'September', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:44'),
(317, 2, 'Friday', 25, 'September', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:44'),
(318, 2, 'Saturday', 26, 'September', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:44'),
(319, 2, 'Monday', 28, 'September', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-30 06:22:44'),
(320, 2, 'Tuesday', 29, 'September', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:44'),
(321, 2, 'Wednesday', 30, 'September', 2026, '8', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:44'),
(322, 2, 'Thursday', 1, 'October', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-30 06:22:47'),
(323, 2, 'Friday', 2, 'October', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:22:47'),
(324, 2, 'Saturday', 3, 'October', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:22:47'),
(325, 2, 'Monday', 5, 'October', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:47'),
(326, 2, 'Tuesday', 6, 'October', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:47'),
(327, 2, 'Wednesday', 7, 'October', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:47'),
(328, 2, 'Thursday', 8, 'October', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:47'),
(329, 2, 'Friday', 9, 'October', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-30 06:22:47'),
(330, 2, 'Saturday', 10, 'October', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:22:47'),
(331, 2, 'Monday', 12, 'October', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:22:47'),
(332, 2, 'Tuesday', 13, 'October', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:47'),
(333, 2, 'Wednesday', 14, 'October', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:47'),
(334, 2, 'Thursday', 15, 'October', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:48'),
(335, 2, 'Friday', 16, 'October', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:48'),
(336, 2, 'Saturday', 17, 'October', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-30 06:22:48'),
(337, 2, 'Monday', 19, 'October', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:22:48'),
(338, 2, 'Tuesday', 20, 'October', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:22:48'),
(339, 2, 'Wednesday', 21, 'October', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:48'),
(340, 2, 'Thursday', 22, 'October', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:48'),
(341, 2, 'Friday', 23, 'October', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:48'),
(342, 2, 'Saturday', 24, 'October', 2026, '7', 'Onsite', 'Onsite', 'Scheduled', NULL, '2026-03-30 06:22:48'),
(343, 2, 'Monday', 26, 'October', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-30 06:22:48'),
(344, 2, 'Tuesday', 27, 'October', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:22:48'),
(345, 2, 'Wednesday', 28, 'October', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:22:48'),
(346, 2, 'Thursday', 29, 'October', 2026, '0', 'Rest', 'Rest', 'Day Off', NULL, '2026-03-30 06:22:48'),
(347, 2, 'Friday', 30, 'October', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:22:48'),
(348, 2, 'Saturday', 31, 'October', 2026, '0', 'WFH', 'WFH', 'Scheduled', NULL, '2026-03-30 06:22:48');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `advisors`
--
ALTER TABLE `advisors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `advisor_schedule_patterns`
--
ALTER TABLE `advisor_schedule_patterns`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_pattern` (`advisor_id`,`week_number`,`day_of_week`);

--
-- Indexes for table `attendance_logs`
--
ALTER TABLE `attendance_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_date` (`user_id`,`log_date`);

--
-- Indexes for table `calendar_days`
--
ALTER TABLE `calendar_days`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_user_day` (`user_id`,`month`,`year`,`day_number`);

--
-- Indexes for table `notification_logs`
--
ALTER TABLE `notification_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_recipient` (`recipient_id`,`recipient_type`),
  ADD KEY `idx_read` (`is_read`),
  ADD KEY `idx_request_id` (`request_id`);

--
-- Indexes for table `password_reset_requests`
--
ALTER TABLE `password_reset_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_reset_key` (`reset_key`),
  ADD KEY `idx_reset_token` (`reset_token`),
  ADD KEY `idx_status` (`status`);

--
-- Indexes for table `pattern_details`
--
ALTER TABLE `pattern_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pattern_id` (`pattern_id`);

--
-- Indexes for table `positions`
--
ALTER TABLE `positions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `professor_schedules`
--
ALTER TABLE `professor_schedules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `advisor_id` (`advisor_id`),
  ADD KEY `pattern_id` (`pattern_id`);

--
-- Indexes for table `quick_actions`
--
ALTER TABLE `quick_actions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `recent_records`
--
ALTER TABLE `recent_records`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `requirements`
--
ALTER TABLE `requirements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`);

--
-- Indexes for table `requirements_settings`
--
ALTER TABLE `requirements_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_key` (`setting_key`);

--
-- Indexes for table `schedule_patterns`
--
ALTER TABLE `schedule_patterns`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `schools`
--
ALTER TABLE `schools`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_key` (`setting_key`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_assignments`
--
ALTER TABLE `user_assignments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `supervisor_id` (`supervisor_id`);

--
-- Indexes for table `user_requirements`
--
ALTER TABLE `user_requirements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_status` (`user_id`,`status`);

--
-- Indexes for table `weekly_schedule`
--
ALTER TABLE `weekly_schedule`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_date` (`user_id`,`month`,`year`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `advisors`
--
ALTER TABLE `advisors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `advisor_schedule_patterns`
--
ALTER TABLE `advisor_schedule_patterns`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=193;

--
-- AUTO_INCREMENT for table `attendance_logs`
--
ALTER TABLE `attendance_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `calendar_days`
--
ALTER TABLE `calendar_days`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=437;

--
-- AUTO_INCREMENT for table `notification_logs`
--
ALTER TABLE `notification_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `password_reset_requests`
--
ALTER TABLE `password_reset_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `pattern_details`
--
ALTER TABLE `pattern_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `positions`
--
ALTER TABLE `positions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `professor_schedules`
--
ALTER TABLE `professor_schedules`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `quick_actions`
--
ALTER TABLE `quick_actions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `recent_records`
--
ALTER TABLE `recent_records`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `requirements`
--
ALTER TABLE `requirements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `requirements_settings`
--
ALTER TABLE `requirements_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `schedule_patterns`
--
ALTER TABLE `schedule_patterns`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `schools`
--
ALTER TABLE `schools`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `system_settings`
--
ALTER TABLE `system_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `user_assignments`
--
ALTER TABLE `user_assignments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `user_requirements`
--
ALTER TABLE `user_requirements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `weekly_schedule`
--
ALTER TABLE `weekly_schedule`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=349;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `advisor_schedule_patterns`
--
ALTER TABLE `advisor_schedule_patterns`
  ADD CONSTRAINT `advisor_schedule_patterns_ibfk_1` FOREIGN KEY (`advisor_id`) REFERENCES `advisors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `attendance_logs`
--
ALTER TABLE `attendance_logs`
  ADD CONSTRAINT `attendance_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `calendar_days`
--
ALTER TABLE `calendar_days`
  ADD CONSTRAINT `calendar_days_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pattern_details`
--
ALTER TABLE `pattern_details`
  ADD CONSTRAINT `pattern_details_ibfk_1` FOREIGN KEY (`pattern_id`) REFERENCES `schedule_patterns` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `professor_schedules`
--
ALTER TABLE `professor_schedules`
  ADD CONSTRAINT `professor_schedules_ibfk_1` FOREIGN KEY (`advisor_id`) REFERENCES `advisors` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `professor_schedules_ibfk_2` FOREIGN KEY (`pattern_id`) REFERENCES `schedule_patterns` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `quick_actions`
--
ALTER TABLE `quick_actions`
  ADD CONSTRAINT `quick_actions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `recent_records`
--
ALTER TABLE `recent_records`
  ADD CONSTRAINT `recent_records_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `requirements`
--
ALTER TABLE `requirements`
  ADD CONSTRAINT `requirements_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_assignments`
--
ALTER TABLE `user_assignments`
  ADD CONSTRAINT `user_assignments_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_assignments_ibfk_2` FOREIGN KEY (`supervisor_id`) REFERENCES `advisors` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `user_assignments_ibfk_3` FOREIGN KEY (`supervisor_id`) REFERENCES `advisors` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `user_requirements`
--
ALTER TABLE `user_requirements`
  ADD CONSTRAINT `user_requirements_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `weekly_schedule`
--
ALTER TABLE `weekly_schedule`
  ADD CONSTRAINT `weekly_schedule_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
