-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 29, 2026 at 08:11 AM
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
-- Database: `campusfix_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `assignment_reworks`
--

CREATE TABLE `assignment_reworks` (
  `rework_id` int(10) UNSIGNED NOT NULL,
  `assignment_id` int(10) UNSIGNED NOT NULL,
  `repair_no` int(10) UNSIGNED NOT NULL,
  `returned_by` int(10) UNSIGNED NOT NULL,
  `reason` text NOT NULL,
  `returned_at` datetime NOT NULL,
  `resubmitted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `assignment_reworks`
--

INSERT INTO `assignment_reworks` (`rework_id`, `assignment_id`, `repair_no`, `returned_by`, `reason`, `returned_at`, `resubmitted_at`) VALUES
(1, 6, 2, 4, 'not stable', '2026-11-10 15:03:14', '2026-11-10 15:54:10'),
(2, 11, 1, 7, 'loose of elsi', '2026-11-25 03:22:51', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `facility_issues`
--

CREATE TABLE `facility_issues` (
  `issue_id` int(10) UNSIGNED NOT NULL,
  `reported_by` int(10) UNSIGNED NOT NULL,
  `location_id` int(10) UNSIGNED NOT NULL,
  `facility_name` varchar(150) NOT NULL,
  `facility_identifier` varchar(100) DEFAULT NULL,
  `specific_area` varchar(150) DEFAULT NULL,
  `issue_category` varchar(50) NOT NULL,
  `description` text NOT NULL,
  `priority` varchar(20) NOT NULL DEFAULT 'Medium',
  `status` varchar(30) NOT NULL DEFAULT 'Pending Review',
  `reported_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `resolved_at` datetime DEFAULT NULL,
  `reviewed_by` int(10) UNSIGNED DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `admin_feedback` text DEFAULT NULL,
  `duplicate_of_issue_id` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `facility_issues`
--

INSERT INTO `facility_issues` (`issue_id`, `reported_by`, `location_id`, `facility_name`, `facility_identifier`, `specific_area`, `issue_category`, `description`, `priority`, `status`, `reported_at`, `updated_at`, `resolved_at`, `reviewed_by`, `reviewed_at`, `admin_feedback`, `duplicate_of_issue_id`) VALUES
(11, 1, 1, 'Electric Fan', 'FAN-001', 'Near the instructor table', 'Electrical', 'The electric fan is not working.', 'Medium', 'In Progress', '2026-11-06 14:17:49', '2026-11-25 11:22:51', NULL, NULL, NULL, 'loose of elsi', NULL),
(12, 2, 2, 'Classroom Chair', 'CHAIR-001', 'Near the classroom door', 'Furniture', 'The chair has a broken leg.', 'High', 'Completed', '2026-11-06 14:17:49', '2026-11-09 21:12:26', '2026-11-09 13:12:26', NULL, NULL, NULL, NULL),
(13, 3, 3, 'Ceiling Light', 'LIGHT-001', 'Near the classroom board', 'Electrical', 'The ceiling light is flickering.', 'Medium', 'Pending', '2026-11-06 14:17:49', '2026-11-09 17:47:02', NULL, NULL, NULL, NULL, NULL),
(14, 1, 4, 'Office Door', 'DOOR-001', 'Main entrance', 'Structural', 'The door lock is not functioning properly.', 'High', 'Pending', '2026-11-06 14:17:49', '2026-11-09 19:53:57', NULL, NULL, NULL, NULL, NULL),
(15, 2, 5, 'Reading Table', 'TABLE-001', 'Near the window', 'Furniture', 'The table is unstable.', 'Low', 'Pending', '2026-11-06 14:17:49', '2026-11-06 14:17:49', NULL, NULL, NULL, NULL, NULL),
(16, 4, 2, 'table', NULL, 'instructor table', 'Furniture', 'broken leg', 'Low', 'Completed', '2026-11-08 19:29:28', '2026-11-10 23:54:30', '2026-11-10 15:54:30', 4, '2026-11-08 11:31:17', NULL, NULL),
(17, 4, 2, 'table', NULL, 'instructor table', 'Furniture', 'broken table', 'Medium', 'Duplicate', '2026-11-08 19:32:42', '2026-11-08 19:34:16', NULL, 4, '2026-11-08 11:34:16', NULL, 16),
(18, 1, 1, 'Computer', 'PC 2', 'between pc and pc3', 'Electrical', 'crack yung lcd po', 'Medium', 'Completed', '2026-11-09 19:18:15', '2026-11-17 20:40:42', '2026-11-17 12:40:42', 4, '2026-11-09 11:21:24', NULL, NULL),
(19, 1, 4, 'window', NULL, 'near the  wall fan', 'Structural', 'can\'t open', 'Low', 'Duplicate', '2026-11-10 23:11:35', '2026-11-11 09:39:02', NULL, 4, '2026-11-11 01:39:02', NULL, NULL),
(20, 1, 3, 'white board', NULL, 'nasa wall isang white boardlang meron dun', 'Other', 'sira sira na madami ng butas', 'Low', 'Pending Review', '2026-11-11 09:52:54', '2026-11-11 09:52:54', NULL, NULL, NULL, NULL, NULL),
(21, 1, 6, 'whiteboard', NULL, 'front wall of the room after you enter the room', 'Other', 'sira na yung whiteboard hindi na masulatan ,inaanay na', 'Medium', 'Pending Review', '2026-11-29 14:36:56', '2026-11-29 14:36:56', NULL, NULL, NULL, NULL, NULL),
(22, 2, 1, 'Computer', 'PC 2, PC 3, PC 6', NULL, 'Other', 'The 3 units that mention is not working', 'High', 'Pending Review', '2026-11-29 14:39:06', '2026-11-29 14:39:06', NULL, NULL, NULL, NULL, NULL),
(23, 3, 3, 'class room door', NULL, NULL, 'Structural', 'loose door handle', 'High', 'Pending Review', '2026-11-29 15:06:41', '2026-11-29 15:06:41', NULL, NULL, NULL, NULL, NULL),
(24, 3, 2, 'ceiling light', NULL, NULL, 'Electrical', 'Light is not working', 'Medium', 'Pending Review', '2026-11-29 15:07:17', '2026-11-29 15:07:17', NULL, NULL, NULL, NULL, NULL),
(25, 3, 5, 'Electrical Outlet', NULL, 'at the pc 5 outlet', 'Electrical', 'Power outlet is not working', 'Medium', 'Pending Review', '2026-11-29 15:09:04', '2026-11-29 15:09:04', NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` varchar(255) NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `issue_assignments`
--

CREATE TABLE `issue_assignments` (
  `assignment_id` int(10) UNSIGNED NOT NULL,
  `issue_id` int(10) UNSIGNED NOT NULL,
  `staff_id` int(10) UNSIGNED NOT NULL,
  `assigned_by` int(10) UNSIGNED NOT NULL,
  `verified_by` int(10) UNSIGNED DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `assigned_at` datetime NOT NULL DEFAULT current_timestamp(),
  `scheduled_date` date DEFAULT NULL,
  `scheduled_time` time DEFAULT NULL,
  `assignment_status` varchar(30) NOT NULL DEFAULT 'Assigned',
  `responded_at` datetime DEFAULT NULL,
  `assignment_notes` text DEFAULT NULL,
  `response_reason` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `issue_assignments`
--

INSERT INTO `issue_assignments` (`assignment_id`, `issue_id`, `staff_id`, `assigned_by`, `verified_by`, `verified_at`, `assigned_at`, `scheduled_date`, `scheduled_time`, `assignment_status`, `responded_at`, `assignment_notes`, `response_reason`) VALUES
(4, 11, 1, 4, NULL, NULL, '2026-11-06 14:29:01', NULL, NULL, 'Cancelled', NULL, 'Please inspect and repair the electric fan.', NULL),
(5, 14, 1, 4, NULL, NULL, '2026-11-09 05:45:30', '2026-11-15', NULL, 'Cancelled', NULL, 'Buy a new door knob', NULL),
(6, 16, 1, 4, NULL, NULL, '2026-11-09 07:41:22', '2026-11-09', NULL, 'Completed', '2026-11-09 08:06:24', NULL, NULL),
(7, 12, 1, 4, NULL, NULL, '2026-11-09 09:06:24', '2026-11-11', NULL, 'Completed', '2026-11-09 11:39:40', NULL, NULL),
(8, 13, 1, 4, NULL, NULL, '2026-11-09 09:43:50', '2026-12-02', '18:43:00', 'Declined', '2026-11-09 09:47:02', NULL, 'busy ako maam'),
(9, 18, 1, 4, NULL, NULL, '2026-11-09 11:21:50', '2026-11-12', NULL, 'Declined', '2026-11-09 11:27:12', NULL, 'busy po maam'),
(10, 18, 1, 4, 7, '2026-11-17 12:40:42', '2026-11-09 13:04:26', '2026-11-20', NULL, 'Completed', '2026-11-09 13:05:11', NULL, NULL),
(11, 11, 1, 7, NULL, NULL, '2026-11-25 03:19:22', '2026-11-28', NULL, 'Rework', '2026-11-25 03:21:09', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `issue_photos`
--

CREATE TABLE `issue_photos` (
  `issue_photo_id` int(10) UNSIGNED NOT NULL,
  `issue_id` int(10) UNSIGNED NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `original_filename` varchar(255) NOT NULL,
  `mime_type` varchar(100) NOT NULL,
  `file_size` bigint(20) UNSIGNED NOT NULL,
  `uploaded_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `issue_photos`
--

INSERT INTO `issue_photos` (`issue_photo_id`, `issue_id`, `file_path`, `original_filename`, `mime_type`, `file_size`, `uploaded_at`) VALUES
(1, 19, 'issue-photos/pussycat-8a28ed65-a9e7-45ef-9d64-c2b6e89c9ea8.png', 'pussycat.png', 'image/png', 398054, '2026-11-10 23:11:35'),
(2, 20, 'issue-photos/pussycat-d70e1a38-18d6-4678-8e9c-f98ff8501671.png', 'pussycat.png', 'image/png', 398054, '2026-11-11 09:52:54');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` smallint(5) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `locations`
--

CREATE TABLE `locations` (
  `location_id` int(10) UNSIGNED NOT NULL,
  `building_name` varchar(150) NOT NULL,
  `floor_number` varchar(30) DEFAULT NULL,
  `room_name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `locations`
--

INSERT INTO `locations` (`location_id`, `building_name`, `floor_number`, `room_name`) VALUES
(1, 'Information Technology Building', '1st Floor', 'Computer Laboratory'),
(2, 'Information Technology Building', '1st Floor', 'Room 6'),
(3, 'Information Technology Building', '1st Floor', 'Room 7'),
(4, 'Information Technology Building', '2nd Floor', 'Room 15'),
(5, 'Information Technology Building', '2nd Floor', 'Computer Laboratory'),
(6, 'Information Technology Building', '3rd Floor', 'Room 20');

-- --------------------------------------------------------

--
-- Table structure for table `maintenance_staff`
--

CREATE TABLE `maintenance_staff` (
  `staff_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `specialization` varchar(100) DEFAULT NULL,
  `availability_status` varchar(30) NOT NULL DEFAULT 'Available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `maintenance_staff`
--

INSERT INTO `maintenance_staff` (`staff_id`, `user_id`, `specialization`, `availability_status`) VALUES
(1, 5, 'General Maintenance', 'Busy');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_11_08_121739_add_response_and_schedule_fields_to_issue_assignments_table', 1),
(5, '2026_11_09_064141_expand_issue_assignment_workflow_statuses_and_add_scheduled_time', 2),
(6, '2026_11_09_122337_create_notifications_table', 3),
(7, '2026_11_10_134126_add_rework_history_and_repair_photos', 4);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) NOT NULL,
  `notifiable_type` varchar(255) NOT NULL,
  `notifiable_id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) NOT NULL,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`data`)),
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `notifiable_type`, `notifiable_id`, `type`, `data`, `read_at`, `created_at`, `updated_at`) VALUES
('04221a3d-990a-40ec-840a-eaa1016c447f', 'App\\Models\\User', 4, 'App\\Notifications\\MaintenanceAssignmentStatusNotification', '{\"staff_name\":\"Jose Mendoza\",\"assignment_id\":11,\"issue_id\":11,\"issue_description\":\"The electric fan is not working.\",\"location\":\"Information Technology Building - Floor 1st Floor - Computer Laboratory\",\"status\":\"Awaiting Admin Verification\",\"decline_reason\":null,\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/assignments?assignment_status=Awaiting%20Admin%20Verification#verification-assignment-11\",\"event_at\":\"2026-11-25T03:21:58+00:00\"}', NULL, '2026-11-24 19:21:58', '2026-11-24 19:21:58'),
('108a0be2-9bb6-455a-82eb-e1f8c48da301', 'App\\Models\\User', 4, 'App\\Notifications\\WorkflowNotification', '{\"title\":\"New Facility Report\",\"message\":\"A new facility report #22 is awaiting review.\",\"issue_id\":22,\"assignment_id\":null,\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/issues?status=Pending%20Review\"}', NULL, '2026-11-28 22:39:06', '2026-11-28 22:39:06'),
('335075d3-4701-407a-90c5-2f3fa85d1748', 'App\\Models\\User', 4, 'App\\Notifications\\WorkflowNotification', '{\"title\":\"New Facility Report\",\"message\":\"A new facility report #23 is awaiting review.\",\"issue_id\":23,\"assignment_id\":null,\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/issues?status=Pending%20Review\"}', NULL, '2026-11-28 23:06:41', '2026-11-28 23:06:41'),
('33bf0a65-6ed4-4c15-87e1-820081aa8294', 'App\\Models\\User', 4, 'App\\Notifications\\WorkflowNotification', '{\"title\":\"New Facility Report\",\"message\":\"A new facility report #25 is awaiting review.\",\"issue_id\":25,\"assignment_id\":null,\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/issues?status=Pending%20Review\"}', NULL, '2026-11-28 23:09:05', '2026-11-28 23:09:05'),
('54ce2b3a-0aa9-4e3b-96b9-903c9db06a79', 'App\\Models\\User', 1, 'App\\Notifications\\WorkflowNotification', '{\"title\":\"Report Completed\",\"message\":\"The repair for your report has been approved and marked as completed.\",\"issue_id\":18,\"assignment_id\":10,\"url\":\"http:\\/\\/127.0.0.1:8000\\/issues\\/18\"}', NULL, '2026-11-17 04:40:42', '2026-11-17 04:40:42'),
('5f97ca3e-b2e8-43be-8b00-442432b057e3', 'App\\Models\\User', 7, 'App\\Notifications\\WorkflowNotification', '{\"title\":\"New Facility Report\",\"message\":\"A new facility report #24 is awaiting review.\",\"issue_id\":24,\"assignment_id\":null,\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/issues?status=Pending%20Review\"}', NULL, '2026-11-28 23:07:17', '2026-11-28 23:07:17'),
('69dcc2ee-010c-49b2-8667-abc1ad2640f3', 'App\\Models\\User', 4, 'App\\Notifications\\WorkflowNotification', '{\"title\":\"New Facility Report\",\"message\":\"A new facility report #21 is awaiting review.\",\"issue_id\":21,\"assignment_id\":null,\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/issues?status=Pending%20Review\"}', NULL, '2026-11-28 22:36:58', '2026-11-28 22:36:58'),
('6a7debac-8dfd-4ef0-85d3-872644478778', 'App\\Models\\User', 4, 'App\\Notifications\\MaintenanceAssignmentStatusNotification', '{\"staff_name\":\"Jose Mendoza\",\"assignment_id\":11,\"issue_id\":11,\"issue_description\":\"The electric fan is not working.\",\"location\":\"Information Technology Building - Floor 1st Floor - Computer Laboratory\",\"status\":\"Accepted\",\"decline_reason\":null,\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/assignments?assignment_status=Accepted#existing-assignment-11\",\"event_at\":\"2026-11-25T03:21:09+00:00\"}', NULL, '2026-11-24 19:21:09', '2026-11-24 19:21:09'),
('6fdff193-76a8-4a8c-a521-328a3b2f69db', 'App\\Models\\User', 4, 'App\\Notifications\\MaintenanceAssignmentStatusNotification', '{\"staff_name\":\"Jose Mendoza\",\"assignment_id\":6,\"issue_id\":16,\"issue_description\":\"broken leg\",\"location\":\"Information Technology Building - Floor 1st Floor - Room 6\",\"status\":\"Awaiting Admin Verification\",\"decline_reason\":null,\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/assignments?assignment_status=Awaiting%20Admin%20Verification#verification-assignment-6\",\"event_at\":\"2026-11-10T15:01:58+00:00\"}', NULL, '2026-11-10 07:01:58', '2026-11-10 07:01:58'),
('77477096-b239-4edc-83b8-6696d8634835', 'App\\Models\\User', 7, 'App\\Notifications\\WorkflowNotification', '{\"title\":\"New Facility Report\",\"message\":\"A new facility report #22 is awaiting review.\",\"issue_id\":22,\"assignment_id\":null,\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/issues?status=Pending%20Review\"}', NULL, '2026-11-28 22:39:06', '2026-11-28 22:39:06'),
('7baa702b-d1dd-47f4-af49-0b2f9f1abf7c', 'App\\Models\\User', 5, 'App\\Notifications\\WorkflowNotification', '{\"title\":\"New Maintenance Assignment\",\"message\":\"You have been assigned issue #11: Electric Fan.\",\"issue_id\":11,\"assignment_id\":11,\"url\":\"http:\\/\\/127.0.0.1:8000\\/maintenance\\/assignments?assignment_status=pending#assignment-11\"}', NULL, '2026-11-24 19:19:24', '2026-11-24 19:19:24'),
('7d68e6a6-bb85-4db2-9c10-a9240a4326b0', 'App\\Models\\User', 4, 'App\\Notifications\\MaintenanceAssignmentStatusNotification', '{\"staff_name\":\"Jose Mendoza\",\"assignment_id\":7,\"issue_id\":12,\"issue_description\":\"The chair has a broken leg.\",\"location\":\"Information Technology Building - Floor 1st Floor - Room 6\",\"status\":\"Awaiting Admin Verification\",\"decline_reason\":null,\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/assignments?assignment_status=Awaiting%20Admin%20Verification#verification-assignment-7\",\"event_at\":\"2026-11-09T13:11:28+00:00\"}', NULL, '2026-11-09 05:11:28', '2026-11-09 05:11:28'),
('89b43607-ab54-456b-82cb-a8490ab60844', 'App\\Models\\User', 4, 'App\\Notifications\\WorkflowNotification', '{\"title\":\"New Facility Report\",\"message\":\"A new facility report #24 is awaiting review.\",\"issue_id\":24,\"assignment_id\":null,\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/issues?status=Pending%20Review\"}', NULL, '2026-11-28 23:07:17', '2026-11-28 23:07:17'),
('9505a5c7-26d1-42ae-9677-e7a8e767064c', 'App\\Models\\User', 7, 'App\\Notifications\\WorkflowNotification', '{\"title\":\"New Facility Report\",\"message\":\"A new facility report #25 is awaiting review.\",\"issue_id\":25,\"assignment_id\":null,\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/issues?status=Pending%20Review\"}', NULL, '2026-11-28 23:09:05', '2026-11-28 23:09:05'),
('9af71f36-5d2d-4039-8dff-9cdcdbbcaa4f', 'App\\Models\\User', 5, 'App\\Notifications\\WorkflowNotification', '{\"title\":\"Task Approved\",\"message\":\"Your repair for issue #18 has been approved by Alpord Antonio.\",\"issue_id\":18,\"assignment_id\":10,\"url\":\"http:\\/\\/127.0.0.1:8000\\/maintenance\\/assignments?assignment_status=completed#assignment-10\"}', NULL, '2026-11-17 04:40:42', '2026-11-17 04:40:42'),
('9edf15f6-6b31-4cf3-9032-350e98593a85', 'App\\Models\\User', 5, 'App\\Notifications\\MaintenanceReworkReturnedNotification', '{\"status\":\"Returned for Rework\",\"assignment_id\":11,\"issue_id\":11,\"facility_name\":\"Electric Fan\",\"rework_reason\":\"loose of elsi\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/maintenance\\/assignments?assignment_status=rework#assignment-11\",\"returned_at\":\"2026-11-25T03:22:51+00:00\"}', NULL, '2026-11-24 19:22:51', '2026-11-24 19:22:51'),
('a11ef170-8b3a-4081-adbf-6f2b345b7983', 'App\\Models\\User', 7, 'App\\Notifications\\WorkflowNotification', '{\"title\":\"New Facility Report\",\"message\":\"A new facility report #21 is awaiting review.\",\"issue_id\":21,\"assignment_id\":null,\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/issues?status=Pending%20Review\"}', NULL, '2026-11-28 22:36:58', '2026-11-28 22:36:58'),
('a5a66ffd-da2d-4bc1-9cca-f0ede0116eec', 'App\\Models\\User', 4, 'App\\Notifications\\MaintenanceAssignmentStatusNotification', '{\"staff_name\":\"Jose Mendoza\",\"assignment_id\":10,\"issue_id\":18,\"issue_description\":\"crack yung lcd po\",\"location\":\"Information Technology Building - Floor 1st Floor - Computer Laboratory\",\"status\":\"Awaiting Admin Verification\",\"decline_reason\":null,\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/assignments?assignment_status=Awaiting%20Admin%20Verification#verification-assignment-10\",\"event_at\":\"2026-11-17T12:39:18+00:00\"}', NULL, '2026-11-17 04:39:18', '2026-11-17 04:39:18'),
('ab92f449-4a14-405c-902f-fe26a960549e', 'App\\Models\\User', 7, 'App\\Notifications\\MaintenanceAssignmentStatusNotification', '{\"staff_name\":\"Jose Mendoza\",\"assignment_id\":11,\"issue_id\":11,\"issue_description\":\"The electric fan is not working.\",\"location\":\"Information Technology Building - Floor 1st Floor - Computer Laboratory\",\"status\":\"Accepted\",\"decline_reason\":null,\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/assignments?assignment_status=Accepted#existing-assignment-11\",\"event_at\":\"2026-11-25T03:21:09+00:00\"}', NULL, '2026-11-24 19:21:09', '2026-11-24 19:21:09'),
('b8e96abf-53d9-4ebc-a5f8-283decd7cb33', 'App\\Models\\User', 7, 'App\\Notifications\\MaintenanceAssignmentStatusNotification', '{\"staff_name\":\"Jose Mendoza\",\"assignment_id\":10,\"issue_id\":18,\"issue_description\":\"crack yung lcd po\",\"location\":\"Information Technology Building - Floor 1st Floor - Computer Laboratory\",\"status\":\"Awaiting Admin Verification\",\"decline_reason\":null,\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/assignments?assignment_status=Awaiting%20Admin%20Verification#verification-assignment-10\",\"event_at\":\"2026-11-17T12:39:18+00:00\"}', NULL, '2026-11-17 04:39:18', '2026-11-17 04:39:18'),
('bab3e22a-ce85-4769-9436-aad24f343efe', 'App\\Models\\User', 7, 'App\\Notifications\\WorkflowNotification', '{\"title\":\"New Facility Report\",\"message\":\"A new facility report #23 is awaiting review.\",\"issue_id\":23,\"assignment_id\":null,\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/issues?status=Pending%20Review\"}', NULL, '2026-11-28 23:06:41', '2026-11-28 23:06:41'),
('cdef247b-ef03-4a2e-8027-4e27512520b5', 'App\\Models\\User', 5, 'App\\Notifications\\MaintenanceReworkReturnedNotification', '{\"status\":\"Returned for Rework\",\"assignment_id\":6,\"issue_id\":16,\"facility_name\":\"table\",\"rework_reason\":\"not stable\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/maintenance\\/assignments?assignment_status=rework#assignment-6\",\"returned_at\":\"2026-11-10T15:03:14+00:00\"}', '2026-11-10 07:54:58', '2026-11-10 07:03:14', '2026-11-10 07:54:58'),
('dc6962fc-a125-4778-a3e7-a1359cd37627', 'App\\Models\\User', 4, 'App\\Notifications\\MaintenanceAssignmentStatusNotification', '{\"staff_name\":\"Jose Mendoza\",\"assignment_id\":6,\"issue_id\":16,\"issue_description\":\"broken leg\",\"location\":\"Information Technology Building - Floor 1st Floor - Room 6\",\"status\":\"Awaiting Admin Verification\",\"decline_reason\":null,\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/assignments?assignment_status=Awaiting%20Admin%20Verification#verification-assignment-6\",\"event_at\":\"2026-11-10T01:27:42+00:00\"}', NULL, '2026-11-09 17:27:42', '2026-11-09 17:27:42'),
('fa656ac9-4c00-413b-8913-731ff043df82', 'App\\Models\\User', 4, 'App\\Notifications\\MaintenanceAssignmentStatusNotification', '{\"staff_name\":\"Jose Mendoza\",\"assignment_id\":10,\"issue_id\":18,\"issue_description\":\"crack yung lcd po\",\"location\":\"Information Technology Building - Floor 1st Floor - Computer Laboratory\",\"status\":\"Accepted\",\"decline_reason\":null,\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/assignments?assignment_status=Accepted#existing-assignment-10\",\"event_at\":\"2026-11-09T13:05:11+00:00\"}', '2026-11-09 05:09:25', '2026-11-09 05:05:11', '2026-11-09 05:09:25'),
('fd925dd3-b468-4c48-b99e-66c7b061bc0d', 'App\\Models\\User', 7, 'App\\Notifications\\MaintenanceAssignmentStatusNotification', '{\"staff_name\":\"Jose Mendoza\",\"assignment_id\":11,\"issue_id\":11,\"issue_description\":\"The electric fan is not working.\",\"location\":\"Information Technology Building - Floor 1st Floor - Computer Laboratory\",\"status\":\"Awaiting Admin Verification\",\"decline_reason\":null,\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/assignments?assignment_status=Awaiting%20Admin%20Verification#verification-assignment-11\",\"event_at\":\"2026-11-25T03:21:58+00:00\"}', NULL, '2026-11-24 19:21:58', '2026-11-24 19:21:58'),
('fdf98c76-c89f-4493-b68a-a2470bf8034d', 'App\\Models\\User', 4, 'App\\Notifications\\MaintenanceAssignmentStatusNotification', '{\"staff_name\":\"Jose Mendoza\",\"assignment_id\":6,\"issue_id\":16,\"issue_description\":\"broken leg\",\"location\":\"Information Technology Building - Floor 1st Floor - Room 6\",\"status\":\"Rework Resubmitted for Admin Verification\",\"decline_reason\":null,\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/assignments?assignment_status=Awaiting%20Admin%20Verification#verification-assignment-6\",\"event_at\":\"2026-11-10T15:54:10+00:00\"}', NULL, '2026-11-10 07:54:10', '2026-11-10 07:54:10'),
('fe65c75f-ac83-4a36-a752-c7fd5d83a8a0', 'App\\Models\\User', 1, 'App\\Notifications\\WorkflowNotification', '{\"title\":\"Repair Returned for Rework\",\"message\":\"The repair for your report has been returned to Maintenance Staff for rework.\",\"issue_id\":11,\"assignment_id\":11,\"url\":\"http:\\/\\/127.0.0.1:8000\\/issues\\/11\"}', NULL, '2026-11-24 19:22:51', '2026-11-24 19:22:51');

-- --------------------------------------------------------

--
-- Table structure for table `repair_photos`
--

CREATE TABLE `repair_photos` (
  `repair_photo_id` int(10) UNSIGNED NOT NULL,
  `assignment_id` int(10) UNSIGNED NOT NULL,
  `repair_no` int(10) UNSIGNED NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `original_filename` varchar(255) NOT NULL,
  `mime_type` varchar(100) NOT NULL,
  `file_size` bigint(20) UNSIGNED NOT NULL,
  `uploaded_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `repair_photos`
--

INSERT INTO `repair_photos` (`repair_photo_id`, `assignment_id`, `repair_no`, `file_path`, `original_filename`, `mime_type`, `file_size`, `uploaded_at`) VALUES
(1, 4, 1, 'uploads/repair_photos/electric_fan_repaired.jpg', 'electric_fan_repaired.jpg', 'image/jpeg', 300000, '2026-11-06 14:38:08'),
(2, 6, 2, 'repair-photos/9cf31b93-5198-4a64-80d9-5f3dd240aa8a.png', 'Gemini_Generated_Image_itzm2witzm2witzm.png', 'image/png', 1345379, '2026-11-10 15:01:58'),
(3, 10, 1, 'repair-photos/dd6ab7f5-8f9d-44a4-af31-46c56adf31c7.jpg', '4a68b958bad86fb7e183d5ee7c744d19.jpg', 'image/jpeg', 96322, '2026-11-17 12:39:17'),
(4, 11, 1, 'repair-photos/3741f852-2f04-4d5b-a108-5fdb05eeb5a1.jpg', '1756531866545.jpg', 'image/jpeg', 537760, '2026-11-25 03:21:58');

-- --------------------------------------------------------

--
-- Table structure for table `repair_records`
--

CREATE TABLE `repair_records` (
  `assignment_id` int(10) UNSIGNED NOT NULL,
  `repair_no` int(10) UNSIGNED NOT NULL,
  `action_taken` text NOT NULL,
  `repair_date` datetime NOT NULL DEFAULT current_timestamp(),
  `remarks` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `repair_records`
--

INSERT INTO `repair_records` (`assignment_id`, `repair_no`, `action_taken`, `repair_date`, `remarks`) VALUES
(4, 1, 'Inspected the electric fan and checked its electrical connection.', '2026-11-06 14:34:27', 'Initial inspection completed. Further repair may be needed.'),
(6, 1, 'New leg of the table', '2026-11-10 00:00:00', NULL),
(6, 2, 'fixed broken leg', '2026-11-10 00:00:00', NULL),
(6, 3, 'add a nail', '2026-11-10 00:00:00', NULL),
(7, 1, 'new leg of the table', '2026-11-09 00:00:00', NULL),
(10, 1, 'new lcd install', '2026-11-17 00:00:00', NULL),
(11, 1, 'new electricfan installed', '2026-11-25 00:00:00', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `role` varchar(40) NOT NULL,
  `account_status` varchar(20) NOT NULL DEFAULT 'Active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `full_name`, `email`, `password_hash`, `phone`, `role`, `account_status`, `created_at`) VALUES
(1, 'Juan Dela Cruz', 'juan@student.edu.ph', '$2y$12$2NZ/aD73iYx16TGpc1H0rOSy6tACfd1x7Rrcd086LzQgpH88J/uR.', '09171234567', 'Student', 'Active', '2026-11-06 13:05:54'),
(2, 'Maria Santos', 'maria@faculty.edu.ph', '$2y$12$mmzCsvYrNBf4qBMoDhStSuBC6x/V3DWnAkZu/4cdtXyXA5..YtmlS', '09181234567', 'Teaching Personnel', 'Active', '2026-11-06 13:05:54'),
(3, 'Pedro Reyes', 'pedro@campus.edu.ph', '$2y$12$w6XDOdui4PSt6LIaG5Ozj.C2NFdUQBh3p92/fSrNfeYOubyKfh4ha', '09191234567', 'Campus Support Personnel', 'Active', '2026-11-06 13:05:54'),
(4, 'Ana Garcia', 'ana@admin.edu.ph', '$2y$12$AayqZuoKYZ/kHwXVefdk2.I4M1Jp257bZfoRcf4zxregIQyFvg6cW', '09201234567', 'Admin', 'Active', '2026-11-06 13:05:54'),
(5, 'Jose Mendoza', 'roswellpancho@gmail.com', '$2y$12$rIzJRgXnylCmCHdkzCJ8LejHRet1i.Ug43HTygpIEpFBxKYnTegWC', '09211234567', 'Maintenance Personnel', 'Active', '2026-11-06 13:05:54'),
(7, 'Alpord Antonio', 'alpord@admin.edu.ph', '$2y$12$.6LwgwV63nzkTau5OLtVMOuwJ6piuqIL6O/.LP5PkUbPIC.7cMVvS', NULL, 'Admin', 'Active', '2026-11-17 14:12:48');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `assignment_reworks`
--
ALTER TABLE `assignment_reworks`
  ADD PRIMARY KEY (`rework_id`),
  ADD KEY `assignment_reworks_assignment_id_returned_at_index` (`assignment_id`,`returned_at`),
  ADD KEY `fk_assignment_reworks_admin` (`returned_by`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `facility_issues`
--
ALTER TABLE `facility_issues`
  ADD PRIMARY KEY (`issue_id`),
  ADD KEY `fk_issue_reporter` (`reported_by`),
  ADD KEY `fk_issue_location` (`location_id`),
  ADD KEY `idx_facility_issues_status` (`status`),
  ADD KEY `fk_facility_issues_reviewed_by` (`reviewed_by`),
  ADD KEY `fk_facility_issues_duplicate` (`duplicate_of_issue_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  ADD KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`);

--
-- Indexes for table `issue_assignments`
--
ALTER TABLE `issue_assignments`
  ADD PRIMARY KEY (`assignment_id`),
  ADD KEY `fk_assignment_issue` (`issue_id`),
  ADD KEY `fk_assignment_staff` (`staff_id`),
  ADD KEY `fk_assignment_admin` (`assigned_by`),
  ADD KEY `fk_assignment_verified_by` (`verified_by`);

--
-- Indexes for table `issue_photos`
--
ALTER TABLE `issue_photos`
  ADD PRIMARY KEY (`issue_photo_id`),
  ADD KEY `fk_issue_photo_issue` (`issue_id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `locations`
--
ALTER TABLE `locations`
  ADD PRIMARY KEY (`location_id`);

--
-- Indexes for table `maintenance_staff`
--
ALTER TABLE `maintenance_staff`
  ADD PRIMARY KEY (`staff_id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`);

--
-- Indexes for table `repair_photos`
--
ALTER TABLE `repair_photos`
  ADD PRIMARY KEY (`repair_photo_id`),
  ADD KEY `fk_repair_photo_record` (`assignment_id`,`repair_no`);

--
-- Indexes for table `repair_records`
--
ALTER TABLE `repair_records`
  ADD PRIMARY KEY (`assignment_id`,`repair_no`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `assignment_reworks`
--
ALTER TABLE `assignment_reworks`
  MODIFY `rework_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `facility_issues`
--
ALTER TABLE `facility_issues`
  MODIFY `issue_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `issue_assignments`
--
ALTER TABLE `issue_assignments`
  MODIFY `assignment_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `issue_photos`
--
ALTER TABLE `issue_photos`
  MODIFY `issue_photo_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `locations`
--
ALTER TABLE `locations`
  MODIFY `location_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `maintenance_staff`
--
ALTER TABLE `maintenance_staff`
  MODIFY `staff_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `repair_photos`
--
ALTER TABLE `repair_photos`
  MODIFY `repair_photo_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `assignment_reworks`
--
ALTER TABLE `assignment_reworks`
  ADD CONSTRAINT `fk_assignment_reworks_admin` FOREIGN KEY (`returned_by`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_assignment_reworks_assignment` FOREIGN KEY (`assignment_id`) REFERENCES `issue_assignments` (`assignment_id`) ON UPDATE CASCADE;

--
-- Constraints for table `facility_issues`
--
ALTER TABLE `facility_issues`
  ADD CONSTRAINT `fk_facility_issues_duplicate` FOREIGN KEY (`duplicate_of_issue_id`) REFERENCES `facility_issues` (`issue_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_facility_issues_reviewed_by` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_issue_location` FOREIGN KEY (`location_id`) REFERENCES `locations` (`location_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_issue_reporter` FOREIGN KEY (`reported_by`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE;

--
-- Constraints for table `issue_assignments`
--
ALTER TABLE `issue_assignments`
  ADD CONSTRAINT `fk_assignment_admin` FOREIGN KEY (`assigned_by`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_assignment_issue` FOREIGN KEY (`issue_id`) REFERENCES `facility_issues` (`issue_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_assignment_staff` FOREIGN KEY (`staff_id`) REFERENCES `maintenance_staff` (`staff_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_assignment_verified_by` FOREIGN KEY (`verified_by`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE;

--
-- Constraints for table `issue_photos`
--
ALTER TABLE `issue_photos`
  ADD CONSTRAINT `fk_issue_photo_issue` FOREIGN KEY (`issue_id`) REFERENCES `facility_issues` (`issue_id`) ON UPDATE CASCADE;

--
-- Constraints for table `maintenance_staff`
--
ALTER TABLE `maintenance_staff`
  ADD CONSTRAINT `fk_staff_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE;

--
-- Constraints for table `repair_photos`
--
ALTER TABLE `repair_photos`
  ADD CONSTRAINT `fk_repair_photo_record` FOREIGN KEY (`assignment_id`,`repair_no`) REFERENCES `repair_records` (`assignment_id`, `repair_no`) ON UPDATE CASCADE;

--
-- Constraints for table `repair_records`
--
ALTER TABLE `repair_records`
  ADD CONSTRAINT `fk_repair_assignment` FOREIGN KEY (`assignment_id`) REFERENCES `issue_assignments` (`assignment_id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
