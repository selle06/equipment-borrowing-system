-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 18, 2026 at 03:34 PM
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
-- Database: `equipment_borrowing_system_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `announcement_id` int(11) NOT NULL,
  `org_id` int(11) DEFAULT NULL,
  `title` varchar(150) NOT NULL,
  `message` text NOT NULL,
  `audience` varchar(60) NOT NULL DEFAULT 'All members',
  `author_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `announcements`
--

INSERT INTO `announcements` (`announcement_id`, `org_id`, `title`, `message`, `audience`, `author_id`, `created_at`) VALUES
(1, 1, 'CCS Week Kickoff', 'Join us for the opening program at the gym. Bring your ID.', 'All members', 5, '2026-10-24 17:55:10');

-- --------------------------------------------------------

--
-- Table structure for table `approvals`
--

CREATE TABLE `approvals` (
  `approval_id` int(11) NOT NULL,
  `org_id` int(11) DEFAULT NULL,
  `type` varchar(40) NOT NULL,
  `title` varchar(150) NOT NULL,
  `details` text NOT NULL,
  `amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `submitted_by` int(11) DEFAULT NULL,
  `reviewed_by` int(11) DEFAULT NULL,
  `review_note` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `app_state`
--

CREATE TABLE `app_state` (
  `collection_name` varchar(64) NOT NULL,
  `payload` longtext NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `app_state`
--

INSERT INTO `app_state` (`collection_name`, `payload`, `updated_at`) VALUES
('announcements', '[{\"id\":\"364c5d02d8\",\"createdAt\":\"2026-10-23T23:35:42.929Z\",\"orgId\":\"f53a945a7b\",\"title\":\"CCS Week Kickoff\",\"message\":\"Join us for the opening program at the gym. Bring your ID.\",\"audience\":\"All members\",\"authorId\":\"9cece177a5\",\"pinned\":true,\"updatedAt\":\"2026-12-17T16:38:08.168Z\"},{\"id\":\"db6d3ef566\",\"createdAt\":\"2026-10-24T15:06:13.845Z\",\"orgId\":null,\"title\":\"sdasdas\",\"message\":\"zxzxsssdsfsdsds\\r\\ndfd1. cvxvxcxc\",\"audience\":\"All Users\",\"priority\":\"normal\",\"pinned\":true,\"status\":\"draft\",\"publishAt\":\"2026-10-30T15:06:00.000Z\",\"attachmentUrl\":\"\",\"authorId\":\"d24199b2b6\",\"updatedAt\":\"2026-12-17T16:38:07.244Z\"},{\"id\":\"46c28dd436\",\"createdAt\":\"2026-10-24T17:19:22.744Z\",\"title\":\"Test\",\"message\":\"Message\",\"audience\":\"All Users\",\"authorId\":\"1\",\"status\":\"draft\",\"priority\":\"urgent\",\"pinned\":true,\"publishAt\":\"2026-10-26T09:00:00.000Z\",\"attachmentUrl\":\"https://example.com/a\",\"archivedAt\":null}]', '2026-12-18 14:31:08'),
('approvals', '[]', '2026-12-18 14:31:08'),
('attendance', '[{\"id\":\"293cb30cb5\",\"createdAt\":\"2026-10-24T14:11:11.800Z\",\"eventId\":\"390607a9b2\",\"userId\":\"46066adb05\",\"method\":\"manual\",\"checkedBy\":\"d24199b2b6\"}]', '2026-12-18 14:31:08'),
('borrowings', '[{\"id\":\"cf537b13be\",\"createdAt\":\"2026-10-24T10:58:01.150Z\",\"code\":\"BR-0001\",\"userId\":\"46066adb05\",\"equipmentId\":\"3562967c6d\",\"quantity\":1,\"dateNeeded\":\"2026-10-25\",\"returnDate\":\"2026-10-26\",\"purpose\":\"gfdf\",\"notes\":\"dfd\",\"status\":\"returned\",\"adminComment\":\"\",\"decidedBy\":\"d24199b2b6\",\"updatedAt\":\"2026-12-17T16:35:22.920Z\",\"extensionRequested\":true,\"returnReportedAt\":\"2026-12-17T16:30:04.895Z\",\"returnReportedBy\":\"46066adb05\",\"actualReturn\":\"2026-12-17\",\"returnConfirmedAt\":\"2026-12-17T16:35:22.920Z\",\"returnConfirmedBy\":\"d24199b2b6\"},{\"id\":\"88a36620dc\",\"createdAt\":\"2026-12-16T14:47:12.747Z\",\"code\":\"BR-0002\",\"userId\":\"46066adb05\",\"equipmentId\":\"00b8e64321\",\"quantity\":1,\"dateNeeded\":\"2026-12-17\",\"returnDate\":\"2026-12-19\",\"purpose\":\"xcd\",\"notes\":\"dsdfd\",\"status\":\"returned\",\"adminComment\":\"oki\",\"decidedBy\":\"d24199b2b6\",\"updatedAt\":\"2026-12-17T16:29:30.693Z\",\"returnReportedAt\":\"2026-12-17T16:27:25.431Z\",\"returnReportedBy\":\"46066adb05\",\"actualReturn\":\"2026-12-17\",\"returnConfirmedAt\":\"2026-12-17T16:29:30.693Z\",\"returnConfirmedBy\":\"d24199b2b6\"},{\"id\":\"285223664c\",\"createdAt\":\"2026-12-17T16:27:58.935Z\",\"code\":\"BR-0003\",\"userId\":\"46066adb05\",\"equipmentId\":\"69d18695ff\",\"quantity\":1,\"dateNeeded\":\"2026-12-19\",\"returnDate\":\"2026-12-24\",\"purpose\":\"ssds\",\"notes\":\"ds\",\"status\":\"approved\",\"handoverRequired\":true,\"approvedAt\":\"2026-12-18T14:10:14.550Z\",\"adminComment\":\"\",\"decidedBy\":\"d24199b2b6\",\"updatedAt\":\"2026-12-18T14:11:19.980Z\",\"handoverAt\":\"2026-12-18T14:10:32.426Z\",\"handoverBy\":\"d24199b2b6\",\"receivedAt\":\"2026-12-18T14:11:19.980Z\",\"receivedBy\":\"46066adb05\"},{\"id\":\"52e6c577fb\",\"createdAt\":\"2026-12-18T14:09:34.960Z\",\"code\":\"BR-0004\",\"userId\":\"46066adb05\",\"equipmentId\":\"0a5f62661b\",\"quantity\":1,\"dateNeeded\":\"2026-12-21\",\"returnDate\":\"2026-12-23\",\"purpose\":\"aadsda\",\"notes\":\"\",\"status\":\"approved\",\"handoverRequired\":true,\"approvedAt\":\"2026-12-18T14:10:00.343Z\",\"adminComment\":\"\",\"decidedBy\":\"d24199b2b6\",\"updatedAt\":\"2026-12-18T14:11:16.585Z\",\"handoverAt\":\"2026-12-18T14:10:24.539Z\",\"handoverBy\":\"d24199b2b6\",\"receivedAt\":\"2026-12-18T14:11:16.585Z\",\"receivedBy\":\"46066adb05\"}]', '2026-12-18 14:31:08'),
('equipment', '[{\"id\":\"3562967c6d\",\"createdAt\":\"2026-10-23T23:35:42.923Z\",\"name\":\"Multimedia Projector\",\"category\":\"Audio & Visual\",\"total\":5,\"available\":5,\"spec\":\"Epson EB-X49 - HDMI / VGA\",\"maxDays\":7,\"updatedAt\":\"2026-12-17T16:35:22.919Z\"},{\"id\":\"0a5f62661b\",\"createdAt\":\"2026-10-23T23:35:42.924Z\",\"name\":\"Handheld Microphone\",\"category\":\"Audio & Visual\",\"total\":5,\"available\":4,\"spec\":\"Wireless - Qty 1\",\"maxDays\":7,\"updatedAt\":\"2026-12-18T14:10:00.342Z\"},{\"id\":\"080f0d2a3b\",\"createdAt\":\"2026-10-23T23:35:42.925Z\",\"name\":\"Portable PA Speaker\",\"category\":\"Audio & Visual\",\"total\":3,\"available\":3,\"spec\":\"Rechargeable\",\"maxDays\":7},{\"id\":\"00b8e64321\",\"createdAt\":\"2026-10-23T23:35:42.926Z\",\"name\":\"Soccer Ball\",\"category\":\"Sports & Recreation\",\"total\":5,\"available\":5,\"spec\":\"Size 5\",\"maxDays\":7,\"updatedAt\":\"2026-12-17T16:29:30.692Z\"},{\"id\":\"8288d94409\",\"createdAt\":\"2026-10-23T23:35:42.926Z\",\"name\":\"Monobloc Chair Set\",\"category\":\"Event Supplies\",\"total\":28,\"available\":28,\"spec\":\"Pack of 10\",\"maxDays\":7,\"updatedAt\":\"2026-10-24T15:53:21.993Z\"},{\"id\":\"a9ae3b3b4e\",\"createdAt\":\"2026-10-23T23:35:42.927Z\",\"name\":\"Screwdriver Kit\",\"category\":\"Tools & Maintenance\",\"total\":14,\"available\":14,\"spec\":\"12 pieces\",\"maxDays\":7,\"updatedAt\":\"2026-10-24T15:54:47.222Z\"},{\"id\":\"ae5ec8fd08\",\"createdAt\":\"2026-10-23T23:35:42.928Z\",\"name\":\"USB Extension Cord\",\"category\":\"Computer & Accessories\",\"total\":6,\"available\":6,\"spec\":\"5 meters\",\"maxDays\":7},{\"id\":\"69d18695ff\",\"createdAt\":\"2026-10-24T17:19:22.732Z\",\"name\":\"Test Item\",\"category\":\"Another Category\",\"total\":2,\"available\":1,\"spec\":\"\",\"maxDays\":7,\"updatedAt\":\"2026-12-18T14:10:14.549Z\"}]', '2026-12-18 14:31:08'),
('events', '[{\"id\":\"390607a9b2\",\"createdAt\":\"2026-10-23T23:35:42.930Z\",\"orgId\":\"f53a945a7b\",\"title\":\"CCS Week Kickoff\",\"date\":\"2026-10-27\",\"time\":\"09:00\",\"venue\":\"Gym\",\"description\":\"Opening program for CCS Week.\",\"limit\":120,\"status\":\"open\",\"createdBy\":\"9cece177a5\"},{\"id\":\"e9ee5e75ec\",\"createdAt\":\"2026-10-23T23:35:42.934Z\",\"orgId\":\"f53a945a7b\",\"title\":\"Web Dev Workshop\",\"date\":\"2026-11-02\",\"time\":\"13:00\",\"venue\":\"Lab 2\",\"description\":\"Hands-on workshop.\",\"limit\":40,\"status\":\"open\",\"createdBy\":\"9cece177a5\"}]', '2026-12-18 14:31:08'),
('orgs', '[{\"id\":\"f53a945a7b\",\"createdAt\":\"2026-10-23T23:35:42.808Z\",\"name\":\"JPCS\",\"fullName\":\"Junior Philippine Computer Society\"},{\"id\":\"7dbcd68bf8\",\"createdAt\":\"2026-10-23T23:35:42.810Z\",\"name\":\"CCS Student Council\",\"fullName\":\"CCS Student Council\"}]', '2026-12-18 14:31:08'),
('registrations', '[{\"id\":\"d2e60d51e8\",\"createdAt\":\"2026-10-24T16:06:00.933Z\",\"eventId\":\"390607a9b2\",\"userId\":\"46066adb05\"}]', '2026-12-18 14:31:08'),
('reports', '[]', '2026-12-18 14:31:08'),
('users', '[{\"id\":\"d24199b2b6\",\"createdAt\":\"2026-10-23T23:35:42.919Z\",\"name\":\"Admin User\",\"email\":\"admin@ccs.edu\",\"role\":\"admin\",\"schoolId\":\"ADM-0001\",\"course\":\"CCS Office\",\"orgId\":null,\"passwordHash\":\"$2a$10$M4.NB7neRjdqvc3HP5gIoO004D5dRWBtaH/vk0Zm9QphQK3fg.O0a\",\"active\":true},{\"id\":\"8cb1909606\",\"createdAt\":\"2026-10-23T23:35:42.920Z\",\"name\":\"Faculty Adviser\",\"email\":\"adviser@ccs.edu\",\"role\":\"adviser\",\"schoolId\":\"FAC-0001\",\"course\":\"CCS Faculty\",\"orgId\":\"f53a945a7b\",\"passwordHash\":\"$2a$10$M4.NB7neRjdqvc3HP5gIoO004D5dRWBtaH/vk0Zm9QphQK3fg.O0a\",\"active\":true},{\"id\":\"9cece177a5\",\"createdAt\":\"2026-10-23T23:35:42.921Z\",\"name\":\"Jake Roi Eloreta\",\"email\":\"officer@ccs.edu\",\"role\":\"officer\",\"schoolId\":\"12230001\",\"course\":\"BSIT\",\"orgId\":\"f53a945a7b\",\"passwordHash\":\"$2a$10$M4.NB7neRjdqvc3HP5gIoO004D5dRWBtaH/vk0Zm9QphQK3fg.O0a\",\"active\":true},{\"id\":\"46066adb05\",\"createdAt\":\"2026-10-23T23:35:42.922Z\",\"name\":\"Mona Lisa\",\"email\":\"member@ccs.edu\",\"role\":\"member\",\"schoolId\":\"12239942\",\"course\":\"BSIT\",\"orgId\":\"f53a945a7b\",\"passwordHash\":\"$2a$10$M4.NB7neRjdqvc3HP5gIoO004D5dRWBtaH/vk0Zm9QphQK3fg.O0a\",\"active\":true,\"readNotifications\":[\"borrowing-cf537b13be-returned\"],\"updatedAt\":\"2026-12-17T16:52:45.601Z\"},{\"id\":\"a7ce226e6c\",\"createdAt\":\"2026-10-24T02:04:50.948Z\",\"name\":\"Student Example\",\"email\":\"studentexample@gmail.com\",\"schoolId\":\"123445678\",\"course\":\"BSIT\",\"orgId\":\"7dbcd68bf8\",\"role\":\"member\",\"passwordHash\":\"$2a$10$2CndllgqX2NYtFxbDx6uZup4P4b7hrBhttVKS2L4nlq8vgpYpysgW\",\"active\":true},{\"id\":\"57a90c9922\",\"createdAt\":\"2026-10-24T11:39:13.310Z\",\"name\":\"selle\",\"email\":\"sel@gmail.com\",\"schoolId\":\"1223456\",\"course\":\"bsit\",\"orgId\":\"f53a945a7b\",\"role\":\"member\",\"passwordHash\":\"$2a$10$/DfxHtDUQEFRKw8BzPJwVO56o0kyB.RvsP6O9Wgc1C87blQk0uIXG\",\"active\":true},{\"id\":\"d61fe331c4\",\"createdAt\":\"2026-12-18T14:13:38.374Z\",\"name\":\"Selle Sius\",\"email\":\"selle@gmail.com\",\"schoolId\":\"1223345\",\"course\":\"BS Information Technology\",\"orgId\":\"f53a945a7b\",\"role\":\"member\",\"passwordHash\":\"$2a$10$rzBpnKSesRE5DqglSVOX8uYUp51XIZBai.U2jJXtKPCo9MJpCrT3y\",\"active\":true}]', '2026-12-18 14:31:08');

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `attendance_id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `method` enum('qr','manual') NOT NULL DEFAULT 'manual',
  `checked_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `borrow_requests`
--

CREATE TABLE `borrow_requests` (
  `request_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `equipment_id` int(11) NOT NULL,
  `purpose` varchar(255) DEFAULT NULL,
  `status` enum('Pending','Approved','Rejected','Returned') NOT NULL DEFAULT 'Pending',
  `request_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `due_date` date DEFAULT NULL,
  `return_date` datetime DEFAULT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `code` varchar(20) DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `date_needed` date DEFAULT NULL,
  `notes` varchar(255) DEFAULT NULL,
  `extension_requested` tinyint(1) NOT NULL DEFAULT 0,
  `admin_comment` varchar(255) DEFAULT NULL,
  `decided_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`) VALUES
(5, 'Audio & Visual'),
(3, 'Cables'),
(1, 'Laptops'),
(4, 'Others'),
(2, 'Projectors');

-- --------------------------------------------------------

--
-- Table structure for table `equipment`
--

CREATE TABLE `equipment` (
  `equipment_id` int(11) NOT NULL,
  `equipment_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `status` enum('Available','Unavailable') NOT NULL DEFAULT 'Available',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `total` int(11) NOT NULL DEFAULT 1,
  `available` int(11) NOT NULL DEFAULT 1,
  `max_days` int(11) NOT NULL DEFAULT 7,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `equipment`
--

INSERT INTO `equipment` (`equipment_id`, `equipment_name`, `description`, `category_id`, `status`, `created_at`, `total`, `available`, `max_days`, `updated_at`) VALUES
(1, 'Laptop A', 'Dell Inspiron, for class use', 1, 'Available', '2026-10-14 13:24:34', 1, 1, 7, NULL),
(2, 'Laptop B', 'Acer Aspire', 1, 'Available', '2026-10-14 13:24:34', 1, 1, 7, NULL),
(3, 'Projector 1', 'Epson HDMI projector', 2, 'Available', '2026-10-14 13:24:34', 1, 1, 7, NULL),
(4, 'HDMI Cable', '5 meter HDMI cable', 3, 'Available', '2026-10-14 13:24:34', 1, 1, 7, NULL),
(5, 'Extension Cord', '3 outlets', 4, 'Unavailable', '2026-10-14 13:24:34', 0, 0, 7, NULL),
(6, 'Microphone', '', 5, 'Available', '2026-10-24 18:11:14', 30, 30, 7, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `event_id` int(11) NOT NULL,
  `org_id` int(11) DEFAULT NULL,
  `title` varchar(150) NOT NULL,
  `event_date` date NOT NULL,
  `event_time` varchar(5) NOT NULL,
  `venue` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `participant_limit` int(11) NOT NULL DEFAULT 0,
  `status` enum('open','completed','cancelled') NOT NULL DEFAULT 'open',
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`event_id`, `org_id`, `title`, `event_date`, `event_time`, `venue`, `description`, `participant_limit`, `status`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 1, 'CCS Week Kickoff', '2026-10-28', '09:00', 'Gym', 'Opening program for CCS Week.', 120, 'open', 5, '2026-10-24 17:55:10', NULL),
(2, 1, 'Web Dev Workshop', '2026-11-03', '13:00', 'Lab 2', 'Hands-on workshop.', 40, 'open', 5, '2026-10-24 17:55:10', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `orgs`
--

CREATE TABLE `orgs` (
  `org_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `full_name` varchar(200) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orgs`
--

INSERT INTO `orgs` (`org_id`, `name`, `full_name`, `created_at`) VALUES
(1, 'JPCS', 'Junior Philippine Computer Society', '2026-10-24 17:55:10'),
(2, 'CCS Student Council', 'CCS Student Council', '2026-10-24 17:55:10');

-- --------------------------------------------------------

--
-- Table structure for table `registrations`
--

CREATE TABLE `registrations` (
  `registration_id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `report_id` int(11) NOT NULL,
  `org_id` int(11) DEFAULT NULL,
  `event_id` int(11) NOT NULL,
  `summary` text NOT NULL,
  `outcome` text NOT NULL,
  `budget_spent` decimal(12,2) NOT NULL DEFAULT 0.00,
  `attendee_count` int(11) NOT NULL DEFAULT 0,
  `author_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `student_id` varchar(30) DEFAULT NULL,
  `course` varchar(100) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','adviser','officer','member') NOT NULL DEFAULT 'member',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `org_id` int(11) DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `full_name`, `student_id`, `course`, `email`, `password`, `role`, `created_at`, `org_id`, `active`, `updated_at`) VALUES
(1, 'Admin', NULL, NULL, 'admin@cspc.edu.ph', '$2b$10$xReO8vfWe8fpzo6VGkQB0OrlGJC3sjR3toBsus7vbSxqnIaEe0d1.', 'admin', '2026-10-14 13:23:34', NULL, 1, NULL),
(2, 'Test Student', '2024-0001', NULL, 'student@cspc.edu.ph', '$2b$10$PwKEtQC9A363U9w8gblEbeMAv4gXF2t8lySj8K5e2R44K2lFWSgOy', 'member', '2026-10-14 13:23:34', 1, 1, '2026-10-24 17:55:10'),
(3, 'Admin User', 'ADM-0001', 'CCS Office', 'admin@ccs.edu', '$2a$10$4z.II60lMz79zBNy0QereO2EAkrMudq0ebaLjwipV/IZfqRdeZOMi', 'admin', '2026-10-24 17:55:10', NULL, 1, NULL),
(4, 'Faculty Adviser', 'FAC-0001', 'CCS Faculty', 'adviser@ccs.edu', '$2a$10$4z.II60lMz79zBNy0QereO2EAkrMudq0ebaLjwipV/IZfqRdeZOMi', 'adviser', '2026-10-24 17:55:10', 1, 1, NULL),
(5, 'Jake Roi Eloreta', '12230001', 'BSIT', 'officer@ccs.edu', '$2a$10$4z.II60lMz79zBNy0QereO2EAkrMudq0ebaLjwipV/IZfqRdeZOMi', 'officer', '2026-10-24 17:55:10', 1, 1, NULL),
(6, 'Mona Lisa', '12239942', 'BSIT', 'member@ccs.edu', '$2a$10$4z.II60lMz79zBNy0QereO2EAkrMudq0ebaLjwipV/IZfqRdeZOMi', 'member', '2026-10-24 17:55:10', 1, 1, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`announcement_id`),
  ADD KEY `org_id` (`org_id`),
  ADD KEY `author_id` (`author_id`);

--
-- Indexes for table `approvals`
--
ALTER TABLE `approvals`
  ADD PRIMARY KEY (`approval_id`),
  ADD KEY `org_id` (`org_id`),
  ADD KEY `submitted_by` (`submitted_by`),
  ADD KEY `reviewed_by` (`reviewed_by`);

--
-- Indexes for table `app_state`
--
ALTER TABLE `app_state`
  ADD PRIMARY KEY (`collection_name`);

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`attendance_id`),
  ADD UNIQUE KEY `uq_attendance` (`event_id`,`user_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `checked_by` (`checked_by`);

--
-- Indexes for table `borrow_requests`
--
ALTER TABLE `borrow_requests`
  ADD PRIMARY KEY (`request_id`),
  ADD UNIQUE KEY `uq_borrow_code` (`code`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `equipment_id` (`equipment_id`),
  ADD KEY `borrow_requests_ibfk_3` (`decided_by`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `category_name` (`category_name`);

--
-- Indexes for table `equipment`
--
ALTER TABLE `equipment`
  ADD PRIMARY KEY (`equipment_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`event_id`),
  ADD KEY `org_id` (`org_id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `orgs`
--
ALTER TABLE `orgs`
  ADD PRIMARY KEY (`org_id`),
  ADD UNIQUE KEY `uq_orgs_name` (`name`);

--
-- Indexes for table `registrations`
--
ALTER TABLE `registrations`
  ADD PRIMARY KEY (`registration_id`),
  ADD UNIQUE KEY `uq_registration` (`event_id`,`user_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`report_id`),
  ADD UNIQUE KEY `uq_report_event` (`event_id`),
  ADD KEY `org_id` (`org_id`),
  ADD KEY `author_id` (`author_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `student_id` (`student_id`),
  ADD KEY `org_id` (`org_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `announcement_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `approvals`
--
ALTER TABLE `approvals`
  MODIFY `approval_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `attendance_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `borrow_requests`
--
ALTER TABLE `borrow_requests`
  MODIFY `request_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `equipment`
--
ALTER TABLE `equipment`
  MODIFY `equipment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `event_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `orgs`
--
ALTER TABLE `orgs`
  MODIFY `org_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `registrations`
--
ALTER TABLE `registrations`
  MODIFY `registration_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `report_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `announcements`
--
ALTER TABLE `announcements`
  ADD CONSTRAINT `announcements_ibfk_1` FOREIGN KEY (`org_id`) REFERENCES `orgs` (`org_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `announcements_ibfk_2` FOREIGN KEY (`author_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `approvals`
--
ALTER TABLE `approvals`
  ADD CONSTRAINT `approvals_ibfk_1` FOREIGN KEY (`org_id`) REFERENCES `orgs` (`org_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `approvals_ibfk_2` FOREIGN KEY (`submitted_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `approvals_ibfk_3` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `attendance`
--
ALTER TABLE `attendance`
  ADD CONSTRAINT `attendance_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`event_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `attendance_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `attendance_ibfk_3` FOREIGN KEY (`checked_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `borrow_requests`
--
ALTER TABLE `borrow_requests`
  ADD CONSTRAINT `borrow_requests_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `borrow_requests_ibfk_2` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`equipment_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `borrow_requests_ibfk_3` FOREIGN KEY (`decided_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `equipment`
--
ALTER TABLE `equipment`
  ADD CONSTRAINT `equipment_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE SET NULL;

--
-- Constraints for table `events`
--
ALTER TABLE `events`
  ADD CONSTRAINT `events_ibfk_1` FOREIGN KEY (`org_id`) REFERENCES `orgs` (`org_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `events_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `registrations`
--
ALTER TABLE `registrations`
  ADD CONSTRAINT `registrations_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`event_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `registrations_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `reports`
--
ALTER TABLE `reports`
  ADD CONSTRAINT `reports_ibfk_1` FOREIGN KEY (`org_id`) REFERENCES `orgs` (`org_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reports_ibfk_2` FOREIGN KEY (`event_id`) REFERENCES `events` (`event_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reports_ibfk_3` FOREIGN KEY (`author_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_org` FOREIGN KEY (`org_id`) REFERENCES `orgs` (`org_id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
