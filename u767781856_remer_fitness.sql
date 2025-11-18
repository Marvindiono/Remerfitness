-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Nov 06, 2025 at 01:33 AM
-- Server version: 11.8.3-MariaDB-log
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `u767781856_remer_fitness`
--

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `id` int(10) NOT NULL,
  `user_id` int(10) NOT NULL,
  `date` date NOT NULL DEFAULT current_timestamp(),
  `in_time` time NOT NULL DEFAULT current_timestamp(),
  `out_time` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`id`, `user_id`, `date`, `in_time`, `out_time`) VALUES
(0, 19, '2025-10-09', '00:41:39', '00:45:25'),
(0, 19, '2025-10-10', '00:24:39', '00:24:40'),
(0, 19, '2025-11-03', '07:35:11', '07:35:12'),
(0, 30, '2025-11-03', '07:35:14', '07:35:15'),
(0, 31, '2025-11-03', '09:00:28', '09:00:30');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `cart_id` int(10) NOT NULL,
  `user_id` int(10) NOT NULL,
  `product_id` int(10) NOT NULL,
  `quantity` int(10) NOT NULL,
  `date_added` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('On Cart','Purchased','Cancelled') NOT NULL DEFAULT 'On Cart'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`cart_id`, `user_id`, `product_id`, `quantity`, `date_added`, `status`) VALUES
(114, 47, 16, 2, '2025-11-05 17:01:47', 'On Cart'),
(115, 47, 17, 2, '2025-11-05 17:02:06', 'On Cart'),
(116, 47, 15, 2, '2025-11-05 17:02:10', 'On Cart'),
(117, 47, 14, 2, '2025-11-05 17:02:12', 'On Cart');

-- --------------------------------------------------------

--
-- Table structure for table `class`
--

CREATE TABLE `class` (
  `id` int(10) NOT NULL,
  `class_name` varchar(256) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `participant_limit` int(20) NOT NULL,
  `instructor_id` int(10) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'Ongoing',
  `min_participants` int(11) DEFAULT 1,
  `class_date` date DEFAULT NULL,
  `capacity` int(11) DEFAULT 20,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `class`
--

INSERT INTO `class` (`id`, `class_name`, `start_date`, `end_date`, `date`, `start_time`, `end_time`, `participant_limit`, `instructor_id`, `status`, `min_participants`, `class_date`, `capacity`, `description`) VALUES
(31, 'zumbaidng', '2025-11-01', '2025-11-02', '0000-00-00', '08:00:00', '13:00:00', 5, 29, 'Completed', 5, '2025-11-01', 20, NULL),
(32, 'zumbaidng', '2025-11-01', '2025-11-02', '0000-00-00', '16:00:00', '16:30:00', 5, 36, 'Completed', 5, '2025-11-01', 20, NULL),
(33, '123', '2025-11-01', '2025-11-02', '0000-00-00', '13:30:00', '14:00:00', 5, 36, 'Completed', 5, '2025-11-01', 20, NULL),
(34, '123', '2025-11-03', '2025-11-04', '0000-00-00', '14:00:00', '15:00:00', 5, 36, 'Completed', 5, '2025-11-03', 20, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `class_assignment_requests`
--

CREATE TABLE `class_assignment_requests` (
  `request_id` int(10) NOT NULL,
  `class_id` int(10) NOT NULL,
  `instructor_id` int(10) NOT NULL,
  `status` enum('Pending','Approved','Declined') NOT NULL DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `class_bookings`
--

CREATE TABLE `class_bookings` (
  `id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `class_id` int(11) NOT NULL,
  `booking_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `attendance_status` varchar(20) DEFAULT 'pending',
  `status` varchar(20) DEFAULT 'confirmed',
  `cancelled_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `email_verification`
--

CREATE TABLE `email_verification` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `new_email` varchar(255) NOT NULL,
  `code` varchar(6) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `email_verifications`
--

CREATE TABLE `email_verifications` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `email` varchar(255) NOT NULL,
  `purpose` enum('register','reset') NOT NULL DEFAULT 'register',
  `otp_hash` varchar(255) NOT NULL,
  `otp_expires_at` datetime NOT NULL,
  `attempts` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `last_sent_at` datetime NOT NULL,
  `status` enum('pending','verified','expired','canceled') NOT NULL DEFAULT 'pending',
  `ip_addr` varchar(45) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `member_class_registration`
--

CREATE TABLE `member_class_registration` (
  `class_id` int(10) NOT NULL,
  `member_id` int(10) NOT NULL,
  `registration_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` varchar(20) DEFAULT 'confirmed' COMMENT 'confirmed, cancelled, attended, absent',
  `cancelled_at` timestamp NULL DEFAULT NULL,
  `attendance_marked` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `member_class_registration`
--

INSERT INTO `member_class_registration` (`class_id`, `member_id`, `registration_date`, `status`, `cancelled_at`, `attendance_marked`) VALUES
(31, 31, '2025-10-31 18:11:52', 'confirmed', NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `member_notifications`
--

CREATE TABLE `member_notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `type` enum('renewal_confirmation','membership_expiry','payment_due','expired') NOT NULL,
  `title` varchar(120) NOT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `dedupe_key` varchar(191) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `member_workouts`
--

CREATE TABLE `member_workouts` (
  `id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `workout_plan_id` int(11) NOT NULL,
  `assigned_by` int(11) NOT NULL,
  `notes` text DEFAULT NULL,
  `assigned_date` date NOT NULL,
  `completion_date` date DEFAULT NULL,
  `status` varchar(20) DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `target_completion_date` date DEFAULT NULL,
  `actual_completion_date` date DEFAULT NULL,
  `progress_percentage` int(3) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `target_user_type` enum('all','admin','staff','coach','cashier','member') DEFAULT 'all',
  `title` varchar(255) NOT NULL DEFAULT 'Notification',
  `message` text NOT NULL,
  `related_id` int(11) DEFAULT NULL,
  `type` enum('staff_welcome','class_schedule','membership_expiry','payment_due','class_booking','class_reminder','promo','payment_success','membership_activated','class_cancelled') NOT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `is_popup_shown` tinyint(1) DEFAULT 0 COMMENT '0 = not shown, 1 = shown as popup',
  `is_sent` tinyint(1) DEFAULT 0,
  `send_date` datetime DEFAULT current_timestamp(),
  `created_at` datetime DEFAULT current_timestamp(),
  `source_type` varchar(50) DEFAULT NULL,
  `source_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `target_user_type`, `title`, `message`, `related_id`, `type`, `is_read`, `is_popup_shown`, `is_sent`, `send_date`, `created_at`, `source_type`, `source_id`) VALUES
(2078, 1, NULL, 'Welcome back, Caube !', 'Welcome back, Admin! Ready to manage the gym? 💼', NULL, '', 1, 0, 1, '2025-11-05 23:50:01', '2025-11-05 23:50:01', NULL, NULL),
(2079, 1, 'admin', 'New Member Registered! 🎉', 'mark sanpedro (mjsanpedro23@gmail.com) just registered at 04:50 PM, Nov 5, 2025. Account pending activation.', NULL, 'staff_welcome', 1, 0, 1, '2025-11-05 23:50:55', '2025-11-05 23:50:55', NULL, NULL),
(2080, 46, NULL, 'Welcome back, mark!', 'Welcome to REMER Fitness Gym! Ready to crush your workout? 🔥', NULL, '', 0, 0, 0, '2025-11-05 23:51:07', '2025-11-05 23:51:07', NULL, NULL),
(2081, 32, NULL, 'Welcome back, art!', 'Welcome back, Coach! Ready to train members? 💪', NULL, '', 0, 0, 0, '2025-11-06 00:03:29', '2025-11-06 00:03:29', NULL, NULL),
(2082, 1, NULL, 'Welcome back, Caube !', 'Welcome back, Admin! Ready to manage the gym? 💼', NULL, '', 1, 0, 1, '2025-11-06 00:51:42', '2025-11-06 00:51:42', NULL, NULL),
(2083, 32, NULL, 'Welcome back, art!', 'Welcome back, Coach! Ready to train members? 💪', NULL, '', 0, 0, 0, '2025-11-06 00:52:21', '2025-11-06 00:52:21', NULL, NULL),
(2084, 1, NULL, 'Welcome back, Caube !', 'Welcome back, Admin! Ready to manage the gym? 💼', NULL, '', 1, 0, 1, '2025-11-06 00:52:31', '2025-11-06 00:52:31', NULL, NULL),
(2085, 31, NULL, 'Welcome back, art!', 'Welcome to REMER Fitness Gym! Ready to crush your workout? 🔥', NULL, '', 0, 0, 0, '2025-11-06 00:52:39', '2025-11-06 00:52:39', NULL, NULL),
(2086, 1, NULL, 'Welcome back, Caube !', 'Welcome back, Admin! Ready to manage the gym? 💼', NULL, '', 1, 0, 1, '2025-11-06 00:53:50', '2025-11-06 00:53:50', NULL, NULL),
(2087, 1, 'admin', 'New Member Registered! 🎉', 'Jose Ceasar Swing (swingjhaycee23@gmail.com) just registered at 12:54 AM, Nov 6, 2025. Account pending activation.', NULL, 'staff_welcome', 1, 0, 1, '2025-11-06 00:54:53', '2025-11-06 00:54:53', NULL, NULL),
(2088, 47, NULL, 'Welcome back, Jose Ceasar!', 'Welcome to REMER Fitness Gym! Ready to crush your workout? 🔥', NULL, '', 1, 0, 0, '2025-11-06 00:55:15', '2025-11-06 00:55:15', NULL, NULL),
(2089, 1, 'admin', 'New Member Registered! 🎉', 'mark sanpedro (mjsanpedro23@gmail.com) just registered at 12:55 AM, Nov 6, 2025. Account pending activation.', NULL, 'staff_welcome', 1, 0, 1, '2025-11-06 00:55:20', '2025-11-06 00:55:20', NULL, NULL),
(2090, 48, NULL, 'Welcome back, mark!', 'Welcome to REMER Fitness Gym! Ready to crush your workout? 🔥', NULL, '', 0, 0, 0, '2025-11-06 00:55:32', '2025-11-06 00:55:32', NULL, NULL),
(2091, 47, NULL, 'Welcome back, Jose Ceasar!', 'Welcome to REMER Fitness Gym! Ready to crush your workout? 🔥', NULL, '', 1, 0, 0, '2025-11-06 00:56:48', '2025-11-06 00:56:48', NULL, NULL),
(2092, 47, NULL, 'Welcome back, Jose Ceasar!', 'Welcome to REMER Fitness Gym! Ready to crush your workout? 🔥', NULL, '', 1, 0, 0, '2025-11-06 01:00:46', '2025-11-06 01:00:46', NULL, NULL),
(2093, 48, NULL, 'Welcome back, mark!', 'Welcome to REMER Fitness Gym! Ready to crush your workout? 🔥', NULL, '', 0, 0, 0, '2025-11-06 08:20:42', '2025-11-06 08:20:42', NULL, NULL),
(2094, 1, NULL, 'Welcome back, Caube !', 'Welcome back, Admin! Ready to manage the gym? 💼', NULL, '', 1, 0, 1, '2025-11-06 09:17:45', '2025-11-06 09:17:45', NULL, NULL),
(2095, 32, NULL, 'Welcome back, art!', 'Welcome back, Coach! Ready to train members? 💪', NULL, '', 0, 0, 0, '2025-11-06 09:21:16', '2025-11-06 09:21:16', NULL, NULL),
(2096, 48, NULL, 'Welcome back, mark!', 'Welcome to REMER Fitness Gym! Ready to crush your workout? 🔥', NULL, '', 0, 0, 0, '2025-11-06 09:21:43', '2025-11-06 09:21:43', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `notification_settings`
--

CREATE TABLE `notification_settings` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `email_notifications` tinyint(1) DEFAULT 1,
  `sms_notifications` tinyint(1) DEFAULT 0,
  `push_notifications` tinyint(1) DEFAULT 1,
  `membership_expiry_alerts` tinyint(1) DEFAULT 1,
  `payment_reminders` tinyint(1) DEFAULT 1,
  `class_confirmations` tinyint(1) DEFAULT 1,
  `class_reminders` tinyint(1) DEFAULT 1,
  `promo_notifications` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `product_id` int(10) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `category` enum('Protein','Performance','Wellness') NOT NULL DEFAULT 'Protein',
  `subcategory` enum('Shake','Whey','Creatine','Preworkout','Fishoil') NOT NULL DEFAULT 'Shake',
  `price` decimal(10,2) NOT NULL,
  `quantity` int(10) NOT NULL,
  `status` enum('Available','Out of Stock','Discontinued') NOT NULL DEFAULT 'Available',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `image_path` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`product_id`, `product_name`, `description`, `category`, `subcategory`, `price`, `quantity`, `status`, `created_at`, `image_path`, `image`) VALUES
(14, 'Banana Whey', '', 'Protein', 'Shake', 123.00, 10, 'Available', '2025-11-05 15:54:48', NULL, 'uploads/products/prod_690b73489e7151.24340869.webp'),
(15, 'Protein Bar', '', 'Performance', 'Creatine', 57.00, 10, 'Available', '2025-11-05 15:56:03', NULL, 'uploads/products/prod_690b739306e941.84364806.webp'),
(16, 'Creatine', 'Performance Enchancer', 'Performance', 'Creatine', 600.00, 10, 'Available', '2025-11-05 15:57:08', NULL, 'uploads/products/prod_690b73d4b91b80.31557423.webp'),
(17, 'RAW Nutrition | CBUM - Essential Pre-Workout', 'Some pre-workouts aim to overcharge you with energy, others flood your muscle cells with nitric oxide while channeling razor-sharp focus', 'Performance', 'Preworkout', 1600.00, 10, 'Available', '2025-11-05 16:02:20', NULL, 'uploads/products/prod_690b750ccde985.84478834.webp');

-- --------------------------------------------------------

--
-- Table structure for table `progress`
--

CREATE TABLE `progress` (
  `id` int(10) NOT NULL,
  `user_id` int(10) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `exercise` varchar(100) DEFAULT NULL,
  `sets` int(11) DEFAULT NULL,
  `reps` int(11) DEFAULT NULL,
  `date_logged` datetime DEFAULT current_timestamp(),
  `item` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `remarks` text NOT NULL,
  `status` enum('Check','Cross') NOT NULL DEFAULT 'Cross'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `promo`
--

CREATE TABLE `promo` (
  `promo_id` int(11) NOT NULL,
  `promo_name` varchar(100) DEFAULT NULL,
  `discount` decimal(5,2) DEFAULT NULL,
  `end_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `promos`
--

CREATE TABLE `promos` (
  `promo_id` int(11) NOT NULL,
  `title` varchar(150) NOT NULL,
  `promo_type` enum('product','membership','class') DEFAULT 'product',
  `discount_type` enum('percent','fixed') NOT NULL,
  `discount_value` decimal(10,2) NOT NULL DEFAULT 0.00,
  `original_price` decimal(10,2) DEFAULT NULL,
  `new_price` decimal(10,2) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `promos`
--

INSERT INTO `promos` (`promo_id`, `title`, `promo_type`, `discount_type`, `discount_value`, `original_price`, `new_price`, `start_date`, `end_date`, `status`, `description`, `created_at`) VALUES
(7, 'Creatine', 'product', 'percent', 10.00, NULL, NULL, '2025-11-06', '2025-11-12', 'active', '', '2025-11-06 01:20:37');

-- --------------------------------------------------------

--
-- Table structure for table `promos_products`
--

CREATE TABLE `promos_products` (
  `promo_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `stock_logs`
--

CREATE TABLE `stock_logs` (
  `log_id` int(10) NOT NULL,
  `product_id` int(10) NOT NULL,
  `quantity_added` int(10) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `transaction_id` int(11) NOT NULL,
  `user_id` int(10) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp(),
  `end_date` date DEFAULT NULL,
  `payment_method` varchar(50) NOT NULL DEFAULT 'online',
  `reference_number` varchar(100) DEFAULT NULL,
  `proof_of_payment` varchar(255) DEFAULT NULL,
  `status` enum('pending_verification','completed','rejected') NOT NULL DEFAULT 'pending_verification',
  `transaction_type` varchar(50) DEFAULT 'membership',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transaction_items`
--

CREATE TABLE `transaction_items` (
  `item_id` int(10) NOT NULL,
  `transaction_id` int(10) NOT NULL,
  `product_id` int(10) NOT NULL,
  `quantity` int(10) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `user_id` int(10) NOT NULL,
  `fname` varchar(255) NOT NULL,
  `lname` varchar(255) NOT NULL,
  `age` int(5) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` text NOT NULL,
  `street` text NOT NULL,
  `city` text NOT NULL,
  `province` text NOT NULL,
  `postal` int(10) NOT NULL,
  `role` enum('Member','Staff','Admin') NOT NULL DEFAULT 'Member',
  `staff_position` enum('Cashier','Coach') DEFAULT NULL,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
  `is_email_verified` tinyint(1) NOT NULL DEFAULT 0,
  `member_expiry` date DEFAULT NULL,
  `renewal_date` date DEFAULT NULL,
  `membership_type` varchar(20) DEFAULT 'monthly' COMMENT 'monthly or yearly',
  `membership_start` date DEFAULT NULL,
  `membership_end` date DEFAULT NULL,
  `last_login` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`user_id`, `fname`, `lname`, `age`, `phone`, `email`, `password`, `street`, `city`, `province`, `postal`, `role`, `staff_position`, `status`, `is_email_verified`, `member_expiry`, `renewal_date`, `membership_type`, `membership_start`, `membership_end`, `last_login`) VALUES
(1, 'Caube ', 'Givhart', 22, '09452046477', 'fitnessremer@gmail.com', '$2y$10$zTUpFhbntHlVO1nQxUmzmewrzw0XH1qiHP61zudnIbIOqQ2Lf4KJS', 'Sumapang Matanda', 'Malolos', 'Bulacan', 3000, 'Admin', '', 'Active', 0, NULL, NULL, 'monthly', NULL, NULL, NULL),
(29, 'givhart', 'lim', 55, '10101010101001', 'givhart@gmail.com', '$2y$10$f3mSs.qeD171PPJYWI3CmOtHN9mBJujCq2YHB8VbkTvDaXw00jH02', 'malolos', 'malolos', 'malolos', 3000, 'Staff', 'Cashier', 'Active', 0, NULL, NULL, 'monthly', NULL, NULL, NULL),
(30, 'Mark', 'San Pedro', 18, '009099090909', 'mark@gmail.com', '$2y$10$APRftVUDnMPJWLdoZ7ii6uWWxL/lQMORwsfS/gYP2cSTODRlBPTEC', 'malolos', 'malolos', 'malolos', 3000, 'Member', NULL, 'Active', 0, '2025-12-03', '2025-11-03', 'monthly', '2025-10-29', '2025-11-29', NULL),
(31, 'art', 'art', 23, '213sadasdaw', 'art@gmail.com', '$2y$10$71I16aUYlj1vkwHEpgd/Z.i0Ft4NvHgBrRtqHDcevvE1S3UlaUPWy', 'asdsad', 'sadasd', 'asda', 0, 'Member', NULL, 'Active', 0, NULL, NULL, 'monthly', '2025-10-31', '2025-11-30', NULL),
(32, 'art', 'art', 23, '23425235', 'carxs5099@gmail.com', '$2y$10$6GbrF1wWLdIo8M2Li83KjOW5S/chD2wDviZR2FhfwlIgLak5ZJc2O', 'asdas', 'asdasd', 'asdas', 0, 'Staff', 'Coach', 'Active', 1, NULL, NULL, 'monthly', NULL, NULL, NULL),
(33, 'givhart', 'hehe', 55, '10101010101001', 'givhart1@gmail.com', '$2y$10$AVlnlEZn3UzJuirPMIrZVO.xcGkMW6VHHQWJxwuXM1FpUoHgs49R.', 'malolos', 'malolos', 'malolos', 0, 'Staff', 'Coach', 'Active', 0, NULL, NULL, 'monthly', NULL, NULL, NULL),
(36, 'mark', 'sanpedro', 19, '09090909090', 'markstaff@gmail.com', '$2y$10$7CoNp8d7stzfeCiTbz6ce.lTWgtGOftLfRHXiDt/e0U7dqNhlWWOO', 'malolos', 'malolos', 'malolos', 3000, 'Staff', 'Coach', 'Active', 0, NULL, NULL, 'monthly', NULL, NULL, NULL),
(42, 'hart', 'hart', 23, '321423423423', 'givharthart@gmail.com', '$2y$10$lwsjOlPerL5wxwFy03kZR.tVzrAYC6Z7tnqB/3SGfHUYpEbzGtBta', 'Sumapa', 'Malolos', 'Bulacan', 300, 'Member', NULL, 'Inactive', 0, NULL, NULL, 'monthly', NULL, NULL, NULL),
(46, 'mark', 'sanpedro', 23, '123123123123', 'mjsanpedro24@gmail.com', '$2y$10$2UkoM0jI/vAxjqBLLxx2kuTctjxQmzALHwccdBmKM37lxIVBN4OZW', 'malolos', 'malolos', 'malolos', 3000, 'Member', NULL, 'Active', 1, NULL, NULL, 'monthly', NULL, NULL, NULL),
(47, 'Jose Ceasar', 'Swing', 22, '09947173713', 'swingjhaycee23@gmail.com', '$2y$10$OcSCQZ2C./AS2gorMo.1v.AJTA/RFtiKHqEwgF7sb8mibReBYMp1.', 'Ph 6 Blk 5 Lt 27 Beatritz St Camella Provence Malolos Bulacan', 'Malolos', 'PH-BUL', 3003, 'Member', NULL, 'Active', 1, NULL, NULL, 'monthly', NULL, NULL, NULL),
(48, 'mark', 'sanpedro', 20, '101010100101', 'mjsanpedro23@gmail.com', '$2y$10$O.tsgBiwTqq2MDO/2xbk..wTliLGZvdiEFasyWBHV90fMygwMrQtq', 'malolos', 'malolos', 'malolos', 3000, 'Member', NULL, 'Active', 1, NULL, NULL, 'monthly', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `workout_plans`
--

CREATE TABLE `workout_plans` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `duration` varchar(50) DEFAULT NULL,
  `exercises` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `difficulty_level` varchar(20) DEFAULT NULL,
  `target_muscle` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`cart_id`),
  ADD KEY `product_cart_fk` (`product_id`),
  ADD KEY `user_cart_fk` (`user_id`);

--
-- Indexes for table `class`
--
ALTER TABLE `class`
  ADD PRIMARY KEY (`id`),
  ADD KEY `class_instructor_fk` (`instructor_id`);

--
-- Indexes for table `class_assignment_requests`
--
ALTER TABLE `class_assignment_requests`
  ADD PRIMARY KEY (`request_id`),
  ADD KEY `class_request_fk` (`class_id`),
  ADD KEY `instructor_request_fk` (`instructor_id`);

--
-- Indexes for table `class_bookings`
--
ALTER TABLE `class_bookings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `member_id` (`member_id`),
  ADD KEY `class_id` (`class_id`);

--
-- Indexes for table `email_verification`
--
ALTER TABLE `email_verification`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `email_verifications`
--
ALTER TABLE `email_verifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_purpose_status` (`user_id`,`purpose`,`status`),
  ADD KEY `idx_email_purpose_status` (`email`,`purpose`,`status`);

--
-- Indexes for table `member_class_registration`
--
ALTER TABLE `member_class_registration`
  ADD KEY `class_registration_fk` (`class_id`),
  ADD KEY `member_registration_fk` (`member_id`);

--
-- Indexes for table `member_notifications`
--
ALTER TABLE `member_notifications`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_member_notif` (`user_id`,`dedupe_key`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `member_workouts`
--
ALTER TABLE `member_workouts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `member_id` (`member_id`),
  ADD KEY `workout_plan_id` (`workout_plan_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_user_source` (`user_id`,`source_type`,`source_id`),
  ADD KEY `idx_user_read` (`user_id`,`is_read`),
  ADD KEY `idx_send_date` (`send_date`,`is_sent`),
  ADD KEY `idx_type` (`type`),
  ADD KEY `idx_target_type` (`target_user_type`),
  ADD KEY `idx_created` (`created_at`),
  ADD KEY `idx_popup_shown` (`is_popup_shown`);

--
-- Indexes for table `notification_settings`
--
ALTER TABLE `notification_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_user` (`user_id`),
  ADD KEY `idx_user_id` (`user_id`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `progress`
--
ALTER TABLE `progress`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_progress_fk` (`user_id`);

--
-- Indexes for table `promo`
--
ALTER TABLE `promo`
  ADD PRIMARY KEY (`promo_id`);

--
-- Indexes for table `promos`
--
ALTER TABLE `promos`
  ADD PRIMARY KEY (`promo_id`);

--
-- Indexes for table `promos_products`
--
ALTER TABLE `promos_products`
  ADD PRIMARY KEY (`promo_id`,`product_id`),
  ADD KEY `idx_product_id` (`product_id`);

--
-- Indexes for table `stock_logs`
--
ALTER TABLE `stock_logs`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `product_restock_fk` (`product_id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`transaction_id`),
  ADD KEY `user_transaction_fk` (`user_id`);

--
-- Indexes for table `transaction_items`
--
ALTER TABLE `transaction_items`
  ADD PRIMARY KEY (`item_id`),
  ADD KEY `product_item_fk` (`product_id`),
  ADD KEY `transaction_item_fk` (`transaction_id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `workout_plans`
--
ALTER TABLE `workout_plans`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `cart_id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=118;

--
-- AUTO_INCREMENT for table `class`
--
ALTER TABLE `class`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `class_assignment_requests`
--
ALTER TABLE `class_assignment_requests`
  MODIFY `request_id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT for table `class_bookings`
--
ALTER TABLE `class_bookings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `email_verification`
--
ALTER TABLE `email_verification`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `email_verifications`
--
ALTER TABLE `email_verifications`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `member_notifications`
--
ALTER TABLE `member_notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `member_workouts`
--
ALTER TABLE `member_workouts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2097;

--
-- AUTO_INCREMENT for table `notification_settings`
--
ALTER TABLE `notification_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `product_id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `progress`
--
ALTER TABLE `progress`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `promo`
--
ALTER TABLE `promo`
  MODIFY `promo_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `promos`
--
ALTER TABLE `promos`
  MODIFY `promo_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `stock_logs`
--
ALTER TABLE `stock_logs`
  MODIFY `log_id` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `transaction_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=100;

--
-- AUTO_INCREMENT for table `transaction_items`
--
ALTER TABLE `transaction_items`
  MODIFY `item_id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `user_id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `workout_plans`
--
ALTER TABLE `workout_plans`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `product_cart_fk` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`),
  ADD CONSTRAINT `user_cart_fk` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`);

--
-- Constraints for table `class`
--
ALTER TABLE `class`
  ADD CONSTRAINT `class_instructor_fk` FOREIGN KEY (`instructor_id`) REFERENCES `user` (`user_id`);

--
-- Constraints for table `class_assignment_requests`
--
ALTER TABLE `class_assignment_requests`
  ADD CONSTRAINT `class_request_fk` FOREIGN KEY (`class_id`) REFERENCES `class` (`id`),
  ADD CONSTRAINT `instructor_request_fk` FOREIGN KEY (`instructor_id`) REFERENCES `user` (`user_id`);

--
-- Constraints for table `email_verification`
--
ALTER TABLE `email_verification`
  ADD CONSTRAINT `email_verification_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `member_class_registration`
--
ALTER TABLE `member_class_registration`
  ADD CONSTRAINT `class_registration_fk` FOREIGN KEY (`class_id`) REFERENCES `class` (`id`),
  ADD CONSTRAINT `member_registration_fk` FOREIGN KEY (`member_id`) REFERENCES `user` (`user_id`);

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `progress`
--
ALTER TABLE `progress`
  ADD CONSTRAINT `user_progress_fk` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`);

--
-- Constraints for table `promos_products`
--
ALTER TABLE `promos_products`
  ADD CONSTRAINT `fk_pp_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pp_promo` FOREIGN KEY (`promo_id`) REFERENCES `promos` (`promo_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `stock_logs`
--
ALTER TABLE `stock_logs`
  ADD CONSTRAINT `product_restock_fk` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`);

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `fk_user_transaction` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_transaction_fk` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`);

--
-- Constraints for table `transaction_items`
--
ALTER TABLE `transaction_items`
  ADD CONSTRAINT `product_item_fk` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`),
  ADD CONSTRAINT `transaction_item_fk` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`transaction_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
