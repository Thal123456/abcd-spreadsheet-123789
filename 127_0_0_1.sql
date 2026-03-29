-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 29, 2026 at 05:37 AM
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
-- Database: `#mysql50#New folder`
--
CREATE DATABASE IF NOT EXISTS `#mysql50#New folder` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `#mysql50#New folder`;
--
-- Database: `attendance_db`
--
CREATE DATABASE IF NOT EXISTS `attendance_db` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `attendance_db`;

-- --------------------------------------------------------

--
-- Table structure for table `visitors`
--

CREATE TABLE `visitors` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `designation` varchar(255) NOT NULL,
  `registration_time` datetime DEFAULT current_timestamp(),
  `arrival_time` datetime DEFAULT NULL,
  `status` enum('pending','arrived') DEFAULT 'pending',
  `number` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `visitors`
--
ALTER TABLE `visitors`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `visitors`
--
ALTER TABLE `visitors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- Database: `hostel_database`
--
CREATE DATABASE IF NOT EXISTS `hostel_database` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `hostel_database`;

-- --------------------------------------------------------

--
-- Table structure for table `accounts`
--

CREATE TABLE `accounts` (
  `account_id` int(11) NOT NULL,
  `fullname` text NOT NULL,
  `email` varchar(50) NOT NULL,
  `phone` text NOT NULL,
  `password` text NOT NULL,
  `gender` varchar(50) NOT NULL,
  `idType` text NOT NULL,
  `idnumber` text NOT NULL,
  `photo` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `add_facility_management`
--

CREATE TABLE `add_facility_management` (
  `add_facility_id` int(11) NOT NULL,
  `facilityname` text NOT NULL,
  `facilitytype` text NOT NULL,
  `facilitycapacity` text NOT NULL,
  `inside_price_short` text NOT NULL,
  `inside_price_long` text NOT NULL,
  `outside_price_short` text NOT NULL,
  `outside_price_long` text NOT NULL,
  `areasize` text NOT NULL,
  `amenities` text NOT NULL,
  `photos` text DEFAULT NULL,
  `status` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `add_room_management`
--

CREATE TABLE `add_room_management` (
  `add_room_id` int(11) NOT NULL,
  `roomnumber` int(11) NOT NULL,
  `roomtype` text NOT NULL,
  `roomcapacity` text NOT NULL,
  `roomprice` int(11) NOT NULL,
  `bedtype` text NOT NULL,
  `photos` text DEFAULT NULL,
  `roomsize` text NOT NULL,
  `numbed` int(11) NOT NULL,
  `amenities` text NOT NULL,
  `status` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `add_room_management`
--

INSERT INTO `add_room_management` (`add_room_id`, `roomnumber`, `roomtype`, `roomcapacity`, `roomprice`, `bedtype`, `photos`, `roomsize`, `numbed`, `amenities`, `status`) VALUES
(34, 1, 'Standard Room', '2', 500, 'Single Bed', '69941f23c5dc9_Blue and White Fish Icon Food Logo.png', '5 sqr meter', 1, 'Gym Access, Parking, swimming', '');

-- --------------------------------------------------------

--
-- Table structure for table `admin_reset`
--

CREATE TABLE `admin_reset` (
  `admin_reset_id` int(11) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `admin_reset`
--

INSERT INTO `admin_reset` (`admin_reset_id`, `token`, `created_at`) VALUES
(92, '480977', '2025-01-13 11:17:13');

-- --------------------------------------------------------

--
-- Table structure for table `compose_messages`
--

CREATE TABLE `compose_messages` (
  `message_id` int(100) NOT NULL,
  `Email` varchar(50) NOT NULL,
  `Subject` varchar(50) NOT NULL,
  `message_content` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `declined_bookings`
--

CREATE TABLE `declined_bookings` (
  `dec_id` int(11) NOT NULL,
  `room_id` int(11) NOT NULL,
  `roomnumber` int(11) NOT NULL,
  `roomtype` varchar(255) NOT NULL,
  `checkin` date NOT NULL,
  `checkout` date NOT NULL,
  `fullname` varchar(255) NOT NULL,
  `email` text NOT NULL,
  `amount` int(11) NOT NULL,
  `address` text NOT NULL,
  `Totalguest` int(11) NOT NULL,
  `numchild` int(11) NOT NULL,
  `phonenumber` text NOT NULL,
  `accompany` text NOT NULL,
  `downpayment` int(11) NOT NULL,
  `status` int(11) NOT NULL,
  `decline_date` timestamp NULL DEFAULT NULL,
  `reason` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `declined_facility`
--

CREATE TABLE `declined_facility` (
  `dec_fa_id` int(11) NOT NULL,
  `facility_id` int(11) NOT NULL,
  `facilityname` varchar(255) NOT NULL,
  `facility_type` varchar(255) NOT NULL,
  `checkin` date NOT NULL,
  `checkout` date NOT NULL,
  `fullname` varchar(255) NOT NULL,
  `email` text NOT NULL,
  `amount` int(255) NOT NULL,
  `address` text NOT NULL,
  `numguest` int(255) NOT NULL,
  `phonenumber` text NOT NULL,
  `downpayment` int(255) NOT NULL,
  `decline_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status` int(11) NOT NULL,
  `mode_payment` varchar(255) NOT NULL,
  `gcashname` varchar(255) NOT NULL,
  `refnum` text NOT NULL,
  `reason` text NOT NULL,
  `photogcash` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `facility_reservation`
--

CREATE TABLE `facility_reservation` (
  `facility_id` int(100) NOT NULL,
  `fullname` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `address` text NOT NULL,
  `phonenumber` text NOT NULL,
  `guest_category` text NOT NULL,
  `event` varchar(100) NOT NULL,
  `numguest` int(100) NOT NULL,
  `photo_facility` text NOT NULL,
  `facilityname` varchar(100) NOT NULL,
  `facility_type` varchar(100) NOT NULL,
  `checkin` date DEFAULT NULL,
  `checkout` date DEFAULT NULL,
  `status` varchar(100) NOT NULL,
  `arrival_time` time NOT NULL,
  `departure_time` time NOT NULL,
  `reservation_status` varchar(100) NOT NULL,
  `amount` int(100) NOT NULL,
  `downpayment` int(100) NOT NULL,
  `mode_payment` varchar(255) NOT NULL,
  `gcashname` text NOT NULL,
  `gcashnumber` text NOT NULL,
  `refnum` text NOT NULL,
  `receipt` text NOT NULL,
  `reason` text NOT NULL,
  `photogcash` text NOT NULL,
  `extension_reason` text NOT NULL,
  `time` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `feedback_tbl`
--

CREATE TABLE `feedback_tbl` (
  `feedback_id` int(11) UNSIGNED NOT NULL,
  `user_id` int(11) UNSIGNED NOT NULL,
  `rating` tinyint(11) UNSIGNED NOT NULL,
  `comment` text NOT NULL,
  `status` tinyint(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `gallery`
--

CREATE TABLE `gallery` (
  `id` int(11) NOT NULL,
  `hostel_image` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `gallery`
--

INSERT INTO `gallery` (`id`, `hostel_image`, `created_at`) VALUES
(29, '679728dc39fe2_635385db692dd737c87de4e5-despicable-me-2-blu-ray.jpg', '2025-01-27 06:34:04'),
(41, '67972a3363a00_squid-game-background-dg2felnhhngxbt6d.jpg', '2025-01-27 06:39:47'),
(45, '67972b054ca75_avengers-vm16xv4a69smdauy.jpg', '2025-01-27 06:43:17'),
(46, '67972e024d0be_COVERED_COURT.jpg', '2025-01-27 06:56:02'),
(47, '67972e0c97d17_FAMILY ROOM.jpg', '2025-01-27 06:56:12'),
(48, '6797326fad1a7_STANDARD ROOM.jpg', '2025-01-27 07:14:55'),
(49, '679732807af5c_VIP ROOM.jpg', '2025-01-27 07:15:12');

-- --------------------------------------------------------

--
-- Table structure for table `general_setting`
--

CREATE TABLE `general_setting` (
  `web_id` int(255) NOT NULL,
  `hostel_logo` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `first-title` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `first-description` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `first-video` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `second-title` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `second-description` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `second-video` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `third-title` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `third-description` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `third-video` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `facebook-link` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `instagram-link` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `twitter-link` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `general_setting`
--

INSERT INTO `general_setting` (`web_id`, `hostel_logo`, `first-title`, `first-description`, `first-video`, `second-title`, `second-description`, `second-video`, `third-title`, `third-description`, `third-video`, `facebook-link`, `instagram-link`, `twitter-link`) VALUES
(24, 'navlogo.png', 'CCAT HOSTELs', 'Conveniently located within the vibrant Cavite State University – CCAT Campus, our hostel offers a comfortable and convenient stay for students, faculty, and guests. Experience a welcoming atmosphere at the CvSU CCAT Hostel – your ideal home away from home.', 'Home.mp4', 'Hostel Enjoy', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Praesentium incidunt reprehenderit fuga non voluptas commodi unde voluptates repellat natus nihil explicabo reiciendis veniam exercitationem architecto magnam, eius officiis! Dolorem, neque.', 'slide2.mp4', 'Room Aesthetic', 'Lorems ipsum dolor sit amet consectetur adipisicing elit. Praesentium incidunt reprehenderit fuga non voluptas commodi unde voluptates repellat natus nihil explicabo reiciendis veniam exercitationem architecto magnam, eius officiis! Dolorem, neque.', 'slide3.mp4', 'https://www.facebook.com/CvsuCcatCampusHostel', 'https://www.facebook.com/CvsuCcatCampusHostel', 'https://www.facebook.com/CvsuCcatCampusHostel');

-- --------------------------------------------------------

--
-- Table structure for table `general_setting_section2`
--

CREATE TABLE `general_setting_section2` (
  `id` int(255) NOT NULL,
  `header-title` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `website-name` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `website-description` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `hostel-image` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `general_setting_section2`
--

INSERT INTO `general_setting_section2` (`id`, `header-title`, `website-name`, `website-description`, `hostel-image`) VALUES
(10, 'WELCOME', 'Hostel Cavite State University CCAT Campus', '\"Whether you\'re here for academic activities, professional engagements, or simply exploring the area, our hostel provides a secure, clean, and comfortable environment for all guests. With amenities designed to meet your needs and a friendly staff dedicated to assisting you, your stay will be nothing short of exceptional. Experience warm hospitality in a serene campus setting—CvSU CCAT Hostel is where your journey begins.\"', '453891622_7953268548126772_831807723815743926_n.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `general_setting_section3`
--

CREATE TABLE `general_setting_section3` (
  `id` int(255) NOT NULL,
  `first-guide-logo` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `first-guide-title` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `first-guide-description` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `second-guide-logo` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `second-guide-title` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `second-guide-description` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `third-guide-logo` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `third-guide-title` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `third-guide-description` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `fourth-guide-logo` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `fourth-guide-title` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `fourth-guide-description` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `fifth-guide-logo` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `fifth-guide-title` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `fifth-guide-description` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `sixth-guide-logo` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `sixth-guide-title` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `sixth-guide-description` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `general_setting_section3`
--

INSERT INTO `general_setting_section3` (`id`, `first-guide-logo`, `first-guide-title`, `first-guide-description`, `second-guide-logo`, `second-guide-title`, `second-guide-description`, `third-guide-logo`, `third-guide-title`, `third-guide-description`, `fourth-guide-logo`, `fourth-guide-title`, `fourth-guide-description`, `fifth-guide-logo`, `fifth-guide-title`, `fifth-guide-description`, `sixth-guide-logo`, `sixth-guide-title`, `sixth-guide-description`) VALUES
(30, '', 'Create an Account', 'Sign up and create an account to access exclusive features, including booking accommodations, rating your stays, and tracking your booking history.  ', '', 'Find Your Stays', 'Choose your preferred room type (Standard or VIP), select your arrival and departure dates, and book any desired facilities.  ', '', 'Book Your Stay', 'Once you\'ve made your selections, fill out the booking form to confirm your reservation.  ', '', 'Contact Us', 'Communicate with the hostel conveniently through email, phone, or in person. ', '', 'Manage Your Bookings', 'View and manage all your bookings, including upcoming reservations, past check-ins, check-outs, and cancellations.', '', 'Enjoy Your Stay', 'Experience a comfortable and enjoyable stay in a room tailored to your needs.');

-- --------------------------------------------------------

--
-- Table structure for table `general_setting_section4`
--

CREATE TABLE `general_setting_section4` (
  `id` int(255) NOT NULL,
  `first-inc-logo` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `first-inc-title` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `first-inc-description` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `second-inc-logo` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `second-inc-title` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `second-inc-description` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `third-inc-logo` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `third-inc-title` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `third-inc-description` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `fourth-inc-logo` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `fourth-inc-title` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `fourth-inc-description` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `fifth-inc-logo` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `fifth-inc-title` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `fifth-inc-description` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `general_setting_section4`
--

INSERT INTO `general_setting_section4` (`id`, `first-inc-logo`, `first-inc-title`, `first-inc-description`, `second-inc-logo`, `second-inc-title`, `second-inc-description`, `third-inc-logo`, `third-inc-title`, `third-inc-description`, `fourth-inc-logo`, `fourth-inc-title`, `fourth-inc-description`, `fifth-inc-logo`, `fifth-inc-title`, `fifth-inc-description`) VALUES
(7, '', 'Free Wifi Connection', 'Stay connected throughout your stay with our complimentary high-speed Wi-Fi.', '', 'Tables', 'Enjoy dining or working at our conveniently placed tables.', '', 'Chairs', 'Relax comfortably in our comfortable and stylish chairs.', '', 'Philippine Flag', 'Show your national pride with the Philippine Flag proudly displayed in our common area. ', '', 'Sound System', 'Enjoy background music or host small gatherings with our discreet sound system. ');

-- --------------------------------------------------------

--
-- Table structure for table `general_setting_section5`
--

CREATE TABLE `general_setting_section5` (
  `id` int(255) NOT NULL,
  `title-header` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `website-desc` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `video-hostel` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `general_setting_section5`
--

INSERT INTO `general_setting_section5` (`id`, `title-header`, `website-desc`, `video-hostel`) VALUES
(5, 'Discover The Best Offer And Relaxing Rooms And Facilities', 'This short video invites you to explore the warmth and comfort of the CvSU CCAT Hostel. Join us as we showcase our inviting rooms, convenient facilities, and the welcoming atmosphere that makes us the perfect choice for your stay.', 'slide3.mp4');

-- --------------------------------------------------------

--
-- Table structure for table `general_setting_section6`
--

CREATE TABLE `general_setting_section6` (
  `id` int(255) NOT NULL,
  `footer-logo` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `footer-description` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `footer-address` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `footer-email` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `footer-contact` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `footer-fb` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `footer-ig` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `footer-tw` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `general_setting_section6`
--

INSERT INTO `general_setting_section6` (`id`, `footer-logo`, `footer-description`, `footer-address`, `footer-email`, `footer-contact`, `footer-fb`, `footer-ig`, `footer-tw`) VALUES
(10, 'navlogo.png', 'Experience warm hospitality in a serene campus setting—CvSU CCAT Hostel is where your journey begins.', 'Tejeros Convention, General Trias, Cavite', 'hostel@gmail.com', '0123456789', 'https://www.facebook.com/CvsuCcatCampusHostel', 'https://www.facebook.com/CvsuCcatCampusHostel', 'https://www.facebook.com/CvsuCcatCampusHostel');

-- --------------------------------------------------------

--
-- Table structure for table `gen_set`
--

CREATE TABLE `gen_set` (
  `id` int(255) NOT NULL,
  `website_name` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `hostel_logo` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `copyright` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `hostel_address` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `email` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `contact` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `gen_set`
--

INSERT INTO `gen_set` (`id`, `website_name`, `hostel_logo`, `copyright`, `hostel_address`, `email`, `contact`) VALUES
(1, 'Hostel Cavite State University CCAT Campus', 'navlogo.png', 'Jasper Miclat', 'Tejeros Convention, General Trias, Cavite', 'hostel@gmail.com', '0123456789');

-- --------------------------------------------------------

--
-- Table structure for table `notification_tbl`
--

CREATE TABLE `notification_tbl` (
  `notification_id` int(11) NOT NULL,
  `email` text NOT NULL,
  `name` varchar(255) NOT NULL,
  `caption` text NOT NULL,
  `created_at` time NOT NULL,
  `date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `review_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `item_type` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `rating` int(11) NOT NULL,
  `comment` text NOT NULL,
  `created_at` date NOT NULL,
  `status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `room_reservation`
--

CREATE TABLE `room_reservation` (
  `room_id` int(100) NOT NULL,
  `fullname` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `address` text NOT NULL,
  `phonenumber` text NOT NULL,
  `Totalguest` int(100) NOT NULL,
  `numchild` int(11) NOT NULL,
  `guestimage` text DEFAULT NULL,
  `roomtype` text NOT NULL,
  `roomnumber` text NOT NULL,
  `checkin` date DEFAULT NULL,
  `checkout` date DEFAULT NULL,
  `num_days` int(11) NOT NULL,
  `arrival_time` time NOT NULL,
  `status` varchar(100) NOT NULL,
  `accompany` text NOT NULL,
  `departure_time` time NOT NULL,
  `reservation_status` varchar(100) NOT NULL,
  `amount` int(100) NOT NULL,
  `downpayment` int(100) NOT NULL,
  `mode_payment` varchar(255) NOT NULL,
  `gcashname` text NOT NULL,
  `gcashnumber` text NOT NULL,
  `refnum` text NOT NULL,
  `reason` text NOT NULL,
  `photogcash` text NOT NULL,
  `extension_reason` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `room_reservation`
--

INSERT INTO `room_reservation` (`room_id`, `fullname`, `email`, `address`, `phonenumber`, `Totalguest`, `numchild`, `guestimage`, `roomtype`, `roomnumber`, `checkin`, `checkout`, `num_days`, `arrival_time`, `status`, `accompany`, `departure_time`, `reservation_status`, `amount`, `downpayment`, `mode_payment`, `gcashname`, `gcashnumber`, `refnum`, `reason`, `photogcash`, `extension_reason`) VALUES
(121, '1', '1', '', '', 1, 1, NULL, '', '', '0000-00-00', '0000-00-00', 1, '00:00:01', '1', '', '00:00:01', '', 0, 0, '', '', '', '', '', '', ''),
(122, '1', '1', '1', '1', 1, 1, NULL, '', '', '0000-00-00', '0000-00-00', 1, '00:00:01', '1', '1', '00:00:01', '1', 1, 1, '1', '1', '1', '1', '1', '1', '1');

-- --------------------------------------------------------

--
-- Table structure for table `settings_tbl`
--

CREATE TABLE `settings_tbl` (
  `id` int(50) NOT NULL,
  `website_name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `hostel_logo` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `hostel_address` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `copyright` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `facebook` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `email` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_notification_tbl`
--

CREATE TABLE `user_notification_tbl` (
  `user_notif_id` int(11) NOT NULL,
  `email` text NOT NULL,
  `caption` text NOT NULL,
  `created_at` time NOT NULL,
  `date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_tbl`
--

CREATE TABLE `user_tbl` (
  `user_id` int(11) NOT NULL,
  `unique_identifier` text NOT NULL,
  `status` int(50) NOT NULL,
  `fullname` text NOT NULL,
  `email` varchar(50) NOT NULL,
  `phone` text NOT NULL,
  `password` text NOT NULL,
  `gender` varchar(10) NOT NULL,
  `idType` varchar(50) NOT NULL,
  `idnumber` text NOT NULL,
  `photo` text NOT NULL,
  `permission` varchar(50) NOT NULL,
  `verification_code` text NOT NULL,
  `email_verify` date DEFAULT NULL,
  `login` datetime DEFAULT NULL,
  `logout` datetime DEFAULT NULL,
  `profile` text NOT NULL,
  `reset_token_hash` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `user_tbl`
--

INSERT INTO `user_tbl` (`user_id`, `unique_identifier`, `status`, `fullname`, `email`, `phone`, `password`, `gender`, `idType`, `idnumber`, `photo`, `permission`, `verification_code`, `email_verify`, `login`, `logout`, `profile`, `reset_token_hash`) VALUES
(117, '', 1, 'Super Admin', 'admin.master@gmail.com', '09999999998', '$2y$10$BPqCWs7O4CGlEA0JELNAjuEYBeJJed37RNzJycP7KggjzVdU1Sy1.', 'female', '', '', '', 'Super Admin', '', NULL, '2026-02-17 03:50:00', '2025-05-23 11:16:00', '682fd5326eaeb-stock-photo-beautiful-teenage-girl.jpg', '');

-- --------------------------------------------------------

--
-- Table structure for table `visitors`
--

CREATE TABLE `visitors` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `designation` varchar(255) NOT NULL,
  `registration_time` datetime DEFAULT current_timestamp(),
  `arrival_time` datetime DEFAULT NULL,
  `status` enum('pending','arrived') DEFAULT 'pending',
  `number` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `accounts`
--
ALTER TABLE `accounts`
  ADD PRIMARY KEY (`account_id`);

--
-- Indexes for table `add_facility_management`
--
ALTER TABLE `add_facility_management`
  ADD PRIMARY KEY (`add_facility_id`);

--
-- Indexes for table `add_room_management`
--
ALTER TABLE `add_room_management`
  ADD PRIMARY KEY (`add_room_id`);

--
-- Indexes for table `admin_reset`
--
ALTER TABLE `admin_reset`
  ADD PRIMARY KEY (`admin_reset_id`);

--
-- Indexes for table `compose_messages`
--
ALTER TABLE `compose_messages`
  ADD PRIMARY KEY (`message_id`);

--
-- Indexes for table `declined_bookings`
--
ALTER TABLE `declined_bookings`
  ADD PRIMARY KEY (`dec_id`);

--
-- Indexes for table `declined_facility`
--
ALTER TABLE `declined_facility`
  ADD PRIMARY KEY (`dec_fa_id`);

--
-- Indexes for table `facility_reservation`
--
ALTER TABLE `facility_reservation`
  ADD PRIMARY KEY (`facility_id`);

--
-- Indexes for table `feedback_tbl`
--
ALTER TABLE `feedback_tbl`
  ADD PRIMARY KEY (`feedback_id`);

--
-- Indexes for table `gallery`
--
ALTER TABLE `gallery`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `general_setting`
--
ALTER TABLE `general_setting`
  ADD PRIMARY KEY (`web_id`);

--
-- Indexes for table `general_setting_section2`
--
ALTER TABLE `general_setting_section2`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `general_setting_section3`
--
ALTER TABLE `general_setting_section3`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `general_setting_section4`
--
ALTER TABLE `general_setting_section4`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `general_setting_section5`
--
ALTER TABLE `general_setting_section5`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `general_setting_section6`
--
ALTER TABLE `general_setting_section6`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gen_set`
--
ALTER TABLE `gen_set`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notification_tbl`
--
ALTER TABLE `notification_tbl`
  ADD PRIMARY KEY (`notification_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`review_id`);

--
-- Indexes for table `room_reservation`
--
ALTER TABLE `room_reservation`
  ADD PRIMARY KEY (`room_id`);

--
-- Indexes for table `settings_tbl`
--
ALTER TABLE `settings_tbl`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_notification_tbl`
--
ALTER TABLE `user_notification_tbl`
  ADD PRIMARY KEY (`user_notif_id`);

--
-- Indexes for table `user_tbl`
--
ALTER TABLE `user_tbl`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `visitors`
--
ALTER TABLE `visitors`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `accounts`
--
ALTER TABLE `accounts`
  MODIFY `account_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `add_facility_management`
--
ALTER TABLE `add_facility_management`
  MODIFY `add_facility_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `add_room_management`
--
ALTER TABLE `add_room_management`
  MODIFY `add_room_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `admin_reset`
--
ALTER TABLE `admin_reset`
  MODIFY `admin_reset_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=93;

--
-- AUTO_INCREMENT for table `compose_messages`
--
ALTER TABLE `compose_messages`
  MODIFY `message_id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `declined_bookings`
--
ALTER TABLE `declined_bookings`
  MODIFY `dec_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `declined_facility`
--
ALTER TABLE `declined_facility`
  MODIFY `dec_fa_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=75;

--
-- AUTO_INCREMENT for table `facility_reservation`
--
ALTER TABLE `facility_reservation`
  MODIFY `facility_id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `feedback_tbl`
--
ALTER TABLE `feedback_tbl`
  MODIFY `feedback_id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `gallery`
--
ALTER TABLE `gallery`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT for table `general_setting`
--
ALTER TABLE `general_setting`
  MODIFY `web_id` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `general_setting_section2`
--
ALTER TABLE `general_setting_section2`
  MODIFY `id` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `general_setting_section3`
--
ALTER TABLE `general_setting_section3`
  MODIFY `id` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `general_setting_section4`
--
ALTER TABLE `general_setting_section4`
  MODIFY `id` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `general_setting_section5`
--
ALTER TABLE `general_setting_section5`
  MODIFY `id` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `general_setting_section6`
--
ALTER TABLE `general_setting_section6`
  MODIFY `id` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `gen_set`
--
ALTER TABLE `gen_set`
  MODIFY `id` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `notification_tbl`
--
ALTER TABLE `notification_tbl`
  MODIFY `notification_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `room_reservation`
--
ALTER TABLE `room_reservation`
  MODIFY `room_id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=123;

--
-- AUTO_INCREMENT for table `settings_tbl`
--
ALTER TABLE `settings_tbl`
  MODIFY `id` int(50) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_notification_tbl`
--
ALTER TABLE `user_notification_tbl`
  MODIFY `user_notif_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `user_tbl`
--
ALTER TABLE `user_tbl`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=118;

--
-- AUTO_INCREMENT for table `visitors`
--
ALTER TABLE `visitors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- Database: `inventory_db`
--
CREATE DATABASE IF NOT EXISTS `inventory_db` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `inventory_db`;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` int(11) NOT NULL,
  `jo_number` varchar(50) DEFAULT NULL,
  `requester` varchar(100) DEFAULT NULL,
  `cpu_number` varchar(50) DEFAULT NULL,
  `old_cpu` varchar(50) DEFAULT NULL,
  `user_name` varchar(100) DEFAULT NULL,
  `assigned_by` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `jobs`
--

INSERT INTO `jobs` (`id`, `jo_number`, `requester`, `cpu_number`, `old_cpu`, `user_name`, `assigned_by`) VALUES
(2, '1', 'Anna', 'cpu-0987', '-', 'Marie', 'You'),
(3, '2', 'Jose', '435', '-', 'Mark', 'Me');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
--
-- Database: `navmetocwebsitedb`
--
CREATE DATABASE IF NOT EXISTS `navmetocwebsitedb` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `navmetocwebsitedb`;

-- --------------------------------------------------------

--
-- Table structure for table `carousel_tbl`
--

CREATE TABLE `carousel_tbl` (
  `carousel_id` int(11) NOT NULL,
  `image` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `carousel_tbl`
--

INSERT INTO `carousel_tbl` (`carousel_id`, `image`) VALUES
(1, 'assets/carousel/481704039_122218460630243019_1258806171995148817_n.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `header_title`
--

CREATE TABLE `header_title` (
  `header_id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `link` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `news_tbl`
--

CREATE TABLE `news_tbl` (
  `news_id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `date_published` date NOT NULL,
  `date_created` datetime NOT NULL,
  `content` text NOT NULL,
  `main_image_content` text NOT NULL,
  `sub_image_content` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pdf_files`
--

CREATE TABLE `pdf_files` (
  `id` int(11) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_content` longblob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users_tbl`
--

CREATE TABLE `users_tbl` (
  `user_id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `usertype` tinyint(1) NOT NULL COMMENT '1 = admin, 0= \r\nregular user ',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '1=active, 0=blocked',
  `fullname` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users_tbl`
--

INSERT INTO `users_tbl` (`user_id`, `username`, `password`, `usertype`, `status`, `fullname`) VALUES
(1, 'Admin', '$2y$10$yTiGjuRukWx85quplN3FPOLG3qeg/oSGTC86C.SgNtRyK0oYTk7Vy', 1, 1, 'Admin');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `carousel_tbl`
--
ALTER TABLE `carousel_tbl`
  ADD PRIMARY KEY (`carousel_id`);

--
-- Indexes for table `header_title`
--
ALTER TABLE `header_title`
  ADD PRIMARY KEY (`header_id`);

--
-- Indexes for table `news_tbl`
--
ALTER TABLE `news_tbl`
  ADD PRIMARY KEY (`news_id`);

--
-- Indexes for table `pdf_files`
--
ALTER TABLE `pdf_files`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users_tbl`
--
ALTER TABLE `users_tbl`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `carousel_tbl`
--
ALTER TABLE `carousel_tbl`
  MODIFY `carousel_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `header_title`
--
ALTER TABLE `header_title`
  MODIFY `header_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `news_tbl`
--
ALTER TABLE `news_tbl`
  MODIFY `news_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pdf_files`
--
ALTER TABLE `pdf_files`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `users_tbl`
--
ALTER TABLE `users_tbl`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
--
-- Database: `phpmyadmin`
--
CREATE DATABASE IF NOT EXISTS `phpmyadmin` DEFAULT CHARACTER SET utf8 COLLATE utf8_bin;
USE `phpmyadmin`;

-- --------------------------------------------------------

--
-- Table structure for table `pma__bookmark`
--

CREATE TABLE `pma__bookmark` (
  `id` int(10) UNSIGNED NOT NULL,
  `dbase` varchar(255) NOT NULL DEFAULT '',
  `user` varchar(255) NOT NULL DEFAULT '',
  `label` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `query` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Bookmarks';

-- --------------------------------------------------------

--
-- Table structure for table `pma__central_columns`
--

CREATE TABLE `pma__central_columns` (
  `db_name` varchar(64) NOT NULL,
  `col_name` varchar(64) NOT NULL,
  `col_type` varchar(64) NOT NULL,
  `col_length` text DEFAULT NULL,
  `col_collation` varchar(64) NOT NULL,
  `col_isNull` tinyint(1) NOT NULL,
  `col_extra` varchar(255) DEFAULT '',
  `col_default` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Central list of columns';

-- --------------------------------------------------------

--
-- Table structure for table `pma__column_info`
--

CREATE TABLE `pma__column_info` (
  `id` int(5) UNSIGNED NOT NULL,
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `column_name` varchar(64) NOT NULL DEFAULT '',
  `comment` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `mimetype` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `transformation` varchar(255) NOT NULL DEFAULT '',
  `transformation_options` varchar(255) NOT NULL DEFAULT '',
  `input_transformation` varchar(255) NOT NULL DEFAULT '',
  `input_transformation_options` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Column information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__designer_settings`
--

CREATE TABLE `pma__designer_settings` (
  `username` varchar(64) NOT NULL,
  `settings_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Settings related to Designer';

-- --------------------------------------------------------

--
-- Table structure for table `pma__export_templates`
--

CREATE TABLE `pma__export_templates` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL,
  `export_type` varchar(10) NOT NULL,
  `template_name` varchar(64) NOT NULL,
  `template_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved export templates';

-- --------------------------------------------------------

--
-- Table structure for table `pma__favorite`
--

CREATE TABLE `pma__favorite` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Favorite tables';

-- --------------------------------------------------------

--
-- Table structure for table `pma__history`
--

CREATE TABLE `pma__history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db` varchar(64) NOT NULL DEFAULT '',
  `table` varchar(64) NOT NULL DEFAULT '',
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp(),
  `sqlquery` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='SQL history for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__navigationhiding`
--

CREATE TABLE `pma__navigationhiding` (
  `username` varchar(64) NOT NULL,
  `item_name` varchar(64) NOT NULL,
  `item_type` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Hidden items of navigation tree';

-- --------------------------------------------------------

--
-- Table structure for table `pma__pdf_pages`
--

CREATE TABLE `pma__pdf_pages` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `page_nr` int(10) UNSIGNED NOT NULL,
  `page_descr` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='PDF relation pages for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__recent`
--

CREATE TABLE `pma__recent` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Recently accessed tables';

--
-- Dumping data for table `pma__recent`
--

INSERT INTO `pma__recent` (`username`, `tables`) VALUES
('root', '[{\"db\":\"project_sched\",\"table\":\"admins\"},{\"db\":\"project_sched\",\"table\":\"teachers\"},{\"db\":\"project_sched\",\"table\":\"password_reset_tokens\"},{\"db\":\"project_sched\",\"table\":\"events\"}]');

-- --------------------------------------------------------

--
-- Table structure for table `pma__relation`
--

CREATE TABLE `pma__relation` (
  `master_db` varchar(64) NOT NULL DEFAULT '',
  `master_table` varchar(64) NOT NULL DEFAULT '',
  `master_field` varchar(64) NOT NULL DEFAULT '',
  `foreign_db` varchar(64) NOT NULL DEFAULT '',
  `foreign_table` varchar(64) NOT NULL DEFAULT '',
  `foreign_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Relation table';

-- --------------------------------------------------------

--
-- Table structure for table `pma__savedsearches`
--

CREATE TABLE `pma__savedsearches` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `search_name` varchar(64) NOT NULL DEFAULT '',
  `search_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved searches';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_coords`
--

CREATE TABLE `pma__table_coords` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `pdf_page_number` int(11) NOT NULL DEFAULT 0,
  `x` float UNSIGNED NOT NULL DEFAULT 0,
  `y` float UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table coordinates for phpMyAdmin PDF output';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_info`
--

CREATE TABLE `pma__table_info` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `display_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_uiprefs`
--

CREATE TABLE `pma__table_uiprefs` (
  `username` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `prefs` text NOT NULL,
  `last_update` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Tables'' UI preferences';

-- --------------------------------------------------------

--
-- Table structure for table `pma__tracking`
--

CREATE TABLE `pma__tracking` (
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `version` int(10) UNSIGNED NOT NULL,
  `date_created` datetime NOT NULL,
  `date_updated` datetime NOT NULL,
  `schema_snapshot` text NOT NULL,
  `schema_sql` text DEFAULT NULL,
  `data_sql` longtext DEFAULT NULL,
  `tracking` set('UPDATE','REPLACE','INSERT','DELETE','TRUNCATE','CREATE DATABASE','ALTER DATABASE','DROP DATABASE','CREATE TABLE','ALTER TABLE','RENAME TABLE','DROP TABLE','CREATE INDEX','DROP INDEX','CREATE VIEW','ALTER VIEW','DROP VIEW') DEFAULT NULL,
  `tracking_active` int(1) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Database changes tracking for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__userconfig`
--

CREATE TABLE `pma__userconfig` (
  `username` varchar(64) NOT NULL,
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `config_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User preferences storage for phpMyAdmin';

--
-- Dumping data for table `pma__userconfig`
--

INSERT INTO `pma__userconfig` (`username`, `timevalue`, `config_data`) VALUES
('root', '2026-03-29 03:29:02', '{\"Console\\/Mode\":\"collapse\"}');

-- --------------------------------------------------------

--
-- Table structure for table `pma__usergroups`
--

CREATE TABLE `pma__usergroups` (
  `usergroup` varchar(64) NOT NULL,
  `tab` varchar(64) NOT NULL,
  `allowed` enum('Y','N') NOT NULL DEFAULT 'N'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User groups with configured menu items';

-- --------------------------------------------------------

--
-- Table structure for table `pma__users`
--

CREATE TABLE `pma__users` (
  `username` varchar(64) NOT NULL,
  `usergroup` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Users and their assignments to user groups';

--
-- Indexes for dumped tables
--

--
-- Indexes for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pma__central_columns`
--
ALTER TABLE `pma__central_columns`
  ADD PRIMARY KEY (`db_name`,`col_name`);

--
-- Indexes for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `db_name` (`db_name`,`table_name`,`column_name`);

--
-- Indexes for table `pma__designer_settings`
--
ALTER TABLE `pma__designer_settings`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_user_type_template` (`username`,`export_type`,`template_name`);

--
-- Indexes for table `pma__favorite`
--
ALTER TABLE `pma__favorite`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__history`
--
ALTER TABLE `pma__history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `username` (`username`,`db`,`table`,`timevalue`);

--
-- Indexes for table `pma__navigationhiding`
--
ALTER TABLE `pma__navigationhiding`
  ADD PRIMARY KEY (`username`,`item_name`,`item_type`,`db_name`,`table_name`);

--
-- Indexes for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  ADD PRIMARY KEY (`page_nr`),
  ADD KEY `db_name` (`db_name`);

--
-- Indexes for table `pma__recent`
--
ALTER TABLE `pma__recent`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__relation`
--
ALTER TABLE `pma__relation`
  ADD PRIMARY KEY (`master_db`,`master_table`,`master_field`),
  ADD KEY `foreign_field` (`foreign_db`,`foreign_table`);

--
-- Indexes for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_savedsearches_username_dbname` (`username`,`db_name`,`search_name`);

--
-- Indexes for table `pma__table_coords`
--
ALTER TABLE `pma__table_coords`
  ADD PRIMARY KEY (`db_name`,`table_name`,`pdf_page_number`);

--
-- Indexes for table `pma__table_info`
--
ALTER TABLE `pma__table_info`
  ADD PRIMARY KEY (`db_name`,`table_name`);

--
-- Indexes for table `pma__table_uiprefs`
--
ALTER TABLE `pma__table_uiprefs`
  ADD PRIMARY KEY (`username`,`db_name`,`table_name`);

--
-- Indexes for table `pma__tracking`
--
ALTER TABLE `pma__tracking`
  ADD PRIMARY KEY (`db_name`,`table_name`,`version`);

--
-- Indexes for table `pma__userconfig`
--
ALTER TABLE `pma__userconfig`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__usergroups`
--
ALTER TABLE `pma__usergroups`
  ADD PRIMARY KEY (`usergroup`,`tab`,`allowed`);

--
-- Indexes for table `pma__users`
--
ALTER TABLE `pma__users`
  ADD PRIMARY KEY (`username`,`usergroup`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__history`
--
ALTER TABLE `pma__history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  MODIFY `page_nr` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;
--
-- Database: `portfolio`
--
CREATE DATABASE IF NOT EXISTS `portfolio` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `portfolio`;

-- --------------------------------------------------------

--
-- Table structure for table `about_carousel`
--

CREATE TABLE `about_carousel` (
  `carousel_id` int(11) NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `alt_text` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `about_carousel`
--

INSERT INTO `about_carousel` (`carousel_id`, `image_path`, `alt_text`) VALUES
(11, 'photo/1765029789_481704039_122218460630243019_1258806171995148817_n.jpg', 'Thesis Defended'),
(12, 'photo/1765029948_547046173_2787152584806834_3994725167865705743_n.jpg', 'Graduate w/ Latin Honor'),
(13, 'photo/1765030792_viber_image_2025-05-05_10-39-08-921.jpg', 'OJT Reporting');

-- --------------------------------------------------------

--
-- Table structure for table `about_section`
--

CREATE TABLE `about_section` (
  `about_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description1` text DEFAULT NULL,
  `description2` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `about_section`
--

INSERT INTO `about_section` (`about_id`, `title`, `description1`, `description2`) VALUES
(1, 'My Professional Journey ?', 'My name is Nhatalie Paras, Bachelor of Science in Information Technology graduate from Cavite State University. I completed my On-the-Job Training at Naval Station Pascual Ledesma Fort San Felipe, Cavite City, where I worked under the Computer Technologies role and gained hands-on experience in system development and technical support.', 'As part of my academic journey, I developed a capstone project titled Hostel Management System, an online booking platform designed to allow users to reserve rooms conveniently while helping administrators manage hostel operations efficiently. This project enhanced my skills in system analysis, problem-solving, and software development.\r\n\r\nI am always eager to learn and enjoy working in a team because brainstorming ideas together is fun and inspiring. I am passionate about learning new technologies and improving my technical skills.');

-- --------------------------------------------------------

--
-- Table structure for table `home_section`
--

CREATE TABLE `home_section` (
  `home_id` int(11) NOT NULL,
  `role` varchar(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `github` varchar(255) DEFAULT NULL,
  `facebook` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `home_section`
--

INSERT INTO `home_section` (`home_id`, `role`, `name`, `description`, `github`, `facebook`, `email`, `photo`) VALUES
(1, 'Hello', 'Nhatalie Paras', 'Adaptable and results-driven recent graduate with a solid foundation of professional skills developed\r\nthrough practical On-the-Job Training. Expertly balances multiple responsibilities using effective time\r\nmanagement and critical thinking to meet demanding deadlines. Proven ability to thrive in a team-oriented\r\nenvironment, leveraging strong interpersonal and communication skills for efficient collaboration and positive working relationships.', 'https://github.com/Thal123456', 'https://www.facebook.com/nhatalie.paras', 'nhatalieparas@gmail.com', 'photo/1766928074_548093455_122262080906243019_2854085069906778151_n.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

CREATE TABLE `projects` (
  `project_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `date_published` date NOT NULL,
  `year_published` int(4) NOT NULL,
  `picture` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `projects`
--

INSERT INTO `projects` (`project_id`, `title`, `description`, `date_published`, `year_published`, `picture`) VALUES
(1, 'Hostel', 'afnsdkfnkfskjdfbsjkdbjsbgdf', '1111-11-11', 2024, 'project/1766925929_Screenshot 2025-12-23 193000.png'),
(2, 'hello', 'vkjhvjhvkjvh', '2222-02-22', 2000, 'project/1766926550_548093455_122262080906243019_2854085069906778151_n.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `resume`
--

CREATE TABLE `resume` (
  `resume_id` int(11) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `resume`
--

INSERT INTO `resume` (`resume_id`, `file_path`, `uploaded_at`) VALUES
(10, 'uploads/resume_1766927843.pdf', '2025-12-28 13:17:23');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `email`, `password`) VALUES
(1, 'nhatalie26paras@gmail.com', 'nhatalie123!@#');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `about_carousel`
--
ALTER TABLE `about_carousel`
  ADD PRIMARY KEY (`carousel_id`);

--
-- Indexes for table `about_section`
--
ALTER TABLE `about_section`
  ADD PRIMARY KEY (`about_id`);

--
-- Indexes for table `home_section`
--
ALTER TABLE `home_section`
  ADD PRIMARY KEY (`home_id`);

--
-- Indexes for table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`project_id`);

--
-- Indexes for table `resume`
--
ALTER TABLE `resume`
  ADD PRIMARY KEY (`resume_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `about_carousel`
--
ALTER TABLE `about_carousel`
  MODIFY `carousel_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `about_section`
--
ALTER TABLE `about_section`
  MODIFY `about_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `home_section`
--
ALTER TABLE `home_section`
  MODIFY `home_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `projects`
--
ALTER TABLE `projects`
  MODIFY `project_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `resume`
--
ALTER TABLE `resume`
  MODIFY `resume_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
--
-- Database: `project_sched`
--
CREATE DATABASE IF NOT EXISTS `project_sched` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `project_sched`;

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `email`, `password`, `created_at`) VALUES
(2, 'admin@gmail.com', '123', '2026-02-23 04:12:45'),
(3, 'hjgvj@gmail.com', '$2y$10$QRzFxWZcHl51j627.epCQehSLq.2w4K3q2CN5rnYXQNzLxfNGaik.', '2026-02-24 07:20:46'),
(7, 'c@gmail.com', '123', '2026-03-03 06:49:40');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `event_date` date NOT NULL,
  `event_type` enum('big','minor') DEFAULT 'minor',
  `created_by` int(11) DEFAULT NULL,
  `role` enum('teacher','admin') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `expires_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `used` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `password_reset_tokens`
--

INSERT INTO `password_reset_tokens` (`id`, `email`, `token`, `expires_at`, `used`, `created_at`) VALUES
(1, 'admin@gmail.com', 'f89ee129192523aeae8d0e1d72b77f9d155d5fe07f6e1e1096869b20fc12cd01', '2026-02-24 22:11:14', 0, '2026-02-25 04:11:14');

-- --------------------------------------------------------

--
-- Table structure for table `teachers`
--

CREATE TABLE `teachers` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `teachers`
--

INSERT INTO `teachers` (`id`, `name`, `email`, `password`, `created_at`) VALUES
(1, 'Teacher', 'teacher@gmail.com', '$2y$10$ZSswjViQ3u1EednNcF3Gt.yXvnaOQgAJIfTiu7HftgCgIfLrDpUjC', '2026-02-23 04:05:27');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `email` (`email`);

--
-- Indexes for table `teachers`
--
ALTER TABLE `teachers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `teachers`
--
ALTER TABLE `teachers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD CONSTRAINT `password_reset_tokens_ibfk_1` FOREIGN KEY (`email`) REFERENCES `admins` (`email`) ON DELETE CASCADE;
--
-- Database: `sheetdb`
--
CREATE DATABASE IF NOT EXISTS `sheetdb` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `sheetdb`;

-- --------------------------------------------------------

--
-- Table structure for table `sheets`
--

CREATE TABLE `sheets` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `data` longtext NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sheets`
--

INSERT INTO `sheets` (`id`, `user_id`, `title`, `data`, `created_at`, `updated_at`) VALUES
(1, 1, 'test', '{\"A1\":{\"value\":\"123\",\"style\":{\"fontWeight\":\"bold\",\"fontSize\":\"18px\"}},\"B1\":{\"value\":\"\",\"style\":{\"fontSize\":\"12px\"}}}', '2026-03-29 03:30:26', '2026-03-29 03:31:44');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password_hash`, `created_at`) VALUES
(1, 'Nhatalie Estarija Paras', 'admin@gmail.com', '$2y$10$/MFcKbJZOwHeEShB6lo15e6lY35.fX4O0OSR57/TaXlv1gHoNymcK', '2026-03-29 03:30:11');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `sheets`
--
ALTER TABLE `sheets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_sheets_user` (`user_id`);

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
-- AUTO_INCREMENT for table `sheets`
--
ALTER TABLE `sheets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `sheets`
--
ALTER TABLE `sheets`
  ADD CONSTRAINT `fk_sheets_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
--
-- Database: `supermarket_pos`
--
CREATE DATABASE IF NOT EXISTS `supermarket_pos` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `supermarket_pos`;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `barcode` varchar(255) NOT NULL COMMENT 'Unique identifier for scanning',
  `name` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `barcode`, `name`, `price`, `stock`, `created_at`) VALUES
(1, '123456789012', 'Organic Milk (1L)', 3.50, 50, '2025-11-21 12:19:04'),
(2, '234567890123', 'Whole Wheat Bread', 2.15, 100, '2025-11-21 12:19:04'),
(3, '345678901234', 'Premium Coffee Beans (250g)', 8.99, 30, '2025-11-21 12:19:04'),
(4, '456789012345', 'Apples (Per kg)', 1.99, 80, '2025-11-21 12:19:04'),
(5, '4800047820182', 'Alcohol', 99.00, 50, '2025-11-21 12:22:59'),
(7, '6973364181330', 'wipes', 10.00, 100, '2025-11-21 12:42:12'),
(8, '4806503874768', 'notebook', 25.00, 60, '2025-11-21 14:13:54'),
(9, '6974262470601', 'tissue', 25.00, 99, '2025-12-06 14:54:49');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `barcode` (`barcode`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
--
-- Database: `test`
--
CREATE DATABASE IF NOT EXISTS `test` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `test`;
--
-- Database: `try`
--
CREATE DATABASE IF NOT EXISTS `try` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `try`;

-- --------------------------------------------------------

--
-- Table structure for table `google`
--

CREATE TABLE `google` (
  `google_id` int(11) NOT NULL,
  `jo_number` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `google`
--

INSERT INTO `google` (`google_id`, `jo_number`) VALUES
(8, 'try'),
(9, 'try');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `google`
--
ALTER TABLE `google`
  ADD PRIMARY KEY (`google_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `google`
--
ALTER TABLE `google`
  MODIFY `google_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
